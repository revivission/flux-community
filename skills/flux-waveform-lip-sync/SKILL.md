---
name: flux-waveform-lip-sync
description: Give talking objects in Revivission Flux speech-driven motion from audio recordings. Use for mouthless characters, overlapping dialogue or unison where a visible feature should follow each speaker.
---

# Make an object speak

Let the recording decide when to move. Let the object decide what moves. A lamp can argue by widening the pool of light on the table while its shade stays still.

## Choose the gesture

Inspect a copy of the scene and the available recordings. Establish each actor's track, entrance, resting pose, full travel, camera distance and output frame rate. Pick one measurable feature per actor, such as plume height or canopy width. Check both extremes in the wide shot. Keep listening, turns, props and entrances on separate cues.

Use a dry recording per independent speaker. If only a finished crowd mix is available, offer a shared gesture or ask for the individual tracks. Energy alone cannot separate speakers, identify words or guarantee a lip shape for a consonant. A transcript and a speech service are unnecessary.

For a detailed set, combine fixed scenery into one background image and reuse it. Small shapes, Transforms and Blends can each draw a full frame. Keep the lamp’s light and kettle steam connected to their separate followers. Retain the layered source for revisions.

For a short edit, omit unused shots and props in a copy. A hidden actor at zero opacity can still cost a full chain of draws. Check offscreen dialogue, reactions and shared sound paths before removing a branch. Preserve the lead-in that drives the first gesture.

## Connect one voice

Use Flux Editor or adapt the [working example](examples/kitchen.md). Preserve the original. Give the patches unique actor names. In Editor use **⌘F** to add each patch and set the file and formula in the Inspector.

1. Load the dry track into **Sample Player**. Choose Event, Level 1, Rate 1, Repeat 0 and the full slice. [Schedule one start](#schedule-one-start) per take. Account for leading silence once. Apply the same cuts and pacing to the animation and listening tracks.
2. Send player **Audio** to **Audio Follower → Audio**. Start with Gain 1.35, Threshold 0.025 and Release 0.040 s. Publish Gain as that actor's sensitivity.
3. Enter the formula below in an **Expression** to create the two inputs. Split follower **Value**. Connect it directly to `voice` and through a **Smooth** set to 0.078 s to `lag`.

   ```text
   smoothstep(.135,.785,voice*1.52-lag*.74)
   ```

4. Send Expression **Value** through another **Smooth** set to 0.032 s. Use its **Value** as `v` in a second expression such as `.04+.18*v` for the width of a light. In general use `rest + (full - rest) * v`. Connect the result to the moving feature. Leave the fixed reference alone.
5. Send follower **Audio** to **Audio Mixer**, then **Audio Output**. Add ambience, effects and playback level downstream. Give each independent actor its own player and follower. For one shared take, feed a single player to separate followers and average identical audio returns so the audience hears it once.

The direct signal leads its recent average as speech rises. The difference helps close the gesture between peaks. The final smoothing adds weight. The follower's **Pulse** only marks a threshold crossing. Read [Tuning and eight mechanisms](references/tuning.md) for a faint word, a stuck pose or an interruption.

## Schedule one start

Connect **Time.Seconds → Expression.tick**, **Expression.Value → Threshold.Value** (Threshold 0.5) and **Threshold.Pulse → Sample Player.Trigger**. Enter the formula to create the `tick` input.

- For a take due at 2.4 seconds, use `tick >= 2.4`. A slow frame can skip an exact time or a narrow window. The held value produces one pulse on the first frame at or past the cue. To reuse a Threshold, leave enough time for a frame below 0.5 between starts.
- For an opening take, use `tick > 0`. A paused rewind can evaluate zero and silently use up a take triggered by `tick >= 0`. Keep **Start** at 0 to preserve the first consonant.

## Prove the connection

Start at zero with sound enabled. For a silent review, mute the exported movie. Watch the chosen feature during the first accent, a pause and a handoff. Listen again for clipped words and timing. If the speaker is uncertain, delay only its recording by 400 ms in a copy. Its gesture should follow by 12 frames at 30 fps. Leave everyone else on their original clock.

Follow the [audition checks](tests/audition.md) for slow frames, paused rewind, overlap, unison or a new object. Check actual rendered frames as well as the graph. If rendering is unavailable, identify the untested steps.

Compare the busiest overlap before and after the edit. Run Editor’s Play mode and a fresh pack in Player one at a time on the same Mac with matching output size and Adaptive resolution settings. Record displayed width and fps after warmup. Listen for both entrances and compare gesture timing. An offline 30 fps export alone cannot establish live speed.

Return the editable scene, a synchronized preview when rendered, and a short map of actor → recording → cue → feature. Give the sensitivity and travel settings, replacement steps, tested build, render settings and results. Distinguish offline rendering, listening and live playback. Keep recordings and embedded media private unless cleared for sharing.
