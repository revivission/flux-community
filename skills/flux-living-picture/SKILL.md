---
name: flux-living-picture
description: Turn a still image into an editable Revivission Flux scene. Use for selective motion, atmosphere, moving a cutout over a clean background or directing a camera across an illustration while preserving fixed landmarks.
---

# Bring a picture to life

Start with one sentence about what should happen. “A boat reaches the lighthouse before dark” tells you which object to follow and when the crossing is over.

## Read the picture

Inspect a copy of the source at its actual aspect ratio. Mark the horizon, light source, one fixed landmark and the parts allowed to change. Confirm the destination size, duration and whether the viewer should steer or watch. If an actor will uncover missing scenery, agree on the treatment before inventing it.

Choose the least complex treatment that carries the story.

- **A little movement inside the picture.** Keep an unchanged Image Loader as the base. Send a second branch through an effect such as Ripple. Use a feathered alpha mask to restrict it to open water. Blend the result over the base. Protect the horizon, faces and masonry.
- **An object travels.** Start with an empty background and a separate transparent object. If the object is painted into the original, read [Separation and repair](references/layers.md) first. Test the empty view before animating anything.
- **A change of attention.** Frame the details that tell the story. Give the viewer time to discover each one. Apply the final camera Transform to the assembled picture so the object, reflection and shoreline stay registered.

## Keep fixed details together

Even a small shape and its Blend can each draw a full frame. When the shoreline, roofs and windows stay fixed together, combine them in one background PNG with enough detail for the closest view. Reuse that Image Loader for the base and Ripple. Save the layered artwork and keep the moving cutter, water mask and steerable light editable.

For a short edit, work on a copy. Omit scenery used only in other shots. Zero opacity can leave the whole branch running. Check the full camera move and manual controls before removing anything the viewer could reveal.

## Give the creator control

Try [Home Light](examples/home.md) for an offline example. Its picture, sea, lamp and boat are separate. The example is a starting composition for a coastal scene. For another subject, replace the geometry, mask and anchors to match the new picture.

1. Pick one playhead. Drive travel, scale and depth from a shared progress value. Give drifting water and small secondary movements a separate phase so they continue when travel ends.
2. Place a beam's pivot at the lens or a hinge at its joint. Test the near and far extremes. Keep a boat's waterline attached as it shrinks. A little roll and rise should share the swell.
3. Publish useful controls in the creator's vocabulary. Expose the motion amount and a way to turn it off. For a manual position, let the creator disable automatic travel. Label controls that interact.
4. Preserve the original. Return an editable scene and a short before, middle and after comparison. Include source credits, any repairs, the control map, replacement steps, build and render settings.

**If the picture needs sound**, wire **Time.Seconds → Expression.tick**, **Expression.Value → Threshold.Value** (Threshold 0.5), then **Threshold.Pulse → Sample Player.Trigger** (Event, Repeat 0). Start waves with `tick > 0` so a paused rewind cannot use up the recording at zero. For a bell at six seconds use `tick >= 6`. A short window can fall between frames. A held value fires once. Leave a low interval long enough to register before reusing the Threshold.

[Check the crossing](tests/crossing.md) at rest, in motion and at the end. Inspect the visible output for a second silhouette, exposed seams, a moving horizon or a light detached from its source. Report which tests ran in the renderer and which ran in the live app.

For live use, compare the busiest stretch before and after the edit. Run Editor’s Play mode and the fresh pack in Player one at a time on the same Mac. Match output size and Adaptive resolution settings. Record the displayed width and fps once playback settles. Check steering, light timing and restart.
