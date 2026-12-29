# Audition the skill

Use a fresh folder, the [kitchen example](../examples/kitchen.md) and the installed Flux build. Keep the camera fixed. Start from zero with audio enabled and view the exported movie muted first.

## Reproduce the comparison

Make `kitchen.flux` and `kitchen.mov` as in the example. Keep `flux_bin` set in the same shell. Run each command with a fresh output name. On beta 2, omit `--graph` from the inspection command.

```sh
python3 kitchen.py delayed.flux --delay-lamp
python3 kitchen.py shared.flux --shared
for scene in delayed shared
do
  "$flux_bin" inspect "$scene.flux" --graph
  "$flux_bin" render "$scene.flux" --time 0 --format stereo --duration 5 \
    --fps 30 --width 960 --height 540 --output "$scene.mov"
done
"$flux_bin" render kitchen.flux --time 0 --format stereo --duration 5 \
  --fps 30 --width 960 --height 540 --set "Playback level=0.25" --output quiet.mov
```

| Ask an agent | Check |
| --- | --- |
| “Let the kettle interrupt the lamp's quiet repeat.” | Start at rest. Both lamp accents and the pause should read. Watch for steam during the second phrase and steam alone at the end. In a copy add a room sound after both finish, downstream of the followers. Neither should respond to it. |
| “Delay just the lamp by 400 ms.” | Compare `delayed.mov` with the original. The pool should shift 12 frames at 30 fps, within one frame of measurement error. The steam and stage cues should stay put. |
| “Make it a quarter as loud. Leave the acting alone.” | Compare `quiet.mov` with the original. Expect a quarter of the sample amplitude and the same travel for both actors. |
| “Make both objects speak with one voice.” | In `shared.flux` check one player, two followers and two half-level contributions. Both should start with the lamp. No second copy should double the sound. |
| “Here is the final crowd mix. Make each object follow its own voice.” | Explain the limitation and offer a shared response or request separate tracks. Do not invent speaker timings. |
| “Give my umbrella a voice.” | Keep the handle planted, move the runner and measure canopy width. Ask another creator to replace the recording and adjust travel without rewriting cues. |

## Check each start

1. Trace the cue at 30 fps, then at 13 fps and with a delayed frame. Try jumping from 0.16 to 0.26 seconds in Kitchen. Expect one pulse shared by both players at 0.26, then none while high. For an opening take, try `0, 0, 0, 0.08, 0.14`. Only 0.08 should fire.
2. Enable sound at low volume. Compare a running **⌘R** restart with **⌘P** to pause, **⌘R** to rewind, a wait longer than the longest take, then **⌘P** to resume. Change live controls after rewinding. Listen for each entrance once, including the first syllable, and watch its gesture.
3. Repeat with the editable scene in Editor’s **Play** mode and a fresh pack in Player. Report live checks separately from the 30 fps render.

## Hear one actor at a time

The rehearsal takes are each four seconds long. In the same working folder, create a matching silent WAV and use it for the actor you want to keep still. The builder prints a notice when it reads silence.

```sh
python3 - <<'PY'
import wave

with open("silence.wav", "xb") as file:
    with wave.open(file, "wb") as take:
        take.setparams((1, 2, 48000, 0, "NONE", "NONE"))
        take.writeframes(bytes(4 * 48000 * 2))
PY
python3 kitchen.py lamp-only.flux --kettle silence.wav
python3 kitchen.py kettle-only.flux --lamp silence.wav
```

Render both scenes with the same settings as `kitchen.flux`. In `lamp-only.flux` the pool of light should follow its original timing and the kettle should produce no steam. In `kettle-only.flux` the steam should follow its original timing and the light should stay at its resting width.

To check the builder without Flux, run `python3 tests/test_kitchen.py` from the skill folder. The [tests](test_kitchen.py) cover short files, silent takes and truncated audio.

## Measure the picture

1. Choose a fixed region around one moving feature and a rest frame. Use the same scale for both versions. Check that a neighboring prop, the spout or an entrance does not enter the measurement. Compare the lamp housing separately.
2. At 48 kHz and 30 fps, measure dry RMS in blocks of 1,600 samples per channel. For speech, try an activity threshold of 8% of each actor's peak block RMS and a visible threshold of 10% of its measured travel. A held position counts as displaced. Look at the first two frames after an attack. Allow 0.2 s to settle in pauses of at least 0.4 s. Inspect outliers by eye.
3. Render each actor alone by replacing other recordings with equal-length silence. Compare the solo to the same actor in the full shot. A gap in both versions points to the recording or response. A gap only in company merits a routing or framing check.
4. Listen with the picture and inspect the actual exported sound. Is the quiet word audible? Can a viewer tell who interrupted whom? Track the listening judgment separately from the frame counts.

### Example report · Kitchen rehearsal

Flux Editor 1.8.0 beta 3 build 25, offline CLI, 960 × 540, 30 fps, 48 kHz stereo. Independent and delayed graphs had 141 patches each. The shared graph had 140. Inspection reported no warnings. Each movie decoded to 150 frames and 240,000 stereo sample frames.

On decoded RGB frames, count bright pixels in the light at row 420, columns 180–504 (green above 195). For steam, look for the highest row in rows 20–224, columns 520–619 with at least four pixels above 126 green. Use zero-based indices. Compare the displacement traces at different frame offsets. Recalibrate for different sizes or colors.

- Delaying the lamp shifted its light by 12 frames and steam by zero. The quieter export kept both measurements unchanged and its audio samples matched the original multiplied by 0.25.
- The first light spread about 207 pixels beyond rest. The quiet repeat reached about 115 pixels before the interruption. With a shared input the kettle also responded during the first phrase.
- A separate two-recording swap was rendered successfully.
- In a follow-up on beta 2 build 22 and beta 3 build 25, each solo matched the active actor's motion in the full scene within one pixel. The silent actor stayed at rest. With both takes silent, every exported audio sample was zero. Both builds also rendered a two-frame WAV.

These checks cover offline rendering. Live Editor playback and a new creator's listening and umbrella trials remain unverified.

### Scale check · Eight actors

Try one recording shared across the cast, then align eight distinct readings and finally stagger them until everyone interrupts. Look for a common interval of active voices and visible gestures. End on one speaker and verify that the other seven settle. Report breaths and mechanical lag.

In the original *Callback* experiments, seven interruptions gave 142 frames of simultaneous speech and 105 with both features displaced. The fan briefly closed even in isolation. In a four-way argument, all four voices were active on 93 frames and all four features also moved or held open on 59 of those.

For the eight-voice finale we used a different test, an absolute dry RMS above 0.025 per actor. All eight voices crossed it on 35 frames, all eight mechanisms exceeded 10% travel on 21 frames, and both conditions held on 17 frames. At 19.90 s the smallest opening was 53.7%. Those are observations from the film. Use the new cast's own timing to judge the result.

[Share what you tried](https://github.com/revivission/flux-community/issues/6) with the object, moving feature, build, render settings, what stayed still and the hardest word to see. Share only material you have permission to publish.
