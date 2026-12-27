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
