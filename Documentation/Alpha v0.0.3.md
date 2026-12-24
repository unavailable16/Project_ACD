# Alpha v0.0.3

Experimental local Pure Gamma rebuild following v0.0.2 testing.

## Changes

- Rebuilt the controls around Pure Gamma interfaces.
- Added day/night and interior/exterior exposure controls, automatic and manual modes.
- Retained an adjustable custom tone curve for local comparison alongside native alternatives.
- Added day/night bloom and glare controls through Pure's YEBIS interface.
- Added reflection, emissive, godray, color and world controls.
- Grouped fog and cloud adjustments under World.
- Reduced the initial sunray glare and disabled Pure sunblinding in the script.

## Test checklist

- Confirm the Script tab loads and each slider changes the image.
- Compare exposure in tunnels, daylight and night, including cockpit view.
- Check bloom and godrays with YEBIS and the CSP post-processing engine separately.
- Check direct sun for veiling glare, and compare fog against Pure defaults.
- Verify the custom curve and native alternatives load without script errors.

## Distribution

The local reference shader requires redistribution permission before publication. The build remains unverified in game.
