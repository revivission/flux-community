import { mkdirSync, readFileSync, writeFileSync } from 'node:fs'
import { join } from 'node:path'
import { defaultTreeAdapter as dom, parse, parseFragment, serialize, serializeOuter } from 'parse5'

const base = '/flux-community/'
const repo = 'https://github.com/revivission/flux-community'
const path = p => base + 'library/' + p.slug + '/'
const files = p => base + 'projects/' + p.slug + '/'
const attr = (node, key) => node.attrs?.find(a => a.name === key)?.value
const series = ['turing-machine', 'exactly-one', 'next-word']
const seriesStyle = `<link rel="stylesheet" href="${base}library/inside-the-machine.css">`
const number = p => String(series.indexOf(p.slug) + 1).padStart(2, '0')
const shortTitle = p => p.title.split(' · ')[0]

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

function card(template, p, lesson = false) {
  const article = one(parseFragment(template), 'article')
  set(article, 'data-demo', p.demo)
  set(article, 'data-experiment', p.experiment)
  set(one(article, 'a', 'class', 'entry'), 'href', path(p))
  preview(article, p)
  const title = one(article, 'h2')
  if (lesson) {
    const label = one(parseFragment('<span class="lesson-number"></span>'), 'span')
    text(label, [number(p), ...p.title.split(' · ').slice(1)].join(' · '))
    const name = one(parseFragment('<h3></h3>'), 'h3')
    text(name, shortTitle(p))
    dom.insertBefore(title.parentNode, label, title)
    dom.insertBefore(title.parentNode, name, title)
    dom.detachNode(title)
  } else text(title, p.title)
  text(one(article, 'p'), p.description)
  return serializeOuter(article)
}

// Keep the actual filterable cards together. A partial collection falls back
// to the normal alphabetical list, with no links to unavailable lessons.
function seriesFeature(template, lessons) {
  return `<section id="inside-the-machine" aria-labelledby="machine-title">
    <h2 id="machine-title">Inside the Machine</h2>
    <p>Change a rule, teach a network and predict the next word. Start with a narrated lesson or jump straight into the lab.</p>
    <div class="lessons">${lessons.map(p => card(template, p, true)).join('')}</div>
  </section>`
}

function seriesNav(lessons, current) {
  const nav = one(parseFragment(`<nav class="machine-nav" aria-label="Inside the Machine lessons">
    <a href="${base}library/#inside-the-machine">Inside the Machine</a>
    <ol data-pagefind-ignore></ol>
  </nav>`), 'nav')
  for (const lesson of lessons) {
    const item = one(parseFragment('<li><a href=""></a></li>'), 'li')
    const link = one(item, 'a')
    set(link, 'href', path(lesson))
    if (lesson === current) link.attrs.push({ name: 'aria-current', value: 'page' })
    text(link, number(lesson) + ' · ' + shortTitle(lesson))
    dom.appendChild(one(nav, 'ol'), item)
  }
  return nav
}

// Limit project notes to text, simple emphasis, numbered steps and HTTPS citations.
function notes(source) {
  const safe = source.replaceAll('&', '&amp;').replaceAll('<', '&lt;').replaceAll('>', '&gt;')
    .replace(/\*\*([^*\n]+)\*\*/g, '<strong>$1</strong>')
    .replace(/\*([^*\n]+)\*/g, '<em>$1</em>')
    .replace(/`([^`\n]+)`/g, '<code>$1</code>')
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

function clock(seconds) {
  return Math.floor(seconds / 60) + ':' + String(seconds % 60).padStart(2, '0')
}

// Reuse the template button so regenerated Astro styles and icons stay in sync.
function addShowDownload(copy, p) {
  const buttons = one(copy, 'div', 'class', 'downloads')
  const pack = one(buttons, 'a', 'download', p.slug + '.fluxpack')
  const link = one(parseFragment(serializeOuter(pack)), 'a')
  const file = p.slug + '.fluxshow'
  set(link, 'href', files(p) + file)
  set(link, 'download', file)
  const icon = one(link, 'svg')
  const size = one(link, 'small')
  text(size, (p.show.size / 1048576).toFixed(1) + ' MiB')
  link.childNodes = [icon]
  dom.insertText(link, ' Full show · ' + clock(p.show.seconds) + ' ')
  dom.appendChild(link, size)
  dom.insertBefore(buttons, link, pack)
  // Keep the short experiment's two buttons together at every width.
  const label = one(parseFragment(serializeOuter(one(copy, 'span'))), 'span')
  text(label, p.short)
  const group = one(parseFragment(serializeOuter(buttons)), 'div', 'class', 'downloads')
  group.childNodes = []
  const editable = one(buttons, 'a', 'download', p.scene)
  dom.detachNode(pack)
  dom.detachNode(editable)
  dom.appendChild(group, pack)
  dom.appendChild(group, editable)
  const jump = one(parseFragment('<a href="#running-order"></a>'), 'a')
  jump.attrs.push({ name: 'class', value: attr(pack, 'class') })
  text(jump, 'Explore the ' + p.show.cues.length + ' scenes ↓')
  dom.insertBefore(copy, jump, buttons)
  dom.appendChild(copy, label)
  dom.appendChild(copy, group)
}

function showGuide(p) {
  const nodes = parseFragment(`<h2 id="running-order">Running order</h2>
    <p>Choose a scene to see its editable source on GitHub. Times are measured from the start of the show.</p>
    <ol class="not-content" style="display:grid;grid-template-columns:repeat(auto-fit,minmax(min(100%,16rem),1fr));gap:1.5rem 1.1rem;padding:0;list-style:none"></ol>`)
  const list = one(nodes, 'ol')
  for (const cue of p.show.cues) {
    const item = one(parseFragment(`<li style="margin:0">
      <a href=""><img width="480" height="270" loading="lazy" src="" alt="" style="display:block;width:100%;height:auto;border-radius:.65rem">
      <strong style="display:block;margin:.5rem 0 .2rem"></strong></a>
      <p style="line-height:1.5;margin:0"></p></li>`), 'li')
    const image = one(item, 'img')
    set(image, 'src', files(p) + 'cue-' + cue.key + '.jpg')
    set(image, 'alt', cue.alt)
    const link = one(item, 'a')
    set(link, 'href', `${repo}/blob/${p.revision}/demos/${p.slug}/cues/${cue.key}.flux`)
    text(one(item, 'strong'), `${clock(cue.start)} · ${cue.name}`)
    text(one(item, 'p'), cue.caption)
    dom.appendChild(list, item)
  }
  return nodes.childNodes
}

function screening(feature, p) {
  const src = files(p)
  const image = one(feature, 'img')
  const wrapper = image.parentNode
  const container = parseFragment(`<section class="screening not-content" aria-label="Watch the film">
    <div class="cuts">
      <a href="${src}voice.mp4" aria-current="true">Remake</a>
      <a href="${src}comparison.mp4">Side by side</a>
      <span>${clock(Math.round(p.screening.duration_seconds))} · English CC</span>
    </div>
    <video controls playsinline preload="none" poster="${src}preview.jpg" src="${src}voice.mp4" aria-label="Remake">
      <track kind="captions" label="English" srclang="en" src="${src}english.vtt">
    </video>
    <div class="moments" hidden></div>
    <script type="module" src="${src}screening.js"></script>
  </section>`).childNodes[0]
  const moments = one(container, 'div', 'class', 'moments')
  for (const { seconds, label } of p.screening.moments) {
    const button = parseFragment('<button type="button"></button>').childNodes[0]
    button.attrs.push({ name: 'data-time', value: String(seconds) })
    text(button, clock(Math.round(seconds)) + ' · ' + label)
    dom.appendChild(moments, button)
  }
  dom.insertBefore(wrapper, container, image)
  dom.detachNode(image)
  wrapper.attrs.find(a => a.name === 'class').value += ' with-screening'
}

function detail(template, p, lessons) {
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
    const name = ext === '.flux' ? p.scene : p.slug + ext
    set(link, 'download', name)
    set(link, 'href', files(p) + name)
    if (name.endsWith('.zip')) text(one(link, 'small'), '.flux.zip')
  }
  if (p.show) addShowDownload(copy, p)
  if (p.scene.endsWith('.zip')) {
    const hint = one(parseFragment(serializeOuter(one(copy, 'span'))), 'span')
    text(hint, 'Unzip the scene before opening it in Flux Editor. The Player pack opens directly.')
    dom.appendChild(copy, hint)
  }
  if (p.screening) {
    screening(feature, p)
    const style = parseFragment(`<link rel="stylesheet" href="${files(p)}screening.css">`).childNodes[0]
    dom.appendChild(one(page, 'head'), style)
  }
  set(one(feature, 'a', 'class', 'source'), 'href', `${repo}/tree/${p.revision}/demos/${p.slug}`)
  if (lessons.includes(p)) {
    dom.appendChild(one(page, 'head'), parseFragment(seriesStyle).childNodes[0])
    dom.appendChild(feature, seriesNav(lessons, p))
  }

  const heading = id => one(body, 'h2', 'id', id).parentNode
  const credit = one(body, 'h3', 'id', 'tested-versions-and-credits').parentNode
  const links = one(body, 'a', 'href', repo + '/discussions').parentNode
  const extras = parseFragment(`<p><a href="${base}generated/sample-license/">Flux sample license</a> · <a href="${repo}/blob/${p.revision}/demos/${p.slug}/regression.json">Regression test</a></p>`)
  body.childNodes = [
    feature,
    heading('play-the-demo'), ...notes(p.play),
    ...(p.show ? showGuide(p) : []),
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
  const sequence = series.map(slug => projects.find(p => p.slug === slug))
  const lessons = sequence.every(Boolean) ? sequence : []

  for (const p of projects) {
    if (!/^[a-z0-9]+(-[a-z0-9]+)*$/.test(p.slug) || !/^[a-f0-9]{40}$/.test(p.revision))
      throw new Error('Invalid project slug or revision')
    const dir = join(library, p.slug)
    mkdirSync(dir)
    if (p.screening) {
      for (const name of ['screening.js', 'screening.css'])
        writeFileSync(join(output, 'projects', p.slug, name), readFileSync(join(import.meta.dirname, name)))
    }
    writeFileSync(join(dir, 'index.html'), detail(page, p, lessons))
    if (!lessons.includes(p)) cards.push({ title: p.title, html: card(source(template), p) })
  }
  cards.sort((a, b) => a.title.localeCompare(b.title, 'en'))
  const start = articles[0].sourceCodeLocation.startOffset
  const end = articles.at(-1).sourceCodeLocation.endOffset
  let prefix = html.slice(0, start)
  if (lessons.length) {
    writeFileSync(join(library, 'inside-the-machine.css'), readFileSync(join(import.meta.dirname, 'inside-the-machine.css')))
    prefix = prefix.replace('</head>', seriesStyle + '</head>') + seriesFeature(source(template), lessons)
  }
  writeFileSync(index, prefix + cards.map(c => c.html).join('') + html.slice(end))
}
