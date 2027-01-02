import { existsSync, readFileSync, lstatSync, readdirSync } from 'node:fs'
import { checkPreview } from './asset-catalog.mjs'
import { join } from 'node:path'

// Allow site resources rather than trying to enumerate every archive and
// video format. A former download path may contain an HTML bookmark.
function siteResource(name) {
  return name === '.nojekyll' || name === 'robots.txt' || name === 'CNAME' ||
    /\.(?:html|css|m?js|json|xml|svg|png|jpe?g|webp|avif|ico|woff2?)$/i.test(name) ||
    /^pagefind\/.*\.(?:pagefind|pf_fragment|pf_index|pf_meta)$/.test(name)
}

// Measure exactly what the workflow uploads, including the fresh Pagefind index.
export function checkSize(output, budget = 1_000_000_000) {
  const index = join(output,'assets/catalog.v1.json')
  const catalog = existsSync(index) && lstatSync(index).isFile() ? JSON.parse(readFileSync(index)) : null
  const previews = new Map(Object.entries(catalog?.previews ?? {}))
  let bytes = 0
  const unexpected = []
  for (const name of readdirSync(output, { recursive: true })) {
    const info = lstatSync(join(output, name))
    if (info.isDirectory()) continue
    if (!info.isFile()) throw new Error('Expected a regular Pages file: ' + name)
    if (name.startsWith('assets/previews/')) {
      const key = name.slice('assets/previews/'.length)
      if (!/^[a-z0-9-]+\/[a-z0-9-]+\.(mp3|webp)$/.test(key) || !previews.has(key))
        throw Error('Undeclared catalog preview: ' + key)
      checkPreview(join(output,name),key,previews.get(key))
      previews.delete(key)
    } else if (name.startsWith('assets/') ?
      name !== 'assets/collections/index.html' &&
      !/^assets\/(?:catalog\.(?:css|js|v1\.json)|(?:(?:items|collections)\/[a-z0-9-]+\/)?index\.html)$/.test(name) :
      !siteResource(name)) unexpected.push(name)
    bytes += info.size
  }
  console.log(`Indexed Pages site: ${bytes} bytes, ${budget - bytes} bytes remaining`)
  if (unexpected.length) {
    throw new Error('Unexpected files on Pages. Publish downloads and videos on GitHub Releases ' +
      'and update publishing/release-assets.json before deploying:\n' + unexpected.sort().join('\n'))
  }
  if (bytes >= budget) throw new Error('Staged site exceeds the GitHub Pages size budget')
  if (previews.size) throw Error('Missing catalog previews: ' + [...previews.keys()].join(', '))
  if (catalog) {
    const downloads = [...catalog.items.flatMap(a => a.files), ...catalog.collections.map(c => c.bundle)]
    const pending = downloads.filter(f => f.status === 'pending')
    if (pending.length) throw Error('Unassigned catalog downloads: ' + pending.length +
      '. Verify the GitHub Release and update catalog/receipts.json before deploying. See catalog/README.md.')
  }
  return bytes
}

if (import.meta.main) checkSize(join(import.meta.dirname, '../_site'))
