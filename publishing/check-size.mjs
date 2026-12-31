import { lstatSync, readdirSync } from 'node:fs'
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
  let bytes = 0
  const unexpected = []
  for (const name of readdirSync(output, { recursive: true })) {
    const info = lstatSync(join(output, name))
    if (info.isDirectory()) continue
    if (!info.isFile()) throw new Error('Expected a regular Pages file: ' + name)
    if (!siteResource(name)) unexpected.push(name)
    bytes += info.size
  }
  console.log(`Indexed Pages site: ${bytes} bytes, ${budget - bytes} bytes remaining`)
  if (unexpected.length) {
    throw new Error('Unexpected files on Pages. Publish downloads and videos on GitHub Releases ' +
      'and update publishing/release-assets.json before deploying:\n' + unexpected.sort().join('\n'))
  }
  if (bytes >= budget) throw new Error('Staged site exceeds the GitHub Pages size budget')
  return bytes
}

if (import.meta.main) checkSize(join(import.meta.dirname, '../_site'))
