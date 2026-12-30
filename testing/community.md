# Community regression before a beta

Run this pass for each candidate Editor and Player pair. Use the [Project library](https://revivission.github.io/flux-community/library/), [demo catalog](../demos/README.md) and [Skills library](https://revivission.github.io/flux-community/skills/) as the test list. A new item joins the next run automatically by being in the catalog. Include projects that have no regression file. If a project is both a demo and an experiment, check both the performance and the change.

## Freeze the test list

1. Record the Community commit, both app builds and archive hashes, Mac, macOS, display and audio route. Follow the [setup and stop conditions](README.md#before-you-start). Keep an earlier working build and untouched originals.
2. Compare the catalog with the site and its filters. Verify the downloads against the chosen revision and any hashes in each project's `regression.json`. Include the packs, previews, skill ZIPs and editable examples. Investigate missing or stale files before proceeding.
3. Run the [publishing checks](../publishing/README.md#check-a-build-locally) and [audio cue checks](../publishing/README.md#audio-cue-timing). Inspect warnings and identify any manual checks they leave open.

## Play each project and try its experiment

- For a zipped scene, verify the archive hash before extracting its single `.flux` file. Open the Player pack directly. For a lesson that waits for interaction, replay the start gesture and compare the interval specified by the reference. Also check that going straight to the lab or practice screen keeps the narration silent.
- Open a copy of the scene in Editor and the matching pack in Player. Start from zero. Check the complete performance, takes, controls and embedded media. For interactive work, include a recorded turn, a different ending and a clean restart.
- Follow **Change one thing** or the project's experiment. Compare the same instant in both versions. Verify the intended difference and what should stay fixed. Restore the original value, save a separate copy and reopen it. Check the Player handoff.
- For timed sound, follow the [slow-frame and paused-rewind checks](https://revivission.github.io/flux-community/cookbook/#check-both-starts). Listen for each entrance and repeat. Check that pausing, rewinding and waiting longer than the track preserves the opening.
- For a recorded regression case, render from zero with the specified settings. Check duration, frame count, stereo sample count, diagnostics, cue counts and the expected unchanged track. Use decoded content or raw review hashes for comparisons. Report the first unexpected frame or audio block. Compare with a prior passing run or the published reference expectations.

## Reproduce each skill

Unzip each skill into a fresh folder. Compare its contents with the pinned source and review scripts before running them. Follow the included example and tests, rebuild the default scene where supported, and try the documented variation and recovery cases. Confirm the editable result and a fresh pack reopen. Compare the promised visual or audible behavior with the example.

## Make the release decision

Record one row per item and app. Include build, revision, input, action, expected result, observed result, method, first difference and pass, fail or untested. Keep automated renders, live observations and independent Mac testing distinct. Attach the [report](report.md) only after removing private material.

Hold promotion for a missing project, broken handoff, unexplained output change, missed cue, data loss, crash, unsafe live output or an unverified critical path. Recheck the affected cases after a fix. Repeat the pass for any changed app payload. When the Community catalog changes, reconcile the test list before publishing. Confirm the release downloads, update discovery and both libraries after promotion.
