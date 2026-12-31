import { createHash } from 'node:crypto'
import { closeSync, lstatSync, mkdirSync, openSync, readFileSync, readSync, readdirSync, unlinkSync, writeFileSync } from 'node:fs'
import { basename, extname, join } from 'node:path'
import { parse } from 'parse5'

const pages = 'https://revivission.github.io'
const releases = 'https://github.com/revivission/flux-community/releases/download/'
const stagedPath = /^(?:files|(?:projects|skills|characters)\/[a-z0-9-]+)\/[\p{L}0-9_-][\p{L}0-9 &_-]*(?:\.[\p{L}0-9_-]+)*\.(?:zip|flux|fluxpack|fluxshow|mp4|vtt)$/u
const releaseName = /^[A-Za-z0-9_-]+(?:\.[A-Za-z0-9_-]+)*\.(?:zip|flux|fluxpack|fluxshow|mp4|vtt)$/
// These four historic URLs have no remaining inbound links in the guides.
const legacyStudy = /^files\/study-(?:luma-key|region-mask|text|trackpad)\.flux$/

// The full show can be hundreds of megabytes. Hash the staged version in chunks.
function digest(file) {
  const fd = openSync(file, 'r')
  const block = Buffer.allocUnsafe(1024 * 1024)
  const hash = createHash('sha256')
  try {
    let count
    while ((count = readSync(fd, block)) > 0) hash.update(block.subarray(0, count))
    return hash.digest('hex')
  } finally {
    closeSync(fd)
  }
}

// Edit only the href of actual links. Preserve the exported markup, scoped styles
// and inline scripts byte for byte, including pages with more than one link.
function rewrite(html, page, links) {
  const edits = []
  function visit(node) {
    if (node.tagName === 'a') {
      const href = node.attrs.find(a => a.name === 'href')?.value
      if (href) {
        const url = new URL(href, page)
        // Compare URL-encoded examples (spaces, ampersands and Unicode) to
        // manifest paths without treating an encoded slash as a directory.
        const asset = url.origin === pages && !/%2f/i.test(url.pathname) &&
          links.get(decodeURIComponent(url.pathname).normalize('NFC'))
        if (asset) {
          const { startOffset, endOffset } = node.sourceCodeLocation.attrs.href
          edits.push({ startOffset, endOffset, url: asset.url + url.search + url.hash })
          asset.count++
        }
      }
    }
    for (const child of node.childNodes ?? []) visit(child)
  }
  visit(parse(html, { sourceCodeLocationInfo: true }))
  for (const { startOffset, endOffset, url } of edits.sort((a, b) => b.startOffset - a.startOffset)) {
    html = html.slice(0, startOffset) + 'href="' + url.replaceAll('&', '&amp;').replaceAll('"', '&quot;') + '"' + html.slice(endOffset)
  }
  return html
}

// Keep the old filename as a directory so Pages serves the redirect as HTML.
// Both the filename and release tag come from the validated manifest.
function downloadPage(url) {
  const name = basename(url)
  return `<!doctype html>
<html lang="en">
<head>
  <meta charset="utf-8">
  <meta name="viewport" content="width=device-width, initial-scale=1">
  <meta name="robots" content="noindex">
  <link rel="icon" href="/flux-community/mark.svg" type="image/svg+xml">
  <meta http-equiv="refresh" content="0;url=${url}">
  <title>Download ${name} | Revivission Flux</title>
  <style>
    body { margin: 0; background: #101316; color: #eef4f4; font: 1rem/1.5 system-ui, sans-serif; }
    main { max-width: 34rem; margin: 12vh auto; padding: 1.5rem; }
    a { color: #65efd0; overflow-wrap: anywhere; text-underline-offset: .2em; }
  </style>
</head>
<body data-pagefind-ignore="all">
  <main>
    <img src="/flux-community/mark.svg" width="44" height="36" alt="Flux">
    <h1>Your download</h1>
    <p>If the download doesn’t start automatically, use this link.</p>
    <a href="${url}">Download ${name}</a>
  </main>
</body>
</html>
`
}

export function stageReleaseAssets(output, assets) {
  const links = new Map()
  const destinations = new Set()
  for (const { path, tag, sha256, asset = basename(path), bookmarkOnly = false } of assets) {
    if (typeof path !== 'string' || !stagedPath.test(path) ||
        typeof asset !== 'string' || !releaseName.test(asset) || extname(path) !== extname(asset) ||
        typeof tag !== 'string' || !/^library-[1-9][0-9]*$/.test(tag) ||
        typeof bookmarkOnly !== 'boolean' || (bookmarkOnly && !legacyStudy.test(path)))
      throw new Error('Invalid library download: ' + path)
    const key = '/flux-community/' + path.normalize('NFC')
    const url = releases + tag + '/' + asset
    if (links.has(key) || destinations.has(url.toLowerCase())) throw new Error('Duplicate library download: ' + path)
    destinations.add(url.toLowerCase())
    let file = output
    for (const part of path.split('/')) {
      file = join(file, part)
      if (lstatSync(file).isSymbolicLink()) throw new Error('Unexpected symlink: ' + path)
    }
    if (!lstatSync(file).isFile() || digest(file) !== sha256) throw new Error('Release asset mismatch: ' + path)
    links.set(key, { file, url, count: 0, bookmarkOnly })
  }

  const changes = new Map()
  for (const name of readdirSync(output, { recursive: true })) {
    if (!name.endsWith('.html')) continue
    const file = join(output, name)
    if (!lstatSync(file).isFile()) throw new Error('Expected HTML file: ' + name)
    const html = readFileSync(file, 'utf8')
    const updated = rewrite(html, pages + '/flux-community/' + name, links)
    if (updated !== html) changes.set(file, updated)
  }

  // Fail before removing any local copy if the templates no longer link to it.
  for (const [key, asset] of links) {
    if (!asset.count && !asset.bookmarkOnly) throw new Error('Missing download link: ' + key)
  }
  for (const [file, html] of changes) writeFileSync(file, html)
  for (const { file, count, url } of links.values()) {
    unlinkSync(file)
    mkdirSync(file)
    writeFileSync(join(file, 'index.html'), downloadPage(url))
    console.log('Release download:', url, '·', count, 'links')
  }
}
