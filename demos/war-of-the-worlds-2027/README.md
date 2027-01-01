# War of the Worlds 2027

**Let Dot In · 10 minutes · Stereo** · [All demos](../README.md)

Dot is always first in the chat. Tonight two talking sweaters let her pick the topic. She types “something is happening on mars” and sends six seconds of video. Listen for the knock.

![A blue sweater and a gold sweater sit at their microphones as Dot posts a message about Mars.](preview.jpg)

This fictional livestream includes brief flashes, knocks and a sudden crash. Start at low volume. The scene plays offline on a Mac with Flux. All media are embedded. We opened the pack in Flux Player 1.8 beta 8 (build 34) and checked the edit with the Player and Editor command-line tools from that build. The chat, bots and audience are scripted. No camera, microphone, account or AI service is needed.

[Player pack · 94.2 MiB](https://github.com/revivission/flux-community/releases/download/library-4/war-of-the-worlds-2027.fluxpack) · [Editable scene · 92.6 MiB ZIP](https://github.com/revivission/flux-community/releases/download/library-4/war-of-the-worlds-2027.flux.zip)

## First play

Open the pack in Flux Player. For the editable version, unzip the download and open the single scene in Flux Editor. Choose **Sound → Enable audio**, then press **⌘R** to restart. Use **⌘P** to pause or resume.

Watch the blue collar as Mike introduces himself. Tim answers in gold. At **00:36**, look for the pink D in chat. At **05:00**, keep watching. The third knock comes through without a file change.

## Change one thing

1. Watch Mike say “This is a play. I’m Mike.” with **Mike sensitivity** at **1.60**.
2. Press **⌘P** to pause and **⌘R** to rewind. Scroll to the bottom of the controls, past the media inputs.
3. Set **Mike sensitivity** to **0** while paused, then press **⌘P**.
4. Around **5.87 seconds**, Mike’s collar stays closed. His voice is unchanged and Tim’s collar still opens when he answers.
5. Press **⌘R** to restore **1.60**. If paused, press **⌘P**.

One clock runs the whole play. Ten stereo recordings carry the voices and effects. Three Audio Followers measure the sound. The cue times tell each collar when it can respond. The camera changes on the third knock while the clock keeps going.

## Make it yours

Turn down **Tim sensitivity** and leave Mike at full expression. Does Tim’s complaint about being early land differently with a straight face?

[Share a remix](https://github.com/revivission/flux-community/discussions) · [Contribute a demo](../CONTRIBUTING.md)

## Repeat the check

Pause, rewind and wait 15 seconds. Resume and listen for a single introduction. Compare the opening at both settings. Then listen across **05:00** for the third knock and Tim’s warning about the button.

The Player command-line render ran for ten minutes at 640 × 360 and 30 fps. All ten recordings started on their triggers. In a second render we changed the opening and compared the first nine seconds. The collar changed and the decoded stereo samples matched. The [test case](regression.json) gives the file hashes, build and settings. [Report a problem](https://github.com/revivission/flux-community/issues/new?template=bug.yml)

**Credits and reuse** · Revivission Studio created this original play, drawings and effects with AI assistance, inspired by H. G. Wells’s *The War of the Worlds*. The Zonos3-Mini stock voices are Thaddeus as Mike, Wyatt as Tim and Imogen as Dot. See **Help → Sample License** in Flux for remix and sharing terms.
