# Across the Sound

![The invitation, an amber signal from the lighthouse and a mint reply from the boat](signal.png)

A green light calls from the water. For a few seconds, the lighthouse is yours. Send two flashes and listen for your rhythm on the other side of the bay.

## First turn

Copy [signal.py](signal.py) to a fresh folder. It uses Python 3.9 or later and its standard library. It builds a self-contained, editable Flux scene with original shapes, two synthetic signal sounds and six rehearsal takes. No camera, microphone or network connection is needed.

```sh
python3 signal.py signal.flux
```

Open the scene in Flux Editor on an Apple silicon Mac. Enable sound, keep the take on Live and restart from zero with **⌘R**. Resume with **⌘P** if paused. Sound is optional for play.

- Wait for **TAP TWICE**. Click anywhere in the picture, release and click again. Allow at least half a second between the two presses. A single finger on Full Pad works through a separate input.
- The lantern flashes amber for each accepted press. **ONE MORE** means the first counted. The invitation disappears after the second press or at six seconds.
- Watch the green light on the boat. Try a short interval, restart, then try a longer one. The boat answers before sailing home.
- Try doing nothing or stopping after one tap. The keeper fills the gaps. The boat uses its own 0.90-second interval when the keeper helps.

**Reply wait** changes the delay before the boat answers, from 0.8 to 1.6 seconds. It leaves the interval between the two green flashes alone. **Volume** controls both radio signals. Restart can restore control defaults, so adjust the live controls after restarting.

## Try a recorded turn

The builder writes a new document and leaves existing files alone. Use the installed command from Flux Editor, adjusting its location if needed. Check local help for available options. For an agent in a restricted workspace see [Create with an agent](https://revivission.github.io/flux-community/agent/).

```sh
flux_bin="/Applications/Flux Editor.app/Contents/MacOS/flux"
"$flux_bin" inspect signal.flux --graph
"$flux_bin" render signal.flux --take Quick --format stereo --time 0 \
  --duration 13 --width 960 --height 540 --fps 30 --output quick.mov
"$flux_bin" pack signal.flux --output signal.fluxpack
```

The movie shows a single turn. Open the pack in Flux Player for a performance. Where Takes is available, select **Slow** and restart. Return to **Live** and restart to play yourself. The [replay table](../tests/replays.md) also gives commands to test every path without a live device.

## Change the story

Find **Remember the interval**. On a copy try `if(b>0,(b-a)*.5,.90)`. The boat will answer twice as fast when the player completes a pair. For this variation leave at least 0.8 s between taps so the two shorter flashes remain distinct. Compare the original Slow take with the edited one. The amber signals should stay where they were.

To move the interaction to another story, keep the inputs, memory and timing. Replace the lantern and boat with two signals of your own. Try a light in a distant apartment and a lamp across the street. [See how the handoff works](../references/handoff.md).

The artwork, signal sounds and scripted gestures were created for this community example. The preview uses frames 80, 94 and 151 of Quick. See the [Flux sample license](https://revivission.github.io/flux-community/generated/sample-license/) for community example media. Added material has its own terms.
