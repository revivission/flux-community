# Rehearse the handoff

Start with the [editable scene](../examples/signal.md). The six named takes supply contact samples to the live controller. The fallback times, lamps, sound and reply all run inside Flux. The no-input run omits `--take`.

## Render each path

From the folder containing `signal.flux`, use new output names. These commands use the installed Flux Editor CLI on an Apple silicon Mac with Metal.

```sh
flux_bin="/Applications/Flux Editor.app/Contents/MacOS/flux"
render_turn() {
  "$flux_bin" render signal.flux --time 0 --format stereo --duration 13 \
    --width 960 --height 540 --fps 30 "$@"
}
render_turn --output hands-off.mov
for turn in Quick Slow Single Held Early Late
do
  render_turn --take "$turn" --output "turn-$turn.mov"
done
render_turn --take Quick --set "Reply wait=1" --output farther.mov
render_turn --take Quick --set Volume=0 --output silent.mov
```

Each turn opens with one green greeting around 0.90 s. The times below are target cue times in seconds. Allow for frame sampling and the short attack before a lamp is visibly bright.

| Turn | Contact | Two amber lights | Green reply interval |
| --- | --- | --- | --- |
| Quick | Viewer at 3.0, 3.7, then an extra press at 4.6 | 3.00, 3.70 | 0.70 s |
| Slow | Pad at 3.0 and 5.2 | 3.00, 5.20 | 2.20 s |
| Single | Viewer at 3.0, then release | 3.00, 6.65 | 0.90 s |
| Held | Press from 3.0 through 6.6 | 3.00, 6.65 | 0.90 s |
| Early | Press before the invitation and hold into it | 6.30, 7.20 | 0.90 s |
| Late | Two presses after the window closes | 6.30, 7.20 | 0.90 s |
| Hands off | No contact | 6.30, 7.20 | 0.90 s |

## What to look for

1. Watch muted. **TAP TWICE** changes to **ONE MORE** after the first accepted tap. The invitation closes after two or at six seconds. It should never show both labels together. The sea continues throughout.
2. Count two amber flashes and two green replies after the greeting. Compare the interval in Quick and Slow. A third tap must leave the first pair intact. A single long hold must earn exactly one flash. Follow the boat's stern to verify its return. The lamp glow can obscure the bow and change the apparent center of the hull.
3. Listen for five separate pips. Compare the audible onsets to the visible lights. In farther.mov the answer should begin 0.40 seconds later than Quick while retaining the same interval. Silent.mov should keep all five lights.
4. Return to Live and restart. Wait without touching. Confirm no previous tap, prompt or rhythm survives. Then try both the viewer and Full Pad. Give a new viewer one uncoached turn and ask what the boat remembered.

## If you add recordings

Trace each scheduled Trigger with slow and uneven frames. For speech due 0.4 seconds after completion, jump from 0.35 to 0.49 seconds after the finish. Expect one start at 0.49, none before completion and no duplicate on a late tap. Try both success and fallback.

In Editor’s **Play** mode and a freshly packed copy in Player, enable sound at low volume. Compare a running restart with **⌘P** to pause, **⌘R** to rewind, a wait longer than the opening recording and **⌘P** to resume. Set live controls after rewinding. Expect the whole opening and each later cue once. Record live results separately from offline renders.

## Example report

Flux Editor 1.8.0 beta 3 build 29, offline CLI. The 295-patch scene inspected without warnings and packed successfully. The nine comparison runs each decoded to 390 frames and 624,000 mono sample frames after downmixing the 48 kHz stereo track. The seven input paths all completed with the expected five visible signals and matching audio. The volume-zero comparison had silent samples.

At 30 fps, counting from zero, the two amber flashes first crossed the brightness threshold on frames 91 and 112 in Quick, and 91 and 157 in Slow. Green replies crossed on frames 148 and 169 in Quick, and 193 and 259 in Slow. Increasing Reply wait moved both Quick replies 12 frames. In a separate copy, halving the response interval moved the final Slow flash to frame 226 while the amber frames stayed fixed.

The measurements used decoded 480 × 270 frames, brightness near the fixed lantern and bright green area along the ship's route. Audio onset used 10 ms blocks above 0.005 RMS. Small differences across builds or output sizes are possible. Scripted gestures verify the timing circuit. Live input, restart behavior in the app, listening impressions and first-time comprehension need separate review.
