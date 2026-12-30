# One More · The Turing Machine

**[Inside the Machine](https://revivission.github.io/flux-community/library/#inside-the-machine) · 01** · [All demos](../README.md)

Can you add one to eleven if you can only see one digit at a time? The gold head can. Watch what it does the second time it sees a 1.

![The head rests on the 0 in 0111. A mint light picks out the Scan rule for zero. The tape, rule card and controls are ready for input.](preview.jpg)

Start with the volume low for the narration, clicks and bell. The scene plays offline on a Mac with Flux. All media are embedded. Use a mouse or trackpad. No camera, microphone, model download or paid service is required. The recording needs reader build 26 or later. We tested the scene and reopened pack with the Flux Editor and Player command-line tools in 1.8 beta 5 (build 31). Live app playback and speaker output remain unverified.

[Download the Player pack](https://github.com/revivission/flux-community/releases/download/library-2/turing-machine.fluxpack) · [Edit the Flux scene](https://github.com/revivission/flux-community/releases/download/library-2/turing-machine.flux)

## First play

Open the pack in Flux Player or a copy of the scene in Flux Editor’s **Play** mode. Choose **Sound → Enable audio**, then **Play the lesson**.

Watch the gold head read 1011. Can you tell when the machine has finished scanning and starts carrying a 1?

The state changes at the dash, which stands for a blank. Listen for a click with each step. Two minutes in, the controls are yours.

To start there, choose **Open the lab** on the first screen. Press **Step** four times to reach the blank after 0111. Press **Run**. After nine steps in all you should see 1000. Use **Pause** in the picture to edit a running machine. **⌘P** pauses Flux itself. **⌘R** restarts the scene.

## Change one thing

Press **Restore**. Tap **Right** in the first row’s **Move** column once to change it to **Left**. An orange dot marks your edit. Press **Step** twice. The head goes left onto the blank, then tries to leave the tape. The display reads **Edge**. Press **Restore** to get the original program back.

The current state and the symbol under the head choose one row. Flux writes that row’s symbol, moves the head and remembers the new state for the next step. The same rules drive the narrated run and the lab. A theoretical Turing machine can always use more tape. This one has six visible squares.

To tell the story yourself, press **⌘R**, turn **Narration** from **1** to **0** and play the lesson again. The head follows the same tape. Set **Narration** back to **1** to hear the voice again.

## Make it yours

Set the tape to 0101, then to 0111. Before each run, predict how many squares the head will cross on its way back. Which number takes longer to increment?

[Regression case](regression.json)

**Credits and reuse** · Revivission Studio made the lesson, program and artwork with AI assistance. The narration uses Savannah, a stock [Zonos3-Mini](https://github.com/Zyphra/ZONOS3-Mini) voice. Flux draws the scene and synthesizes the mechanism and bell. You can use, remix and share this sample under the terms in **Help → Sample License** in Flux.
