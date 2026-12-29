# The Callback

**The audition · 23 seconds · Stereo** · [All demos](../README.md)

A sweater, a fan, a desk lamp and a rotary phone audition for the same part. Can you tell which one is speaking with the sound turned low?

![A blue desk lamp casts a broad pool of gold onstage beside a sweater, a paper fan and a red rotary phone.](preview.jpg)

The desk lamp brightens in short bursts. The scene plays offline on a Mac with Flux. All media are embedded. We tested the Editor command-line renderer in Flux 1.8 beta 3 (build 25). Live Editor and Player behavior and [public beta 2](https://github.com/revivission/flux-community/releases/tag/v1.8.0-beta.2) compatibility are still open for testing.

[Player pack · 19.2 MiB](the-callback.fluxpack) · [Editable scene · 26.1 MiB](the-callback.flux)

## First play

Open either file link on GitHub and choose **Download raw file**. Open the pack in Flux Player or a copy of the scene in Flux Editor. Start at low volume, enable sound and press **⌘R** to start from zero. **⌘P** pauses or resumes playback.

Watch the pool of light under the lamp as the third actor speaks. The housing stays still. A moment later the phone lifts its receiver.

## Change one thing

1. Play once with **Lamp sensitivity** at **2.05**.
2. Set it to **0** and restart. Compare the two runs around **9.7 seconds**. The lamp’s beam stays narrow even as its voice gets louder.
3. The voice and the phone’s entrance should sound exactly the same. Restore **2.05** and restart to check that the original returns.

Each actor has a separate recording. Four Audio Followers turn the changing volume into movement. The lamp’s sensitivity sets how much of that movement reaches its light. The voice itself takes a separate path to the mix.

## Make it yours

Give one actor a much bigger reaction than the others. Would you cast the same object on a second viewing?

[Share a remix](https://github.com/revivission/flux-community/discussions) · [Contribute your own demo](../CONTRIBUTING.md)

## Repeat the check

We rendered both settings from zero at 640 × 360 and 30 fps. The light on the floor changed. The full 23 seconds of stereo samples matched. The [test case](regression.json) records both file hashes, the control, timing and expected result. When comparing builds, use the same files and report the app, build, setting and first difference you noticed. [Report a problem](https://github.com/revivission/flux-community/issues/new?template=bug.yml)

**Credits and reuse** · Revivission Studio made this scene with AI assistance. Original audition from *The Callback*. The actors and director use the Zonos stock voices Thaddeus, Savannah, Wyatt, Jett and Imogen. The shapes are native Flux drawings. See **Help → Sample License** in Flux for remix and sharing terms.
