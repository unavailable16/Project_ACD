# Alpha v0.0.5c

Small revision to v0.0.5b for Pure Gamma.

## Tone mapping

- Reworked GT7 to pass its named shader parameters through Pure's RGB tone-mapping interface.
- Added DAN VISUALS controls for gamma, curve, highlights, black offset, contrast and vibrance.

## Menus

- Cleared the author field and removed the source name from the Info page.
- Removed Camera and NFS Style from Bloom and reordered the remaining choices.
- Renamed the first reflection preset to Default and removed the former Default preset. Shiny remains available.
- Renamed the custom fog preset to DANS.
- Removed the Stars During Day option and day-star sliders. Night-star controls remain.

## Testing

The file layout and Lua block structure were checked locally. In Pure Gamma, compare GT7 at the extremes of each slider, then check the DAN VISUALS controls and the revised preset menus. In-game shader compilation and visual response still need verification.
