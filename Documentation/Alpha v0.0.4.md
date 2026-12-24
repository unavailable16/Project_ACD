# Alpha v0.0.4

Local Pure Gamma test build.

## Changes

- Replaced the v0.0.3 development filter with the reference Gamma implementation and its original defaults.
- Kept exposure, tone mapping, bloom, reflections, emissives, godrays, color and world controls.
- Moved Fog and Clouds controls into World.
- Removed the separate FX tab, shader-control calls and separate FX files.
- Removed the custom exposure and adaptive hue implementations from earlier builds. The reference exposure and time/weather lighting behavior remain.
- Included Gamma helper scripts and color-grading textures. Grading paths resolve against the current AC installation, and No Color Grade disables grading.

## Testing

Copy both the system and extension folders from the test build into the Assetto Corsa installation, merging folders. Select DANS VISUALS with Pure Gamma.

For godrays, compare a clear daytime scene with the sun visible through trees or around a structure against Off. Rays fade with sun elevation and weather. Check Pure's script errors if there is no change.

The build was checked for file layout and source references. It has not been run in Assetto Corsa. Test bloom and godrays with each post-processing engine separately.

## Distribution

Confirm redistribution rights for the reference implementation and grading textures before publishing the build.
