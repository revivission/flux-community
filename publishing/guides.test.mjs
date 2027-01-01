import assert from 'node:assert/strict'
import { readFileSync } from 'node:fs'
import { join } from 'node:path'
import test from 'node:test'
import { parse } from 'parse5'

// Test the exported pages themselves. A future export can otherwise undo a
// correction without touching any of the publishing code.
function article(page) {
  const root = parse(readFileSync(join(import.meta.dirname, '..', 'docs', page, 'index.html'), 'utf8'))
  const links = []
  const headings = []
  const shell = []
  function content(node, inside) {
    if (['script', 'style', 'template'].includes(node.tagName)) return ''
    if (node.nodeName === '#text') return inside ? node.value : ''
    const main = inside || node.tagName === 'main'
    const attr = name => node.attrs?.find(a => a.name === name)?.value
    if (main && node.tagName === 'a' && attr('href')) links.push(attr('href'))
    if (main && node.tagName === 'h2') headings.push(attr('id'))
    const text = (node.childNodes ?? []).map(child => content(child, main)).join('')
    if (main && node.tagName === 'pre' && attr('data-language') === 'sh') shell.push(text)
    return text + (main && ['p', 'div', 'li', 'h2'].includes(node.tagName) ? '\n' : '')
  }
  const text = content(root, false).replace(/\s+/g, ' ').trim()
  assert.ok(text, 'Missing main content on ' + page)
  return { text, shell, links, headings, downloads: links.filter(url => url.includes('/releases/download/')).slice(0, 3) }
}

test('Viewer Compare is discoverable from the example, setup and troubleshooting pages', () => {
  const path = 'generated/classic-effects'
  const anchor = 'compare-with-the-original'
  const guide = article(path)
  assert.ok(guide.headings.includes(anchor))
  for (const page of ['release', 'start', 'troubleshooting', 'roadmap', 'generated/controls',
    'generated/examples/chrysalis', 'generated/patches/image-loader', 'generated/patches/compare']) {
    assert.ok(article(page).links.includes(`/flux-community/${path}/#${anchor}`), page + ' needs the Compare link')
  }
  assert.match(guide.text, /Original.{0,40}left.{0,40}Output.{0,40}right/)
  for (const term of ['Flux Editor', 'Edit Viewer', 'Chrysalis', 'Lotus', 'Morpho', 'Image Loader',
    '⌘Return', 'Compare again', 'first frame', 'detached output', 'captures', 'exports']) {
    assert.ok(guide.text.includes(term), 'Missing Viewer Compare guidance for ' + term)
  }
  assert.match(article('troubleshooting').text, /Compare is disabled.*Image Loader/)
})

test('The release, download and agent guides identify the same public apps', () => {
  const { text, downloads } = article('release')
  const build = text.match(/Flux [\d.]+ beta \d+ · (Build \d+)\b/)?.[1]
  assert.ok(build, 'No current build in the release notes')
  const beta = text.match(/Flux [\d.]+ beta (\d+) · Build/)?.[1]
  assert.ok(beta, 'Missing beta edition in the release notes')
  const roadmap = article('roadmap')
  assert.equal(roadmap.headings.find(id => id?.startsWith('in-beta-')), 'in-beta-' + beta)
  assert.equal(downloads.length, 3)
  assert.deepEqual(article('start').downloads, downloads)
  for (const page of ['agent', 'generated/maestro']) {
    assert.equal(article(page).text.match(/\bBuild \d+\b/)?.[0], build, page + ' needs ' + build)
  }
})

test('Privacy identifies automatic checks and the contents of shared photos', () => {
  const { text } = article('privacy')
  assert.match(text, /automatic(?:ally)? check(?:s| for updates) (?:is|are) off by default/i)
  for (const term of ['GitHub', 'Editor and Player', '24 hours', 'manually', 'Image Folder', 'metadata']) {
    assert.ok(text.includes(term), 'Missing privacy disclosure for ' + term)
  }
  assert.doesNotMatch(text, /only when you ask/i)
})

test('Maestro gives reproducible inspection and rendering instructions', () => {
  const { text, shell } = article('generated/maestro')
  for (const term of ['Inspect values & activity…', 'Inspect control values…', 'Rehearsal',
    '--steps 61 --fps 30', '--image1', '--image2', '--smart', '--strength', 'fixed mix', 'Run show']) {
    assert.ok(text.includes(term), 'Check Maestro instructions for ' + term)
  }
  assert.ok(shell.length > 0)
  assert.match(shell[0], /set -C\s+flux_cli=/)
  for (const block of shell) assert.doesNotMatch(block, /^\s*flux\s/m)
})
