# Help test Flux on a Mac

**Using Flux 1.8.0 (32)?** [Compare shown and sent frames](https://revivission.github.io/flux-community/release/#read-the-frame-counter) on the same display in Editor and Player, one app at a time. [Record the results](report.md#build-32-observations) alongside what you saw and heard.

**Using Flux 1.8.0 (31)?** Try [The Callback](https://revivission.github.io/flux-community/library/the-callback/) and [Could You Hold This End?](https://revivission.github.io/flux-community/library/could-you-hold-this-end/). Both contain bright changes in light. [Compare playback](https://revivission.github.io/flux-community/release/#compare-playback-in-editor-and-player) at the same output width in both apps, then [record the results](report.md#build-31-observations). Keep the previous apps and original projects separate.

**Using Flux 1.8.0 (30)?** Run the [ten-minute check](#ten-minute-check) in both apps. In Editor, [compare automatic and manual transitions](rehearsal.md#show-05--compare-automatic-and-manual-transitions). Keep your earlier apps and original files separate. [Read the beta 4 notes](https://revivission.github.io/flux-community/release/#flux-18-beta-4--build-30).

**Using Flux 1.8.0 (29)?** Start with the [Build 29 quick check](build-29.md#quick-check). Watch the first notes in Piano Rain, try Stop Everything and record what happened in each app. No concert files, MIDI device or agent needed. [Read the Build 29 guide](https://revivission.github.io/flux-community/build-29/).

For any other version, run the [ten-minute check](#ten-minute-check) below. If this is your first time with Flux, ask someone to run the [first-use session](first-use.md) with you before reading the instructions here.

**Interested in creative editing?** Try [one reversible change](countdown.md) in your own composition. The same guide includes checks for lighting and sound, proposed changes, title effects and Player handoff. [Read the findings and direction](https://revivission.github.io/flux-community/countdown/).

**Already testing 1.8.0 (26)?** Start with the [build 26 field test](build-26.md). Allow about 15 minutes for the basics and Stop Everything in both apps. If you have **1.8.0 (25)**, use the [build 25 plan](build-25.md). The ZIP names can match. Keep each kit in its own folder and check **About** in each app. Keep private builds and results within your test group.

**Testing a release candidate?** Run the [Community regression pass](community.md) across all projects, demos, experiments and skills in addition to the app tests.

A test result belongs to a particular app, build and setup. Keep a [copy of the report](report.md) locally. A useful finding can be as simple as “I let go when I thought the number had stopped changing, but the picture kept changing.”

| Time | Pick a session | What a person can tell us |
| --- | --- | --- |
| 10 min | [Every build](#ten-minute-check) | Did the intended app open? Was it clear which file to keep? |
| 15 min | [First use](first-use.md) | Where did someone need help, and what did they expect instead? |
| 15–25 min | [Pictures and moving a project](media.md) | Did the right picture change? Was permission clear? Could you recover without the originals? |
| 10–20 min | [Hands, displays and access](controls.md) | Did the controls follow your fingers? Could you recover focus and read the result? |
| 15 min or longer | [Rehearsal](rehearsal.md) | Did sound, cues and controls feel synchronized on real equipment? |

### Additional sessions for build 29

- [Trace a filtered note](build-29.md#trace-the-notes) · 3 minutes in Editor. See why a note can arrive without passing through.
- [Change a landing and hand it off](build-29.md#save-and-reopen) · 5 minutes from Editor to Player.
- [Check a MIDI replacement](build-29.md#midi-imports) · 5 minutes with an optional test score. Include a recovery warning only if you see one.
- [Inspect a chord](maestro.md#inspect-a-chord) or [review a proposed change](maestro.md#review-one-change) · 5–15 minutes with the local command. Try both without an agent.
- [Record results for Build 29](report.md#build-29-observations) · Keep private test details within your group.

### Additional sessions for build 26

- [Stop and resume](build-26.md#stop-and-resume) · Watch the local picture and listen for lingering sound in both apps.
- [Microphone permission and recovery](build-26.md#microphone) · Optional, 5–10 minutes per app in a consenting space.
- [Long recordings and cue changes](build-26.md#a-long-recording) · 15–25 minutes from Editor to Player.
- [A busy canvas](controls.md#edt-03--keep-a-busy-canvas-readable) and [a missing movie](media.md#med-05--a-movie-goes-offline) · 5–10 minutes in Editor.
- [Pause and resume a batch](saving.md#save-06--cancel-a-copy-and-resume-a-batch) and [check a standalone export](rehearsal.md#show-02--local-standalone-on-the-intended-display) · 15–20 minutes in Editor.
- [Compare a stereo excerpt](maestro.md#mae-05--compare-an-excerpt-by-ear-and-eye) · 10–15 minutes using either app’s bundled tool.

### Additional sessions for build 25

- [Discover the guide and hand off an editable revision](maestro.md) · 5 minutes for discovery or 15–25 minutes for the exercise.
- [Predict cue settings and trace a shared control](build-25.md#predict-a-cue) · 10 minutes in Editor.
- [Save, recover and keep working during export](saving.md) · 5–15 minutes per case.
- [Recover a recording after sound stops](rehearsal.md#show-04--interrupted-stereo-recording) · 10 minutes in Editor.
- [Repeat a long render](build-25.md#repeat-a-long-render) · Optional if you have a suitable scene.

## Before you start

Use [official release files](https://github.com/revivission/flux-community/releases) or a test build supplied directly to you. Record the build from **About**. A plan can describe features ahead of your version. Skip missing optional features and write down the build. Report anything promised for that build that you cannot find.

- Use disposable copies of your own material in an empty folder. Keep the previous apps and originals separate. Never overwrite a working project to run a test.
- Start silently in a rehearsal space. Skip **Supernova** and **In Concert** for these sessions because they contain flashes. Leave live inputs, external outputs and online AI services off by default. Only enable a device for an optional case that calls for it, with permission. Turn it off afterwards. Stop if uncomfortable. **Stop Everything** is Shift–Command–period (⇧⌘.).
- Stop on a checksum mismatch, unexpected replacement, macOS block, unexplained sharing, missing work or failure to stop output. Record the last safe action and exact message. Leave security settings intact. Avoid repeating anything that risks loss.

## Ten-minute check

Run each applicable step once in **Editor** and once in **Player**. Record the two results separately. If you have only one app, mark the other skipped.

| ID | Try | What to look and listen for |
| --- | --- | --- |
| BAS-01 | In the folder with the ZIPs and matching SHA256SUMS, run `shasum -a 256 -c SHA256SUMS` in Terminal if you have both. Expect two OKs. Quit earlier copies, expand the ZIPs in Finder in their own folder and open each app normally. Check the app menu and About. | The Editor ZIP begins with `Revivission-Flux-`. The Player ZIP begins with `Flux-Player-`. Does Finder make it obvious which copy opened? The role and build should match the intended download. Note any prompts or unexpected sound. |
| BAS-02 | Choose **File → Examples…**, play **Afterglow**, pause and resume with ⌘P. Look for Help, then return to the piece. | The circle pulses, freezes and continues. Did you recognize the paused state? Did you know how to get back? |
| BAS-03 | In Editor, open **Mercury**, switch to Edit (⌘E from Play), set **Waves** in the **Controls** sidebar and note the number. Use **Save As…** for a test project and **Export Flux Pack…** for a pack. Open the pack in Player with **File → Open Pack or Loop…**. Try a control. | The saved value and look carry over. Play faders are temporary. Player performs the pack. Reopen the original pack to check that temporary changes stayed local. Which file would you give a friend? Which would you edit tomorrow? |
| BAS-04 | Quit normally. With the Mac offline when convenient, reopen both apps. Use **File → Open Recent** for the project in Editor and the pack in Player. Try the local help. Choose **Check for Updates…** from the app menu. | The piece plays locally. A failed network check should explain what happened and leave the app usable. Record any stall, missing media or unexpected permission request. |
| BAS-05 | When online, try the manual update check in each app if comfortable contacting GitHub. Dismiss it without installing anything. | Confirm any offer is for the right role and a newer build. Note if “up to date”, “ahead” or an unavailable check is confusing. |

**Upgrade check · BAS-06** · If you have an older release, open a copy of one of its projects or shows in the new Editor and a copy of a known pack in the new Player. Compare a recognizable image, a control value and a cue against your previous notes. Save under a new name in Editor, quit and reopen. Record anything that changed silently. Keep the old app with its original files for rollback.

**What automation can check** · Archives, identifiers, document and pack round trips, update selection and rendered examples. These checks cannot see which icon you chose, what a prompt seemed to authorize or whether a pause looked like a crash.

## Keeping the plans useful

For each release, repeat BAS in both apps. Pick focused sessions for the changes and one neighboring workflow. Rotate input device, display, macOS version and fresh versus returning users. For a two-Mac check use the same archives and record each machine separately.

Keep case IDs stable so a report can be retested. Add one focused case for each new failure a person can recognize. Give it a setup, an action and an observable outcome. Move deterministic assertions into automated coverage while keeping the human question here. Keep individual results out of these shared instructions. [Record results and retest](report.md).
