# A five-second argument

![The lamp spreads its light, the kettle interrupts and the steam continues on its own](kitchen.png)

Watch the pool of light, then the steam. At 2.40 seconds they overlap. The kettle finishes alone, then both settle.

## Try it without a recording

Use Flux Editor on an Apple silicon Mac with Metal. The optional [example builder](kitchen.py) runs offline with Python 3.9 or later and its standard library. It writes a new, self-contained scene. The rehearsal uses two textures of filtered noise shaped into short accents. You will hear a low rustle and a sharper hiss. For the dialogue, use your own takes below.

Copy `kitchen.py` to a fresh working folder. In Terminal, from that folder, run

```sh
python3 kitchen.py kitchen.flux
```

Open `kitchen.flux` in Flux Editor, enable sound and restart with **⌘R**. Try lowering **Lamp sensitivity**. Only the light should respond differently. **Kettle sensitivity** controls the steam. **Playback level** changes what you hear. For a silent viewing, mute the exported movie so the followers still have audio to analyze.

### Render a reference

These commands were tested with Flux Editor 1.8.0 beta 3 build 25. Check your installed command’s help for available options. If it lacks `--graph`, inspect without that flag and trace the connections in Editor. Set `flux_bin` to your copy if it lives elsewhere. Choose fresh output names for each run.

```sh
flux_bin="/Applications/Flux Editor.app/Contents/MacOS/flux"
"$flux_bin" inspect kitchen.flux --graph
"$flux_bin" render kitchen.flux --time 0 --format stereo --duration 5 \
  --fps 30 --width 960 --height 540 --output kitchen.mov
```

Expect 150 frames and five seconds of stereo sound. For an agent working in a restricted folder, use the [workspace workflow](https://revivission.github.io/flux-community/agent/) with the same arguments. The builder is a separate local script.

## Give them lines

Record the lamp and kettle separately, away from room sound. One performer can do both. In each file leave the indicated leading silence. Use a pause of at least 0.4 seconds between the lamp's lines. The two players start together at 0.20 seconds.

| Actor | Line | Start in file | Target on screen |
| --- | --- | ---: | --- |
| Lamp | “Pick me.” | 0.30 s | 0.50–1.20 s |
| Lamp | “Pick me.” Much softer this time. | 1.70 s | 1.90–2.90 s |
| Kettle | “You had your turn!” | 2.20 s | 2.40–3.70 s |

Keep speech natural. These times place whole lines. The sound supplies the syllables. Use uncompressed mono 16-bit PCM WAV at 48 kHz. Each file must contain at least 2 audio frames and last at most 4.8 seconds including silence. From the same folder, run

```sh
python3 kitchen.py dialogue.flux --lamp lamp.wav --kettle kettle.wav
```

You can supply either file by itself. The other actor keeps its rehearsal sound. To keep an actor still, supply a [silent WAV](../tests/audition.md#hear-one-actor-at-a-time) for that actor. The builder prints a notice when it reads silence. It embeds both takes in the scene, so check permission before sharing a scene containing a voice.

**Keep an existing edit.** Open a copy of the edited scene. Select **Lamp take** or **Kettle take** and replace File in the Sample Player Inspector. Keep the full slice and check leading silence. Restart from zero. Adjust Gain on that actor's follower or edit **Pool width** or **Rise** expressions to change its travel. The builder always creates a fresh stage.

## Build by hand in Editor

1. Put a fixed lamp and kettle side by side. Leave clear space below the shade and above the spout. A few Rectangle and Circle patches are enough.
2. Add two Sample Players in **Event** mode with **Repeat** at 0. For the 30 fps exercise, enter `min(1,max(0,tick*30-5))` in an Expression. Connect [Time](https://revivission.github.io/flux-community/generated/patches/time/) **Seconds** to its `tick` input. Send **Value** to [Threshold](https://revivission.github.io/flux-community/generated/patches/threshold/) with Threshold 0.5. Send its **Pulse** to both Trigger inputs. At 30 fps the first crossing is frame 6, counting from zero. The value stays high even if playback skips that frame. For a take that starts as soon as playback moves, use [`tick > 0`](../SKILL.md#schedule-one-start). Moving this ramp back six frames would already fire while paused at zero.
3. [Wire each actor](../SKILL.md) independently. Use Gain 2.05 for the lamp and 2.10 for the kettle as starting points. Send both audio returns to a mixer at 0.5, then Audio Output at 1.
4. Drive a soft Rectangle's Width with `.064+.217*v` for the light. For steam, stack pale circles above the spout. Move the highest circle up with `.438-.226*v-.050*lag` for Y, where `lag` is `v` smoothed over 0.046 seconds. Give lower circles proportionally less travel. Use `.88*smoothstep(.05,.65,v)` as the group's opacity. Blend the layers into Render.
5. Save a copy and [check the handoff](../tests/audition.md). Try another object without changing the audio circuit.

The kitchen drawing and rehearsal sounds are original to this community example. The picture above shows frames 18, 76 and 103 from the default render. See the [Flux sample license](https://revivission.github.io/flux-community/generated/sample-license/) for the community example and its sample media. Your added recordings have their own terms.
