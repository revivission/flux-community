# Pictures and moving a project

[All sessions](README.md) · 15–25 minutes per picture route or 5–10 minutes for a linked movie · Editor, then Player

Read the [setup and stop conditions](README.md#before-you-start). These cases need builds with the features named below. Start with copies of small, nonpersonal images. Make the subjects, silhouettes and colors easy to distinguish, even as particles. Give them short names such as **A** (red circle), **B** (blue stripes), **C** (yellow star), **D** (green tree) and **X** (white cross). Use an empty destination. Never move the only copy of a file.

## Route 1 · Transfer without the source drive

**MED-01 · Review before copying** · Make a folder with A and B. In a new Editor composition, connect **Image Folder → Render**, select **Choose Folder…** and choose that folder. Try **Index** 1 and 2, **Next**, Reverse and Shuffle. Return to filename order. Save a test project. Add C to the source folder in Finder without refreshing the selection.

1. Choose **File → Collect Media…**, select the destination and choose **Collect Media**. Before proceeding, say aloud which originals you think someone else will receive and whether they could see location information. Can you find the names, count and size?
2. Expect A and B only. Choose **Cancel**. Verify no collection appeared and the project still plays. Stop and report any unexpected copy.
3. Repeat and choose **Include Photos** only after checking the list. Inspect the new **- Collected** folder in Finder. Expect a project and `Media/Photos-1` with A and B. The unreviewed C must stay behind. Does the confirmation make that distinction clear?
4. In the original, choose **Refresh**, then **File → Collect Media…** again. Verify C now appears in the review. Cancel this time. In a separate test copy, replace a selected photo with a different image using the same name. Collection should stop without a partial result. Record whether the message suggests a safe next step.

**MED-02 · A second Mac** · Transfer the entire first collection, with its Media folder, to a Mac that cannot reach the originals. Alternatively close the test documents, rename the disposable source folder and move the collection to another location. Record which test you ran.

- Open the collected project in an Editor that supports collected photo folders. Expect to approve access again. In **Image Folder → Relink…**, try Cancel, then try a folder with the same names and different pictures. Neither action should silently substitute them.
- Choose **Relink…**, select the matching `Media/Photos-1` and confirm **Relink**. Step through A and B. Save, quit and reopen. Expect another approval for linked photos. Could you tell the difference between granting access to the saved selection and starting a new list?
- For the physical-drive check, use a test volume after all writes finish. Eject normally in Finder and respect any refusal. Try a different index. A held frame is possible. Is the offline warning visible long enough to understand? Reconnect, relink and verify the next picture changes. Record how long the last picture stayed and what you thought it meant.

**MED-03 · Nested Stage and show** · In a fresh copy, group the Image Folder patch into a Stage with ⌘G while keeping its path to Render. Confirm the picture still appears. Use **Make Show** to put the piece into a cue. Save a test show, collect it and repeat the move with this new folder. Open the collected show. In **Media**, use **Relink…** beside the cue’s numbered photo folder. If available, repeat with two cues using different folders that contain identical filenames. Does the panel make the right cue clear? Check both pictures and listen for interruptions on an unaffected deck.

**MED-04 · Pack instead of a folder** · Back in an approved composition, set **Index** to the desired starting photo and restart. Next only advances live playback. Choose **File → Export Flux Pack…**. Decline once, then repeat and approve only the intended list. Open the new pack in Player on the second Mac without the source folder. Expect the saved picture without a relink. Could you explain to a collaborator which copy contains originals, and which needs the Media folder beside it?

**What automation can check** · Selection, contents, digests, cancellation, reopen, moved paths and rejected substitutions. It cannot judge whether consent made sense, a held frame looked like success or the operator could recover during a cue.

## Route 2 · Which picture changed?

**IMG-01 · One Stage** · In **File → New Composition**, add **Chrysalis** from the Edit library’s Saved tab. Wire its output to Render. Use two Image Loaders for A and B. Open Pad (⇧⌘T), keep the pointer over it and slide one finger across Touch Morph. Hold at each edge and halfway. Compare the shape as well as the color.

| Connected to Chrysalis | Left edge | Right edge |
| --- | --- | --- |
| Neither | Lotus | Morpho |
| A to Image 1 | A | Morpho |
| B to Image 2 only | Lotus | B |
| Both | A | B |

Unplug one side while playing, undo, save and reopen. Only that side should return to its saved picture when unplugged. Repeat through **Chrysalis → Cathedral → Render** with Texture up, Spread zero and Freeze off. Does the change read correctly through the arches? If using a Cascade, switch between **Previous** and **Own source**, reorder steps and check Image 2 again.

**IMG-02 · Two Stages, one preview** · Start from the two wired inputs in IMG-01. Add a second Chrysalis with C and D. Connect the first Stage to **Media Mix → A**, the second to **B**, then **Media Mix → Render**. With **Mix** at 0 verify A/B. At 1 verify C/D. Publish Mix using the plus beside its input if you want a performance control. Save a project and export a pack with Mix at 0.

1. Open the pack in Player. Look at **Media Inputs**. Predict which picture a drop on the preview will change. Drop X once on the preview. Hold at both ends of the Pad. Expect X/B, with no Lotus or Morpho replacing a connected photo.
2. Check the second pair. Use the Mix control if present. Otherwise export a second pack from Editor with Mix at 1 and repeat the preview drop there. C/D should stay C/D. Choose the named C row in **Media Inputs** and change it to X. Expect X/D. Note ambiguous labels or an invisible change.
3. Reopen the original pack. Expect A/B again. In Editor, disconnect just the second Stage’s first cable. Expect Lotus/D there and A/B on the first. Undo once. If both Stages share a loader, changing that single source should affect both uses.

**IMG-03 · A name is already taken** · With both cables connected, double-click the first Chrysalis in Editor. Add and select an LFO. Switch from Controls to **Inspector** if needed. Use the plus beside **Frequency** to publish a numeric input as **Image 2**. Try a distinct name such as **Pulse rate**, then click the filled checkmark beside Frequency and try renaming it to **image 1**.

Expect the conflicting names to be refused. Can you tell why and recover without guessing? Return to the parent, verify both cables, sweep again, save a copy and reopen. If you have an older file with a conflict, look for **(published)** on the numeric row and check both pictures.

**What automation can check** · Source identity, preserved cables, old files, label rules and rendered endpoints. A person can spot a momentary wrong image, a convincing but incorrect blend or a label that leads them to replace the wrong photo.

[Record results](report.md) with the exact active inputs, Mix value, expected pair and observed pair. Use the letters instead of sharing pictures.

## MED-05 · A movie goes offline

**Build 26 · Editor.** Use a disposable copy of a short, distinctive local movie. In a new composition, drag it onto empty Edit canvas space. Select its movie patch. Check the linked status and inspector progress while playing. Save the test project under a fresh name before moving the movie. Keep recording, copying and export off throughout.

1. In Finder rename only the test movie. Alternatively, safely eject a dedicated test volume if Finder allows it. Never force an eject. Pan and drag while the source is missing. Give the label and inspector a few seconds to update. Does either freeze, say the file is still linked indefinitely, or leave you unsure which movie to fix? A cached frame alone cannot tell you the drive is online.
2. Restore the original name or reconnect at the same location. Watch for the status to recover without a graph edit. Note whether playback resumes or needs a separate action. Move the test copy again and use the movie card’s **… → Relink…** in Media. Choose the moved copy. Confirm the right movie, movement and progress return.
3. While the original path is still empty, reopen the project saved before the move. Keep the relinked version under another name if you want it. Could you keep using the canvas while Flux identified the problem? Relink, save under a fresh name and reopen. Record any stale warning, lost gesture or unexpected file choice.

[Report](report.md#build-26-observations) the delay you felt and what brought the correct picture back. [Return to build 26](build-26.md).
