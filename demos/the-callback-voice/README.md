# The Callback · Voice remake

**Four readings · 10 seconds · Stereo** · [All demos](../README.md)

Eight actors want one solo. None of them has a mouth. Watch the audition on YouTube, try four readings in ten seconds or open any of the eight production scenes in Flux Editor.

![A sweater, fan, lamp and phone stand above a red accordion, a steaming kettle, a camera and a toaster on a theater stage.](preview.jpg)

The lamp pulses, a phone rings and voices overlap. Start at low volume. The scene plays offline on a Mac with Flux. All media are embedded. We rendered both settings with the Flux Editor 1.8 beta 3 CLI (build 29). Other builds are unverified.

[Watch Giving Everything a Voice on YouTube · 4:42](https://www.youtube.com/watch?v=YJUxYV_qMG8)

[Download the remake · MP4 · 3:25](https://github.com/revivission/flux-community/releases/download/library-3/the-callback-voice.mp4) · [Download the side-by-side comparison · MP4 · 3:25](https://github.com/revivission/flux-community/releases/download/library-3/the-callback-comparison.mp4) · [Download English captions · VTT](https://github.com/revivission/flux-community/releases/download/library-3/the-callback-english.vtt)

[Player pack · 2.8 MiB](https://github.com/revivission/flux-community/releases/download/library-2/the-callback-voice.fluxpack) · [Editable scene · 4.0 MiB](https://github.com/revivission/flux-community/releases/download/library-2/the-callback-voice.flux) · [The original audition](../the-callback/README.md)

The two downloaded films share a soundtrack and English captions. In the comparison, the original is on the left and the Voice remake is on the right. The short exercise contains the four “Pick me” readings, with the director and room effects set aside.

## First play

Open the pack in Flux Player or a copy of the scene in Flux Editor’s **Play** mode. Enable sound at low volume. Press **⌘R** to rewind. If paused, press **⌘P** to start.

Four actors say “Pick me.” Follow the collar, the paper pleats, the light on the floor and the receiver. Can you tell who is talking with the sound off?

**Compare the downloaded films.** At **0:21**, the sweater tugs on the receiver. The phone tips toward the sweater in the remake. At **2:53**, the argument over the solo begins. At **3:12**, watch the lamp as all eight voices overlap. The other seven actors fall silent just in time for its last line.

**Edit the production.** [Choose one of the eight scenes](https://github.com/revivission/flux-community/tree/main/demos/the-callback-voice/scenes). Each file opens on its own in Flux Editor, with the actors and recordings inside. Try **The Solo** at 20 seconds to follow the lamp through the argument. The scene guide gives a different moment to try in every file.

## Change one thing

1. Play the 10-second exercise with **Lamp sensitivity** at **2.05**. Watch the third actor at **6.7 seconds**.
2. Pause with **⌘P**, rewind with **⌘R**, then set **Lamp sensitivity** to **0**. Resume with **⌘P**.
3. The light stays narrow. The lamp still says its line, and the phone still answers. Rewind with **⌘R** to restore **2.05**.

**Give a character its own voice**

A character patch is a reusable **Stage**. Open **03 · Lamp** in the editable scene. Inside it, a follower measures the loudness of one recording. The lamp turns the rhythm of the syllables into light. Other performers use the same input to move a collar, spread a fan or lift a receiver.

1. Select the lamp Stage and choose **Export scene…**. In a new scene, load that file into a Stage. Blend **Art** over a background and connect the result to **Render**.
2. Connect a **Sample Player** with one isolated line to the Stage’s **Voice** input. Trigger the recording. Leave **Beam** at **0** and start **Sensitivity** at **2.05**. Raise it for a quiet reading or lower it if the beam stays open.
3. Route **Through** to **Audio Mixer** once. Connect the mixer to **Audio Output**. A second connection from the player to the mixer doubles that voice.
4. Give the next actor a separate recording and a separate Stage. Mix their voices after the Stages. If both react to the same line, check whether you sent the whole mix to both Voice inputs.

Leave Voice disconnected to animate Beam by hand. With both connected, the larger of the manual value and the voice response wins. Keep **Duck** free for stage direction, like getting out of the sweater’s way.

## Make it yours

Swap the lamp and fan recordings at their Voice inputs. Which actor sounds more convincing now?

[Share a remix](https://github.com/revivission/flux-community/discussions) · [Contribute a demo](../CONTRIBUTING.md)

## Repeat the check

Render both settings from zero for 300 frames at 30 fps and 640 × 360. Compare the light at frame 201 and all 480,000 samples per channel. The decoded stereo samples matched in both runs. See the [regression case](regression.json) for controls and file identities.

**Credits and reuse** · Revivission Studio made The Callback and this remake in Flux with AI assistance. The original Zonos stock voices are Thaddeus, Savannah, Wyatt, Jett, Cillian, Ananya, Rupert, Liesel and Imogen. The films use the original stage mix. Captions follow the foreground lines during overlapping dialogue. See Help → Sample License in Flux for terms on remixing and sharing the example.
