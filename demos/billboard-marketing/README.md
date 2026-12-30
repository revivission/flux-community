# Billboard Marketing

**Full show · 14 cues · 5:36 · Stereo** · [All demos](../README.md)

The billboard keeps one second from every sponsor. Follow the amber lamps through ten commercials, two invitations to advertise and one last bid for the screen.

![The auctioneer calls “GOING ONCE.” against a wall of earlier ads for Rain+, Hush and Typo Deluxe.](preview.jpg)

Bright flashes, sudden sounds and two QR codes for https://revivission.ai/. Start at low volume. Use Flux Editor build 30 or later for automatic show playback. The scene plays offline on a Mac with Flux. All media are embedded. The short Rain+ pack also opened in Flux Player build 29. [Public beta 2](https://github.com/revivission/flux-community/releases/tag/v1.8.0-beta.2) compatibility remains unverified.

[Open the project library for the full show](https://revivission.github.io/flux-community/library/billboard-marketing/) · [Individual scenes](#running-order) · [Quick edit](#quick-edit)

## First play

Choose **Full show** in the Project library. Open **billboard-marketing.fluxshow** in [Flux Editor build 30 or later](https://revivission.github.io/flux-community/start/) on Mac. Earlier builds could skip the start of a cue or its entire recording. Enable sound at low volume. Press **⌘R** to restart at the title, then click **Run show**. Leave **Loop** off for one pass. **Stop show** stops automatic cue changes. **⌘P** pauses playback.

At 0:24, check the receipt. Rain+ paid for 21 seconds and got 20. At 3:43, look for the earlier Hush commercial on the sheep. Who gets the missing seconds at 5:14?

Each row holds one scene for the length of its booking. The zero-length transitions cut straight to the next scene. Choose **Preview** to look at a cue off air. This stops automatic advancement. Use the row’s menu to export a cue and edit the copy. Try turning **Words** down on cue 10, NightLease. The big headlines disappear. The little Hush commercial stays on the sheep.

We rendered the film one spot at a time and joined the shots over a continuous stereo mix. In this reconstruction each scene starts its own recording on the first positive clock tick. At 30 fps that leaves one quiet frame at each start. The rain over the shelter and monitor comes from the same roof recording. Use **Run show** to hear the sequence. The command-line show renderer holds the decks fixed.

## Running order

Click a scene name and choose **Download raw file** for a single editable scene. In the full show the lamps are drawn for each sponsor’s original place in the sequence. If you move an ad, its receipt moves with it. The Hush pictures on the sheep are twelve captured frames, so editing the original ad leaves the dream intact.

| Cue | Start | Scene | Hold | Look or listen for |
| --- | --- | --- | ---: | --- |
| 1 | 0:00 | [Billboard Marketing](cues/opening.flux) | 6 s | The title gets six seconds of its own. Follow the line of light into the raindrop in the next shot. |
| 2 | 0:06 | [Rain+](cues/rain.flux) | 20 s | Look in the lower right at 0:24. Rain+ paid for 21 seconds and got 20. One amber lamp lights up. |
| 3 | 0:26 | [Shift Double](cues/shift.flux) | 20 s | A punch clock takes over the beat. The office keeps the first lamp and lights a second one. |
| 4 | 0:46 | [Hush](cues/hush.flux) | 10 s | Remember the voice that interrupts the silence. In a few minutes it will have a much smaller speaker. |
| 5 | 0:56 | [Yestermart](cues/yester.flux) | 36 s | The film rewinds. Listen to the collar tag as Otto runs backward. Which way does the sound go? |
| 6 | 1:32 | [Typo Deluxe](cues/typo.flux) | 26 s | Watch the missing R try to get back into the headline. The receipt still arrives on time. |
| 7 | 1:58 | [HOLD! The Musical](cues/hold.flux) | 35 s | The telephone queue gets a chorus line. Watch the sixth lamp light before the curtain falls. |
| 8 | 2:33 | [Turn It Up](cues/roar.flux) | 18 s | The first invitation to advertise takes 18 seconds. Try the QR code at 2:40. House ads leave the meter alone. |
| 9 | 2:51 | [FloorMate](cues/floor.flux) | 32 s | The vacuum picks up where the musical left off. Count the amber lamps at the end of the dance. |
| 10 | 3:23 | [NightLease](cues/night.flux) | 41 s | At 3:43, pause on the sheep. Twelve frames from Hush play on its wool. The voice comes back through a filter. |
| 11 | 4:04 | [The Last Human](cues/human.flux) | 33 s | Follow the wires, then check the receipt. Only one of the ten lamps is still dark. |
| 12 | 4:37 | [The Second Exchange](cues/exchange.flux) | 37 s | Earlier ads fill the auction wall. The auction itself contributes the tenth second. Who gets to spend it? |
| 13 | 5:14 | [This billboard](cues/shelter.flux) | 10 s | The sign spends all ten seconds on a memory. Listen to the rain on the roof. This time the thunder is free. |
| 14 | 5:24 | [We Sold You Rain](cues/monitor.flux) | 12 s | Scan the monitor at 5:26. The shelter rain carries into the pitch, then the picture leads back to the first drop. |

## Quick edit

Try Rain+ in 20 seconds

[Player pack · 9.9 MiB](https://github.com/revivission/flux-community/releases/download/library-2/billboard-marketing.fluxpack) · [Editable scene · 13.2 MiB](https://github.com/revivission/flux-community/releases/download/library-2/billboard-marketing.flux)

## Change one thing

Open the **Rain+** pack in Flux Player or a copy of the short scene in Flux Editor’s **Play** mode. The offer switch belongs to this separate experiment. Times below start at the beginning of the ad.


1. Play once with **Thunder offer** at **1**. At **16 seconds** the sign reads **THUNDER SOLD SEPARATELY.**
2. Pause with **⌘P** if the scene is playing. Press **⌘R** to rewind.
3. While paused, move **Thunder offer** all the way to **0**. Press **⌘P** to play.
4. At **16 seconds** the sign now reads **PUDDLES INCLUDED.** The chime falls in the same place. The voice still says “Terms and conditions apply to the sky.”
5. Press **⌘R** to restore **Thunder offer** to **1**. Press **⌘P** if paused.

The two headlines share one camera move and one fade. Above the midpoint the first headline appears. At or below it the second appears. A separate clock cue starts the stereo recording, so switching the offer never adds a thunderclap.

## Make it yours

Pause on the last line and switch the offer back and forth. Which version makes the chime sound more like a cash register? Try setting Words to 0 and see how much of the joke survives.

[Share a remix](https://github.com/revivission/flux-community/discussions) · [Contribute your own demo](../CONTRIBUTING.md)

## Repeat the check

The [cue list](show.json) records the 14 sources and the assembled show hash. The site builds the show from those files. We compared the cues at 1920 × 1080 and 30 fps. All 10,080 raw frames matched the original spot renders. Both QR windows decoded to the studio homepage. Live playback speed depends on the Mac.

For the [Rain+ experiment](regression.json), both 640 × 360 renders changed only on the closing card. All 960,000 stereo sample frames matched. When comparing builds, report the app, build, cue and time of the first difference. [Report a problem](https://github.com/revivission/flux-community/issues/new?template=bug.yml)

**Credits and reuse** · Revivission Studio made this fictional billboard with AI assistance. Revivission Flow presents the film. OpenAI ImageGen created the artwork. The studio animated the scenes in Flux, composed the music and synthesized the effects and eSpeak NG voices locally. You can remix and share the scenes and their media under the [Flux sample license](https://revivission.github.io/flux-community/generated/sample-license/).
