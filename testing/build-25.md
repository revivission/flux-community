# Build 25 field test

[All sessions](README.md) · [Copy the report](report.md) · Editor and Player for Mac

Use this plan if you already have **1.8.0 (25)**. This page has no downloads. On another build, use the [every-build checks](README.md#ten-minute-check) and record your actual version.

**Observer first.** If you want to measure discovery, keep the instructions out of view. After checking the copies yourself, start with the [uncoached prompt](maestro.md#first-attempt). Use a different newcomer for the [general first-use session](first-use.md).

## Start here

Follow the [setup and stop conditions](README.md#before-you-start). Keep each build in a separate folder. Builds 23, 24 and 25 can have identical ZIP names. Verify the matching checksums, save your work and quit older copies. Expand the new ZIPs in Finder. Cancel any replacement. Open each app directly and confirm its role and **1.8.0 (25)** in **About**. Stop if the build is wrong or macOS blocks launch. Leave security settings in place.

Run [BAS-01 through BAS-06](README.md#ten-minute-check) in each applicable role. Use separate result rows. In particular, reopen a copy of an older project in Editor and a known pack in Player. If testing offline, skip the online update check. A test build can be ahead of the public release.

## Pick a session

| Time | Where | Question |
| --- | --- | --- |
| 5 min | [Either app, first attempt](maestro.md#first-attempt) | Can someone find a way to work with an agent without a link or a hint? |
| 15–25 min | [Both apps, one revision](maestro.md#choose-and-revise) | Can an artist choose a look, keep the alternatives and continue working in both apps? |
| 10 min | [Editor, cue and wiring](#predict-a-cue) | Can you predict which setting wins before pressing Play? |
| 5–15 min per case | [Saving and recovery](saving.md) | Which copy survived? Was it safe to keep working or close the window? |
| 10 min | [Editor, stereo recording](rehearsal.md#show-04--interrupted-stereo-recording) | If audio stops, can you tell what was saved? |
| Varies | [Either bundled tool, optional long render](#repeat-a-long-render) | Did the whole piece finish as intended? |

For a short session, pair the basics with the first attempt and [SAVE-04](saving.md#save-04--close-during-a-live-gif) in each app. Add the cue in Editor if time allows. For a longer pass, repeat [hands and access](controls.md) at laptop size, [moving media](media.md) onto a second Mac and a [rehearsal](rehearsal.md) with your usual equipment.

## Predict a cue

### CUE-01 · What color will load?

**Editor.** Use a fresh sample folder. The [Maestro setup](maestro.md#prepare-a-folder) explains how to point Terminal at the correct app. In the bundled guide, follow **Try a masked edit** to create and inspect `sky.fluxshow`. The inspection only previews a change. In the same Terminal window, with permission to write a new file, run this once.

```sh
"$flux_cli" edit sky.fluxshow --cue 1 --set 'Sunset · G=0.8' --output green.fluxshow
```

1. Read the warning and predict the sky before opening the new show. In Editor use **File → Open…** for `green.fluxshow`. On cue 1 choose **Edit** and then **Inspect control values…**. Enter **1** in **Seconds** and choose **Inspect**. Find **Sunset · G**.
2. Compare the saved and effective values. Which one did you expect to see? Choose **Done**, change **Starting preset** to **Default** and inspect again at the same second. Check that you can read the explanation at laptop size.
3. Choose **Done → Apply**. Try Undo and confirm the preset returns. Reapply Default, use **Save As…** under a fresh name, close and reopen it. Compare cue 1 with the Dusk copy at the same point. Preset changes take effect when the cue loads again.

**Check after predicting.** Both copies should retain the saved green channel at 0.8. Dusk supplies about 0.13 on load. Default reveals 0.8. Could you explain why an edit saved successfully yet looked unchanged? Record any mismatch between the warning, inspector and playback.

### CUE-02 · Where does the change go?

**Editor.** In a disposable composition, connect a Number patch’s Value to the Opacity inputs of two Blend patches. Select each Blend and use **Inspect control values…**. Select the Number and inspect it too. Before changing Value, point to everything that would change. Try 0.25 and 0.75, then undo. Can you distinguish a saved fallback from a cable and tell that one source feeds both inputs? Expect **Feeds 2 inputs**. The two labels can match. Trace each cable on the canvas. Could you tell the destinations apart? You can do this without rendering an image.

**Optional wiring check.** Save that composition as `wires.flux` in the prepared folder. Run `"$flux_cli" inspect wires.flux --graph`. Match both links to the patches on the canvas using the IDs, Stage path, socket names and types. Could you trace both even with matching labels? If you already have a safe copy with an invalid link, try inspecting it. Does the error tell you which connection to fix? Keep original files intact and skip this part if you lack a suitable example.

If you have a safe piece where two events share one control, ask someone to change only the second. Have them trace the inputs first. Record whether they recognize the shared control and stop before changing both. Compare what they can predict with what they see on playback. A live signal may need playback to reveal its value.

## Repeat a long render

**RND-01 · Optional, either app’s bundled CLI.** Use a disposable copy of a trusted, non-flashing scene with a known long chain and a reference or notes. Skip this case if unavailable. Keep real devices and external outputs off. Record the tool’s build, the scene type, dimensions, frame rate, start time and duration. Check free space before a full run.

From the [prepared Terminal session](maestro.md#prepare-a-folder), inspect the copy with `"$flux_cli" inspect scene.flux --graph`, substituting its filename. Record `dependencyPath.depth` and whether the path is inside a Stage. This counts patches along one chain in a canvas. It does not measure total scene size or predict memory use.

Try a small preview first. Then repeat the original render at its original settings with a new destination. Time both separately. Check the beginning, a busy passage and the last frame against the reference. Watch for missing layers, a frozen tail, a partial file or an unexplained exit. A short preview alone leaves the full run untested. If it stops, note the last visible progress, message and exit status if available. Stop on memory pressure or a crash.

**What automation can check** · Known control values, cable types, dependency paths and pixels in repeatable fixtures. A person can tell whether the explanation predicted the piece, whether progress felt trustworthy and whether the final composition still reads correctly.

[Record the outcomes](report.md). Keep private builds, files, commands containing paths and results in the agreed private channel.
