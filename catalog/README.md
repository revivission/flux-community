# Community assets

Find a reusable part of a demo, see what it does and follow its guide in Flux. Start with [Steamboat](collections/steamboat.json). In the catalog, search for “steam whistle”, choose **Sound effects**, then select **short** under **Tags**. Play the peep quietly. Open **Use in Flux** for the Sample Player settings. For a visual example, find **Glass deck**, change Travel at Depth 1 and try the same movement at Depth 0.

The catalog lives on the Community website. Download individual files or use **Collection ZIP** to take a whole set offline. The ZIP uses shorter filenames. Its **index.html** works without a server. Silent character Stages, rehearsals and Player packs have different roles. The Character library can offer a separate Stage with Voice. See the [sample license](https://revivission.github.io/flux-community/generated/sample-license/) and each item's credits.

## Contribute a collection

We expect many collections. Look through current and earlier demos for parts that make sense outside the original scene. For example, a steering creak might also belong in a collection of mechanical sounds. Search the catalog first. Reuse the existing ID and edition when the file is unchanged.

1. Check the source, reuse rights, AI credits and any required attribution for each part and for redistribution in a bundle. Isolate the asset, remove private paths and unused material, and try it in a fresh project. Keep the producing project and release inputs recoverable.
2. Follow the [Steamboat asset records](assets/steamboat.json). Use schema version 1, unique lowercase hyphenated IDs, positive integer versions, canonical tags, aliases, project slugs, previews, related IDs and steps tested on a named build. A title change preserves the ID. Changed bytes require a new version and a new release filename. Never replace an existing release in place.
3. Add a [collection record](collections/steamboat.json). Its ordered groups reference `id@version` and share one item page per ID. Reusing an asset in another collection preserves its archive path and digest. The current index holds one active version per ID. Update all affected pins and edition manifests together. Retain previous releases. Each ZIP includes an offline guide, member checksums and only reviewed, named members.
4. Keep reviewed previews in `previews/<source>/` and record their SHA-256 values in [previews.json](previews.json). Use WebP at most 250 KiB per image. Gesture sheets are 3 × 3 cells. The six-second previews use three 4 × 4 sheets, eight frames per second, all cells 384 × 216. Use short, reduced-volume MP3 clips at most 96 KiB each, mono 48 kHz at 96 kbps. No production WAV, PNG, Flux file, video or ZIP belongs in the catalog tree or Pages output. Keep recordings, score sources, private continuation data and reference scans out of the catalog.
5. Run the [publisher checks](../publishing/README.md). For review before hosting, run `node publishing/build.mjs` from the repository root. Serve `_site/` under `/flux-community/`. Check `assets/`, `assets/collections/steamboat/`, `assets/items/steamboat-whistle-peep/` and `assets/catalog.v1.json`. Test search, keyboard, mobile, no-script navigation, the ZIP list and source links. Pending files show a status and a null URL. The final deployment check intentionally fails until all pending files have receipts.

## Studio release handoff for Steamboat

Use the [demo](../demos/steamboat/) at the reviewed Community revision and the original **silent** cast from [the reviewed cast revision](https://github.com/revivission/flux-community/tree/259178f7b471475620328a999c1797f1a039ce34/demos/character-stages/cast). The cast source is in [#73](https://github.com/revivission/flux-community/pull/73). The regular website build does not depend on that PR. The [recipe](recipes/steamboat/) retains the offline instructions and the glass graph with named references instead of embedded media.

From the repository root, set `CAST` to the reviewed checkout's `demos/character-stages/cast` directory. Use a new directory outside Git for the release. The [offline packager](../publishing/prepare-steamboat.py) needs only Python's standard library. It reads the named demo layers and synthesized cues, rebuilds the self-contained glass deck, verifies every member and writes the release only on a complete match.

```sh
work=$(mktemp -d)
python3 -I publishing/prepare-steamboat.py --cast "$CAST" --output "$work/upload"
(cd "$work/upload" && shasum -a 256 -c SHA256SUMS)
```

Expect 30 individual files plus `steamboat-v1-collection.zip` and `SHA256SUMS`. The ZIP has 37 members, 63,004,778 bytes and SHA-256 `1dd6a01bc12d2b6940ec9417b106d44230d5b7c7116495ac383a016ffa00e3ae`. The [file records](assets/steamboat.json) give the release name, exact size and digest of every individual download. The [collection](collections/steamboat.json) pins every member. The reference ZIP used Python 3.12 with zlib 1.2.12, compression level 4. If compression differs, recover the exact approved archive or reproduce the reviewed environment. Stop on a digest mismatch.

- Review rights, credits, the silent cast, the individual imports and a fresh offline extraction. Have a creator try the whistle, moorings and glass deck using the instructions alone.
- Follow the [Community release procedure](../publishing/README.md#publish-downloads-on-github-releases) for the next unused `library-N` prerelease with `--latest=false`. Upload the verified files and checksums. Preserve the previous releases.
- Download the published files anonymously into a **fresh** directory. Set `TAG` to the actual tag and `READBACK` to that directory. Run the following from this PR checkout. The verifier checks local bytes against the reviewed records. Studio must establish that they came from the stated public tag.

```sh
(cd "$READBACK" && shasum -a 256 -c SHA256SUMS)
node publishing/verify-catalog.mjs "$TAG" "$READBACK" > "$work/receipts.json"
```

- After both checks succeed, review the result, copy it to [receipts.json](receipts.json) and commit the receipts on the PR branch. Each entry binds a unique filename to its tag, bytes and SHA-256. HTML and the public index use the same derived GitHub URL. No local staged copy is required for catalog downloads. The existing [staged library manifest](../publishing/release-assets.json) retains its own byte checks.
- Run `npm test --prefix publishing`, `npm run build --prefix publishing` and both [audio checks](../publishing/README.md). Verify a public download and the restored ZIP against the index. Merge only after review and passing checks. After deployment, verify the catalog, project links, search, previous bookmarks and public files again.

## Recovery and retention

Track the records, recipes, reviewed previews, receipts, tests and publisher in Git. Rebuild the disposable site from the matching commit. Studio retains exact production bytes and checksums on GitHub Releases and the approved sources until recovery is verified. Keep staging and anonymous readback outside Git.

For a withdrawal, replace the affected receipt's `tag` with a nonempty `withdrawn` explanation, keeping its bytes and digest. The item page stays available, and every bundle containing that asset loses its link. Withdraw unsafe files at the release itself too. For a rollback, restore the previous reviewed catalog and receipts together, carry forward withdrawals and recheck the public bytes before deploying.
