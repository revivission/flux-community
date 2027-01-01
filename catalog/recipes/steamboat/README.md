# Steamboat

Revivission Studio · A painted-glass cast for Flux

Extract the folder, then open **index.html** to browse the collection offline. Choose **Player** for a silent six-second loop. Leave playback running, scroll below Media Inputs and set **Perform** to **0** to take over the gestures. Set it back to **1** or press **⌘R** to start over. **⌘P** pauses playback.

## Cast

Each folder contains a transparent manual Stage, an editable rehearsal, its matching Player pack and a preview. In Flux Editor, add a Stage patch, choose **Load .flux…** and load the short filename. Connect **Art** through Transform Image to a normal Blend over the set. Use the output named **Art** for transparency. Give the controls values from 0 to 1. The host embeds a snapshot, so reload the Stage to pick up later drawing changes.

- [Little Whistle](cast/little-whistle/little-whistle.flux) · Set Puff to 0. Try Pull and Squash at 1 together, then release them and raise Puff. Bow pivots at the pipe’s foot.
- [Bones](cast/bones/bones.flux) · Set Step to 0.5 for the tuck, then 1 for the kick. Rock the torso to balance. Let Nod trail a little and open Jaw on the beat.
- [Bones Apart](cast/bones-apart/bones-apart.flux) · Scrub Action from 0 to 1 for the complete gag. At 0.45 the bones are airborne. At 0.63 sweep Track to carry the head across the front glass. **Body** and **Head** let you put a prop between them. Use that pair instead of drawing **Art** again. Both performances have clear gaps between the ribs.
- [Willie at the Wheel](cast/willie/willie.flux) · Helm turns Willie and the wheel together. The hands stay on their grips. Try Nod and Cap near 0.5, then raise Cap and move Face toward 0.75 for the wink. The wheel support is a separate layer.

## Build a different shot

Open [Glass deck](glass/glass-deck.flux) in Editor. Set Perform to 0, Depth to 0 and move Travel. Repeat at Depth 1. The distant bank slides slowly in one direction. The foreground rope moves faster in the other. The deck and the actor hold their marks.

All PNGs use a common 1600 × 900 drawing area. The riverbank is opaque. The deck and props have clear areas. Print grain is translucent. The template shows how the bank and ropes extend beyond the frame. For a new actor, replace the Bones Stage and reconnect Art and the new controls. Keep the background on the Blend base. These are separate flat drawings, with no meshes.

1. [Riverbank](glass/riverbank.png) behind the deck.
2. [Deck](glass/deck.png) and the optional [wheel support](glass/wheel-support.png) behind the performer.
3. The performer, then the [canopy and bell](glass/canopy.png) and [moorings](glass/moorings.png).
4. [Print grain](glass/print-grain.png) over the finished frame if desired.

## Effects

Start quietly. The whistle blast and clatter have sharp attacks. Each WAV is a separate mono, 48 kHz floating-point clip with the timing of the original effect. The stage files themselves are silent. There is no score or recorded voice in this kit.

- Wheel and hat · [easy steering](effects/wheel-easy.wav), [tight axle](effects/wheel-tight.wav), [swing back](effects/wheel-back.wav), [stop](effects/wheel-stop.wav), [cap pop](effects/cap-pop.wav)
- Little Whistle · [sputter](effects/valve-sputter.wav), [intake](effects/steam-intake.wav), [blast](effects/whistle-blast.wav), [last peep](effects/whistle-peep.wav)
- Bones · [scatter](effects/bones-scatter.wav), [reassembly](effects/bones-rejoin.wav)

## Credits and use

Revivission Studio created these new drawings, performances and synthesized effects with AI assistance. The visual references were *Steamboat Willie* (1928) and *The Skeleton Dance* (1929). This kit contains no source film frames or soundtrack. See the [combined scene and credits](https://github.com/revivission/flux-community/tree/main/demos/steamboat) and **Help → Sample License** in Flux for sample reuse terms. Keep the credits with the collection.

Reviewed with the isolated Flux Editor and Player 1.8 beta 8 command-line tools for Mac, build 34. The manual Stages in the kit have no microphone or camera inputs. The Community publisher adds optional Voice to a separate copy.
