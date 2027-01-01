# Record a Flux test

[Choose a session](README.md) · Copy this into your own notes. Use one row per case, app and setup. Keep the original observation when you retest.

| Status | Use when |
| --- | --- |
| Pass | You observed the expected result. Note any hesitation even if it worked. |
| Issue | Something went wrong or was difficult to understand. Include cases completed only after unexpected help. |
| Blocked | You tried but a prerequisite or earlier problem stopped the check. Name it. |
| Skipped | You did not try it. Say why, such as unavailable hardware or a feature outside the build. |

## Session

- Date and plan revision or link
- Editor or Player, version and build from About, previous build if upgrading
- Mac model or chip, macOS version, fresh or returning user, online or offline
- Relevant display arrangement, input device, audio route, accessibility settings
- Example or type of test file, starting state and anything different from the plan

| Case ID | App and build | Status | What I saw, heard or felt | Attempts affected / tried |
| --- | --- | --- | --- | --- |
| | | | | |

For first use, include elapsed time, first hesitation and any hint for every case, even a pass. Distinguish independent success from completion after help.

## Build 36 observations

Use one row for each app and each [Build 36 check](README.md#build-36-checks). For a first impression, [send a short note](https://revivission.github.io/flux-community/build-36/#send-feedback) with the first surprise and what you would like to make next.

| Case | Record |
| --- | --- |
| B36-01 | Search term, names shown and whether the Julia boundary changed |
| B36-02 | Example, control tested, visible response and any missing item |
| B36-03 | Example and patch, return link, download result and match to the built-in version |
| B36-04 | Saved Fall value, timing after reopening each file and whether the temporary edit cleared |

## Build 35 observations

For the [Compare checks](README.md#build-35-checks), record the Editor build and display size. Use the names of the bundled pictures. No screenshots or personal photos are needed.

- **B35-01 · Original and Output.** Which pane changed when you switched between Lotus and Morpho while paused? Which moved after you resumed? Could you read both labels before and after **⌘Return**?
- **B35-02 · Detached output.** What appeared in the separate window? Did both pictures return when you docked it? How many panes appeared when you reopened Chrysalis in Edit?

## Build 34 observations

For the [Build 34 checks](README.md#build-34-checks), record each app separately. Keep personal filenames, window titles, voices and recordings private.

- **Kit.** Which of `patches`, `inspect copy.fluxpack` and **cue 1’s stored mix** appeared in the installed tool’s command list or usage? Did you replace an earlier 34 manually?
- **Playback.** Record display refresh, render width, Adaptive resolution, Match display refresh, shown/sent rates and the Playback Health message. Note what you saw and heard.
- **Mesh.** Which object was sharper at each Focus value? Did the pack in Player match Editor?
- **Sideband and recording.** Which sources did you allow? When did the picture and sound reach Program, and what stayed connected after Stop recording or Stop sharing? Did Mute leave your narration audible?
- **Show and pack.** Record the command’s app, the cue warning, the show’s master level and whether the pack inspection listed its media count.

## Build 32 observations

For the [frame counter check](https://revivission.github.io/flux-community/release/#read-the-frame-counter), record each app separately. Note the project, render width, display refresh rate, audio output and whether Adaptive resolution and Match display refresh were enabled. Keep the opening seconds separate from steady playback.

- Record **shown** and **sent** together. Keep a dash if the app shows one.
- Note when the picture held, sound broke up or timing drifted. If both picture and sound were smooth, include that too.
- Was the window fully visible, covered or shared? Try the same section again with only one condition changed.

## Build 31 observations

For the [playback comparison](https://revivission.github.io/flux-community/release/#compare-playback-in-editor-and-player), record each project and app separately. Include your Mac model, macOS version, build, output width, sound setting and several frame counter readings during playback. Note whether the width changed. Keep the first seconds after starting or resuming separate from steady playback.

- **The Callback** — With Lamp sensitivity at 0, did the beam stay narrow? Did the speech and phone still arrive on time?
- **Could You Hold This End?** — With Dialogue at 0, did the ruler appear and the snip still play? Mark listening skipped if sound was off.

Include the time of the first missing or delayed detail and whether Restart restored the control and performance. If you compare with an earlier build, use the same file and output width, one app at a time.

## Build 29 observations

For the [Build 29 check](build-29.md), record the first impression before comparing values. Separate a missed timing window (**Skipped**) from a test stopped by an earlier failure (**Blocked**). An observation in one app does not cover the other.

| Cases | Include in your notes |
| --- | --- |
| BAS-01, STOP-01 | Which app opened, About build, any prompts, what was playing, what went black or silent and what came back on Resume. Note whether audio and external outputs were enabled. |
| MIDI-01, MIDI-02 | Piece, playback time, channel, File or In reading, Out reading, what you saw or heard on landing, whether the flash cleared on pause and how it looked at normal zoom. |
| HAND-01 | Fall value before and after, what Undo restored, which file each app reopened and which changes lasted. |
| MIDI-03, MIDI-04 | Cancel, failed replacement, document switch or recovery. Did the original score and wiring survive? Record warning location, affected notes or markers, the required build and what you tried next. Leave score data out. |
| MAE-06, MAE-07 | Which app supplied the command, sample time, attacks versus held notes, choice to reject or accept, which separate edits survived and what a single Undo did. If an agent helped, note which steps you approved. |

**A short reply is useful.** “MIDI-02 · Editor 1.8.0 (29) · Issue · 2/2. Channel 16 showed Filtered, but at my usual zoom I could only read the label in the Inspector. Switching to All brought the drops back.” This is a fictional observation. Add your Mac and macOS version and any setup details that affected the result.

## Build 26 observations

Use the rows above for your [build 26 session](build-26.md). Write down the first impression before consulting a meter, file list or comparison report. Give each app, device change and retry its own row. A normal stop does not establish recovery during a renderer error.

| Cases | What to record if you tried them |
| --- | --- |
| STOP-01 | Piece, panel in front, last picture and sound, delay to black or silence, external display behavior, what resumed and any old preview. Distinguish a normal stop from a stop during recovery. |
| MIC-01, MIC-02 | Prior permission, prompt seen or skipped, expected input, meter and system indicator, reaction to a tap, status after Stop, Resume, unplug and reconnect. Omit recordings and device names. |
| AUD-03, AUD-04 | Approximate duration, cancelled or completed load, first attack, landmarks around 80 seconds and at the end, half-rate slice, deck change, warning and build used to reopen each file. |
| EDT-03, MED-05 | First open or repeat, display scaling, gesture, linked or offline status, what lagged, time to recover and whether relinking was needed. |
| SAVE-06 | Jobs expected, stage at cancellation, finished items before Pause, first restarted item, files checked afterwards and any warnings about space. |
| SHOW-02 | Installed app or locally exported piece, startup and update commands seen. Record a macOS block on the export separately. |
| MAE-05 | App that supplied the tool, playback app, output route, master, corresponding times, first visible or audible difference, edge or interior, then whether the reports agreed. |

Mark a missed timing window **Skipped**. Use **Blocked** if you tried and a prerequisite prevented the check. Keep reports, terminal output, device details and private media out of public posts.

## Build 25 observations

Use only the prompts relevant to your [session](build-25.md). Keep one row per attempt when the setup or result changes. Record the first prediction before showing the expected result.

- **Discovery and handoff** · Human, agent or both? First useful action, time, hint and who chose the card. Record the baseline and revised value, frame time and which files each app reopened.
- **Cue or wiring** · Cue, preset, seconds, control, predicted result, saved and effective readings, then what happened on reload. Could you identify everything the edit would change?
- **Saving or recording** · Label the files A and B. Which did you expect to survive? Note the phase, shortcut, message, final files and what you verified by reopening. Distinguish a complete take from a partial or recovered one.
- **Rendering** · App that supplied the tool, build, graph depth if known, duration, dimensions, frame rate, elapsed time and last good frame. Mark preview and full render separately. For a queue, note the stored card, any pause and the actual output.

Keep private test reports local or in the agreed private channel. Do not paste raw inspection output, prompts, terminal history, crash logs or private download links into a public issue.

## For an issue

1. What were you trying to do? What was the last step that worked?
2. Give the shortest steps you can repeat safely. Include which view was open, what you held or released, and when.
3. What did you expect? What happened instead? Quote a redacted message if useful.
4. Could you continue? Did a cue, output or file change? What helped? Note the first hint if someone intervened.
5. For timing issues, say what you compared, for example the first ripple and piano attack, and whether the gap grew over time.

**Example observation** · “BAS-02, Player, Issue, 2 of 3. After closing Help I pressed ⌘P. The menu still showed Resume and the circle stayed still until I clicked the preview.” This fictional example shows the level of detail to aim for.

## Retest and share

Add a dated row with the new build. Repeat the same case and setup first. Then change one thing, such as trackpad to mouse. Mention the earlier case or issue and whether it still occurs. Leave untried combinations open.

Keep private builds and their results in the agreed private channel. For public builds, check [existing issues](https://github.com/revivission/flux-community/issues) before using the [bug form](https://github.com/revivission/flux-community/issues/new?template=bug.yml) or [discussions](https://github.com/revivission/flux-community/discussions). Include the case ID in the steps.

GitHub posts are public. Remove names, file paths, serial numbers, credentials and other personal details. Use synthetic examples. Omit private projects, packs, recordings, photos and device logs. Review the entire frame of any screenshot, including menus, recent files and other windows.
