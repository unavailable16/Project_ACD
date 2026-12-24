# Alpha v0.0.4

Local Pure Gamma test build based on the supplied Exilitay Realism 1.08 by Exilitay.

## Changes

- Replaced the v0.0.3 development filter with the Exilitay Gamma implementation and its original defaults.
- Kept the source exposure, tone mapping, bloom, reflections, emissives, godrays, color and world controls.
- Moved Fog and Clouds controls into World.
- Removed the Exilitay FX tab, its shader-control calls and its separate FX files.
- Removed the custom exposure and adaptive hue implementations from earlier builds. Exilitay's own exposure and time/weather lighting behavior remain.
- Included the source's Gamma helper scripts and color-grading textures. Grading paths are resolved against the current AC installation, and No Color Grade disables grading.

## Testing

Copy both the `system` and `extension` folders from the test build into the Assetto Corsa installation, merging folders. Select DANS VISUALS with Pure Gamma.

For godrays, use a clear daytime scene with the sun visible through trees or around a structure. Check the GodRays style is enabled, then compare with Off. The source fades rays based on sun elevation and weather. Check Pure's script errors if there is no change.

The build has been checked for file layout and source references. It has not been run in Assetto Corsa. Test bloom and godrays with each post-processing engine separately.

## Attribution and distribution

The implementation and grading textures come from Exilitay Realism 1.08. Keep this build local until permission to redistribute the source and textures is confirmed.
