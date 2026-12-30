# A Light in Every Window

**The midnight rehearsal · 40 seconds · Stereo** · [All demos](../README.md)

Two towns send lights across a river. At midnight, the lights become a dove. Can you make just one wing beat?

![Thousands of points form a white dove with a gold wing on the left and a blue wing on the right above a river.](preview.jpg)

Includes a bright countdown, moving lights and a sudden reveal. The scene plays offline on a Mac with Flux. All media are embedded. We tested the Editor command-line renderer in Flux 1.8 beta 3 (build 25). Live Editor and Player behavior and [public beta 2](https://github.com/revivission/flux-community/releases/tag/v1.8.0-beta.2) compatibility are still open for testing.

[Player pack · 16.5 MiB](https://github.com/revivission/flux-community/releases/download/library-2/a-light-in-every-window.fluxpack) · [Editable scene · 22.0 MiB](https://github.com/revivission/flux-community/releases/download/library-2/a-light-in-every-window.flux)

## First play

Open the pack in Flux Player or a copy of the scene in Flux Editor’s **Play** mode. Enable sound at low volume. Press **⌘R** to rewind and reset the live controls. If playback is paused, press **⌘P** to start.

Let the countdown run from the start. At 30 seconds the dove appears. Follow the tips of the two wings through their first downstroke.

## Change one thing

1. Play once with **Gold wingbeat** at **1**.
2. Press **⌘P** to pause, then **⌘R** to rewind. This clears any live changes.
3. While paused, set **Gold wingbeat** to **0**. Press **⌘P** to resume.
4. Compare the two runs around **31.7 seconds**. The gold wing on the left stays raised. The blue wing on the right still sweeps down. Both wings should still rise with the bird’s breast. The orchestra should keep playing.
5. Press **⌘R** to restore **Gold wingbeat** to **1** and replay the original.

Flux draws the dove with 5,071 points. A shared movement lifts the whole bird. Each wing has a separate control for the motion that travels from shoulder to tip. The MIDI score cues the light and an embedded stereo performance supplies the sound.

## Make it yours

Try half a wingbeat on one side, then swap sides. At what setting does the dove seem to turn?

[Share a remix](https://github.com/revivission/flux-community/discussions) · [Contribute your own demo](../CONTRIBUTING.md)

## Repeat the check

We rendered both settings from zero at 640 × 360 and 30 fps. The gold wing held while the blue wing completed the downstroke. The stereo samples matched for all 40 seconds. The [test case](regression.json) records both file hashes, the control, timing and expected result. When comparing builds, use the same files and report the app, build, setting and first difference you noticed. [Report a problem](https://github.com/revivission/flux-community/issues/new?template=bug.yml)

**Credits and reuse** · Revivission Studio made this scene with AI assistance. Virtual rehearsal from *A Light in Every Window*. The instrumental arrangement draws on Beethoven’s Ninth Symphony, fourth movement, Schott first edition (1826). The studio made the riverfront with AI image generation and built the bird, reflections and countdown in Flux. See **Help → Sample License** in Flux for remix and sharing terms.
