import { copyFileSync, readFileSync, writeFileSync } from 'node:fs'
import { join } from 'node:path'
import { parse } from 'parse5'

const base = '/flux-community/'
const attr = (node, key) => node.attrs?.find(a => a.name === key)?.value
const classes = node => (attr(node, 'class') ?? '').split(/\s+/)
const has = (node, name) => classes(node).includes(name)
const escape = s => s.replaceAll('&', '&amp;').replaceAll('<', '&lt;').replaceAll('>', '&gt;').replaceAll('"', '&quot;')

function* elements(node) {
  if (node.tagName) yield node
  for (const child of node.childNodes ?? []) yield* elements(child)
}

// The same film can accompany two projects, or a lesson and an example.
// Store one video ID and require an explicit match for every destination.
function catalog(videos) {
  const validSlug = value => typeof value === 'string' && /^[a-z0-9-]+$/.test(value)
  const pages = new Map()
  const ids = new Set()
  function add(path, section, video) {
    if (!/^[a-z0-9-]+(?:\/[a-z0-9-]+)*$/.test(path) || (section && !/^[a-z0-9-]+$/.test(section)))
      throw new Error('Invalid video destination: ' + path)
    if (!pages.has(path)) pages.set(path, new Map())
    const sections = pages.get(path)
    if (!sections.has(section)) sections.set(section, [])
    const items = sections.get(section)
    if (items.includes(video)) throw new Error('Duplicate viewing link: ' + video.id)
    items.push(video)
  }
  for (const video of videos) {
    const { id, title, duration, example, tutorial, projects = [], guides = [] } = video
    if (typeof id !== 'string' || !/^[\w-]{11}$/.test(id) || ids.has(id) ||
        typeof title !== 'string' || !title.trim() || typeof duration !== 'string' || !/^\d+:[0-5]\d$/.test(duration) ||
        !Array.isArray(projects) || !projects.every(validSlug) || !Array.isArray(guides) ||
        ((example !== undefined || tutorial !== undefined) && (!validSlug(example) || !Number.isInteger(tutorial) || tutorial < 1)) ||
        (!example && !projects.length && !guides.length)) throw new Error('Invalid or duplicate YouTube video: ' + id)
    ids.add(id)
    if (example) add('generated/examples/' + example, 'example', video)
    for (const slug of projects) add('library/' + slug, 'project', video)
    for (const guide of guides) {
      const [path, anchor, extra] = guide.split('#')
      if (extra !== undefined || anchor === '') throw new Error('Invalid guide: ' + guide)
      add(path, anchor ?? 'intro', video)
    }
  }
  return pages
}

function videoID(href) {
  const url = new URL(href, 'https://revivission.github.io/')
  if (url.hostname === 'youtu.be') return url.pathname.slice(1)
  if (['youtube.com', 'www.youtube.com'].includes(url.hostname))
    return url.pathname === '/watch' ? url.searchParams.get('v') : url.pathname.split('/')[2]
}

function row(videos, mode = 'detail') {
  const links = videos.map(({ id, title, duration, tutorial, showTitle }) => {
    const subject = escape(title)
    const detail = tutorial ? 'Tutorial ' + tutorial + ' · ' + subject : subject
    let label = detail + ' on YouTube'
    if (mode === 'tile') label = 'YouTube · Tutorial ' + tutorial + (videos.length > 1 ? ' · ' + subject : '')
    if (mode === 'project' && !showTitle) label = 'Watch on YouTube'
    return `<a class="watch-link" href="https://www.youtube.com/watch?v=${id}" aria-label="Watch ${detail} on YouTube · ${duration}">${label} <span>${duration}</span></a>`
  })
  return `<div class="watch-links watch-${mode}"${mode === 'detail' ? '' : ' data-pagefind-ignore'}>${links.join('')}</div>`
}

function playlists(items) {
  return '<div class="watch-links watch-playlists" data-pagefind-ignore>' +
    items.map(([id, name]) => `<a class="watch-link" href="https://www.youtube.com/playlist?list=${id}">${name} on YouTube</a>`).join('') + '</div>'
}

function render(html, path, sections, pages) {
  const nodes = [...elements(parse(html, { sourceCodeLocationInfo: true }))]
  const anchors = nodes.filter(n => n.tagName === 'a' && attr(n, 'href'))
  const present = new Set(anchors.map(n => videoID(attr(n, 'href'))))
  const edits = []
  const edit = (start, text, end = start) => edits.push({ start, end, text })
  const before = (n, text) => edit(n.sourceCodeLocation.startOffset, text)
  const after = (n, text) => edit(n.sourceCodeLocation.endOffset, text)
  function one(test, label) {
    const hits = nodes.filter(test)
    if (hits.length !== 1) throw new Error(`Expected one ${label} in ${path}, found ${hits.length}`)
    return hits[0]
  }
  const byClass = name => one(n => has(n, name), '.' + name)

  for (const [section, items] of sections) {
    // A hand-authored viewing link (including a Short) takes precedence.
    const missing = items.filter(v => !present.has(v.id))
    if (!missing.length) continue
    const links = row(missing)
    if (section === 'example') {
      const download = one(n => n.tagName === 'a' && attr(n, 'download') != null && attr(n, 'href')?.endsWith('.flux'), 'scene download')
      let block = download
      while (block && block.tagName !== 'p') block = block.parentNode
      if (!block) throw new Error('Missing example download paragraph in ' + path)
      before(block, links)
    } else if (section === 'project') {
      after(one(n => n.tagName === 'p' && has(n.parentNode, 'files'), 'project description'), links)
    } else if (section === 'intro') {
      if (path === 'home') after(byClass('paths'), links)
      else if (path === 'characters') after(byClass('cast-lead'), links)
      else edit(byClass('sl-markdown-content').sourceCodeLocation.startTag.endOffset, links)
    } else {
      const heading = one(n => /^h[2-4]$/.test(n.tagName) && attr(n, 'id') === section, '#' + section)
      after(has(heading.parentNode, 'sl-heading-wrapper') ? heading.parentNode : heading, links)
    }
    for (const video of missing) present.add(video.id)
  }

  if (path === 'gallery' || path === 'home') {
    const grid = byClass('examples')
    // The exported filter counts and hides ".examples a". Scope that class
    // to the original example links so a video never counts as a second card.
    const loc = grid.sourceCodeLocation.attrs.class
    const scope = classes(grid).filter(c => c.startsWith('astro-')).join(' ')
    edit(loc.startOffset, `class="tiles watch-gallery ${scope}"`, loc.endOffset)
    const cards = grid.childNodes.filter(n => n.tagName === 'a')
    if (path === 'gallery') {
      before(one(n => attr(n, 'id') === 'gallery-filter', 'gallery filter'), playlists([['PLFCeFxqk6kjg', 'Flux tutorials']]))
      for (const key of pages.keys()) {
        if (key.startsWith('generated/examples/') && !cards.some(n => attr(n, 'href') === base + key + '/'))
          throw new Error('Missing gallery card for ' + key)
      }
    }
    for (const card of cards) {
      const key = attr(card, 'href').slice(base.length, -1)
      const videos = pages.get(key)?.get('example')
      before(card, `<div class="watch-card"><div class="examples ${scope}">`)
      after(card, '</div>' + (videos ? row(videos, 'tile') : '') + '</div>')
    }
  }
  if (path === 'library') {
    after(byClass('lead'), playlists([['PLEeXiJbhzrvo', 'Flux Creations'], ['PLAuwG_PAcNt8', 'Flux Storytelling']]))
    for (const [key, targets] of pages) {
      if (!targets.has('project')) continue
      const card = one(n => has(n, 'entry') && attr(n, 'href') === base + key + '/', key)
      before(card, '<div class="watch-project-card">')
      after(card, row(targets.get('project'), 'project') + '</div>')
    }
  }
  if (!edits.length) return html
  edit(one(n => n.tagName === 'head', 'head').sourceCodeLocation.endTag.startOffset,
    `<link rel="stylesheet" href="${base}viewing.css">`)
  for (const { start, end, text } of edits.reverse().sort((a, b) => b.start - a.start))
    html = html.slice(0, start) + text + html.slice(end)
  return html
}

export function stageViewing(output, videos) {
  const pages = catalog(videos)
  const files = new Set([...pages.keys(), 'home', 'gallery', 'library'])
  for (const path of files) {
    const file = join(output, path === 'home' ? '' : path, 'index.html')
    const html = readFileSync(file, 'utf8')
    const result = render(html, path, pages.get(path) ?? [], pages)
    if (result !== html) writeFileSync(file, result)
  }
  copyFileSync(join(import.meta.dirname, 'viewing.css'), join(output, 'viewing.css'))
  console.log(`Viewing links: ${videos.length} videos across ${files.size} pages`)
}
