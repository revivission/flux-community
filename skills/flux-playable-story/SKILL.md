---
name: flux-playable-story
description: Make a Revivission Flux scene that lets a viewer take a short turn and hands control back to the story. Use for optional interaction, timed gestures, assisted endings and later cues that remember what the viewer did.
---

# Let the viewer into a story

Start with what happens if nobody touches anything. Give that version a satisfying ending. Then choose one moment the viewer can change and one later consequence they can recognize.

## Design the exchange

Inspect a copy of the scene, its clock, controls, camera and sound. Identify the invitation, eligible input, success condition, exit deadline and what must continue during play. If the source is a finished movie, find out which layers and sounds can be separated. A flattened video does not contain the working controls.

Settle five questions in the creator's language.

1. **Watch.** What action will the audience see demonstrated?
2. **Enter.** Which visible cue says it is their turn? What counts as a fresh gesture?
3. **Play.** What will move, light up or sound immediately? What should a hold or repeated tap do?
4. **Return.** How should success, an incomplete attempt or no attempt end? Who finishes a missing action?
5. **Remember.** How will the later scene show the effect of the choice?

## Build a continuous scene

Prefer one editable graph when the camera, action and sound must stay continuous. Keep ambient movement running on playback time. Let interaction own only the chosen action.

Reuse the same harbor and boat across outcomes. A stack of hidden endings can keep rendering at zero opacity. Replace repeated draws of fixed scenery with one background image when its parts need no individual control. Let the remembered interval change the signals in that same shot.

For a short edit, keep a separate copy. Remove only branches outside the requested passage after tracing what supplies its initial state. Preserve live input, stored choices, audio cues and the watch-only ending. A recording of one successful turn loses the other paths.

- Use the intended input surface. In the [two-tap example](examples/signal.md), viewer clicks and Full Pad contacts feed a common Down signal. Detect fresh presses before checking the invitation window.
- Count distinct events. Latch their times or positions with Sample & Hold. A single hold must not produce a second score. Give each accepted action immediate feedback.
- On completion or expiry, commit the result once. Let the scene supply only missing actions. Ease out of a drag from its last position. Keep completed choices safe from extra input.
- Start the next cue relative to the actual finish. Drive the picture and sound from that same event. Leave enough time for the slowest permitted response and the closing action.
- Use [the timing guide](references/handoff.md) to adapt the pattern to steering, an answer in kind or an interrupted scene.

For a scheduled recording, enter `tick >= 2.5` in an **Expression** for a cue at 2.5 seconds. A short window can fall between frames. For opening ambience use `tick > 0` so a paused rewind cannot start the recording at zero. Wire **Time.Seconds → Expression.tick**, **Expression.Value → Threshold.Value** (Threshold 0.5), then **Threshold.Pulse → Sample Player.Trigger** (Event, Repeat 0). The held value fires once. Allow a frame below threshold to rearm before another start. For a line after the viewer finishes, [use the completion clock](references/handoff.md#adapt-the-interaction).

## Return something playable

Preserve the source. Give the creator the editable scene, controls, cue map, replay instructions and a watch-only path. Include a Player pack when requested and supported. A preview illustrates one performance. Make the live controls easy to find.

[Rehearse](tests/replays.md) a quick success, a slower one, an early hold, an incomplete attempt, a timeout and late input. Check restart for stale state. Report the build and which tests used recorded gestures, offline rendering, live input or a first-time viewer. Ask that viewer when they took over and what the story remembered.

For a live handoff, compare the same recorded turn from zero before and after the edit. Run Editor’s Play mode and a fresh pack in Player one at a time on the same Mac. Match output size and Adaptive resolution settings. Record displayed width and fps during the busiest exchange. Try live taps again and check that the lights and sounds still follow the accepted interval.
