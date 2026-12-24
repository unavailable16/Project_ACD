# Alpha v0.0.3

Experimental local Pure Gamma rebuild following v0.0.2 testing.

## Changes

- Rebuilt the controls around Exilitay Realism 1.08's Pure Gamma interfaces.
- Added day/night and interior/exterior exposure controls, automatic and manual modes.
- Retained the credited Exilitay Realism tone curve for local comparison, with adjustable curve parameters and native alternatives.
- Added day/night bloom and glare controls through Pure's YEBIS interface.
- Added reflection, emissive, godray, color and world controls.
- Grouped fog and cloud adjustments under World.
- Reduced the initial sunray glare and disabled Pure sunblinding in the script.

## Test checklist

- Confirm the Script tab loads and each slider changes the image.
- Compare exposure in tunnels, daylight and night, including cockpit view.
- Check bloom and godrays with YEBIS and the CSP post-processing engine separately.
- Check direct sun for veiling glare, and compare fog against Pure defaults.
- Verify the Exilitay curve and native alternatives load without script errors.

## Attribution and distribution

The Exilitay Realism tone curve is retained locally from the supplied reference, credited to Exilitay. Confirm redistribution permission before publishing that shader. Other control logic is newly written around Pure/CSP interfaces. This build remains unverified in game.