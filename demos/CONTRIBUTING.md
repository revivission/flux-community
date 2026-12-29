# Contribute a Flux demo

Give someone a moment they can make their own. In [One More Touch](one-more-touch/README.md), a single press grows a curl. Changing one light lets the next person see the same gesture differently.

## Prepare one folder

Start a branch from `main` in your fork. Give the demo a short, lowercase name with hyphens. Keep its files together, as in this example.

```text
demos/one-more-touch/
  README.md
  one-more-touch.flux
  one-more-touch.fluxpack
  preview.jpg
```

Include the editable scene and a matching Player pack when available. For a show, include the editable show and explain how to start it. Choose a small still with descriptive alt text. Link to large movies or optional downloads elsewhere and explain who hosts them. Use relative links for files in the repository.

## Write for someone opening it for the first time

- **Before opening** · Give the tested app names, versions and build numbers from **About**. Flag untested public versions. Call out flashing imagery, loud sound, devices, permissions, network access or paid services up front.
- **First minute** · Tell us where to press, what should happen and how to restart or stop. If a device matters, offer a recorded take when possible.
- **One change** · Name a control or patch, give the starting and new values, describe what to watch or hear and explain how to get back. Say how the scene works in a few sentences.
- **Credits and permissions** · Name the contributors, source materials and any AI assistance. State what others can reuse, remix and share. Include required credits and license links. Share only material you have permission to distribute, including embedded sounds, images and recordings.

## Check and submit

For recordings started by the scene clock, [check audio cues](https://revivission.github.io/flux-community/cookbook/#schedule-audio-cues) across a slow frame and a paused rewind. Keep opening triggers low at zero. Verify each expected sound starts once in Editor and in the regenerated Player pack. Report any untested path.

1. Copy just the proposed folder to a fresh location. Open the files in the apps you list. Try the first action, reset, make the edit on a copy and reopen it. Check what still works without your original media or setup.
2. Review the files, preview and metadata for private paths, personal details and credentials. Keep private test builds and logs out of the submission. A pull request is public.
3. Add an entry to the [catalog](README.md) with a linked title, still, invitation, input requirements and tested build. Follow the existing entry and check the links in your branch.
4. Open one pull request against `revivission/flux-community` → `main`. Tell reviewers what to try, what you observed in Editor and Player, what you tested with scripts, and what still needs a person or another build.

For an offline stereo demo with a reproducible edit, you can also publish a page in the [Project library](https://revivission.github.io/flux-community/library/). Follow [The Callback](the-callback/) and include a matching `regression.json`. The [publishing guide](../publishing/README.md#how-a-demo-reaches-the-project-library) explains which files and sections the site uses.

Have an idea or a work in progress? [Start a discussion](https://github.com/revivission/flux-community/discussions) and tell us the moment you want someone to try.

[Back to the catalog](README.md)
