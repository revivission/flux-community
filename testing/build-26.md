# Build 26 field test

[All sessions](README.md) · [Copy the report](report.md) · [Testing build 25?](build-25.md)

Use this plan if you received **Flux 1.8.0 (26)** for Mac. There are no downloads here. Keep the apps, projects and results in your private test group. On another version, use the [every-build checks](README.md#ten-minute-check).

**Observer first.** For an uncoached attempt, verify the apps yourself, then give the [first-use prompt](first-use.md) or the [agent discovery prompt](maestro.md#first-attempt) before showing anyone this page.

## Start with both apps

1. Follow the [setup and stop conditions](README.md#before-you-start). Keep 25 and its work intact. **The ZIP names can match earlier builds.** Use a separate folder for 26. In Terminal in that folder run `shasum -a 256 -c SHA256SUMS` with the matching checksum file. Expect two OKs. Save your work, quit earlier copies and expand both ZIPs here in Finder. Cancel any replacement.
2. Open each app directly. Check the role and **About → 1.8.0 (26)**. Stop on a mismatch or macOS block. Leave security settings intact. Open test copies from within the intended app. A double-click can launch a different build.
3. Run [BAS-01 through BAS-06](README.md#ten-minute-check) where applicable, including Afterglow, the Editor-to-Player pack, offline relaunch and reopening older files. Count each check once. A private build may be ahead of the public version. No download or update is needed.

**Short pass · about 15 minutes.** Do the basics and [STOP-01](#stop-and-resume) in both apps. Add [MIC-01](#microphone) only with consent. Record Editor and Player separately, even on the same Mac. Mark anything you did not try **Skipped**.

## Pick a longer session

| Time | App and case | What only the tester can tell us |
| --- | --- | --- |
| 5–10 min per app | [Both · MIC-01 and MIC-02](#microphone) | Did you know when the Mac was listening and how to stop it? |
| 15–25 min | [Editor to Player · AUD-03](#a-long-recording) | Did the first sound feel late? Did the recording play through the old limit? |
| 5–10 min | [Editor · AUD-04](#switch-decks) | Could you trust the next cue while the other deck was sounding? |
| 5–10 min | [Editor · EDT-03](controls.md#edt-03--keep-a-busy-canvas-readable) and [MED-05](media.md#med-05--a-movie-goes-offline) | Did the canvas stay under your hand when the display or drive changed? |
| 10–15 min | [Editor · SAVE-06](saving.md#save-06--cancel-a-copy-and-resume-a-batch) | Could you tell what would be cancelled, restarted or kept? |
| 5 min | [Editor export · SHOW-02](rehearsal.md#show-02--local-standalone-on-the-intended-display) | Could you tell a standalone piece from the installed Player? |
| 10–15 min | [Either bundled tool · MAE-05](maestro.md#mae-05--compare-an-excerpt-by-ear-and-eye) | Does a cut preserve the musical entrance and the visual trail? |

For a longer rehearsal, repeat a [known long render](build-25.md#repeat-a-long-render) at its original settings, a [cue prediction](build-25.md#predict-a-cue) or an [interrupted recording](rehearsal.md#show-04--interrupted-stereo-recording). Use the **26** tools throughout. Keep preview and full-run observations separate.

## Stop and resume

**STOP-01 · Both apps.** Use a familiar, non-flashing moving piece, such as Piano Rain. Start silently. If comfortable, enable local audio at low volume. During motion, press **⇧⌘.** with a panel in front. Watch the last picture and listen for a lingering note. If audio stayed off, skip the silence check. The local preview should go black promptly, sound should stop and any active performance outputs should close. Record external displays only if already in an approved rehearsal setup.

Choose **Resume**. Playback should return locally with connections still off. Check **Privacy & Connections**. Switch between two visually distinct examples. Look for the previous picture or thumbnail coming back. If a renderer error occurs naturally, try Stop during recovery and note any delay or unexpected restart. Never force a crash. Report the normal stop and recovery separately. If no error occurred, mark recovery skipped.

## Microphone

**MIC-01 · Optional, both apps separately.** Only in a quiet place with everyone’s consent. Keep speaker output off, streaming off and other mic apps closed. Do not record anyone. Use a normal launch, then **File → Examples… → Pulse** in Play. Before clicking anything, say whether the app is listening and what tells you. Expect **Mic off**.

1. Click **Mic off**. If macOS asks, try denying access. Can you find the explanation in **Sources** and keep playing without capture? If permission was already set, record its state and skip the prompt check. Do not reset permissions to provoke it.
2. Only if you want to allow this test, use **System Settings → Privacy & Security → Microphone** for this app if needed. Relaunch if asked and enable the mic explicitly. Tap a finger near the mic, then pause. Compare the meter, wave and macOS input indicator. Was the intended input used? Could you feel the delay?
3. Press **⇧⌘.** while the meter is moving. Look for capture to end. Resume and switch pieces. The mic must stay off until you enable it again. Stop testing on unexplained capture. Restore your previous permission choice when finished.

**MIC-02 · Optional external input.** In a separate run, select a familiar external mic, enable it in Pulse and confirm it responds. Disconnect only that test input when safe. Watch the status and meter. Did another mic start listening without your approval? Reconnect and wait. Expect capture to remain off until an explicit retry. Record whether you could recover without guessing. End with Stop Everything.

## A long recording

**AUD-03 · Editor to Player.** Use a local, nonpersonal recording you may embed, longer than 80 seconds and no more than five minutes. Pick one with recognizable sounds near the beginning, on either side of 80 seconds and near the end. Note those landmarks first. Leave the mic off. Use low output and fresh filenames.

1. In Editor open **Bonfire**. Choose **Free**, enable audio in **Sound**, focus Pad (⇧⌘T) and tap **Q** once for Ember. Avoid holding or adding a second touch. Remember the original sound.
2. In Edit (⌘E from Play), select the **Ember** Sample Player. Use **Inspector → Load audio…**. Try **Cancel** while loading, then check the original hit. If loading finished first, mark cancellation skipped. Retry if needed. The patch may now show the filename. Did you know when it was ready?
3. Save a fresh `.flux` and use **File → Export Flux Pack…**. Before accepting each notice, say who you think can open the copy. Samples over 80 seconds require build 26 or later, even inside a Stage. Keep an older compatible original. Check that the warning helps you choose the right file.
4. Reopen the project in Editor and the pack via **File → Open Pack or Loop…** in Player. Use one app at a time. If a second Mac already has 26, try the pack there without the original recording. Enable audio in **Sound** at low volume. In Free, tap Q once. Listen through 80 seconds and to the end at normal rate. Compare the first response, gaps, repeats and cutoff with your landmarks.
5. Back in Editor on a copy, try **Start 0.8**, **End 1**, **Rate 0.5**. Trigger again. Does the last fifth begin where expected and play more slowly? Stop before changing setups.

**Optional older reader.** Only if you already have build 25, quit 26 first. Verify About. Open a disposable copy of the long project in Editor 25 and the long pack in Player 25. Expect a build 26 requirement at open. An ordinary short-sample control should still open. Do not resave. Quit 25 and recheck the build before continuing.

## Switch decks

**AUD-04 · Editor, optional Show.** With a disposable two-cue show and low volume, try a familiar transition with the same long recording on both decks. Repeat with different recordings. Trigger each part as rehearsed. Listen for a delayed first hit, a dropout in the other part or a click during the transition. Note which cue and deck were live. If a playback memory warning appears naturally, can you explain the limit across both decks and decide what to shorten before retrying? Do not exhaust memory to force a warning.

**What automation can check** · File boundaries, sample counts, memory use, failure paths and cleared pixels. We need your observations of onset, hesitation, display behavior and whether the prompts let you make a safe choice. [Record the results](report.md#build-26-observations).
