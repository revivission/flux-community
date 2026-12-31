# The Second Rain

**A playable terraforming film · 7 minutes · Stereo** · [All demos](../README.md)

You have a chain of mirrors in orbit and enough seed for one cloud. Can you turn the mirrors off and leave a world that makes its own rain?

![Lightning strikes the ocean beside two rock spires as a storm rolls over a green river delta.](preview.jpg)

Lightning flashes, sharp metallic sounds and sudden thunder. Start at low volume. The scene plays offline on a Mac with Flux. All media are embedded. Both Flux 1.8 beta 5 (build 31) command-line tools rendered the full film with Three worlds at 0 and 1. The sound matched throughout. The guided film needs no input. A mouse or trackpad lets you operate the mirrors.

[Player pack · 74.4 MiB](https://github.com/revivission/flux-community/releases/download/library-3/the-second-rain.fluxpack) · [Editable scene · 99.3 MiB](https://github.com/revivission/flux-community/releases/download/library-3/the-second-rain.flux)

## First play

[Watch The Second Rain on YouTube](https://youtu.be/eaRWB-iqIWs) or run the film in Flux to control the mirrors. Open the pack in Flux Player or a copy of the scene in Flux Editor’s **Play** mode. Choose **Sound → Enable audio** and press **⌘R** to start over. **⌘P** pauses and resumes.

Listen for a pebble hitting the empty copper dish. At about **0:30**, the first drops strike it. Four seconds later the mirrors close. Remember what the dish sounds like. The next time it rings, there’s water in it.

Leave **Automatic voyage** at **1** on the first trip. Watch the curl of the fern at **1:16**. Look for that shape again from orbit five minutes later. The two spires mark a shore half a world from the dish.

## Change one thing

1. Near **3:35**, look at the green spreading across the globe. In the controls below the media inputs, move **Three worlds** from **0** to about **1**, just right of center. Any value above **0.5** works.
2. **Untouched** never got the mirrors. **Your world** follows your run. **Always on** keeps heating the rock. Compare the middle planet with its neighbors. You should hear the same wind and water as before.
3. Near **6:16**, look for the spiral over the middle planet. Move **Three worlds** back to **0** to see the storm reach the spires. **⌘R** restarts the film and restores both sliders.

To try a recorded gesture, pause and rewind. Choose **Thaw** or **Furnace** under **Takes** first. Choosing a take restores the defaults, so set **Automatic voyage** to **0** after picking the take. Resume to watch it. Choose **Live** and rewind to return to the guided film.

The live slider changes the view while the water keeps moving. In this fictional model, leaves return moisture to the air. Water carried to the second shore comes out of the first basin’s supply. The far shore needs its own plants and vapor before a storm can break there.

**Operate the mirrors.** Select **Live** under **Takes**. Pause with **⌘P**, reset with **⌘R**, then move **Automatic voyage** from **1** to **0** while paused. Resume and press the landscape right away. Hold for about thirty seconds, sweeping the light along the ice. Release when the rain starts. If the ice is still there and no rain fell, press again. The clock is running, so give the planet time to recover. Return to **Live** and reset when you’re done.

If you have an earlier copy from Library 2, download the updated file above. The weather now keeps up through longer gaps between frames. If playback still stutters, try a smaller viewer and restart.

## Make it yours

How long can you leave the mirrors on and still get a storm on the far side? Try two runs. Release at the first rain in one and hold for twenty seconds longer in the other. Compare the **Lost to space** and **Ocean storms** readings.

[Share your release time and what happened](https://github.com/revivission/flux-community/discussions) · [Contribute a remix](../CONTRIBUTING.md)

## Repeat the check

Pause, rewind, wait a few seconds and resume. Listen for the copper strike. In the guided run, check the first shower near **0:30**, the basin’s own rain near **3:05**, the far storm near **6:19** and a third answering drop near **6:33**. At 640 × 360 and 12 fps, the two full renders with **Three worlds** at 0 and 1 had identical stereo samples.

For the slow-frame check, repeat a sequence of gaps of 11,500, 700, 9,700, 1,890, 3,410, 15,430, 451 and 4,100 sample frames at 48 kHz. Check the full seven minutes from a fresh start and after a paused rewind. Expect 120 triggers, including three from **An answering drop** and one from **The far storm**.

[Regression case](regression.json) · [Report a playback issue](https://github.com/revivission/flux-community/issues/new?template=bug.yml) with your app, build, setting and the first difference you noticed.

**Credits and reuse** · Revivission Studio made *The Second Rain* with AI assistance for the scene, landscape paintings and guide. The globe uses procedural maps. The sound effects were synthesized for the film. See **Help → Sample License** in Flux for terms and credits when remixing and sharing this sample.
