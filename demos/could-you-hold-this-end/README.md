# Could You Hold This End?

**A nanosecond of wool · 31 seconds · Stereo** · [All demos](../README.md)

Two knitters are making baby mittens. One asks for a nanosecond of yarn. Where should the scissors go?

![Scissors meet a strand of red yarn stretched from a coffee cup to a ball of wool under the words “A nanosecond.”](preview.jpg)

Includes a brief flash of light and a sharp snip. The scene plays offline on a Mac with Flux. All media are embedded. We played the full scene with Dialogue on and off in Flux Editor and Player [1.8 beta 2](https://github.com/revivission/flux-community/releases/tag/v1.8.0-beta.2) (build 22) on one Mac. We also rendered both versions with the Flux Editor 1.8 beta 3 command-line tool (build 25).

[Player pack · 16.0 MiB](https://github.com/revivission/flux-community/releases/download/library-2/could-you-hold-this-end.fluxpack) · [Editable scene · 21.8 MiB](https://github.com/revivission/flux-community/releases/download/library-2/could-you-hold-this-end.flux)

## First play

Open the pack in Flux Player or a copy of the scene in Flux Editor’s **Play** mode. Enable sound at low volume. Press **⌘R** to rewind and reset the live controls. If playback is paused, press **⌘P** to start.

Listen to the question about the mittens, then watch the scissors. When the second cup arrives, look at the ruler between the cups.

## Change one thing

1. Play once with **Dialogue** at **1**.
2. Press **⌘P** to pause, then **⌘R** to rewind. This clears any live changes.
3. While paused, set **Dialogue** to **0**. Press **⌘P** to resume.
4. Compare the two runs around **12.4 seconds**. The voices disappear. Listen for the snip just as the scissors close. The room sound, the scissors and the picture should remain. The ruler should still appear at the same time.
5. Press **⌘R** to restore **Dialogue** to **1** and replay the original.

The speech and the sounds of the room enter separate mixers. Dialogue controls just the speech path. Each cue for the room sound or the snip stays active long enough for a slower Mac to catch it. A Threshold patch starts the sound only once, when the cue switches on.

## Make it yours

Try directing the scene with just the snip and the lettering. How quietly can the voices return before the joke changes?

[Share a remix](https://github.com/revivission/flux-community/discussions) · [Contribute your own demo](../CONTRIBUTING.md)

## Repeat the check

With Dialogue at **0**, listen for quiet room sound before and after the snip and again after **24 seconds**. Press **⌘R** to bring back the voices.

We rendered both settings from zero at 640 × 360 and 30 fps. The snip was audible without the voices. Every one of the 930 decoded frames matched. The [test case](regression.json) records both file hashes, the control, timing and expected result. When comparing builds, use the same files and report the app, build, setting and first difference you noticed. [Report a problem](https://github.com/revivission/flux-community/issues/new?template=bug.yml)

**Credits and reuse** · Revivission Studio made this scene with AI assistance. The opening 31 seconds of the all-Flux edition of *Could You Hold This End?* The lesson draws on Grace Hopper’s demonstration with wire. Imogen and Savannah are synthetic Zonos stock voices. See **Help → Sample License** in Flux for remix and sharing terms.
