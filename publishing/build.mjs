import { execFileSync } from 'node:child_process'
import { cpSync, lstatSync, mkdirSync, readFileSync, rmSync, writeFileSync } from 'node:fs'
import { join } from 'node:path'
import { parse } from 'parse5'
import { parse as parseYaml } from 'yaml'
import { stageReleaseAssets } from './release-assets.mjs'
import { stageViewing } from './viewing.mjs'
import { stageProjects } from './projects.mjs'
import { stageCharacters } from './characters.mjs'
import { stageAssets } from './assets.mjs'
import { stagePlayerIdeas } from './roadmap.mjs'

const repo = 'https://github.com/revivission/flux-community'
const git = (root, ...args) => execFileSync('git', args, { cwd: root, encoding: 'utf8' })

// Use the same committed tree for discovery, source links and downloads.
// A local build must never pack a contributor's untracked files.
function discover(root, revision) {
  const skills = new Map()
  const tree = git(root, 'ls-tree', '-rz', revision + ':skills')
  for (const entry of tree.split('\0').filter(Boolean)) {
    const [mode, , object] = entry.slice(0, entry.indexOf('\t')).split(' ')
    const path = entry.slice(entry.indexOf('\t') + 1)
    const [slug, ...parts] = path.split('/')
    if (!parts.length && slug === 'README.md') continue
    if (!/^flux-[a-z0-9]+(-[a-z0-9]+)*$/.test(slug) || !parts.length)
      throw new Error(`Expected skills/flux-<action>/, found skills/${path}`)
    if (!['100644', '100755'].includes(mode) || parts.some(p => p.startsWith('.') || /[\\:\x00-\x1f]/.test(p)))
      throw new Error(`Only regular, non-hidden skill files are allowed: skills/${path}`)
    if (!skills.has(slug)) skills.set(slug, new Map())
    skills.get(slug).set(parts.join('/'), object)
  }
  return skills
}

function metadata(root, slug, files) {
  if (!files.has('SKILL.md')) throw new Error(`${slug} is missing SKILL.md`)
  for (const dir of ['examples/', 'tests/']) {
    if (![...files.keys()].some(name => name.startsWith(dir)))
      throw new Error(`${slug} is missing files under ${dir}`)
  }
  const text = git(root, 'cat-file', 'blob', files.get('SKILL.md'))
  const match = /^---[ \t]*\r?\n([\s\S]*?)\r?\n---[ \t]*(?:\r?\n|$)/.exec(text)
  if (!match) throw new Error(`${slug}/SKILL.md needs YAML front matter`)
  const info = parseYaml(match[1], { maxAliasCount: 0 })
  if (info?.name !== slug) throw new Error(`${slug}/SKILL.md name must match the folder`)
  const id = slug.slice('flux-'.length)
  const title = info.title ?? id.split('-').map(s => s[0].toUpperCase() + s.slice(1)).join(' ')
  if (![title, info.description].every(s => typeof s === 'string' && s.trim()))
    throw new Error(`${slug}/SKILL.md needs a nonempty title and description`)
  return { slug, id, title: title.trim(), description: info.description.trim() }
}

const attr = (node, name) => node.attrs?.find(a => a.name === name)?.value
const classes = node => (attr(node, 'class') ?? '').split(/\s+/)

function* elements(node) {
  if (node.tagName) yield node
  for (const child of node.childNodes ?? []) yield* elements(child)
}

// Insert into the existing grid without serializing the rest of the Astro page.
// Read its scoped CSS class on each build so a docs refresh can change the hash.
function library(html) {
  const nodes = [...elements(parse(html, { sourceCodeLocationInfo: true }))]
  const grids = nodes.filter(n => classes(n).includes('entries') && classes(n.parentNode).includes('skills-library'))
  const grid = grids[0]
  const scope = grid && classes(grid).find(c => /^astro-[a-z0-9]+$/.test(c))
  if (grids.length !== 1 || !scope || !grid.sourceCodeLocation.endTag)
    throw new Error('Expected one scoped .skills-library .entries grid in docs/skills/index.html')
  const icon = name => {
    const svg = [...elements(grid)].find(n => n.tagName === 'svg' && classes(n).includes(name))
    const loc = svg?.sourceCodeLocation
    return loc ? html.slice(loc.startOffset, loc.endOffset) : ''
  }
  return {
    scope,
    download: icon('lucide-download'),
    arrow: icon('lucide-arrow-up-right'),
    offset: grid.sourceCodeLocation.endTag.startOffset,
    featured: new Set(grid.childNodes.filter(n => n.tagName === 'article').map(n => attr(n, 'aria-labelledby'))),
    ids: new Set(nodes.map(n => attr(n, 'id'))),
  }
}

const escape = text => text.replaceAll('&', '&amp;').replaceAll('<', '&lt;').replaceAll('>', '&gt;').replaceAll('"', '&quot;')

function card({ slug, id, title, description }, revision, { scope, download, arrow }, { preview, scene }) {
  const source = `${revision}/skills/${slug}`
  const base = `/flux-community/skills/${slug}/`
  const label = escape(title)
  return `
<article class="${scope}" aria-labelledby="${id}" style="overflow-wrap:anywhere;display:flex">
  <h2 class="${scope}" id="${id}">${label}</h2>
  ${preview ? `<img src="${base}preview.png" alt="" loading="lazy" style="width:100%;aspect-ratio:16/9;object-fit:cover;border-radius:.65rem">` : ''}
  <p class="${scope}">${escape(description)}</p>
  <div class="downloads ${scope}">
    <a class="${scope}" href="${base}${slug}.zip" download aria-label="Download skill for ${label} (.zip)">${download} Download skill <small class="${scope}">.zip</small></a>
    ${scene ? `<a class="${scope}" href="${base}${slug}.flux" download aria-label="Editable scene for ${label} (.flux)">${download} Editable scene <small class="${scope}">.flux</small></a>` : ''}
  </div>
  <nav class="${scope}" aria-label="${label} on GitHub">
    <a class="${scope}" href="${repo}/blob/${source}/SKILL.md">Skill ${arrow}</a>
    <a class="${scope}" href="${repo}/tree/${source}/examples">Examples ${arrow}</a>
    <a class="${scope}" href="${repo}/tree/${source}/tests">Tests ${arrow}</a>
  </nav>
</article>`
}

function downloads(root, revision, slug, files, output) {
  const dir = join(output, 'skills', slug)
  mkdirSync(dir)
  git(root, 'archive', '--format=zip', '--mtime=1980-01-01T00:00:00Z',
    '--output=' + join(dir, slug + '.zip'), revision + ':skills', '--', slug)

  // Optional assets are data. Never run any code from a skill.
  function asset(path, name, valid) {
    if (!files.has(path)) return false
    const bytes = execFileSync('git', ['cat-file', 'blob', files.get(path)], { cwd: root, maxBuffer: 100 * 1024 * 1024 })
    if (!valid(bytes)) throw new Error(`Invalid ${slug}/${path}`)
    writeFileSync(join(dir, name), bytes)
    return true
  }
  const preview = asset('examples/preview.png', 'preview.png', b => b.subarray(0, 8).toString('hex') === '89504e470d0a1a0a')
  const scene = asset('examples/scene.flux', slug + '.flux', b => Array.isArray(JSON.parse(b).patches))
  return { preview, scene }
}

export function build(root, releaseAssets = [], videos = []) {
  const revision = git(root, 'rev-parse', 'HEAD').trim()
  const output = join(root, '_site')
  const docs = join(root, 'docs')
  rmSync(output, { recursive: true, force: true })
  cpSync(docs, output, {
    recursive: true,
    filter(path) {
      if (lstatSync(path).isSymbolicLink()) throw new Error(`Unexpected symlink in docs: ${path}`)
      return path !== join(docs, 'pagefind')
    },
  })

  const index = join(output, 'skills/index.html')
  const html = readFileSync(index, 'utf8')
  const grid = library(html)
  const cards = []
  const skills = discover(root, revision)
  for (const [slug, files] of skills) {
    const skill = metadata(root, slug, files)
    // Hand-authored interactive cards own their reviewed assets and source links.
    if (grid.featured.has(skill.id)) continue
    if (grid.ids.has(skill.id)) throw new Error(`${slug} conflicts with an existing page anchor`)
    const assets = downloads(root, revision, slug, files, output)
    cards.push(card(skill, revision, grid, assets))
  }
  const { offset, featured } = grid
  writeFileSync(index, html.slice(0, offset) + cards.join('') + html.slice(offset))
  console.log(`Skills library: ${featured.size} featured, ${cards.length} generated`)
  stageCharacters(root, output, revision)
  stageProjects(root, output, revision)
  if (releaseAssets.length) stageReleaseAssets(output, releaseAssets)
  if (videos.length) stageViewing(output, videos)
  stageAssets(root, output, releaseAssets)
  return revision
}

if (import.meta.main) {
  const assets = JSON.parse(readFileSync(join(import.meta.dirname, 'release-assets.json')))
  if (!Array.isArray(assets)) throw new Error('Expected an array of library downloads')
  const videos = JSON.parse(readFileSync(join(import.meta.dirname, 'videos.json')))
  if (!Array.isArray(videos) || !videos.length) throw new Error('Expected a list of YouTube videos')
  const revision = build(join(import.meta.dirname, '..'), assets, videos)
  stagePlayerIdeas(join(import.meta.dirname, '../_site/roadmap'), process.env.PLAYER_VOTES, revision)
}
