# Tuning speech gestures

Try one change at a time. Compare the same moment from two full renders. These starting points come from *The Callback*, an offline Flux experiment with eight objects at 30 fps.

## Give the sound a physical consequence

| Gain | First cast | Second cast |
| ---: | --- | --- |
| 1.35 | Stretch a collar above a still sweater. | Separate the ends of an accordion and widen the bellows. |
| 2.10 | Flex the fan paper immediately. Smooth the hinge over 55 ms. | Grow a plume from a fixed spout. Smooth its tip over 46 ms. |
| 2.05 | Widen the lamp's light on the table. | Open a camera iris and turn the blades inside a fixed rim. |
| 1.48 | Lift the receiver. Let the cord follow over 73 ms. | Raise the toast. Let the second slice follow over 43 ms. |

The same recording can give two different performances. At 7.67 s in one trial the collar was at 24% of its travel and the fan at 94%. Their sensitivities and hinges differed. On the phone, a separate cue lifted the receiver to answer. Speech then moved it around the new resting pose.

## Diagnose the symptom

**A soft repeat disappears.** Solo the recording before raising sensitivity. Matching whole lines left a quiet “pick me” at 2.1% travel on each word. Balancing short passages brought those words to 66.7% and 77.1% without changing the graph. Keep the contrast between a whisper and a shout.

**Two syllables run together.** A high-gain follower held the collar open through both words. Check the direct and smoothed values in the [circuit](../SKILL.md). Lower that actor's sensitivity. If the signal dips and the object stays open, shorten any extra smoothing on the part.

**The hinge fires too early.** A voiced “m” made the fan spread before the vowel. Let a little paper flex immediately. For the larger motion we used `.028*impact+.972*smoothstep(.28,.9,delay)` where `impact` is the normal motion signal and `delay` is that signal smoothed over 55 ms.

**The listener speaks.** Check the isolated track for bleed, duplicated lines, room sound or effects. A bell can make a good reaction cue but belongs outside the speech follower. Check whether a neighboring prop enters the region you are measuring.

**The voice is too quiet but the acting reads.** Adjust the listening mix after the followers. In one stereo render the amplitude measured about 0.35 times the input with no measured delay. Check your export before changing gain. Save enough headroom for simultaneous voices.

## Optional preparation for uneven speech

Start with clean takes. Keep the breaths that help the performance. Trim stray sounds and adjust the pacing of whole lines before animation. These settings worked on our recordings. They are optional.

1. We used mono speech at 48 kHz with a 68 Hz high-pass. For active RMS, compute mean square in 20 ms blocks. Average blocks above 0.004 times the highest block power, then take the square root. Skip silence. Our target was 0.135 relative to full scale.
2. After matching active level, measure local RMS over 140 ms. Use the following gain, smooth it over 52 ms and apply it to the waveform. The maximum lift is about 5 dB. Check for raised noise and clipping. We softened peaks with `0.84*tanh(x/0.84)` and checked the active level again.

   ```text
   gain = clamp((1.08 * target / max(localRMS, 0.000001))^0.51, 0.86, 1.8)
   ```

## Separate the voice from the object

- **One recording, different objects.** Fan one player out to the followers. With eight identical returns we used two four-input mixers at 0.25 feeding a final mixer at 0.5. Each return contributes one eighth.
- **Different voices, same object.** Give each actor the same mechanism. Align phrase entrances and preserve individual articulation. Four collars began a phrase together. Two finished “applause” eleven frames apart.
- **Different voices, different objects.** In eight-actor unison, mean pairwise motion correlation across 28 pairs during speech fell from 0.90 with one recording to 0.35 with eight. Level, delivery and timing all varied. Judge a new cast by watching it.
- **Interruptions.** Mix and pan after the followers. Briefly favor a new interruption in the listening mix if it helps. End on one voice so the audience can see the others settle.

[Sample Player](https://revivission.github.io/flux-community/generated/patches/sample-player/) · [Audio Follower](https://revivission.github.io/flux-community/generated/patches/audio-follower/) · [Smooth](https://revivission.github.io/flux-community/generated/patches/smooth/) · [Expression](https://revivission.github.io/flux-community/generated/patches/expression/) · [Audio Mixer](https://revivission.github.io/flux-community/generated/patches/audio-mixer/) · [Audio Output](https://revivission.github.io/flux-community/generated/patches/audio-output/)
