# Billboard Marketing

**Rain+ · 20 seconds · Stereo** · [All demos](../README.md)

Your free trial of rain has ended. Rain+ would like to sell you the weather. You get to write the fine print in this opening commercial from *Billboard Marketing*.

![An upside-down neon city hangs in a raindrop above a perfume bottle. The Rain+ ad reads “THUNDER SOLD SEPARATELY.”](preview.jpg)

A bright lightning flash at 12 seconds is followed by a sharp two-note chime. Start at low volume. The scene plays offline on a Mac with Flux. All media are embedded. We rendered both offers with the Flux Editor CLI and checked playback and rewind in Flux Player, both 1.8 beta 3 (build 29). Live editing in Editor and [public beta 2](https://github.com/revivission/flux-community/releases/tag/v1.8.0-beta.2) compatibility remain unverified.

[Player pack · 9.9 MiB](billboard-marketing.fluxpack) · [Editable scene · 13.2 MiB](billboard-marketing.flux)

## First play

Open either file link on GitHub and choose **Download raw file**. Open the pack in Flux Player or a copy of the scene in Flux Editor’s **Play** mode. Enable sound at low volume. Press **⌘R** to rewind and reset the controls. If paused, press **⌘P** to play. Press **⌘P** again to pause.

Look for the city inside the drop. When lightning strikes, listen for thunder. What does the billboard play instead?

## Change one thing

1. Play once with **Thunder offer** at **1**. At **16 seconds** the sign reads **THUNDER SOLD SEPARATELY.**
2. Pause with **⌘P** if the scene is playing. Press **⌘R** to rewind.
3. While paused, move **Thunder offer** all the way to **0**. Press **⌘P** to play.
4. At **16 seconds** the sign now reads **PUDDLES INCLUDED.** The chime falls in the same place. The voice still says “Terms and conditions apply to the sky.”
5. Press **⌘R** to restore **Thunder offer** to **1**. Press **⌘P** if paused.

The two headlines share one camera move and one fade. Above the midpoint the first headline appears. At or below it the second appears. A separate clock cue starts the stereo recording, so switching the offer never adds a thunderclap.

## Make it yours

Pause on the last line and switch the offer back and forth. Which version makes the chime sound more like a cash register? Try setting **Words** to **0** and see how much of the joke survives.

[Share a remix](https://github.com/revivission/flux-community/discussions) · [Contribute your own demo](../CONTRIBUTING.md)

## Repeat the check

We rendered both offers from zero at 640 × 360 and 30 fps. Only the closing card changed. All 960,000 stereo sample frames matched. The [test case](regression.json) records the download hashes, settings and expected result. When comparing builds, report the app, build, offer and time of the first difference. [Report a problem](https://github.com/revivission/flux-community/issues/new?template=bug.yml)

**Credits and reuse** · Revivission Studio made this fictional commercial with AI assistance. OpenAI ImageGen created the city in the drop. The studio animated the scene in Flux, composed the music and synthesized the effects and eSpeak NG voices locally. You can remix and share the scene and its media under **Help → Sample License** in Flux.
