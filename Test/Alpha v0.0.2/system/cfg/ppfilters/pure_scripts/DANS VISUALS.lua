-- DAN'S VISUALS | Pure Gamma | Alpha v0.0.2
local ui = pure.script.ui
local function get(name) return ui.getValue(name) end
local function clamp(x, a, b) return math.max(a, math.min(b, x)) end
local function mix(a, b, t) return a + (b-a)*t end
local function ease(a, b, dt, rate)
    return mix(a, b, 1-math.exp(-rate*clamp(dt or 0, 0, 0.1)))
end
local state = { day = 1, interior = 0, sat = 1, gamma = 1, manual = 0, exposure = 0.08 }
-- Original adjustable shoulder curve. This is a GT-inspired approximation.
local blendCurve = {
    values = { a = 1.0, b = 0.5, c = 1.0, d = 1.0, e = 1.0, f = 1.0 },
    cacheKey = 0,
    shader = [[
float3 tonemapping(float3 x) {
    x = max(x, 0.0);
    x = x * a;
    float3 soft = x / (c + x);
    float3 film = saturate((x * (2.0*x + d)) / (x*(2.0*x + 0.8) + 0.35));
    return saturate(lerp(soft, film, b));
}
float3 main(float3 x) { return tonemapping(x); }
]]
}

function init_pure_script()
    ui.addPage("Exposure")
    ui.addRadioButtons("Exposure mode", 1, "Automatic,Manual")
    ui.addSliderFloat("Day exterior", 0.08, 0.01, 0.4)
    ui.addSliderFloat("Day interior", 0.10, 0.01, 0.4)
    ui.addSliderFloat("Night exterior", 0.35, 0.01, 1.5)
    ui.addSliderFloat("Night interior", 0.45, 0.01, 1.5)
    ui.addSliderFloat("Day auto target", 0.3, 0.1, 0.7)
    ui.addSliderFloat("Night auto target", 0.3, 0.1, 0.7)
    ui.addSliderFloat("Transition speed", 2, 0.5, 5)
    ui.addPage("Color")
    ui.addSliderFloat("Day saturation", 1.0, 0.7, 1.4)
    ui.addSliderFloat("Night saturation", 1.0, 0.7, 1.4)
    ui.addSliderFloat("Contrast", 1.0, 0.75, 1.25)
    ui.addSliderFloat("White balance (K)", 6500, 4500, 8500)
    ui.addSliderFloat("Day gamma", 1.0, 0.8, 1.4)
    ui.addSliderFloat("Night gamma", 1.0, 0.8, 1.4)
    ui.addPage("Tone mapping")
    ui.addRadioButtons("Tone curve", 1, "Uchimura,Filmic,Blend,Lottes")
    ui.addSliderFloat("Filmic contrast", 0.25, 0, 1)
    ui.addSliderFloat("Blend strength", 0.5, 0, 1)
    ui.addSliderFloat("Blend brightness", 1, 0.7, 1.4)
    ui.addSliderFloat("Blend shoulder", 1, 0.7, 1.5)
    ui.addSliderFloat("Blend shadow detail", 0.15, 0.05, 0.3)
    ui.addPage("Bloom")
    ui.addCheckbox("Enable bloom", true)
    ui.addSliderFloat("Day bloom brightness", 0.12, 0, 1)
    ui.addSliderFloat("Night bloom brightness", 0.25, 0, 1)
    ui.addSliderFloat("Glare threshold", 2.0, 0.5, 5)
    ui.addSliderFloat("Bloom radius", 0.5, 0.1, 1.5)
    ui.addPage("Atmosphere")
    ui.addSliderFloat("Fog density", 1, 0.5, 1.5)
    ui.addSliderFloat("Sunray spread", 1, 0.2, 3)
    ui.addSliderFloat("Sunray texture", 0.15, 0, 0.5)
    ui.addSliderFloat("Sunray brightness", 0.025, 0, 0.2)
    ui.addSliderFloat("Sunray length", 4, 0, 12)
    ui.addPage("Materials")
    ui.addSliderFloat("Reflection brightness", 1, 0.5, 1.5)
    ui.addSliderFloat("Reflected lights", 1, 0.5, 1.5)
end

function update_pure_script(dt)
    local speed = get("Transition speed")
    state.day = ease(state.day, clamp(pure.mod.day(1), 0, 1), dt, speed)
    state.interior = ease(state.interior, ac.isInteriorView() and 1 or 0, dt, speed)
    local day = state.day
    local manualDay = mix(get("Day exterior"), get("Day interior"), state.interior)
    local manualNight = mix(get("Night exterior"), get("Night interior"), state.interior)
    state.exposure = ease(state.exposure, mix(manualNight, manualDay, day), dt, speed)
    if get("Exposure mode") == 2 then
        ac.setAutoExposureActive(false)
        pure.exposure.setBypass(state.exposure, 1)
    else
        ac.setAutoExposureActive(true)
        pure.exposure.setBypass(0, 0)
        pure.exposure.setCBEMix(0.5)
        local target = mix(get("Night auto target"), get("Day auto target"), day)
        pure.exposure.cbe.setTarget(target)
        pure.exposure.yebis.setTarget(target)
        pure.exposure.cbe.setLimits(0.08, 1.5)
        pure.exposure.yebis.setLimits(0.08, 1.5)
        pure.exposure.cbe.setAdaptionSpeeds(speed, speed*1.5)
        pure.exposure.yebis.setAdaptionSpeeds(speed, speed*1.5)
    end
    state.sat = ease(state.sat, mix(get("Night saturation"), get("Day saturation"), day), dt, speed)
    state.gamma = ease(state.gamma, mix(get("Night gamma"), get("Day gamma"), day), dt, speed)
    pure.pp.set("pp.saturation", state.sat, true)
    pure.pp.set("pp.gamma", state.gamma, true)
    ac.setPpContrast(get("Contrast"))
    ac.setPpColorTemperatureK(get("White balance (K)"))

    local curve = get("Tone curve")
    if curve == 3 and pure.pp.setCustomRGBTonemapping then
        blendCurve.values.b = get("Blend strength")
        blendCurve.values.a = get("Blend brightness")
        blendCurve.values.c = get("Blend shoulder")
        blendCurve.values.d = get("Blend shadow detail")
        pure.pp.setCustomRGBTonemapping(blendCurve)
    else
        local func = curve == 2 and ac.TonemapFunction.Sensitometric
            or curve == 4 and ac.TonemapFunction.Lottes or ac.TonemapFunction.Uchimura
        pure.pp.setTonemapping(func)
        if curve == 2 then ac.setPpTonemapFilmicContrast(get("Filmic contrast")) end
    end

    pure.yebis.set("glareEnabled", get("Enable bloom"))
    pure.yebis.set("glareThreshold", get("Glare threshold"))
    pure.yebis.set("glareLuminance", 0.5)
    pure.yebis.set("glareShapeBloomLuminance", mix(get("Night bloom brightness"), get("Day bloom brightness"), day))
    pure.yebis.set("glareBloomGaussianRadiusScale", get("Bloom radius"))
    pure.yebis.set("glareAfterImage", false)
    pure.yebis.set("glareAnamorphic", false)
    pure.yebis.set("glareShapeStarLuminance", 0)

    local fog = pure.world.getPureGammaFogTable()
    if fog then
        ac.setFogDensity(fog.density * get("Fog density"))
        ac.setFogDistance(fog.distance)
        ac.setFogBacklitExponent(fog.backlit_exponent)
    end
    local sun = clamp(pure.mod.sun(1), 0, 1)
    ac.setGodraysLength(get("Sunray length") * sun)
    ac.setGodraysGlareRatio(get("Sunray brightness") * sun)
    ac.setGodraysAngleAttenuation(get("Sunray spread"))
    ac.setGodraysNoiseMask(get("Sunray texture"))
    ac.setGodraysNoiseFrequency(0.15)
    ac.setGodraysDepthMapThreshold(0.99999)
    pure.config.set("reflections.level", get("Reflection brightness"), true)
    pure.config.set("reflections.emissive_boost", get("Reflected lights"), true)
end