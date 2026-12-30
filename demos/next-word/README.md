# The Next Word · How an LLM works

**Inside the Machine · 03** · [All demos](../README.md)

“In the cave the bat …” What word came to mind? Swap *cave* for *stadium* and watch the same network change its mind.

![In the park the bat … The model gives flew 55%, hit 23% and broke 19%.](preview.jpg)

[Play in Flux Player](next-word.fluxpack) · [Download the editable scene (ZIP)](next-word.flux.zip)

## Before opening

Choose **Download raw file** on GitHub. Open the pack in Flux Player on a Mac. To edit, unzip the archive and open a copy of `next-word.flux` in Flux Editor. Choose Play mode. Both editions contain the same network and embedded voice.

Use one pointer. Start with the volume low for narration and soft clicks. Small dots move along the connections and a lamp lights up. Playback is offline. No camera, microphone, model download or paid service is needed.

Tested with the Flux Editor 1.8 beta 3 command-line tools on Mac (build 29). The recording requires build 26 or later. Live Editor and Player interaction and public beta 5 (build 31) are untested.

## First minute

Choose **Sound → Enable audio** before pressing **Play the lesson**. Guess the next word, then see how the lamp from the neural network lesson connects to training on text. The controls appear at 4:30. Press **Setting** once to try the attic, then **Top choice**. Try **Again** and **Sample**. Did you get the same word?

**Open the lab** starts immediately in the cave. Press **Reset** for the original prompt, temperature and sequence of draws. **⌘P** pauses or resumes. **⌘R** returns to the menu.

## Change one thing

1. Open the lab or reset. Press **Setting** twice to reach the park. At temperature 1.0, “flew” leads with about 55%.
2. Press **Temperature** once. At 1.7 the odds spread out and “flew” drops to 40%. Press it again for 0.6. The favorite climbs to 71%.
3. Press once more to return to 1.0. The original odds come back. The words and trained weights stayed fixed.

This miniature transformer learned from 152 short sentences, counting repeats. The mint bars show how much attention the last position gives each of five tokens. The model computes all 24 next-token probabilities in Flux. You see the top three, rounded. **Top choice** takes the favorite. **Sample** draws from the full distribution. Each new token becomes part of the next input. A period or four tokens ends the run.

Tap any input card to cycle its word and clear the output. Try a sentence the model never saw. The training sequence replays measurements from the original training run. The meeting reminder illustrates what a larger model can do.

**Credits and reuse** · Revivission Studio created this sample with AI assistance. The artwork and control sounds are native Flux graphics and synthesis. Savannah is a stock [Zonos3-Mini](https://github.com/Zyphra/ZONOS3-Mini) voice. You can use, remix and share the sample under **Help → Sample License** in Flux.
