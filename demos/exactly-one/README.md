# Exactly One · The neural network

**[Inside the Machine](https://revivission.github.io/flux-community/library/#inside-the-machine) · 02** · [All demos](../README.md)

Two switches. One lamp. Can you teach it to light up when exactly one switch is on?

![Switch B lights a gold lamp through the lower neuron. All four test cases are green.](preview.jpg)

The dots pulse gently. Start with the volume low for the narration, clicks and lamp chime. The scene plays offline on a Mac with Flux. All media are embedded. Use a mouse or trackpad. No camera, microphone, model download or paid service is required. The recording needs reader build 26 or later. We tested the scene and reopened pack with the Flux Editor and Player command-line tools in 1.8 beta 5 (build 31). Live app playback and speaker output remain unverified.

[Player pack](https://github.com/revivission/flux-community/releases/download/library-2/exactly-one.fluxpack) · [Editable scene](https://github.com/revivission/flux-community/releases/download/library-2/exactly-one.flux)

## First play

Open the pack in Flux Player or a copy of the scene in Flux Editor’s **Play** mode. Choose **Sound → Enable audio**, then **Play the lesson**.

Follow the mint signal out of switch A. Why does it stop before it reaches the lamp?

At 2:21 you take over with B on by itself. Press **Teach** once, then tap A. Both switches are on. The lamp should go dark. The four dots should stay green.

**Open the lab** skips the lesson and starts fresh. **Reset** clears both switches and weights. **⌘P** pauses or resumes Flux. **⌘R** returns to the opening.

## Change one thing

1. Open the lab or press **Reset**. Tap A, then press **Teach** once. The top weight reaches 0.50 and the lamp lights.
2. Press **−** beside **Top** once. The weight falls to 0.25. The lamp goes dark. Look for the new red dot in the row for A alone.
3. Press **+** once to return to 0.50. What changed in the row for B alone?

The two hidden neurons detect A alone and B alone. Each multiplies its inputs by the signed weights, adds the products and replaces a negative answer with zero. The lamp lights when the weighted sum of their outputs reaches 0.50. Each press of **Teach** closes half the gap between the score and goal on the active path. Only the two output weights learn. Every row is evaluated again after a change.

The closing animation illustrates how larger networks can recognize handwriting, transcribe speech and translate text. The working circuit here solves exclusive OR.

To tell the story yourself, press **⌘R**, turn **Narration** from **1** to **0** and play the lesson again. The mint signal follows the same path. Set **Narration** back to **1** to hear the voice again.

## Make it yours

Reset and teach B first. Can you get all four dots green in just two presses of Teach? Which switch needs to be on each time?

[Regression case](regression.json)

**Credits and reuse** · Revivission Studio made this sample with AI assistance. The drawings and sounds are native Flux graphics and synthesis, with narration by Savannah, a stock [Zonos3-Mini](https://github.com/Zyphra/ZONOS3-Mini) voice. You can use, remix and share the sample under the terms in **Help → Sample License** in Flux.
