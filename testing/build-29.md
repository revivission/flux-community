# Test Flux 1.8 beta 3 · Build 29

[What changed](https://revivission.github.io/flux-community/build-29/) · [All sessions](README.md) · [Copy the report](report.md#build-29-observations)

**Can you tell when a note arrives, change when it lands and give someone else the result?** Start with Piano Rain. The short test uses the examples included in Flux. You can do it offline, without a MIDI keyboard, an agent or the countdown project.

## Quick check

**About 10 minutes.** Try the roles you have. With both apps, add the [five-minute handoff](#save-and-reopen). Keep a separate result for each. For a first-time user, give the [uncoached prompt](first-use.md) before showing these steps.

1. **BAS-01 · Verify the apps.** Use the signed Build 29 files supplied to you or a matching [official release](https://github.com/revivission/flux-community/releases). Check the [setup and stop conditions](README.md#before-you-start). You need an Apple silicon Mac with macOS 14 or later and Metal. Keep the previous apps, projects and ZIPs separate. Different builds can have identical ZIP names.
   - With both ZIPs and their matching `SHA256SUMS` in one fresh folder, type `cd` followed by a space in Terminal, drag that folder in and press Return. Run `shasum -a 256 -c SHA256SUMS`. Expect two OKs.
   - With one ZIP, type `shasum -a 256` followed by a space and drag the ZIP into Terminal. Press Return and compare the full digest to the matching line in `SHA256SUMS`.
2. Quit older copies. Expand in Finder. The ZIP starting with `Revivission-Flux-` contains Editor. Open each app directly and check **About** for **1.8.0 (29)**. Stop on a mismatch, replacement request or macOS block. Keep security settings intact.
3. **MIDI-01 · Both apps.** In **File → Examples…** open **Piano Rain**. Start silently in Play. Show the controls beside the piano roll. Press **⌘R** to restart. Watch the **File** and **Out** rows as the drops appear. Expect activity in both with no score warning. A new attack flashes briefly. Notes can stay held after the flash. Pause with **⌘P** and check that the flash clears, then resume.
4. If comfortable, choose **Sound → Enable audio** at low volume and restart. At the default **Fall** setting the opening chord sounds with the ripples about three seconds after the notes appear. Did you hear a note before the drops landed? Mark listening skipped if audio stayed off.
5. **STOP-01 · Both apps.** During motion press **⇧⌘.** (Shift-Command-period). The picture should go black and sound should stop immediately. Any active performance outputs should close. Choose **Resume**. Check that live inputs stay off. Stop testing on unexpected capture or continuing output. Quit and reopen offline. Record the [result](report.md#build-29-observations) before trying another case.

## Trace the notes

**MIDI-02 · Editor · 3 minutes.** Open a fresh Piano Rain. From Play press **⌘E**. Select **MIDI File** on the canvas. In the Inspector leave **Track** at **All** and set **Channel** to **16**. During the next phrase, watch the Notes socket and the meter.

- **File** should still receive notes. **Out** should show **Filtered** while those notes are present. A quiet instant can show **Waiting**. Drops already on screen may finish falling.
- Return **Channel** to **All**. Do new drops appear? Can you tell the difference between a filter and a rest at your usual zoom?
- For a second example, open **Orchestrion** and select a **MIDI Filter**. Compare **In** and **Out** across a phrase. Each filter passes its own part. Listen separately if you enabled audio.

## Save and reopen

**HAND-01 · Editor to Player · 5 minutes.** Start again with Piano Rain. In Editor switch to Edit mode and open **Controls → Inputs**. Note **Fall** and reduce it to about half. Restart to compare the first landing. Undo once and check the original delay. Redo the change.

1. In Editor use **File → Save As…** for a new `.flux` and **File → Export Flux Pack…** for a new `.fluxpack`. Reopen the editable copy. Are the shorter fall and original score still there?
2. In Player use **File → Open Pack or Loop…** for the new pack. Compare the first landing with the saved edit. Change **Fall** in Play, then reopen the pack. The saved value should return. If the other app is unavailable, mark only that part skipped.
3. Upgrading from an earlier build? Repeat [BAS-06](README.md#ten-minute-check) on copies. Keep old projects for rollback. Check the minimum build in any compatibility prompt before handing someone a file.

## MIDI imports

**MIDI-03 · Optional · 5 minutes.** Only use a disposable score you have permission to embed. In Piano Rain choose **Replace…** beside the piano roll. Cancel once. Check the current score still plays. Replace with the test score and check its name. In Editor, Undo should bring back the previous score with cables intact. In Player, reopen the original pack or example to end the temporary change.

- If you switch documents before a read finishes, the late result or error must leave the new selection, score and Undo history alone. If the read finished first, mark that timing check **Skipped**.
- If you encounter an unreadable file, look for an explanation and check that the previous score survives. Do not damage an original to force a warning.

**MIDI-04 · Only if a recovery warning appears.** Does the warning identify the damaged meter, the 4/4 assumption, retained notes and any uncertain markers? Check timing against a trusted reference before relying on bars or markers. A recovered file can still need correction before export.

In Editor try **Save As…** to a fresh name and cancel the build requirement. Confirm no file appeared. Save under a new name, export a new pack and check the compatibility notice for each. A composition, show or pack that depends on MIDI recovery needs **build 29 or later**, even inside a Stage. Reopen with matching apps. Older unmarked originals can lose notes silently in earlier versions. For older readers, replace the score with a verified correction on a copy and check for any other version requirements.

## Choose one more test

- [Inspect a chord](maestro.md#inspect-a-chord) or [review a proposed change](maestro.md#review-one-change) using the bundled command. Both use Piano Rain and work without a separate agent.
- Try **CD-06** in the [countdown exercises](countdown.md) to compare two title treatments and test a Player pack. No concert files needed.
- On an approved setup, try [Stop and resume](build-26.md#stop-and-resume) with a second display or [microphone recovery](build-26.md#microphone) with consent. Keep using Build 29 for both roles.

The [Skills](https://revivission.github.io/flux-community/skills/) and [experiments](https://revivission.github.io/flux-community/experiments/) pages describe future ways to share this work. These tests require neither.

Keep private tests within the agreed group. For public releases, [report a problem safely](report.md#retest-and-share). A case ID, what happened and the first confusing step are enough to start.
