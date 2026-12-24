# Project ACD — DAN'S VISUALS

An experimental Assetto Corsa post-processing filter inspired by the vibrant colors, controlled highlights and cinematic lighting of Gran Turismo 7.

## Current release

**Beta v0.0.1** · Pure Gamma

The first beta packages the Alpha v0.0.5g build. Development and testing snapshots use the Alpha name; downloadable releases use Beta.

[Download Beta v0.0.1](https://github.com/unavailable16/Project_ACD/releases/tag/v0.0.1-beta)

## Installation

1. Download the ZIP from the release page.
2. Back up existing files you want to keep.
3. Extract and merge the `system` and `extension` folders into your Assetto Corsa installation.
4. Select **DANS VISUALS** in Pure PP and use Pure Gamma.

Pure and Custom Shaders Patch are required for the scripted features.

## Repository layout

- `Development/` — active work.
- `Test/` — versioned testing snapshots.
- `Documentation/` — individual changelogs and testing notes.
- `Release/` — packaged builds when available.

## Changelog

The following entries reproduce the version changelogs from [Documentation](Documentation/) starting with v0.0.4.

### Alpha v0.0.4

Local Pure Gamma test build.

#### Changes

- Replaced the v0.0.3 development filter with the reference Gamma implementation and its original defaults.
- Kept exposure, tone mapping, bloom, reflections, emissives, godrays, color and world controls.
- Moved Fog and Clouds controls into World.
- Removed the separate FX tab, shader-control calls and separate FX files.
- Removed the custom exposure and adaptive hue implementations from earlier builds. The reference exposure and time/weather lighting behavior remain.
- Included Gamma helper scripts and color-grading textures. Grading paths resolve against the current AC installation, and No Color Grade disables grading.

#### Testing

Copy both the system and extension folders from the test build into the Assetto Corsa installation, merging folders. Select DANS VISUALS with Pure Gamma.

For godrays, compare a clear daytime scene with the sun visible through trees or around a structure against Off. Rays fade with sun elevation and weather. Check Pure's script errors if there is no change.

The build was checked for file layout and source references. It has not been run in Assetto Corsa. Test bloom and godrays with each post-processing engine separately.

#### Distribution

Confirm redistribution rights for the reference implementation and grading textures before publishing the build.

---

### Alpha v0.0.5

Local Pure Gamma test build.

#### Tone mapping

- Added a fourth, GT7-inspired tone mapping option alongside DAN VISUALS, Sensitometric and Uchimura.
- Added adjustable highlight white, midtone transition, contrast, shoulder and black level controls for GT7.

#### Godrays

- Removed the extra godray preset.
- Kept Realistic, Dreamy and Off. Realistic uses shorter, subtler rays and less glare.
- Tuned Dreamy toward the warm, softly backlit forest scenes in the supplied screenshots.
- Set the default adjustment multipliers to 1.0 and added corresponding VR handling.

#### Color

- Kept Film, Summer, Autumn and Cinematic grading. Renamed No Color Grade to Neutral.
- Removed the other grading choices and their unused textures from the test build.
- Removed NFS from day and night color profiles.
- Renamed Spicy to Vibrant in both profiles and reduced its hue shift and sepia for restrained saturation.
- Tuned DAN'S SPEC toward a slightly more vibrant, GT7-like look in day and night conditions.

#### Testing

Copy the system and extension folders into the Assetto Corsa installation, merging folders. Select DANS VISUALS in Pure Gamma. Compare the tone mapping options and sliders, the three godray modes, grading and day/night profiles.

File layout and preset references were checked locally. In-game appearance, shader compilation and VR behavior remain unverified. Confirm redistribution rights for the included implementation and textures before publishing the build.

---

### Alpha v0.0.5b

Small revision to the v0.0.5 Pure Gamma test build.

#### Tone mapping

- Restored the v0.0.4 tone-mapping controls and behavior for DAN VISUALS, Sensitometric and Uchimura.
- Kept GT7 as a fourth option and added a subtle, adjustable vibrance boost to its curve.

#### Godrays

- Restored the v0.0.4 ray settings and adjustment defaults.
- Kept only Realistic and Dreamy.
- Removed the screenshot-inspired tuning.

#### Testing

The v0.0.5 color grading and day/night profiles remain unchanged. Compare all four tone-mapping options and their controls in Pure Gamma, then switch between Realistic and Dreamy.

The file layout and Lua block structure were checked locally. In-game shader compilation and appearance remain to be verified.

---

### Alpha v0.0.5c

Small revision to v0.0.5b for Pure Gamma.

#### Tone mapping

- Reworked GT7 to pass its named shader parameters through Pure's RGB tone-mapping interface.
- Added DAN VISUALS controls for gamma, curve, highlights, black offset, contrast and vibrance.

#### Menus

- Cleared the author field and removed the source name from the Info page.
- Removed Camera and NFS Style from Bloom and reordered the remaining choices.
- Renamed the first reflection preset to Default and removed the former Default preset. Shiny remains available.
- Renamed the custom fog preset to DANS.
- Removed the Stars During Day option and day-star sliders. Night-star controls remain.

#### Testing

The file layout and Lua block structure were checked locally. In Pure Gamma, compare GT7 at the extremes of each slider, then check the DAN VISUALS controls and the revised preset menus. In-game shader compilation and visual response still need verification.

---

### Alpha v0.0.5d

- Rebuilt GT7 using the working DAN VISUALS RGB shader's parameter layout and entry points.
- Connected all six GT7 controls to the matching shader parameters.
- Read the tone-mapping selection before applying it.
- Retained the other v0.0.5c settings.

Lua block checks passed locally. GT7 response still needs in-game verification.

---

### Alpha v0.0.5e

- Routed GT7 through the same custom RGB shader object as DAN VISUALS, using its a–f parameters.
- Moved DAN VISUALS sliders to the bottom of the Tone-mapping page.
- Retained the other v0.0.5d settings.

Lua block checks passed locally. GT7 response still needs in-game verification.

---

### Alpha v0.0.5f

- Removed GT7 tone mapping and its adjustment sliders.
- Placed the DAN VISUALS sliders under the DANS VISUAL Adjustment heading.
- Kept DAN VISUALS, Sensitometric and Uchimura as tone-mapping choices.
- Preserved the remaining v0.0.5e settings.

Lua block checks passed locally. In-game behavior remains to be verified.

---

### Alpha v0.0.5g

- Integrated the VR and non-VR Lua helpers into the main script.
- Removed the separate helper folder dependency from the test build.
- Retained the color-grading textures and existing controls.

Lua block checks passed. VR and non-VR behavior still require in-game verification.
