# The Next Word · How an LLM works

**[Inside the Machine](https://revivission.github.io/flux-community/library/#inside-the-machine) · 03** · [All demos](../README.md)

“In the cave the bat …” What word came to mind? Swap *cave* for *stadium* and watch the same network change its mind.

![In the park the bat … The model gives flew 55%, hit 23% and broke 19%.](preview.jpg)

Small dots move along the connections and a lamp lights up. Start with the volume low for narration and soft clicks. The scene plays offline on a Mac with Flux. All media are embedded. Use a mouse or trackpad. No camera, microphone, model download or paid service is required. The recording needs reader build 26 or later. We tested the scene and reopened pack with the Flux Editor and Player command-line tools in 1.8 beta 5 (build 31). Live app playback and speaker output remain unverified.

[Play in Flux Player](https://github.com/revivission/flux-community/releases/download/library-2/next-word.fluxpack) · [Download the editable scene (ZIP)](https://github.com/revivission/flux-community/releases/download/library-2/next-word.flux.zip)

## First play

Open the pack directly in Flux Player. To edit, unzip the archive and open a copy of `next-word.flux` in Flux Editor’s **Play** mode. Choose **Sound → Enable audio**, then **Play the lesson**.

Guess the next word in “In the cave the bat …” and see how the model ranks your guess. What happens if you move the bat to a stadium?

The controls appear at 4:30. Press **Setting** once to try the attic, then **Top choice**. Try **Again** and **Sample**. Did you get the same word?

**Open the lab** starts immediately in the cave. Press **Reset** for the original prompt, temperature and sequence of draws. **⌘P** pauses or resumes. **⌘R** returns to the menu.

## Change one thing

1. Open the lab or reset. Press **Setting** twice to reach the park. At temperature 1.0, “flew” leads with about 55%.
2. Press **Temperature** once. At 1.7 the odds spread out and “flew” drops to 40%. Press it again for 0.6. The favorite climbs to 71%.
3. Press once more to return to 1.0. The original odds come back. The words and trained weights stayed fixed.

This miniature transformer learned from 152 short sentences, counting repeats. The mint bars show how much attention the last position gives each of five tokens. The model computes all 24 next-token probabilities in Flux. You see the top three, rounded. **Top choice** takes the favorite. **Sample** draws from the full distribution. Each new token becomes part of the next input. A period or four tokens ends the run.

The training sequence replays measurements from the original training run. The meeting reminder illustrates what a larger model can do.

To tell the story yourself, press **⌘R**, turn **Narration** from **1** to **0** and play the lesson again. The same prompt appears. Set **Narration** back to **1** to hear the voice again.

## Make it yours

Tap a word on any of the five input cards to change it. Try to make “hit” outrank “flew” by changing just one word. What happens to the attention bars under the cards?

[Regression case](regression.json)

**Credits and reuse** · Revivission Studio created this sample with AI assistance. The artwork and control sounds are native Flux graphics and synthesis. Savannah is a stock [Zonos3-Mini](https://github.com/Zyphra/ZONOS3-Mini) voice. You can use, remix and share the sample under **Help → Sample License** in Flux.
