# Two qubits · How quantum computers work

**[Inside the Machine](https://revivission.github.io/flux-community/library/#inside-the-machine) · 04** · [All demos](../README.md)

One extra gate turns 64 readings of 00 into 64 readings of 10. Why do the odds stay the same when you add it? Watch the arrow beside 10.

![H on A followed by CNOT. Only 00 and 11 have a chance, and 64 runs split into 29 and 35.](preview.jpg)

Expect moving arrows, changing numbers, speech and short clicks. Start with the volume low. The scene plays offline on a Mac with Flux. All media are embedded. Use a mouse or trackpad. No camera, microphone, account or quantum hardware is required. The recording needs reader build 26 or later. Tested with the Flux Editor and Player command-line tools in 1.8 beta 6 (build 32). Live pointer testing used Player 1.8 beta 3 (build 29).

[Play in Flux Player](https://github.com/revivission/flux-community/releases/download/library-4/two-qubits.fluxpack) · [Download the editable scene (ZIP)](https://github.com/revivission/flux-community/releases/download/library-4/two-qubits.flux.zip)

## First play

Open the pack in Flux Player. To edit, unzip the scene and open a copy of `two-qubits.flux` in Flux Editor’s **Play** mode. Choose **Sound → Enable audio**, then **Play the lesson**.

Read A first and B second. Watch the first H split the gold bars between 00 and 10. Can you guess which result will appear next?

At 4:05 the circuit is yours. The two bits always match. Try **X on B**, then **Run 64**. How many times did the two bits agree?

Choose **Open the lab** at the menu to start with an empty circuit and no narration. **Reset** clears the gates and restarts the repeatable sequence of draws. **Undo** removes one gate. Editing clears the counts. **⌘P** pauses or resumes and **⌘R** returns to the menu.

## Change one thing

1. Open the lab. Press **H on A** twice and choose **Run 64**. Every result is 00.
2. Choose **Undo** once. Press **Z on A**. The arrow beside 10 reverses. The gold bars still show equal chances for 00 and 10.
3. Press **H on A** again, then **Run 64**. Every result is now 10. Reset and try the first pair of H gates again to recover 00.

The arrows show signed amplitudes. Squaring them gives the gold probabilities. Z changes a sign, so the squares stay the same. The last H adds and subtracts the amplitudes. The sign decides which result cancels out.

The green counts come from measuring freshly prepared pairs. A single run and a batch of 64 use the same ideal simulator. Each circuit holds up to six gates. The chemistry example in the lesson illustrates why scientists study larger systems.

To read the lesson yourself, rewind and move **Narration** from **1** to **0** before you start. The opening picture stays the same and the voice falls silent. Set **Narration** back to **1** and restart the lesson to hear Savannah again.

## Make it yours

Can you give all four pairs equal chances? Start with H on A. Compare adding H on B with adding CNOT instead. Which circuit lets you predict B once you know A?

[Regression case](regression.json)

**Credits and reuse** · Revivission Studio created the lesson with AI assistance. Flux draws the circuit, calculates the probabilities and synthesizes the clicks. Savannah is a stock [Zonos3-Mini](https://github.com/Zyphra/ZONOS3-Mini) voice. You can use, remix and share the sample under **Help → Sample License** in Flux.
