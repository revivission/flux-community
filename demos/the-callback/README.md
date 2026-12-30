# The Callback

**The audition · 23 seconds · Stereo** · [All demos](../README.md)

A sweater, a fan, a desk lamp and a rotary phone audition for the same part. Can you tell which one is speaking with the sound turned low?

![A blue desk lamp casts a broad pool of gold onstage beside a sweater, a paper fan and a red rotary phone.](preview.jpg)

The desk lamp brightens in short bursts. The scene plays offline on a Mac with Flux. All media are embedded. We played both lamp settings in Flux Editor and Player [1.8 beta 2](https://github.com/revivission/flux-community/releases/tag/v1.8.0-beta.2) (build 22) on one Mac. We also rendered both settings with the Flux Editor 1.8 beta 3 command-line tool (build 25).

[Player pack · 19.2 MiB](https://github.com/revivission/flux-community/releases/download/library-2/the-callback.fluxpack) · [Editable scene · 26.1 MiB](https://github.com/revivission/flux-community/releases/download/library-2/the-callback.flux)

## First play

Open the pack in Flux Player or a copy of the scene in Flux Editor’s **Play** mode. Enable sound at low volume. Press **⌘R** to rewind and reset the live controls. If playback is paused, press **⌘P** to start.

Watch the pool of light under the lamp as the third actor speaks. The housing stays still. A moment later the phone lifts its receiver.

## Change one thing

1. Play once with **Lamp sensitivity** at **2.05**.
2. Press **⌘P** to pause, then **⌘R** to rewind. This clears any live changes.
3. While paused, set **Lamp sensitivity** to **0**. Press **⌘P** to resume.
4. Compare the two runs around **9.7 seconds**. The lamp’s beam stays narrow even as its voice gets louder. The voice and the phone’s entrance should sound exactly the same.
5. Press **⌘R** to restore **Lamp sensitivity** to **2.05** and replay the original.

Each actor has a separate recording. Four Audio Followers turn the changing volume into movement. The lamp’s sensitivity sets how much of that movement reaches its light. The voice itself takes a separate path to the mix. The stage effects wait for the scene clock to move, so you can take your time adjusting the lamp after rewinding.

## Make it yours

Give one actor a much bigger reaction than the others. Would you cast the same object on a second viewing?

[Share a remix](https://github.com/revivission/flux-community/discussions) · [Contribute your own demo](../CONTRIBUTING.md)

## Repeat the check

To check the stage effects, pause with **⌘P**, rewind with **⌘R** and wait **25 seconds**. Press **⌘P** to resume. Listen for the opening effect and the sounds near **16.7** and **21.3 seconds**.

We rendered both settings from zero at 640 × 360 and 30 fps. The light on the floor changed. The full 23 seconds of stereo samples matched. The [test case](regression.json) records both file hashes, the control, timing and expected result. When comparing builds, use the same files and report the app, build, setting and first difference you noticed. [Report a problem](https://github.com/revivission/flux-community/issues/new?template=bug.yml)

**Credits and reuse** · Revivission Studio made this scene with AI assistance. Original audition from *The Callback*. The actors and director use the Zonos stock voices Thaddeus, Savannah, Wyatt, Jett and Imogen. The shapes are native Flux drawings. See **Help → Sample License** in Flux for remix and sharing terms.
