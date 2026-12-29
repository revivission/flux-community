# Countdown field test

[Read the development report](https://revivission.github.io/flux-community/countdown/) · [Choose a test](README.md) · [Record observations](report.md)

**Start with About in each app.** On Build 29, try the [Piano Rain check](build-29.md#quick-check) or [review one change](maestro.md#review-one-change) with the built-in example. Both work without the concert files. CD-01 also works on beta 2. For 26, use the [build 26 plan](build-26.md). Use matching Build 29 apps for the other checks below. Skip any case whose setup you do not have. This page supplies no project files or media.

Work on copies and save to new names. Use low volume. Follow the [setup and stop conditions](README.md#before-you-start). Keep projects, proposals and private results in your group. Record what you see and hear separately for Editor, the local CLI and Player. A rendered movie cannot establish how live playback feels.

## CD-01 · Can you change one thing and get back? · 5 minutes

Pick a familiar composition with two moving parts. Decide which should change. Record the time and original value. Adjust one control, play across the moment and restore the value. Reopen a saved copy. Did the second element, sound or timing change? Did you need help finding the control? If an agent helped, could you keep editing the result yourself?

If you already have the short rehearsal, compare Gold wingbeat at 1 and 0 at 31.7 seconds. Check the eight affected inputs. The gold wing should hold while the blue wing moves. Compare the right third at the same instant in both versions. It should match. Set the value back to 1.

## CD-02 · Can a person review an agent edit? · 10–15 minutes

Start with a copy of the concert and a matching proposal. You can prepare one locally with CD-03. If using an approved agent, share only a permitted starting copy with Gold windows at 1. Ask it to delay the blue answer by one second while preserving arrival, trail, crossing and music. Keep private test materials away from external services. In the open composition set Gold windows to 0.6 before reviewing the result.

1. In Editor choose **Edit → Review Proposed Changes…** and open the proposal JSON. Enter 149 seconds and choose **Compare**. Both stills are silent. A late frame may take several minutes to simulate from the start. The proposed lead should still be waiting. Check that the windows match in both views.
2. Reject. Check that the brightness stays at 0.6 and the lead still leaves at 2:28. Reopen the proposal, accept it and play from before the crossing.
3. Expect the lead to leave at 2:29 and meet the old path at 2:34. Watch the separate crossing at 2:33.8. The final trail lights should converge by about 2:36.2. Listen across the beat. Which version feels right?
4. Undo once. Only the delay edit should disappear. Redo, save a new copy and reopen. Set Blue reply delay to 0. Check the original motion, dimmed windows and both delay connections.
5. Separately, change the timing formula or its incoming cable in a starting copy and review the original proposal. Expect a conflict that explains how to proceed. Confirm the current edit survives.

## CD-03 · Can both tools deliver the same result? · 15 minutes

On an identical starting copy in Editor, add a delay variable to the departure term on both the lead and path Expressions. Keep every other output. Connect one Number to both new inputs. Publish Value through the Stage as Blue reply delay and set it to 1. Retain the trail’s existing lag.

In the CLI, use the copy’s own IDs from `flux inspect scene.flux --graph`. Run `flux maestro` for the JSON format. Here and in CD-04, `flux` means the [bundled executable](maestro.md#prepare-a-folder) from the matching app. Replace `flux` with `"$flux_cli"` if you followed the Terminal setup. Use two expression operations and one addControl with both targets. In a private working folder run the following commands with an unused output name each time.

```sh
flux propose scene.flux --changes changes.json --output proposal.json
flux apply scene.flux --proposal proposal.json --output comparison.flux
flux edit comparison.flux --set "Blue reply delay=0" --output reset.flux
```

Check timings, connections and the untouched music against CD-02. Report any step that required manually rewriting the project file.

## CD-04 · Does the music survive more lights? · Allow time for rendering

Use the paired short scenes if supplied. Hold the master, resolution, time and frame rate constant. Compare the first 0.9 seconds at 192 × 108 and 30 fps with stereo review. Both should sound alike. Compare the raw PCM hashes. Report any MIDI warning separately from audible sample playback.

For the concert, use a fresh folder with a working copy named `concert.flux`. Leave all four output names unused. The shell redirects below can overwrite reports. Export from zero for 320 seconds and compare with a 10-second excerpt starting at 295 seconds. Use the same resolution and 30 fps. Both commands simulate from zero, so the excerpt can also take several minutes.

```sh
flux render concert.flux --format stereo --review --time 0 --duration 320 --width 192 --height 108 --fps 30 --output whole.mov > whole.json
flux render concert.flux --format stereo --review --time 295 --duration 10 --width 192 --height 108 --fps 30 --output midnight.mov > midnight.json
```

If the original shows a MIDI recovery warning, [read the warning and check the save requirement](build-29.md#midi-imports). The score drives lighting independently of the recorded orchestra. Sound alone cannot confirm the notes arrived. Watch the meters by the piano roll. The rest at 4:57.5 should be quiet. At 5:00 look for the chord and a new flash. With a verified corrected score the meter warning should clear.

Check the eight player starts and compare the raw picture and stereo hashes for frames 8850–9149 inclusive in stereo.frameHashes. Listen for five seconds of intended quiet, then the chord at 5:00. Check both wings. Repeat at the intended display size for a visual judgment. Record the settings. Do not use the separately assembled screening movie as the audio reference.

## CD-05 · Can you recover from an export warning? · 5–10 minutes

On a stress copy, increase a nested visual pattern count until detail is reduced. Expect a usable export. Find the first affected patch and time in the queue or CLI diagnostics. Can you tell what was lost and how to fix it? Reduce the count and retry under a new name. With a supplied critical timing case, expect the export to stop and leave earlier files intact. Record the exact message.

## CD-06 · Do titles travel? · 10 minutes

In a disposable Editor composition, connect **Text → Image** to **Render**. Type **2027** on Text. Now feed the same words from one Text Input to two Text patches. Try a second line. On one title change Font, Style, Alignment, Letter Spacing and Line Spacing. Check the viewer updates immediately. Swap which Text image feeds Render to compare the two treatments. The other should keep its original formatting. Compare outline alone, shadow alone and both on transparency, then add Bloom or a mask.

Connect the styled title to Render. Formatted titles require build 27 or later. Choose Save As… with a fresh name, cancel the notice and check that no file appeared. Retry and save. Reopen, export a fresh pack and play it in a matching Player. Compare the edges and spacing with Editor. Check an old unstyled title and Text Emitter lettering too. Only if you already have an earlier reader, try opening a disposable styled copy there. It should refuse the file. The oldest versions may show a generic error. Do not resave.

## What to send back

Use the [report form](report.md). Include case number, app and About build, machine, output route, time, expected and observed behavior, and how often it happened. Note the first confusing step, any help given and what got you moving again. Mark a case skipped or blocked if you could not run it. Keep private feedback and test media off public issues.
