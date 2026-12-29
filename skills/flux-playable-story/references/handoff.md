# A clock for the story and a clock for the reply

Use **Time → Seconds** for the sea, moonlight and boat's idle movement. Keep them going during the whole exchange. Build a second clock by subtracting the actual completion time from playback time. It lets a later cue stay at the same distance from the action even if the viewer takes longer.

## Follow the cables in Across the Sound

| Patches | Job | Failure to watch for |
| --- | --- | --- |
| Touch Contact and four Player Corners → Expression | Combine **Down** with successive `max` operations so the pad and viewer can both play. | A pad-only scene can look broken when someone clicks the viewer. |
| Threshold → Sample & Hold | Capture the time of a new press. Only accept starts from 2.50 s up to, but excluding, 6.00 s. | Opening the window underneath an old press can create a false hit. |
| Threshold → Event Throttle → Counter | Count one fresh press at a time. Leave 0.45 s between accepted edges. | A held value sampled on every frame can finish the game in one touch. |
| Two thresholds and holds | Latch playback time when the count first reaches one and two. The holds start at −99. | A third press must not rewrite either timestamp. |
| First signal and Second signal | Use captured times where present. Supply both at 6.30 and 7.20 s if absent. After a single press, supply the missing second at 6.65 s. | A fixed fallback running beside a success can play the ending twice. |
| Remember the interval | For two accepted presses, use the second time minus the first. Otherwise use 0.90 s. | A partial turn needs a deliberate answer too. |
| Reply begins and Reply ends | Add the chosen wait to the second amber signal. Add the stored interval to that result. | A reply scheduled against the opening frame can precede a slow player. |
| After the answer | Subtract the last reply time from playback time. Ease the boat home from 0.42 to 2.60 seconds on this clock. | A hard cut can erase what the viewer just changed. |

The visible signal and its short oscillator sound use the same envelope. The two invitation labels use Media Mix. Layering transparent text with a normal Blend left both labels visible when the first tap landed.

## Adapt the interaction

**Steer instead of tap.** At takeover, store the object's current position and the starting contact. Use `oldPosition + currentContact - startingContact`, bounded to the usable area. Test against the same position you draw. Count entries into the target, require separation between hits and ignore a stationary hold. On release, keep the last pose briefly, then ease to the directed path.

**Let another performer answer.** Save one property that carries meaning, such as duration, rhythm, direction or a sampled path. A two-point line loses the difference between an upward and a downward arc with identical endpoints. Capture intermediate points when the shape matters. Freeze the history when the viewer lifts.

**Resume speech.** For a line due 0.4 seconds after the turn, latch the actual finish time and a completion flag. Feed `done && (tick - finish >= 0.4)` through Threshold at 0.5 to the line’s Sample Player Trigger. Keep `done` low until success or fallback commits, then hold it high. This guards against an unset timestamp and survives a late frame. Keep ambience on the main clock. Leave the short oscillator envelopes in Across the Sound free to close after each pip.

Check that a late release cannot cut the line short or retrigger it. In a separate train-and-lamp study the slow interaction shifted the return and the following spoken line by the same 101 frames at 30 fps.

**Limit the scope.** A single scene suits a brief handoff. For a new deck or clip, explicitly decide which clock, media, gesture and state must cross the boundary. Test the transfer before promising a seamless passage.
