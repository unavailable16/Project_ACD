-- DAN'S VISUALS | Pure Gamma | Alpha v0.0.1
-- Native post-processing controls; no additional full-screen shader passes.
local ui = pure.script.ui
local state = { manualMix = 0, exposure = 0.02, warmth = 6500, saturation = 1.06, contrast = 1.04 }
local function clamp(x, lo, hi)
    return math.max(lo, math.min(hi, x))
end
local function smooth(current, target, rate, dt)
    return current + (target - current) * (1 - math.exp(-rate * clamp(dt or 0, 0, 0.1)))
end
local function value(name)
    return ui.getValue(name)
end

function init_pure_script()
    ui.addPage("Overview")
    ui.addText("DAN'S VISUALS | Gamma Alpha v0.0.1")
    ui.addText("GT7-inspired color and lighting. Experimental build.")

    ui.addPage("Exposure")
    ui.addRadioButtons("Exposure mode", 1, "Automatic,Manual")
    ui.addSliderFloat("Auto brightness", 0.3, 0.1, 0.6)
    ui.addSliderFloat("Manual exposure", 0.02, 0.005, 0.1)
    ui.addSliderFloat("Transition speed", 2.0, 0.5, 5.0)
    ui.addSliderFloat("Exposure minimum", 0.1, 0.05, 0.4)
    ui.addSliderFloat("Exposure maximum", 1.5, 0.6, 3.0)

    ui.addPage("Color")
    ui.addSliderFloat("Color saturation", 1.06, 0.7, 1.4)
    ui.addSliderFloat("Contrast", 1.04, 0.8, 1.3)
    ui.addSliderFloat("White balance (K)", 6500, 4500, 8500)
    ui.addCheckbox("Adaptive color", true)
    ui.addSliderFloat("Warm light strength", 0.65, 0, 1)
    ui.addSliderFloat("Cloud color reduction", 0.04, 0, 0.15)

    ui.addPage("Tone mapping")
    ui.addSliderFloat("Image gamma", 1.0, 0.85, 1.2)
    ui.addSliderFloat("Highlight mapping", 1.2, 0.8, 1.8)

    ui.addPage("Bloom and glare")
    ui.addSliderFloat("Bloom brightness", 0.25, 0, 1)
    ui.addSliderFloat("Bloom threshold", 1.6, 0.8, 4)
    ui.addSliderFloat("Glare strength", 0.6, 0, 1.5)

    ui.addPage("Atmosphere")
    ui.addSliderFloat("Fog thickness", 1.0, 0.5, 1.5)
    ui.addCheckbox("Adjust sunlight rays", true)
    ui.addSliderFloat("Sunray length", 7, 0, 15)
    ui.addSliderFloat("Sunray brightness", 0.08, 0, 0.3)
    ui.addSliderFloat("Sunray texture", 0.12, 0, 0.5)
    ui.addPage("Materials")
    ui.addSliderFloat("Reflection brightness", 1.0, 0.5, 1.5)
    ui.addSliderFloat("Reflected lights", 1.0, 0.5, 1.5)
end

function update_pure_script(dt)
    local adaptive = value("Adaptive color")
    local overcast = clamp(pure.world.getOvercast() or 0, 0, 1)
    local daylight = clamp(pure.mod.day(1), 0, 1)
    local twilight = clamp(pure.mod.twilight(1), 0, 1)
    local warmth = adaptive and twilight * value("Warm light strength") or 0
    local targetK = value("White balance (K)") - 700 * warmth
    local sat = value("Color saturation")
    if adaptive then
        sat = sat - overcast * daylight * value("Cloud color reduction")
    end

    local speed = value("Transition speed")
    state.warmth = smooth(state.warmth, targetK, speed, dt)
    state.saturation = smooth(state.saturation, sat, speed, dt)
    -- Keep noon contrast modestly separated without forcing new shadows.
    local targetContrast = value("Contrast") + (adaptive and 0.025 * daylight * (1 - twilight) * (1 - overcast) or 0)
    state.contrast = smooth(state.contrast, targetContrast, speed, dt)
    ac.setPpColorTemperatureK(state.warmth)
    ac.setPpSaturation(state.saturation)
    ac.setPpContrast(state.contrast)
    ac.setPpTonemapGamma(value("Image gamma"))
    ac.setPpTonemapMappingFactor(value("Highlight mapping"))

    local lo, hi = value("Exposure minimum"), value("Exposure maximum")
    pure.exposure.cbe.setLimits(lo, hi)
    pure.exposure.yebis.setLimits(lo, hi)
    pure.exposure.cbe.setAdaptionSpeeds(speed, speed * 1.5)
    pure.exposure.yebis.setAdaptionSpeeds(speed, speed * 1.5)
    pure.exposure.cbe.setTarget(value("Auto brightness"))
    pure.exposure.yebis.setTarget(value("Auto brightness"))
    local manual = value("Exposure mode") == 2
    state.manualMix = smooth(state.manualMix, manual and 1 or 0, speed, dt)
    state.exposure = smooth(state.exposure, value("Manual exposure"), speed, dt)
    ac.setAutoExposureActive(true)
    pure.exposure.setCBEMix(0.5)
    pure.exposure.setBypass(state.exposure, state.manualMix)

    local fog = pure.world.getPureGammaFogTable()
    if fog and fog.density then
        ac.setFogDensity(fog.density * value("Fog thickness"))
    end
    pure.config.set("reflections.level", value("Reflection brightness"), true)
    pure.config.set("reflections.emissive_boost", value("Reflected lights"), true)
    ac.setGlareThreshold(value("Bloom threshold"))


    if value("Adjust sunlight rays") then
        ac.setGodraysLength(value("Sunray length"))
        ac.setGodraysGlareRatio(value("Sunray brightness"))
        ac.setGodraysNoiseMask(value("Sunray texture"))
        ac.setGodraysNoiseFrequency(0.15)
        ac.setGodraysDepthMapThreshold(0.99999)
    else
        ac.setGodraysLength(0)
        ac.setGodraysGlareRatio(0)
    end
end

-- Pure's YEBIS callback adjusts the native glare pass where supported.
function YEBIS_CALLBACK(params)
    params.glareThreshold = value("Bloom threshold")
    params.glareLuminance = value("Glare strength")
    params.glareShapeBloomLuminance = value("Bloom brightness")
end