# Publishing the documentation site

[Community documentation](../.github/workflows/pages.yml) builds the public site on pull requests and every push to `main`. Only a successful build on `main` can deploy, and only when the Pages source is **GitHub Actions**. Pull requests validate without publishing.

## Player discussions on the roadmap

The [roadmap](https://revivission.github.io/flux-community/roadmap/#player-ideas) links to [iPad Player](https://github.com/revivission/flux-community/discussions/85) and [Browser Player](https://github.com/revivission/flux-community/discussions/86). The Pages workflow reads each discussion’s `upvoteCount` on main and checks hourly. On a scheduled run it compares the two totals and the site revision with the published `roadmap/player-votes.json` and skips the site build when they match. GitHub can delay scheduled checks.

The read-only job passes only counts to the publisher. Pull requests, local builds and unavailable counts still show the discussion links. To preview totals locally, set `PLAYER_VOTES='{"85":0,"86":3}'` for the build command. Keep the query in `pages.yml` and the discussion IDs in `roadmap.mjs` together when changing the featured ideas.

## How a skill reaches the library

1. Add a [skill folder](../skills/README.md#contribute-a-skill) to a pull request. Review everything in the folder, including scripts and embedded media. The build checks the format. Reviewers still need to try the skill and verify reuse rights.
2. The build copies `docs/` into a fresh `_site/`. It reads committed folders under `skills/`, adds cards to the library, creates ZIPs and pins GitHub links to the same commit. It copies optional preview and scene files when provided. Pagefind rebuilds the search index.
3. A maintainer [publishes the downloads](#publish-downloads-on-github-releases) and records their checksums before merging. A later change to the ZIP or scene requires a new release entry. A fresh documentation export goes through the same checks.

Interactive cards already in the exported library keep their reviewed previews, downloads and links. Their heading IDs match the skill names without `flux-`. To change or retire one of these featured cards, update the documentation export too. Keep the scoped `.skills-library .entries` grid and each featured article's `aria-labelledby` in that export.

## How a demo reaches the Project library

For an offline stereo project with a scene and a Player pack, use [The Callback](../demos/the-callback/) as a template. A `regression.json` in the demo folder opts it into the [Project library](https://revivission.github.io/flux-community/library/) build. Projects without one can still appear in the GitHub catalog. One More Touch keeps its hand-authored page.

- Match the scene and pack names to the folder. Keep the tested SHA-256 values in the regression case. Document the tested version, build, duration, control, expected change and what stays the same. Review and render both settings before merging.
- Keep the guide's title, edition, short description, preview with alt text, playback warnings and tested versions in separate paragraphs. Keep the **First play**, **Change one thing**, **Make it yours** and **Credits and reuse** sections. The site uses the first remix prompt in the Experiments filter.
- The workflow checks the hashes and stages the JPEG and the two verified downloads, plus the optional show and its cue stills. A maintainer [publishes each download](#publish-downloads-on-github-releases) before deployment. It builds filterable cards, pages and sitemap entries before indexing search. The workflow does not run Flux or execute code in demo folders.

For an editable scene too large for a single Git file, use a ZIP like [The Next Word](../demos/next-word/). Put only the matching `<slug>.flux` at the archive root. Use `<slug>.flux.zip` for the scene name and hash the ZIP itself in `regression.json`. The timing checker reads a regular, unencrypted scene of at most 256 MiB, stored or deflated. The Player pack still opens directly. Compare the extracted scene with the decoded pack in Flux before publishing.

[Inside the Machine](https://revivission.github.io/flux-community/library/#inside-the-machine) groups the Turing machine, neural network, language model and two-qubit lessons in that order. Each lesson keeps its own page and both filter descriptions. The series navigation appears once all four projects are present.

The exported library and One More Touch page provide the HTML templates. Include both on a full documentation refresh. Check the staged site size as more projects are added.

## Asset catalog

The [catalog guide](../catalog/README.md) covers contributions, manual use, verification and release recovery. The publisher generates the asset index, the visual Collections gallery at `assets/collections/`, collection and item pages, navigation and sitemap entries before Pagefind. It reads only catalog records and small, pinned WebP and mono MP3 previews. Studio hosts the originals and ZIPs on GitHub Releases and supplies [the catalog receipts](../catalog/receipts.json) after anonymous readback. The final Pages check blocks unassigned downloads. Existing staged library downloads still use [release-assets.json](release-assets.json). The [dependency rules](../catalog/README.md#track-what-a-file-contains) cover nested copies and shared collections. Check the original demo warnings and follow the [withdrawal procedure](../catalog/README.md#recovery-and-retention) before publishing.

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

## Add a YouTube viewing link

Add one entry per video to [videos.json](videos.json). Check the public title and duration against the video. Use the 11-character YouTube ID, a short descriptive title and the running time in minutes and seconds.

- Pair an `example` slug with its `tutorial` number for the gallery and the example page.
- List the matching project slugs in `projects` for the Project library and project pages. Set `showTitle` to `true` when the project card needs to distinguish a related film or tutorial from the project itself.
- Use `guides` for specific lessons, such as `start#make-a-four-second-sticker`. Omit the fragment to put the link in the introduction.

A video can have several destinations. Keep existing hand-written viewing links in place. The build preserves them and checks that the selected pages and cards exist. Preview the site after building and check that each watch link opens the intended video. Keep downloadable films on GitHub Releases.

## Link to a screening

[The Callback · Voice remake](../demos/the-callback-voice/) pairs a short editable exercise with two downloadable films. Include a standalone Markdown link in the introduction of the demo guide for viewing on YouTube. Use the canonical watch URL, as in `[Watch Giving Everything a Voice on YouTube · 4:42](https://www.youtube.com/watch?v=YJUxYV_qMG8)`. Label each edition with its own running time. A project can opt in with a `screening` object in [regression.json](../demos/the-callback-voice/regression.json). Give the shared duration in `duration_seconds` and an array of `moments`, each with a `label` and a start time in `seconds`. Keep the normal reference duration and controls specific to the exercise.

Use `voice.mp4` for the remake, `comparison.mp4` for both performances in one frame and `english.vtt` for shared captions. Place all three in the project folder and include their SHA-256 values alongside the existing downloads. Use the same audio, clock and chapter cuts in both films. Verify decoding, labels, synchronization and reuse permissions before submitting. The build checks file headers and hashes. Publish both films and the caption file on GitHub Releases. The generated guide links to YouTube for viewing and lists the chapter times for the downloads. No media player or video file ships on Pages.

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

## Publish downloads on GitHub Releases

[Library 1](https://github.com/revivission/flux-community/releases/tag/library-1) includes the Billboard Marketing show, Mark’s audition and the original examples archive. [Library 2](https://github.com/revivission/flux-community/releases/tag/library-2) includes the earlier demos, the full Quiet Year reading and the Character Stages exercises. [Library 3](https://github.com/revivission/flux-community/releases/tag/library-3) supplies five project pairs including the corrected Second Rain, individual examples and shows, character and skill downloads, and both Callback films with captions.

[Library 4](https://github.com/revivission/flux-community/releases/tag/library-4) supplies the revised `Flux-examples.zip`, `Sideband.fluxshow` and `study-mesh.flux`. Check all three against its [SHA256SUMS](https://github.com/revivission/flux-community/releases/download/library-4/SHA256SUMS). Library 1 keeps the earlier archive with the same filename for existing links.

[Library 5](https://github.com/revivission/flux-community/releases/tag/library-5) adds 18 editable compositions and updates [Flux-examples.zip](https://github.com/revivission/flux-community/releases/download/library-5/Flux-examples.zip) to 108 examples. Verify all 19 files against [SHA256SUMS](https://github.com/revivission/flux-community/releases/download/library-5/SHA256SUMS). Library 4 retains the previous archive, Sideband and the standalone mesh study.

Source files remain in the repository for editing and regression checks. Pages serves the guides, previews and search. The publisher matches staged downloads against [release-assets.json](release-assets.json), rewrites links to the exact release and leaves a small HTML redirect and fallback link at each old path. Scripts and download managers should use the release URL directly.

1. Review and test the contribution before uploading anything. To assemble a new file before it has a release entry, run `node publishing/build.mjs` from the repository root. For a revised file, temporarily omit its old entry on your local branch during staging. Inspect the bytes under `_site/`, especially generated shows, skills and voice-enabled Stages. The full build intentionally rejects unassigned files.
2. Upload the tested bytes and `SHA256SUMS` to a new Community library tag. Keep earlier releases available. Use a prerelease with `--latest=false` and the next unused `library-N` tag so app updates stay separate. Verify the draft, then publish it. Download the public files without signing in and compare every SHA-256 hash with the staged originals.
3. Add each `path` relative to `_site/`, its `tag` and its `sha256` to the manifest. For a filename containing spaces or accents, or to avoid a name collision, give the release filename in `asset`. Use a unique ASCII filename with the same extension. Keep the staged paths in HTML templates. Link directly to the verified release from Markdown guides. The four legacy study bookmarks are the only entries allowed to use `bookmarkOnly` without an inbound link.
4. Run the tests and full build above. After Pagefind runs, [the final check](check-size.mjs) allows only site resources and rejects stray downloads, videos, symlinks and sites at or above the byte budget. A missing or changed source, invalid destination or missing template link fails the manifest check. These offline checks cannot detect an asset deleted on GitHub.
5. After deployment, verify the direct links and the old paths without a trailing slash. Check the fallback destinations, public filenames, hashes, search results and app updates.

## Deployment and recovery

Keep **Settings → Pages → Build and deployment → Source** set to **GitHub Actions**. A failed build leaves the previous deployment online. To recover from a bad update, restore the last working source and matching manifest together through a reviewed change to `main`. Publishing the raw `docs/` directory would bypass the release links and final checks.
