# Publishing the Skills library

[Community documentation](../.github/workflows/pages.yml) builds the public site on pull requests and every push to `main`. Only a successful build on `main` can deploy, and only when the Pages source is **GitHub Actions**. Pull requests validate without publishing.

## How a skill reaches the library

1. Add a [skill folder](../skills/README.md#contribute-a-skill) to a pull request. Review everything in the folder, including scripts and embedded media. The build checks the format. Reviewers still need to try the skill and verify reuse rights.
2. The build copies `docs/` into a fresh `_site/`. It reads committed folders under `skills/`, adds cards to the library, creates ZIPs and pins GitHub links to the same commit. It copies optional preview and scene files when provided. Pagefind rebuilds the search index.
3. After activation, merging the pull request publishes the site. A later change or removal updates generated cards and downloads on the next build. A fresh documentation export goes through the same process. Nothing writes back to the repository.

Interactive cards already in the exported library keep their reviewed previews, downloads and links. Their heading IDs match the skill names without `flux-`. To change or retire one of these featured cards, update the documentation export too. Keep the scoped `.skills-library .entries` grid and each featured article's `aria-labelledby` in that export.

## Check a build locally

Use Node 24, Git with `archive --mtime` support and `unzip`. Commit your skill on a local branch first. Run these commands from the repository root.

```sh
npm ci --ignore-scripts --prefix publishing
npm test --prefix publishing
npm run build --prefix publishing
```

The build replaces `_site/`. Serve that directory at `/flux-community/` to test the links and search. The tests use temporary repositories, including a fourth skill that never enters the site.

## Activate or roll back

After merging the workflow and checking its build, a maintainer can select **Settings → Pages → Build and deployment → Source → GitHub Actions**. Run **Actions → Community documentation → Run workflow** on `main` once. Verify the [library](https://revivission.github.io/flux-community/skills/), search and downloads. Subsequent pushes deploy automatically.

If a build fails, the previous deployment stays online. To return to the exported site, stop any pending deployment and select **Deploy from a branch** with `main` and `/docs`. That version includes only the featured cards. The workflow skips deployment in branch mode.
