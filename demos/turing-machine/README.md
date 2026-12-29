# One More · The Turing Machine

**Inside the Machine · 01** · [All demos](../README.md)

Can you add one to eleven if you can only see one digit at a time? The gold head can. Watch what it does the second time it sees a 1.

![The head rests on the 0 in 0111. A mint light picks out the Scan rule for zero. The tape, rule card and controls are ready for input.](preview.jpg)

[Download the Player pack](turing-machine.fluxpack) · [Edit the Flux scene](turing-machine.flux)

## Before opening

Choose **Download raw file** on GitHub. Both files contain all their media. Use a Mac with Flux, one pointer and optional stereo sound. Start at low volume for the narration, clicks and bell. No camera, microphone, network or external software is needed for playback.

The Flux Editor 1.8 beta 3 command-line tools (build 29) were used for packaging and rendering. The file declares a minimum reader build of 26. The public beta 5 (build 31) and complete live playback of this edition in Editor and Player are unverified.

## First minute

Open the pack in Player or a copy of the scene in Editor’s Play mode. Choose **Sound → Enable audio** before pressing **Play the lesson**. If paused, press **⌘P**. The lesson opens with the tape showing 1011. Follow the gold head to the right. The state changes at the dash, which stands for a blank. Listen for a click with each step. Two minutes in, the controls are yours.

To start there, choose **Open the lab** on the first screen. Press **Step** four times to reach the blank after 0111. Press **Run**. After nine steps in all you should see 1000. Use **Pause** in the picture to edit a running machine. **⌘P** pauses Flux itself. **⌘R** restarts the scene.

## Change one thing

Press **Restore**. Tap **Right** in the first row once to change it to **Left**. An orange dot marks your edit. Press **Step** twice. The head goes left onto the blank, then tries to leave the tape. The display reads **Edge**. Press **Restore** to get the original program back.

The current state and the symbol under the head choose one row. Flux writes that row’s symbol, moves the head and remembers the new state for the next step. The same rules drive the narrated run and the lab. A theoretical Turing machine can always use more tape. This one has six visible squares.

**Credits and reuse** · Revivission Studio made the lesson, program and artwork with AI assistance. The narration uses Savannah, a stock [Zonos3-Mini](https://github.com/Zyphra/ZONOS3-Mini) voice. Flux draws the scene and synthesizes the mechanism and bell. You can use, remix and share this sample under the terms in **Help → Sample License** in Flux.
