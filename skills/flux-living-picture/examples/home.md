# Home Light

![The boat leaves the foreground, passes the reflection and reaches the far shore](home.png)

The lighthouse stays put. The cutter recedes, the beam swings across the bay and the water keeps moving after the boat arrives. This ten-second example is silent.

## Make the scene

Copy [home.py](home.py) into a fresh folder. It runs offline with Python 3.9 or later and the standard library. The drawing instructions, colors, boat and light are in that one file. From that folder run

```sh
python3 home.py home.flux
python3 home.py harbor.png
```

The first command writes an editable scene with all images embedded. The second saves the original still for comparison. Both require new filenames. Open the scene in Flux Editor, restart with **⌘R** and look at the horizon.

| Control | Try this |
| --- | --- |
| Boat | Set to 0 to inspect the empty water. Restore to 1. |
| Beacon | Set to 0 to turn off the sweeping beam. The painted lamp stays lit. |
| Swell | Set to 0 to still the water and stop the boat rocking. Its crossing continues. |
| Auto sail | Set to 0 to give Position control of the crossing. |
| Position | With Auto sail off, move between the foreground at 0 and the shore at 1. Try 0.75. |

**Bring your own picture.** Use an opaque 16:9 PNG up to 32 MiB. Export a clean copy with private metadata removed. The builder embeds the file bytes. For a landscape with a different horizon or lamp, adjust the patches below before presenting it.

```sh
python3 home.py new-bay.flux --image my-coast.png
```

To keep your edits, change the file on **Harbor** in an Editor copy instead of rebuilding. The default scene adds its own cutter. If the picture already has a boat, turn Boat down or [prepare separate layers](../references/layers.md). No automatic object removal takes place.

## Wire it in Editor

1. Connect an Image Loader named **Harbor** to the base of a Blend. Also feed the original to Ripple. In the example the center is (0.35, 0.58), Amount is 0.007 and Rings is 14. Feed Time Seconds to `tick` in the phase expression `5+4.9*sin(.72*tick)`.
2. Feed Ripple into the Base of a second Blend set to Mask. Feed a white Rectangle into Layer. The rectangle covers the bottom 35% of the frame with Softness 0.012. Its opacity determines which pixels survive. Use the result as Layer over the original with **Swell** controlling opacity. Adjust **Open water** to fit your shoreline.
3. For the lighthouse use a transparent cone pointing left from the middle of its image. Transform it so its center falls on the lens. In a 960 × 540 view the lens at (762, 135) needs offsets `762/960 - 0.5` and `135/540 - 0.5`. Animate the angle, soften it with Blur and blend in Add mode. Change **Lens pivot** for a different beacon.
4. Center the transparent boat in its own full-frame image. Feed the same **Course** value to **Across**, **Waterline** and **Perspective**. Set automatic progress with `smoothstep(.5,9.5,tick)`. Blend that value with a hand position using the Auto sail slider. The output of **Sailing** goes over the sea and light. Connect the final Blend to Render.

## Render a reference

Use Flux Editor on an Apple silicon Mac with Metal. Adjust the command path for your installation. In an agent workspace follow [Create with an agent](https://revivission.github.io/flux-community/agent/). Check installed help if an option differs.

```sh
flux_bin="/Applications/Flux Editor.app/Contents/MacOS/flux"
"$flux_bin" inspect home.flux --graph
"$flux_bin" render home.flux --format movie --time 0 --duration 10 \
  --width 960 --height 540 --fps 30 --output home.mov
```

[Check the result](../tests/crossing.md) or try the next direction. “Keep the boat halfway across. Let the light find it.”

The original harbor, cutter and light were drawn for this community example. The preview shows frames 10, 137 and 278. See the [Flux sample license](https://revivission.github.io/flux-community/generated/sample-license/) for community sample media. Bring pictures you have permission to use and share.
