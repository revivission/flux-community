# Community assets

Find a reusable part of a demo, see what it does and follow its guide in Flux. Start with [Steamboat](collections/steamboat.json). In the catalog, search for “steam whistle”, choose **Sound effects**, then select **short** under **Tags**. Play the peep quietly. Open **Use in Flux** for the Sample Player settings. For a visual example, find **Glass deck**, change Travel at Depth 1 and try the same movement at Depth 0.

Open **Collections** on the Community website to browse by cover artwork, or use the **Asset catalog** to search across collections. Download individual files or use **Collection ZIP** to take a whole set offline. The ZIP uses shorter filenames. Its **index.html** works without a server. Silent character Stages, rehearsals and Player packs have different roles. The Character library can offer a separate Stage with Voice. See the [sample license](https://revivission.github.io/flux-community/generated/sample-license/) and each item's credits.

## Contribute a collection

We expect many collections. Look through current and earlier demos for parts that make sense outside the original scene. For example, a steering creak might also belong in a collection of mechanical sounds. Search the catalog first. Reuse the existing ID and edition when the file is unchanged.

1. Check the source, reuse rights, AI credits and any required attribution for each part and for redistribution in a bundle. Isolate the asset, remove private paths and unused material, and try it in a fresh project. Keep the producing project and release inputs recoverable.
2. Follow the [Steamboat asset records](assets/steamboat.json). Use schema version 1, unique lowercase hyphenated IDs, positive integer versions, canonical tags, aliases, project slugs, previews, related IDs and steps tested on a named build. A title change preserves the ID. Changed bytes require a new version and a new release filename. Never replace an existing release in place.
3. Add a [collection record](collections/steamboat.json). The gallery uses the record’s cover artwork, name and summary. It counts unique assets from the collection’s groups each time the site builds. Never type a total into a title, summary or guide. The count includes all listed assets, including those still awaiting release or on hold. The ordered groups reference `id@version` and share one item page per ID. Reusing an asset in another collection preserves its archive path and digest. The current index holds one active version per ID. Update all affected pins and edition manifests together. Retain previous releases. Each ZIP includes an offline guide, member checksums and only reviewed, named members.
4. Keep reviewed previews in `previews/<source>/` and record their SHA-256 values in [previews.json](previews.json). Use WebP at most 250 KiB per image. Gesture sheets are 3 × 3 cells. The six-second previews use three 4 × 4 sheets, eight frames per second, all cells 384 × 216. Use short, reduced-volume MP3 clips at most 96 KiB each, mono 48 kHz at 96 kbps. No production WAV, PNG, Flux file, video or ZIP belongs in the catalog tree or Pages output. Keep recordings, score sources, private continuation data and reference scans out of the catalog.
5. Run the [publisher checks](../publishing/README.md). For review before hosting, run `node publishing/build.mjs` from the repository root. Serve `_site/` under `/flux-community/`. Check `assets/`, `assets/collections/`, `assets/collections/steamboat/`, `assets/items/steamboat-whistle-peep/` and `assets/catalog.v1.json`. Test search, keyboard, mobile, no-script navigation, the ZIP list and source links. Pending files show a status and a null URL. The final deployment check intentionally fails until all pending files have receipts.

## Track what a file contains

Keep references on the file that contains the material. A manual Stage, Editor rehearsal and Player loop have different dependencies. Use `embeds` on each file, with an empty array for a standalone file. Each reference names the exact `asset-id@version/role` in the active catalog. For example, Glass deck embeds `steamboat-moorings@1/original`, `steamboat-riverbank@1/original`, `steamboat-deck@1/original` and `steamboat-bones@1/stage`. The publisher resolves nested references before checking every collection ZIP. It rejects missing versions, missing roles, repeated edges and cycles. A guide mentioning a second file does not imply the first file contains it.

For each original project, include a `demos` record for each source download with its project path, exact release digest and embedded file references. Verify both the editable scene and the Player pack against the existing library manifest. The public index lists the demo records, their `reviewRequired` flag and the triggering pins in `withdrawnBy`. Never infer dependencies from a shared display name. The original Steamboat film uses Bones Apart. Glass deck uses the manual Bones Stage.

Check these records against the source files when preparing a release. The Steamboat packager walks the scene graphs, checks the ordered Stage artwork and ports across encodings, and matches the image and sound bytes. It also recognizes two deck variants that include a painted ground shadow. Review derived material manually when adding collections. An exact byte comparison alone can miss an edited copy.

## Studio release handoff for Steamboat

Use the [demo](../demos/steamboat/) at the reviewed Community revision and the original **silent** cast from [the reviewed cast revision](https://github.com/revivission/flux-community/tree/259178f7b471475620328a999c1797f1a039ce34/demos/character-stages/cast). The cast source is in [#73](https://github.com/revivission/flux-community/pull/73). The regular website build does not depend on that PR. The [recipe](recipes/steamboat/) retains the offline instructions and the glass graph with named references instead of embedded media.

From the repository root, set `CAST` to the reviewed checkout's `demos/character-stages/cast` directory. Use a new directory outside Git for the release. The [offline packager](../publishing/prepare-steamboat.py) needs only Python's standard library. It reads the named demo layers and synthesized cues, rebuilds the self-contained glass deck, verifies every member and writes the release only on a complete match.

```sh
work=$(mktemp -d)
python3 -I publishing/prepare-steamboat.py --cast "$CAST" --output "$work/upload"
(cd "$work/upload" && shasum -a 256 -c SHA256SUMS)
```

Expect the individual files listed in the catalog plus `steamboat-v2-collection.zip` and `SHA256SUMS`. The ZIP is 63,013,420 bytes with SHA-256 `87bf970d13977d390074fe910b5e0f163cf0e18921021d4de6f7cfee3f1c07f1`. The [file records](assets/steamboat.json) give the release name, exact size and digest of every individual download. The [collection](collections/steamboat.json) pins every member. The reference ZIP used Python 3.12 with zlib 1.2.12, compression level 4. If compression differs, recover the exact approved archive or reproduce the reviewed environment. Stop on a digest mismatch.

Edition 2 retains the version 1 downloads. The revised offline HTML and Markdown guides use the same instructions as the website, substituting the relative path of each archive member. The packager regenerates the internal checksums. Use the new ZIP and matching SHA256SUMS together.

- Review rights and credits, then complete the [independent walkthrough](#independent-walkthrough) with a new extraction.
- Follow the [Community release procedure](../publishing/README.md#publish-downloads-on-github-releases) for the next unused `library-N` prerelease with `--latest=false`. Upload the verified files and checksums. Preserve the previous releases.
- Download the published files anonymously into a **fresh** directory. Set `TAG` to the actual tag and `READBACK` to that directory. Run the following from this PR checkout. The verifier checks local bytes against the reviewed records. Studio must establish that they came from the stated public tag.

```sh
(cd "$READBACK" && shasum -a 256 -c SHA256SUMS)
node publishing/verify-catalog.mjs "$TAG" "$READBACK" > "$work/receipts.json"
```

- After both checks succeed, review the result, copy it to [receipts.json](receipts.json) and commit the receipts on the PR branch. Each entry binds a unique filename to its tag, bytes and SHA-256. HTML and the public index use the same derived GitHub URL. No local staged copy is required for catalog downloads. The existing [staged library manifest](../publishing/release-assets.json) retains its own byte checks.
- Run `npm test --prefix publishing`, `npm run build --prefix publishing` and both [audio checks](../publishing/README.md). Verify a public download and the restored ZIP against the index. Merge only after review and passing checks. After deployment, verify the catalog, project links, search, previous bookmarks and public files again.

## Independent walkthrough

Use a fresh Flux session and a disposable folder. Give a creator the candidate and the following goals. Let them use just the guides without coaching. Record the Flux build, which guide they used, the first point they needed help and what resolved it. Repeat any corrected steps before sign-off.

| Goal | What to observe | Result and first help needed |
| --- | --- | --- |
| Play Whistle peep with a Button in a new composition | One click produces one peep. The creator can change and restore the rate. | Awaiting creator |
| Replace the foreground artwork in Glass deck using Moorings | The posts disappear and reappear. The replacement follows the original motion. | Awaiting creator |
| Load Bones into a new composition and move its gestures | The knee tucks, the leg kicks, the skull nods and the actor returns to rest. | Awaiting creator |

Report the results on the PR. Browser checks and rendered test scenes are useful technical evidence. Independent acceptance requires the creator’s observations.

## Recovery and retention

Track the records, recipes, reviewed previews, receipts, tests and publisher in Git. Rebuild the disposable site from the matching commit. Studio retains exact production bytes and checksums on GitHub Releases and the approved sources until recovery is verified. Keep staging and anonymous readback outside Git.

1. For a withdrawal, replace the affected receipt’s `tag` with a nonempty public `withdrawn` explanation. Keep its bytes and SHA-256. Preserve a private record of the original tag for recovery. Rebuild. The item guide stays available and the affected file, every embedding download and all affected ZIPs lose their URLs. Review both the HTML and `assets/catalog.v1.json` for the explanation and `withdrawnBy` pins.
2. Check the build warnings and `demos` in the index. For example, withdrawing Moorings also blocks Glass deck, the affected Editor rehearsals, the affected Player loops and the Steamboat ZIP. The independent Stages and unrelated sounds remain available. Review the original Steamboat demo files on Library 4. The catalog reports them to Studio and does not change their hosting or the original project.
3. Check previews, posters, gesture sheets, sound clips, other galleries, older ZIPs and existing GitHub Release files. Removing a link from Pages leaves direct URLs accessible. Studio should remove or replace affected previews and take down unsafe hosted copies wherever necessary, including original demo downloads and historical bookmarks. Verify direct URLs anonymously and document the decision. Coordinate any required edits to source files and other manifests.
4. Before reinstatement, verify the approved bytes from the actual hosted release. Restore a verified binding only for the cleared withdrawal. Rebuild from the receipts and check every affected path again. Other withdrawals remain in force. Changed files require new versions and new bindings.
5. For rollback, restore the previous reviewed catalog and receipts together. Carry forward all withdrawals and verify the published bytes before deploying. A previous edition without dependency tracking needs a manual check of every embedded copy before it can be used.
