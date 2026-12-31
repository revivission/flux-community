# The Callback · Eight editable scenes

[Watch the 4:42 film on YouTube](https://youtu.be/YJUxYV_qMG8) · [Download the 3:25 remake and comparison](https://revivission.github.io/flux-community/library/the-callback-voice/) · [Try the ten-second exercise](../README.md) · [SHA-256 checksums](SHA256SUMS)

Select a scene below to view its editable source on GitHub. Open a copy in Flux Editor on Mac and switch to **Play**. Each file includes its own stage, cast and recordings. You can play and edit it offline. The lamp pulses, the phone rings and voices overlap. Enable sound at low volume.

Press **⌘R** to start from zero. **⌘P** pauses or resumes. The times below start at the beginning of each file. The last column gives a moment to compare in the experiment below.

| Scene | File size | Play for | What to watch | Compare at |
| --- | ---: | ---: | --- | ---: |
| [Audition](audition.flux) | 25.9 MiB | 23 s | Four objects read the same line. Then the sweater reaches for the phone. | 9.70 s |
| [Range](range.flux) | 86.9 MiB | 53 s | Watch the light spread across the floor when the lamp speaks. | 42.27 s |
| [Hold Please](hold.flux) | 84.9 MiB | 46 s | Follow the lamp through the interruptions. | 13.37 s |
| [The Note](note.flux) | 58.9 MiB | 28 s | The phone speaks first. Watch the lamp answer. | 26.80 s |
| [Exit](exit.flux) | 30.0 MiB | 15 s | The first four actors speak together and roll offstage. | 7.10 s |
| [Entrance](entrance.flux) | 30.1 MiB | 21 s | Follow the camera iris as the second cast takes over. | 10.10 s |
| [Company](company.flux) | 47.1 MiB | 22 s | Watch both rows deliver the pledge and take their bows. | 5.00 s |
| [The Solo](solo.flux) | 60.3 MiB | 25.6 s | Find the lamp before all eight start talking at once. | 13.10 s |

## Can you silence a gesture?

1. Watch the moment in the last column with **Lamp sensitivity** at **2.05**. In Entrance, use **Camera sensitivity** at **2.05** instead.
2. Pause, press **⌘R**, change that sensitivity to **0** and resume. The pool of light stays narrow or the iris stops responding to speech. The actor still speaks. The other actors still move.
3. Press **⌘R** to restore the saved settings. To keep a variation, save a separate copy and reopen it in Editor.

In Edit view, follow one **Sample Player** into a character’s **Voice** input. That actor reacts to the rhythm of its own recording. **Art** carries the picture and **Through** sends the recording on to the mixer. Sensitivity changes how much the character moves.

## How the scenes fit the film

The 3:25 remake uses the last 3.4 seconds of Exit and just over three seconds of Entrance. The files let you run the whole change of cast. Company runs for 16 seconds before the film cuts to The Solo and returns for six seconds of bows. The film has its own final mix, transitions and holds.

## Repeat the checks

Use Flux Editor 1.8 beta 3, build 29, the version used for the reference renders. Other versions are unverified. Open each file by itself. Render from zero for the interval above at 640 × 360, 30 fps and 48 kHz stereo. Compare both sensitivity settings. The image should change at the indicated frame and the stereo samples should match throughout.

Try a running restart, then rewind while paused. Leave the clock at zero for a minute and resume. Listen for the room or stage track in the first five scenes. It should start once, after playback begins. In Audition listen again near 16.7 and 21.3 seconds. Entrance holds the room track until three seconds and Company has a four-second lead-in. The Solo begins with one voice.

For a slow-frame check, repeat at 13 fps. The five opening tracks wait for positive time and skip up to 100 ms of quiet ambience to stay aligned. The other starts keep their original timing. To check all eight source files together, put them beside **SHA256SUMS** and run `shasum -a 256 -c SHA256SUMS`.

**Credits and reuse** · Revivission Studio created the artwork, performances and scenes with AI assistance. See the [Voice guide](../README.md#repeat-the-check) for the Zonos stock voice credits and Help → Sample License in Flux for remix and sharing terms.
