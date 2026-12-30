# One More Touch

You and the Mimic take turns shaping the same piece of clay. Your strokes are amber. The Mimic answers in turquoise. Keep the bead between the two brass marks for five exchanges.

**Tested on Flux 1.8 beta 3 (build 25).** Compatibility with [public beta 2 (build 22)](https://github.com/revivission/flux-community/releases/tag/v1.8.0-beta.2) is unverified. Use a mouse or trackpad. The scene is silent, runs offline and needs no camera, microphone or extra media.

[Player pack](https://github.com/revivission/flux-community/releases/download/library-2/one-more-touch.fluxpack) · [Editable scene](https://github.com/revivission/flux-community/releases/download/library-2/one-more-touch.flux) · [All demos](../README.md)

Open the pack in Flux Player or a copy of the scene in Flux Editor.

## Your first turn

1. Leave **Takes** on **Live**. If paused, press **⌘P**. Halfway up the picture, press and hold about an eighth of the picture’s width to the right of the stem. Give the clay about a second to reach you.
2. Let go. Watch the bead underneath the sculpture as the turquoise answer grows. Wait for **Your turn**.
3. This time, drag slowly from the middle of the stem and curl back toward it. Watch how much of the hook comes back in the reply. On the third turn, leave yourself a little extra room.

The dots at the top fill in pairs. If the sculpture tips or you want another go, press **⌘R** to restart. **⌘P** pauses and resumes the scene.

![Canopy after five turns. The sculpture is still standing and the bead is almost centered.](preview.jpg)

## Replay a take and change the light

Select a take in **Takes** and restart. Try **Canopy** for a full duet, **Overreach** for a fall on the human turn or **Accomplice** to see the Mimic tip the piece on its third reply. Choose **Live** and restart to sculpt again.

**Try a lighting change.** In a copy of the editable scene, play **Canopy** and look at the first pair of curls about five seconds in. In Edit, find the Bloom patch named **Rock 204 aura**. Raise **Intensity** from **0.22** to **1**. Restart the same take. The light spreads beyond the edges of the clay. Compare the bead’s position at the same moment. Set Intensity back to **0.22** to restore the original glow.

## How the Mimic answers

When you lift, Value Historian patches hold eight points along your stroke. Flux draws a shorter curve from a different spot on the stem. It mirrors your direction on four turns. On the third turn it follows you, so a pull that looked safe can tip the piece.

The bead shows an estimate of where the weight sits over the foot. Flux checks it at release and again when the reply ends. Everything runs in the scene using native patches.

## What we tried

Sustained presses completed five exchanges in Player and restart cleared the sculpture. A few presses landed off target. We checked continuous drags and Full Pad input with recorded takes, and the lighting edit with the Editor command-line tool. Physical trackpad precision still needs a human trial.

[Share what happened](https://github.com/revivission/flux-community/discussions) · Did the reply feel like your gesture? Include your app, build and input device.

**Credits and reuse** · Revivission Studio created this example with AI-assisted scripting. The still comes from the Canopy take. See **Help → Sample License** in Flux for the terms covering the community example, including remixing and sharing.
