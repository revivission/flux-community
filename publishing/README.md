# Publishing the documentation site

[Community documentation](../.github/workflows/pages.yml) builds the public site on pull requests and every push to `main`. Only a successful build on `main` can deploy, and only when the Pages source is **GitHub Actions**. Pull requests validate without publishing.

## How a skill reaches the library

1. Add a [skill folder](../skills/README.md#contribute-a-skill) to a pull request. Review everything in the folder, including scripts and embedded media. The build checks the format. Reviewers still need to try the skill and verify reuse rights.
2. The build copies `docs/` into a fresh `_site/`. It reads committed folders under `skills/`, adds cards to the library, creates ZIPs and pins GitHub links to the same commit. It copies optional preview and scene files when provided. Pagefind rebuilds the search index.
3. After activation, merging the pull request publishes the site. A later change or removal updates generated cards and downloads on the next build. A fresh documentation export goes through the same process. Nothing writes back to the repository.

Interactive cards already in the exported library keep their reviewed previews, downloads and links. Their heading IDs match the skill names without `flux-`. To change or retire one of these featured cards, update the documentation export too. Keep the scoped `.skills-library .entries` grid and each featured article's `aria-labelledby` in that export.

## How a demo reaches the Project library

For an offline stereo project with a scene and a Player pack, use [The Callback](../demos/the-callback/) as a template. A `regression.json` in the demo folder opts it into the [Project library](https://revivission.github.io/flux-community/library/) build. Projects without one can still appear in the GitHub catalog. One More Touch keeps its hand-authored page.

- Match the scene and pack names to the folder. Keep the tested SHA-256 values in the regression case. Document the tested version, build, duration, control, expected change and what stays the same. Review and render both settings before merging.
- Keep the guide's title, edition, short description, preview with alt text, playback warnings and tested versions in separate paragraphs. Keep the **First play**, **Change one thing**, **Make it yours** and **Credits and reuse** sections. The site uses the first remix prompt in the Experiments filter.
- The workflow checks the hashes and copies the JPEG and the two verified downloads, plus the optional show and its cue stills. It builds filterable cards, pages and sitemap entries before indexing search. The workflow does not run Flux or execute code in demo folders.

For an editable scene too large for a single Git file, use a ZIP like [The Next Word](../demos/next-word/). Put only the matching `<slug>.flux` at the archive root. Use `<slug>.flux.zip` for the scene name and hash the ZIP itself in `regression.json`. The timing checker reads a regular, unencrypted scene of at most 256 MiB, stored or deflated. The Player pack still opens directly. Compare the extracted scene with the decoded pack in Flux before publishing.

[Inside the Machine](https://revivission.github.io/flux-community/library/#inside-the-machine) groups the Turing machine, neural network and language model lessons in that order. Each lesson keeps its own page and both filter descriptions. The series navigation appears once all three projects are present.

The exported library and One More Touch page provide the HTML templates. Include both on a full documentation refresh. Check the staged site size as more projects are added.

## Character library

The [Character library](https://revivission.github.io/flux-community/characters/) is built from [the original cast](../demos/character-stages/). Each role has one manual Stage, one rehearsal and one matching Player pack. The publishing step adds an optional **Voice** input to a copy of the Stage. The originals and their existing links stay intact. No voice recordings ship in the character files. The **Through** output passes audio on to the scene’s mixer.

1. Put the actor in `cast/<slug>/` with `<slug>.flux`, `<slug>-practice.flux`, `<slug>-practice.fluxpack` and `preview.jpg`. Use a transparent **Art** output and named Number controls with a range of 0 to 1. Keep timing, audio playback and the background in the host.
2. Include the new actor in [the index](../demos/character-stages/poses/index.json). Use the same name, source production, group, cue and ordered controls as the illustrated catalog. Choose a single gesture for speech and set its follower gain. A connected voice can raise that gesture above the manual setting. The other controls still work independently.
3. Supply `poses/<slug>.webp`. Render the rehearsal at 384 × 216 with Perform and all other controls at zero. Each row shows one gesture, in control order. Each row has nine frames from 0 through 1, one eighth apart. Keep one row per gesture. Record SHA-256 for the sheet and all four files. The browser loads the sheet on demand. No scripts from a demo folder run during publishing.
4. Follow [the local build instructions](#check-a-build-locally). Try every button, reset the portrait and check the card’s direct link. Open both rehearsal files. Load the generated patch in a Stage, check its disconnected poses, then connect one dry voice to **Voice** and route **Through** to Audio Output once. Check that silence returns it to rest and that other actors keep still. See [speech tuning](../skills/flux-waveform-lip-sync/SKILL.md).

The build reuses the Project library layout. Include the documentation home page, library, Explore sidebar and sitemap in a fresh export. The build adds navigation to the generated site before the projects and search index are created.

## Add an editable show to a project

[Billboard Marketing](../demos/billboard-marketing/) includes a short scene and matching pack, plus an optional timed show. The build assembles one `.fluxshow` from the reviewed scenes. It never executes contributor code. Projects without a `show.json` keep their existing downloads and layout.

1. Add a **Quick edit** level-two heading to the guide. Its first paragraph is the short label above the existing downloads. In **First play**, describe starting the full show, stopping advancement and editing a cue. Keep **Change one thing** focused on the short experiment.
2. Follow the [manifest](../demos/billboard-marketing/show.json). Version 1 uses an ordered list of up to 128 cues. Give each cue a unique lowercase hyphenated key, a unique lowercase UUID, name, duration in whole seconds, SHA-256 of the exact scene bytes, caption and descriptive alt text. Include `cues/<key>.flux` and a small 16:9 `cues/<key>.jpg` frame from that scene. Include the total duration in seconds. Keep each scene self-contained with a Render patch and a matching surface duration.
3. The assembler preserves each graph verbatim in a 1920 × 1080 show with timed holds, straight cuts and looping off. Use a provisional empty show hash on the first local build. The expected mismatch reports the computed SHA-256. Record it, rebuild, then inspect the actual download in Flux Editor before submitting. Confirm cue order, transitions and audio in **Run show**. The CLI renders fixed decks, so render the individual scenes for frame comparisons.
4. The generated show must fit within 512 MiB. Check the staged size in the build log and allow room for the search index under the [Pages limits](https://docs.github.com/en/pages/getting-started-with-github-pages/github-pages-limits). Keep the assembled download out of Git. To restore an earlier show, rebuild the corresponding revision with its manifest and scenes together.

## Screen a remake alongside its original

[The Callback · Voice remake](../demos/the-callback-voice/) pairs a short editable exercise with two compact web copies. A project can opt in with a `screening` object in [regression.json](../demos/the-callback-voice/regression.json). Give the shared duration in `duration_seconds` and an array of `moments`, each with a `label` and a start time in `seconds`. Keep the normal reference duration and controls specific to the exercise.

Use `voice.mp4` for the remake, `comparison.mp4` for both performances in one frame and `english.vtt` for shared captions. Place all three in the project folder and include their SHA-256 values alongside the existing downloads. Use the same audio, clock and chapter cuts in both films. Verify decoding, labels, synchronization and reuse permissions before submitting. The build checks file headers and hashes. The player uses one media element, with direct links available without scripting. Keep large masters elsewhere and check the Pages size budget before adding web copies.

## Audio cue timing

The **Audio cue timing** job runs alongside the site build on every pull request and push to `main`. Both jobs must pass for Pages to deploy. Review the check before merging. From the repository root, run the same checks with Python 3.9 or later and its standard library.

```sh
python3 -I publishing/test_audio_cues.py
python3 -I publishing/check_audio_cues.py
```

The [checker](check_audio_cues.py) reads every `.flux`, `.flux.zip`, `.fluxshow` and `.fluxpack` under `demos/` independently, including show cues and nested scenes. It follows **Threshold.Pulse → Sample Player.Trigger** within each graph. It reads saved numbers, Time.Seconds and scalar Expressions, including the built-in `time` and separate outputs. It finds crossings between frames by tracking values and slopes through linear arithmetic, comparisons, logic, ramps and conditions.

- **Time zero** means a paused rewind can start the sample before playback. Wait for positive time.
- **Short high** means an entire cue can fall between frames. **Short low** means the next cue can arrive before Threshold has rearmed. Both checks use one frame at 13 fps (about 77 ms), a rate where the original [room and scissors](https://github.com/revivission/flux-community/pull/22) both went missing. Leave extra time for slower playback.

Errors identify the file and player. Fix the scene and regenerate its pack. Check warnings manually when inputs depend on other patches or unsupported formulas. Other trigger routes, user gestures, sound output and actual device timing still need [playback checks in both apps](https://revivission.github.io/flux-community/cookbook/#check-both-starts).

## Check a build locally

Use Node 24, Git with `archive --mtime` support and `unzip`. Commit your changes on a local branch first. Run these commands from the repository root.

```sh
npm ci --ignore-scripts --prefix publishing
npm test --prefix publishing
npm run build --prefix publishing
```

The build replaces `_site/`. Serve that directory at `/flux-community/` to test the links and search. The tests use temporary repositories, including a fourth skill that never enters the site.

## Host large downloads on GitHub Releases

[Library 1](https://github.com/revivission/flux-community/releases/tag/library-1) hosts the Billboard Marketing show, both Mark’s audition downloads and the examples ZIP. [Library 2](https://github.com/revivission/flux-community/releases/tag/library-2) hosts the other Project library scenes and packs, the full Quiet Year reading and the Character Stages film and exercises. The build still assembles and checks project files. It matches the SHA-256 values in [release-assets.json](release-assets.json), updates download links in the staged HTML and replaces the staged files with bookmark pages. The extra downloads linked directly from guides use the release’s `SHA256SUMS`. Individual character components, streaming previews and captions remain with the site. Source files stay in place for future exports and regression checks. The size check runs after Pagefind and includes the search index.

For existing bookmarks, the build creates a directory at each old download path with a small `index.html`. Its HTML refresh starts the download from the release and a visible link lets visitors retry. Scripts and download managers should use the direct GitHub release URL because the old path now returns HTML. After deployment, open each old URL without a trailing slash in a browser and verify the downloaded filename and SHA-256.

1. To move another file, build it locally before adding it to the manifest. Upload the tested bytes with the same filename to a new Community library tag such as `library-2`. Keep app version tags separate. Publish the library as a prerelease with `--latest=false` and include checksums in its notes.
2. Download the public asset without signing in and compare it with the original. The build checks local bytes offline. It cannot detect a deleted GitHub asset.
3. Add the staged path relative to `_site/`, tag and SHA-256 to the manifest. Keep the original download links in the documentation templates. Link the GitHub demo guides directly to the matching release assets once verified. Run the tests and build, then verify the link counts and the live downloads after deployment.
4. For a revised download, use a new tag and update its entry in the same change as the source. Preserve earlier releases for existing links. To return a file to Pages, remove its entry and check the resulting size before merging.

## Activate or roll back

After merging the workflow and checking its build, a maintainer can select **Settings → Pages → Build and deployment → Source → GitHub Actions**. Run **Actions → Community documentation → Run workflow** on `main` once. Verify the [library](https://revivission.github.io/flux-community/skills/), search and downloads. Subsequent pushes deploy automatically.

If a build fails, the previous deployment stays online. To return to the exported site, stop any pending deployment and select **Deploy from a branch** with `main` and `/docs`. That version includes only the featured cards. The workflow skips deployment in branch mode.
