# Which copy did Flux keep?

[Build 25 sessions](build-25.md) · [Setup and stop conditions](README.md#before-you-start) · [Report](report.md) · Allow 5–15 minutes per case

Use a new local folder, disposable projects and unused output names. Close other work safely first. Stop if an original could be replaced. Never force quit, fill a drive, change permissions or disconnect hardware to provoke an error. If an operation ends before you can test the overlap, record what finished and mark the overlap **Skipped**.

## SAVE-01 · A file moves while you edit

**Editor.** In Mercury, switch to Edit, set **Waves** in Controls and save a new composition. Write down that value. Change it again in Edit without saving. In Finder rename **only this test file**, leaving the document open.

Press ⌘S. Expect Flux to flag the changed destination and leave the edits available. Can you tell what is on disk and what is still in memory? Use **File → Save As…** with a third, unused name. Close and reopen the two files separately. The renamed file should retain the first value and the new file the second. Report a silent write, lost edit or confusing recovery prompt. An optional repeat with a show can use a changed cue name.

## SAVE-02 · Find yesterday’s look

**Editor.** Make a recognizable change in Edit. Leave it unsaved for several seconds, then find **File → Examples… → Versions**. Star that draft. Can you identify it from the names and times? Check the total size and use **Show in Finder** without moving or deleting anything.

Make a contrasting edit. Save that version under a fresh name and relaunch normally. Find the starred version, open it and use **Save As…** to keep an independent project. Compare both projects. Did the star survive? Could you explain the difference between protecting a recovery copy and saving a project? If no draft appears, note the wait and whether you were changing a temporary Play control.

## SAVE-03 · Keep editing during a pack export

**Editor → Player.** In a disposable composition, choose an obvious saved setting in Edit and write it down. Choose **File → Export Flux Pack…**. Review any media list before approving. Watch for **Preparing** and then **Saving**. Only after Saving starts, try changing that setting and moving around the canvas. Notice when the interface responds and what tells you the export finished.

Save the later edit separately. In Player choose **File → Open Pack or Loop…** and open the pack offline. Compare the initial setting with your notes. The pack should contain the approved version and Editor should keep the later change. An edit during Preparing may require another review. Record which phase you saw, any lost input and whether the pack matched your prediction.

## SAVE-04 · Close during a live GIF

**Both apps, separately.** Play Afterglow. Choose **File → Export GIF or Sticker…**, select **Animation**, **Live take** and **6 s**, then **Record…** to a fresh name. While **Recording GIF** or **Exporting GIF** is visible, try ⌘W once.

The app should stay open and explain how to wait or cancel. Let it finish. Check the silent GIF in a viewer outside Flux, then close normally. Could you tell whether closing was postponed, the recording was cancelled or the file was saved? With only disposable work open, repeat with ⌘Q in a separate run. Record the shortcut and phase for each attempt. If a save fails naturally, keep the app open and look for a way to save the take under a different name.

## SAVE-05 · Return to a queued movie

**Editor, optional.** Use a copy with several stored cards, such as the [road exercise](maestro.md#choose-and-revise). Start with an empty render queue. Open **View → Variation Studio**, choose one recognizable stored card and note its appearance. In Export choose **Selected**, **MOVIE**, a modest resolution and a few seconds. Choose **Queue 1 export…** and an empty folder.

Use **Play** at the top left to leave the Studio. Keep Editor running. Return to **View → Variation Studio → Export** and find **Render queue**. Can you tell what continued, what finished and where to find it? Play the silent movie and compare it with the stored card. A saved revision can differ from that card. If practical, try **Pause → Resume** on a second test export into another empty folder. Resume starts that item from the beginning. Is the restart clear, and is there just one complete output for that run?

**Optional media check.** If you have a disposable variation project with a linked photo folder, repeat with a card showing a distinctive image. Keep the source connected. Compare the movie with the card preview. Check for an unexpected replacement picture, blank frame or a confusing request for permission. Use [the media session](media.md) for moving a collection.

**What automation can check** · File identity, version retention, export contents, interrupted writes and queue state. Humans can report a moment of hesitation, a misleading progress indication or the exact interaction that seemed to lose work.
