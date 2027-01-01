# The Quiet Year

**Meditation Studio · 30-second audition and 30-minute reading · Stereo** · [All demos](../README.md)

Two rings in this tree are barely a pencil tip apart. That was a whole year, too. Follow the gold light through the wood, or turn the forest into a rainy stairwell without interrupting the reading.

![A point of light travels along a gold growth ring surrounding a smaller gold circle in blue-green wood.](preview.jpg)

Playback can start as soon as you open the file. The light pulses at 6 Hz. Presets change the rate from 2 to 8 Hz. Two optional views move through a tunnel and a staircase. Start at low volume. The scene plays offline on a Mac with Flux. All media are embedded. We tested both editions on one Mac with Flux 1.8 beta 6 (build 32). Each pack matched its editable scene. Automated checks covered the first 30 seconds of picture and sound and the full length of both audio mixes. A full real-time listening test is still pending.

**30 seconds** · [Player pack · 8.6 MiB](https://github.com/revivission/flux-community/releases/download/library-2/the-quiet-year.fluxpack) · [Editable scene · 11.9 MiB](https://github.com/revivission/flux-community/releases/download/library-2/the-quiet-year.flux)

**30 minutes** · [Player pack · 32.3 MiB](https://github.com/revivission/flux-community/releases/download/library-2/the-quiet-year-30-minutes.fluxpack) · [Editable scene · 43.4 MiB](https://github.com/revivission/flux-community/releases/download/library-2/the-quiet-year-30-minutes.flux)

## First play

To start paused, turn on **Privacy & Connections → Reduce motion and start pieces paused** in Flux before opening either file. Open the pack in Flux Player or a copy of the scene in Flux Editor’s **Play** mode. Choose **Sound → Enable audio**. Press **⌘P** to pause or resume. **⌘R** rewinds and restores the opening mix.

**Updated audio timing.** If you have an earlier copy, download your edition again. The background sounds now start on the first frame after zero even at 2 fps. Pause during a spoken line, rewind and resume. The opening level should match a fresh start.

Listen for “Let me show you something” at **0:12**. Follow the point of gold until the voice draws your attention to the little circle in the middle.

**Reduce the pulse.** Set **Pulse depth** to **0**. The pulse can take several seconds of playback to fade. Rewinding or choosing any of the four presets brings it back.

[Watch the 30-minute meditation on YouTube](https://youtu.be/X7BDgQ8lhwY) without opening Flux. The recording uses Forest Stillness with the 6 Hz pulse throughout. Use the Flux files to adjust the pulse or mix.

**Stay for 30 minutes** · The library buttons download the 30-second audition. For all 28 lines, download the [full Player pack](https://github.com/revivission/flux-community/releases/download/library-2/the-quiet-year-30-minutes.fluxpack) or [full Editor scene](https://github.com/revivission/flux-community/releases/download/library-2/the-quiet-year-30-minutes.flux) from GitHub Releases. The full reading has **30-minutes** in each filename. After the fourth line at **0:51**, the trees have a few minutes to themselves. The voice returns at **5:10**. The last line begins at **29:22**. Both editions fade out and repeat.

## Change one thing

1. Watch the rings at **0:14** with **Pulse depth** at **0.65**.
2. Pause with **⌘P** and rewind with **⌘R**. While paused, set **Pulse depth** to **0**. Press **⌘P** again.
3. At **0:14**, the rhythmic pulse has settled. The light still travels and responds to the voice. Listen for the same words, forest and stereo tones.
4. Press **⌘R** to restore **0.65**. Rewinding also resets your other changes.

**Make a mix.** Start with **Forest Stillness**. Turn on **Rain** and give it just enough volume to hear between words. Add **Ocean**, then switch **Forest** off. Each layer has its own switch and volume. **Ambience** moves all three together. Turn them all off and bring **Tone level** to zero for voice alone. **Voice** changes the whole reading.

**Listen in stereo.** In the opening mix, headphones separate a 200 Hz tone on the left from 206 Hz on the right. **Beat Hz** sets the difference and times the light. **Tone level** changes the sound. **Pulse depth** changes only the light. The reader’s voice also drives a separate glow.

**Travel through the tree.** **Wood / Light / Stair** selects Heartwood on the left, Hollow Light in the middle and The Returning Stair on the right. Adjust **Motion** for movement. **Zoom speed** changes travel through the tunnel and staircase independently of the beat.

**Blend between presets.** Try **Rain Through Light**, **Infinite Stair** and **Deep Ocean** while the voice is speaking. Move **Transition speed** right during a blend to finish it sooner. At **0.50** it takes about three seconds. **Master** responds immediately. The four starters recall Master at **1.00** and Voice at **0.91** and leave the current transition speed alone.

**Keep a favorite.** Player changes last for this session. In **Flux Editor → Edit → Controls**, set up your mix, choose **Save preset…**, name it and press **⌘S**. Your preset remembers transition speed too. Choose **File → Export Flux Pack…** to play the new version in Player.

**Give the first line your voice.** On a copy of the scene, open **Edit → Controls → Outputs → Narration → … → Reveal patch**. Choose **Load audio…** on **Line 01 · 00:12**. Try a five-second WAV with a little silence at both ends. Keep **Player** on **Event** and **Repeat** at zero. Rewind and listen at **0:12**. The next line still starts at **0:20**. Save the scene and export a new pack. Each line has its own player and cue. Replacing a clip leaves the timing of the others intact.

**Plan a longer reading.** For this half hour, we laid out all the words and pauses in a single voice-only WAV. Our local Meditation Studio Builder prototype reads that duration, divides the voice into parts and can reuse the settings and presets of a saved Studio scene. Quiet gaps with digital silence leave room for more voice within Flux’s decoded audio budget. Room tone fills that space. We packaged the community edition as separate lines and used shorter overlapping background loops to keep downloads small. The Builder app is separate from these downloads. Everything above works in Flux alone.

## Make it yours

What would you say to someone whose progress feels too small to see? Record that as the first line and save a mix that leaves space around it.

[Share a remix](https://github.com/revivission/flux-community/discussions) · [Contribute a demo](../CONTRIBUTING.md)

## Repeat the check

Render the first 30 seconds from zero at 640 × 360, 30 fps and 48 kHz stereo, first at the saved settings and then with **Pulse depth** at **0**. Compare the picture at 14 seconds and the stereo samples across all 900 frames. See the [audition test](regression.json) and [full reading test](30-minutes/regression.json) for file hashes and expected results.

**Credits and reuse** · Revivission Studio wrote and built The Quiet Year with AI assistance. The reading uses Savannah, a Zonos3-Mini stock voice. The forest, rain and ocean are synthesized. Flux draws the pictures and generates the stereo tones. See **Help → Sample License** in Flux for remix and sharing terms. Both files embed your recording after export. Share only material you have permission to distribute.
