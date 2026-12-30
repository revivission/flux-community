# Make an actor from base patches

Try Mark first. Then use the same method to make a character of your own. These examples use [Flux Editor 1.8 beta 3](https://github.com/revivission/flux-community/releases/tag/v1.8.0-beta.3) on Mac. The [Reusable Stages guide](https://revivission.github.io/flux-community/generated/stages/) covers grouping, ports and snapshots.

## Borrow an actor in about a minute

1. Download the **Stage** file for Mark from the [cast](README.md). In a new composition add a **Stage** patch. Choose **Load .flux…** and select `mark.flux`. The rehearsal and film files include a floor and their own direction. Keep them separate.
2. Add **Gradient**, **Transform**, **Blend** and **Render**. Connect **Gradient → Blend Base**. Connect **Stage Art → Transform Image → Blend Layer**. Send **Blend Image → Render Image**. Use normal blending at full opacity. **Art** carries just the transparent actor and any attached shadows. The built-in **Image** socket includes the inner preview's backdrop.
3. Set **Look** to 0 and **Bow** to 0. Raise **Look** to 0.85. Only the right tip should rise. Try **Snag** at 0.7. Lower both, then raise **Bow**. The left tip takes the credit.
4. Duplicate the Stage and Transform. Add a second Blend above the first. Set each Transform's Scale to 0.8 and X to −0.24 or +0.24. Change only the second copy. [After you](https://github.com/revivission/flux-community/releases/download/library-2/duet.flux) is a wired example. A Stage holds a snapshot, so edits stay local to that copy.
5. To perform a gesture, connect a number cable to its input. To place it on the outer control surface instead, keep it uncabled and publish it with **+**. Disconnecting a cable brings back the saved default. Use **Export scene…** on a revised Stage to save another reusable actor. Replacing its original file on disk does not update earlier productions.

## Build a first character

[Open the seven-patch starter](https://github.com/revivission/flux-community/releases/download/library-2/peek.flux) or build it below. A good test is a shy strip of paper trying to attract attention. Keep the base planted. Rotate just its loose tip. Use two different pauses before a lift and see how the same drawing changes meaning.

| Patch | Setting or connection |
| --- | --- |
| Rectangle, body | X 0.43, Y 0.50, Width 0.14, Height 0.055. Choose a warm color. |
| Rectangle, tip | X 0.565, Y 0.50, Width 0.14, Height 0.055. Use a lighter color. Its left edge overlaps the center of the canvas. |
| Number | Start Value at 0. Publish its free Value input as **Peek**. Use 0 to 1. |
| Multiply | Number Value → A. Set B to −48. |
| Transform | Tip Image → Image. Multiply Value → Angle. Keep X and Y at 0 and Scale at 1. The inside edge turns about the center. |
| Blend | Body Image → Base. Transform Image → Layer. Normal, opacity 1. Publish the output as **Art**. |
| Render | Blend Image → Image. Keep Glow at zero for a clean inspection. |

Build this as its own composition and save it as a .flux file. Or select the actor patches in an existing graph and use **⌘G**. Leave the final Render outside the group. Double-click the Stage to edit it. Right-click a free input or any output to publish it. Check the port names before saving. Flux uses Image, Drive, Trigger, Light and Pulse on the built-in Stage interface. Choose specific names such as **Lantern** and **Wheels** for your own ports.

## Go from a hinge to Mark

Open Mark's Stage file and follow **Look**, **Snag**, **Bound** and **Bow** toward the two groups of drawing patches. The nested actor contains 46 base patches, no pictures and no clock.

- **Iterator** supplies 1,920 samples. The first **Expression** arranges 120 rows across 16 points, with a little irregularity at the edge. Both strips use the same cloth coordinates.
- **Expression** bends one strip along its length. The floor projection shifts the shadow outward with height. The face projection moves the same points up. **Instance Renderer** fills each silhouette. A second pass picks out threads.
- **Gradient**, **Noise** and **Blend** color the masks. Follow the order from lower shadow and strip to upper shadow and strip. A dark and a light test background will show any unwanted rectangle.
- The film supplies time, the shoe, light and camera. As **Snag** increases, the host shifts right by 84 design pixels times Snag. The trailing ends subtract the same distance. This is why the ends hold still while the middle strains. Change those distances together if the actor changes size.

## Direct another performance

The rehearsal uses **Time → Expression** for an automatic exercise. **Perform** at zero hands the poses to the manual sliders. At one it follows the exercise. Intermediate values mix them. In a new scene use an **Audio Follower** on an isolated performance for a collar or a beam. Let the object keep another control for listening. Try [Make objects talk](https://github.com/revivission/flux-community/tree/main/skills) for speech. No recordings are included.

For a new actor, change the actual mechanism. The kettle builds pressure and the fiddle travels along its bow. The concert instruments and the sneaker keep original illustrated parts in Image Loader patches. Each part is embedded. Open these examples to see where a painted surface saves work. Start with Mark, the fan or Wick for examples made entirely of base drawing patches.

Before sharing, load the actor on an unfamiliar background, place a second instance, test each control at 0 and 1, and play from zero. Check that the resting shape reads, neighboring actors stay still and no original stage, score, camera input or private path came along. Include your own credit and reuse terms.
