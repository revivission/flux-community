# Check the crossing

Start in the [example folder](../examples/home.md) after creating `home.flux` and `harbor.png`. Use new output names. Set `flux_bin` to the installed Flux command.

```sh
flux_bin="/Applications/Flux Editor.app/Contents/MacOS/flux"
still() {
  "$flux_bin" render home.flux --format png --width 960 --height 540 "$@"
}
still --time 1 --set Boat=0 --set Beacon=0 --set Swell=0 --output flat.png
still --time 1 --set Boat=0 --set Beacon=0 --set Swell=1 --output swell.png
for t in 1 7
do
  still --time "$t" --set "Auto sail=0" --set Position=0.75 \
    --set Swell=0 --set Beacon=0 --output "hold-$t.png"
done
```

| Request | What to check |
| --- | --- |
| “Show me the original.” | Compare decoded RGB in flat.png and harbor.png at equal dimensions. Watch for cropping, tint or leftover effects. |
| “Move only the water.” | Subtract flat from swell. Expect changes below the coast and none on the roof, lens or horizon. Inspect the top edge of the water mask. |
| “Hold the boat here.” | With all other movement off, the two hold images should agree. Vary Position. The cutter changes position and size together. |
| “Keep the same crossing, turn off the light.” | At matched times compare the sail and hull position. The beam should disappear without changing the route. |
| “Use my harbor instead.” | Use a different clean 16:9 PNG. Inspect the embedded image and move the mask and pivot. Watch for double subjects. On a non-coastal picture, choose an appropriate movement and disable the nautical props. |

## If you add sound

Home Light is silent. For a version with waves and a bell, trace the starts at `0, 0, 0.08, 5.94, 6.09, 6.14` seconds. Expect waves only at 0.08 and the six-second bell only at 6.09.

Enable sound at low volume in Editor’s **Play** mode and repeat with a fresh pack in Player. Compare a running restart with **⌘P** to pause, **⌘R** to rewind, a wait longer than the wave recording and **⌘P** to resume. Set live controls after rewinding. The opening should be intact and the bell should sound once.

## Example report

Flux Editor 1.8.0 beta 3 build 29, offline CLI. The 27-patch graph inspected without warnings. The ten-second reference decoded to 300 frames at 960 × 540 and 30 fps. The cutter crossed from left to right and shrank as it approached the shore.

- Flat matched the original in every RGB pixel. Changing only Swell changed 74,984 pixels, all at or below zero-based row 345. The two manual-position stills were identical. Compare decoded pixels before video compression. Export settings can change those counts.
- Rebuilding with the exported still reproduced the same scene bytes. A second 16:9 test picture changed only the Harbor image and the result passed inspection.
- The builder rejected an existing output, invalid file type, invalid shape, missing input and wrong output suffix. Playback in the live app, other builds and a new viewer's interpretation remain open.

Ask a viewer what moved first and where the boat was going. Ask the creator to keep one change while undoing another. Report those answers separately from the frame checks.
