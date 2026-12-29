# The Last Spark of the Year

**Two Flashes · 18 seconds · Stereo** · [All demos](../README.md)

Wick repairs lights. Her sister drives the midnight train. They have a way of saying “I see you” across the dark.

![A bright train signal appears to the right of a little house drawn in particles of light.](preview.jpg)

Includes two brief, bright signals against a dark scene. The scene plays offline on a Mac with Flux. All media are embedded. We tested the Editor command-line renderer in Flux 1.8 beta 3 (build 25). Live Editor and Player behavior and [public beta 2](https://github.com/revivission/flux-community/releases/tag/v1.8.0-beta.2) compatibility are still open for testing.

[Player pack · 10.2 MiB](the-last-spark-of-the-year.fluxpack) · [Editable scene · 13.6 MiB](the-last-spark-of-the-year.flux)

## First play

Open either file link on GitHub and choose **Download raw file**. Open the pack in Flux Player or a copy of the scene in Flux Editor. Start at low volume, enable sound and press **⌘R** to start from zero. **⌘P** pauses or resumes playback.

Watch the dark space to the right of the porch around nine seconds. Then watch the light closer to home around twelve seconds.

## Change one thing

1. Play once with **Train signal** at **1**.
2. Set it to **0** and restart. Compare the two runs around **9.9 seconds**. The train’s two flashes on the right disappear. The answering light still appears.
3. The reply should keep its timing. Wick’s voice and the sound of the train should be unchanged. Restore **1** and restart to check that the original returns.

One multiplier controls both incoming flashes. The answering light has its own cue. Lowering the signal lets you decide what the audience sees without changing what the characters do.

## Make it yours

Try a faint signal at 0.35. Who do you think saw it? Share the version that tells the story best.

[Share a remix](https://github.com/revivission/flux-community/discussions) · [Contribute your own demo](../CONTRIBUTING.md)

## Repeat the check

We rendered both settings from zero at 640 × 360 and 30 fps. The train signal disappeared and the reply remained. The stereo samples matched for all 18 seconds. The [test case](regression.json) records both file hashes, the control, timing and expected result. When comparing builds, use the same files and report the app, build, setting and first difference you noticed. [Report a problem](https://github.com/revivission/flux-community/issues/new?template=bug.yml)

**Credits and reuse** · Revivission Studio made this scene with AI assistance. An 18-second exchange from the original radio play *The Last Spark of the Year*. Imogen, a synthetic Zonos stock voice, plays Wick. The studio combined illustrations, procedural scenery, particle trails and original effects. See **Help → Sample License** in Flux for remix and sharing terms.
