import { mkdirSync, readFileSync, writeFileSync } from 'node:fs'
import { join } from 'node:path'
import { defaultTreeAdapter as dom, parse, parseFragment, serialize, serializeOuter } from 'parse5'

const base = '/flux-community/'
const repo = 'https://github.com/revivission/flux-community'
const path = p => base + 'library/' + p.slug + '/'
const files = p => base + 'projects/' + p.slug + '/'
const attr = (node, key) => node.attrs?.find(a => a.name === key)?.value

function* elements(node) {
  if (node.tagName) yield node
  for (const child of node.childNodes ?? []) yield* elements(child)
}

// Reuse the exported Astro components, scoped styles and icons. If the template
// changes, stop the build instead of shipping a partially populated project.
function one(root, tag, key, value) {
  const hits = [...elements(root)].filter(n => n.tagName === tag && (!key ||
    (key === 'class' ? attr(n, key)?.split(/\s+/).includes(value) : attr(n, key) === value)))
  if (hits.length !== 1) throw new Error(`Expected one project template ${tag} ${value ?? ''}`)
  return hits[0]
}

function set(node, key, value) {
  const field = node.attrs.find(a => a.name === key)
  if (!field) throw new Error(`Missing project template attribute ${key}`)
  field.value = value
}

function text(node, value) {
  node.childNodes = []
  dom.insertText(node, value)
}

function preview(root, p) {
  const image = one(root, 'img')
  set(image, 'src', files(p) + 'preview.jpg')
  set(image, 'alt', p.alt)
}

function card(template, p) {
  const article = one(parseFragment(template), 'article')
  set(article, 'data-demo', p.demo)
  set(article, 'data-experiment', p.experiment)
  set(one(article, 'a', 'class', 'entry'), 'href', path(p))
  preview(article, p)
  text(one(article, 'h2'), p.title)
  text(one(article, 'p'), p.description)
  return serializeOuter(article)
}

// Limit project notes to text, simple emphasis, numbered steps and HTTPS citations.
function notes(source) {
  const safe = source.replaceAll('&', '&amp;').replaceAll('<', '&lt;').replaceAll('>', '&gt;')
    .replace(/\*\*([^*\n]+)\*\*/g, '<strong>$1</strong>')
    .replace(/\*([^*\n]+)\*/g, '<em>$1</em>')
    .replace(/\[([^\]\n]+)\]\((https:\/\/[a-z0-9.-]+\/[\w./~-]*)\)/gi, '<a href="$2">$1</a>')
  const html = safe.trim().split(/\n\s*\n/).map(block => {
    const lines = block.split('\n')
    if (lines.every(line => /^\d+\.\s+/.test(line))) {
      return '<ol>' + lines.map(line => '<li>' + line.replace(/^\d+\.\s+/, '') + '</li>').join('') + '</ol>'
    }
    return '<p>' + block + '</p>'
  }).join('')
  return parseFragment(html).childNodes
}

function detail(template, p) {
  const page = parse(template)
  const url = 'https://revivission.github.io' + path(p)
  text(one(page, 'title'), p.title + ' | Revivission Flux')
  text(one(page, 'h1'), p.title)
  set(one(page, 'link', 'rel', 'canonical'), 'href', url)
  set(one(page, 'meta', 'name', 'description'), 'content', p.description)
  for (const [key, content] of Object.entries({ title: p.title, url, description: p.description })) {
    set(one(page, 'meta', 'property', 'og:' + key), 'content', content)
  }

  const body = one(page, 'div', 'class', 'sl-markdown-content')
  const feature = one(body, 'section', 'class', 'project')
  const copy = one(feature, 'div', 'class', 'files')
  preview(feature, p)
  text(one(copy, 'p'), p.description)
  text(one(copy, 'span'), p.requirements)
  for (const ext of ['.flux', '.fluxpack']) {
    const link = one(copy, 'a', 'download', 'one-more-touch' + ext)
    set(link, 'download', p.slug + ext)
    set(link, 'href', files(p) + p.slug + ext)
  }
  set(one(feature, 'a', 'class', 'source'), 'href', `${repo}/tree/${p.revision}/demos/${p.slug}`)

  const heading = id => one(body, 'h2', 'id', id).parentNode
  const credit = one(body, 'h3', 'id', 'tested-versions-and-credits').parentNode
  const links = one(body, 'a', 'href', repo + '/discussions').parentNode
  const extras = parseFragment(`<p><a href="${base}generated/sample-license/">Flux sample license</a> · <a href="${repo}/blob/${p.revision}/demos/${p.slug}/regression.json">Regression test</a></p>`)
  body.childNodes = [
    feature,
    heading('play-the-demo'), ...notes(p.play),
    heading('experiment'), ...notes(p.change),
    credit, ...notes(p.credits), ...extras.childNodes,
    links,
  ]
  return serialize(page)
}

export function renderProjects(output, projects) {
  if (!projects.length) return
  const library = join(output, 'library')
  const index = join(library, 'index.html')
  const html = readFileSync(index, 'utf8')
  const section = one(parse(html, { sourceCodeLocationInfo: true }), 'div', 'class', 'library')
  const articles = section.childNodes.filter(n => n.tagName === 'article')
  const template = one(section, 'a', 'href', base + 'library/one-more-touch/').parentNode
  const source = node => html.slice(node.sourceCodeLocation.startOffset, node.sourceCodeLocation.endOffset)
  const page = readFileSync(join(library, 'one-more-touch/index.html'), 'utf8')
  const cards = articles.map(node => ({ title: one(node, 'h2').childNodes[0].value, html: source(node) }))

  for (const p of projects) {
    if (!/^[a-z0-9]+(-[a-z0-9]+)*$/.test(p.slug) || !/^[a-f0-9]{40}$/.test(p.revision))
      throw new Error('Invalid project slug or revision')
    const dir = join(library, p.slug)
    mkdirSync(dir)
    writeFileSync(join(dir, 'index.html'), detail(page, p))
    cards.push({ title: p.title, html: card(source(template), p) })
  }
  cards.sort((a, b) => a.title.localeCompare(b.title, 'en'))
  const start = articles[0].sourceCodeLocation.startOffset
  const end = articles.at(-1).sourceCodeLocation.endOffset
  writeFileSync(index, html.slice(0, start) + cards.map(c => c.html).join('') + html.slice(end))
}
