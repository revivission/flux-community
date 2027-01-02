import {base, gallery, groups, types} from './asset-catalog.mjs'

const icons = {
  "layers": "<path d=\"m2 7 10-5 10 5-10 5zM2 12l10 5 10-5M2 17l10 5 10-5\"/>",
  "cast": '<circle cx="9" cy="8" r="3.5"/><path d="M2 20a7 7 0 0 1 14 0zM15 4a3.5 3.5 0 0 1 0 7M17 13a6 6 0 0 1 5 6h-3"/>',
  "set": '<path d="M2 19 9 9l8 10zM11 11l4-6 8 14h-6"/><circle cx="5" cy="5" r="2"/>',
  "glass": '<rect x="2" y="4" width="20" height="16" rx="1"/><path d="m6 11 3-3m-2 7 7-7"/>',
  "sounds": '<path d="M3 9h4l5-4v14l-5-4H3zM16 8a6 6 0 0 1 0 8M19 5a10 10 0 0 1 0 14"/>',
  "arrow": "<path d=\"M4 12h16m-6-6 6 6-6 6\"/>",
  "back": "<path d=\"M20 12H4m6-6-6 6 6 6\"/>",
  "external": "<path d=\"M6 18 18 6M7 6h11v11\"/>",
  "search": "<circle cx=\"10.5\" cy=\"10.5\" r=\"7\"/><path d=\"m16 16 5 5\"/>",
  "download": "<path d=\"M12 3v12m-5-5 5 5 5-5M4 15v5h16v-5\"/>",
  "sound-effect": "<path d=\"M3 10v4M7.5 6v12M12 2v20M16.5 7v10M21 9v6\"/>",
  "prop": "<path d=\"m12 2 9 5v10l-9 5-9-5V7zM3 7l9 5 9-5m-9 5v10M7.5 4.5l9 5\"/>",
  "template": "<rect x=\"2\" y=\"4\" width=\"20\" height=\"16\" rx=\"2\"/><path d=\"M2 9h20M8 9v11\"/>",
  "play": "<path fill=\"currentColor\" d=\"M7 4v16l13-8z\"/>",
  "pause": "<path stroke-width=\"5\" d=\"M7 4v16M17 4v16\"/>",
  "reset": "<path d=\"m6 6 12 12M6 18 18 6\"/>",
  "book": "<path d=\"M12 6C9 4 5 4 2 5v14q5-2 10 1 5-3 10-1V5q-5-2-10 1v14\"/>",
  "character": "<circle cx=\"12\" cy=\"7\" r=\"4\"/><path d=\"M4 21a8 8 0 0 1 16 0\"/>",
  "scenery": "<rect x=\"2\" y=\"3\" width=\"20\" height=\"18\" rx=\"2\"/><path d=\"m3 18 6-8 5 6 3-3 5 5\"/><circle cx=\"16\" cy=\"8\" r=\"1\"/>",
  "texture": "<path stroke-dasharray=\"1 5\" stroke-width=\"3\" d=\"M4 5h16M4 12h16M4 19h16\"/>",
  "tag": "<path d=\"M3 3h9l10 10-9 9L3 12Z\"/><circle cx=\"8\" cy=\"8\" r=\"1\"/>",
  "zip": "<rect x=\"2\" y=\"3\" width=\"20\" height=\"5\" rx=\"1\"/><path d=\"M4 8v13h16V8m-11 5h6\"/>"
}

const e = s => String(s).replaceAll('&','&amp;').replaceAll('<','&lt;').replaceAll('>','&gt;').replaceAll('"','&quot;')
const json = v => e(JSON.stringify(v))
const icon = k => `<svg class="icon ico-${k}" aria-hidden="true" viewBox="0 0 24 24" fill="none"
  stroke="currentColor" stroke-width="1.8" stroke-linecap="round" stroke-linejoin="round">${icons[k]}</svg>`
const disc = `<span class="disc">${icon('play')}${icon('pause')}</span>`
const license = '<a href="/flux-community/generated/sample-license/">Flux sample license</a>'
const project = id => `/flux-community/library/${id}/`
const label = r => `<div class="label">${icon(r.type)}${e(r.label)}<span>${e(r.files[0].size)}</span></div>`

function download(f, title, name, style = 'download') {
  if (f.reason) return `<span class="withdrawn"><strong>${e(title)} unavailable</strong> ${e(f.reason)}</span>`
  if (!f.url) return '<span class="pending">Release pending</span>'
  return `<a class="${style}" href="${f.url}" download="${f.name}" aria-label="Download ${e(name)} · ${e(title)} · ${e(f.size)}">
    ${icon('download')}<span>${e(title)}</span></a>`
}

function sound(r, detail) {
  const bars = r.waveform.split(' ').map(n => `<i style="--amp:${n}px"></i>`).join('')
  return `<figure class="preview sound-effect" data-sound="${e(r.name)}">
    ${detail ? `<div class="frame"><img src="${r.context}" alt="${e(r.scene.replaceAll('-',' '))} on deck"></div>` : ''}
    <div class="controls">
      <audio controls preload="none" aria-label="${e(r.name)} preview" src="${r.audio}"></audio>
      <button class="listen enhance" aria-label="Play ${e(r.name)} preview">${disc}
        <span class="wave" aria-hidden="true">${bars}</span><span class="length">${e(r.facts[0])}</span></button>
      <span class="sr" role="status"></span>
    </div>${detail ? `<figcaption>${e(r.previewText)} ${r.warning ? 'Sharp attack · Start quietly.' : 'Preview at reduced volume.'}</figcaption>` : ''}
  </figure>`
}

function film(r, detail) {
  const keys = Object.keys(r.controls)
  const controls = `<div class="poses enhance" data-poses="${json(r.poses)}" data-controls="${json(r.controls)}">
    <label>Try a gesture <select aria-label="Gesture">${keys.map(k => `<option>${e(k)}</option>`).join('')}</select></label>
    <label><input type="range" min="0" max="8" value="0" aria-label="Gesture position"><output>0</output></label>
    <p aria-live="polite">Choose a gesture and move the slider to see individual poses.</p></div>`
  return `<figure class="film" data-name="${e(r.name)}" data-sheets="${json(r.movieSheet)}">
    <div class="frame"><img loading="lazy" src="${r.preview}" alt="${e(r.previewText)}">
      <canvas hidden width="384" height="216" role="img" aria-label="${e(r.previewText)}"></canvas></div>
    <div class="strip enhance transport"><button class="watch" aria-label="Play ${e(r.name)} rehearsal">
      ${disc}<span>Play rehearsal</span></button><span>6 s · Silent</span></div>
    <div class="timeline enhance"><span></span></div><span class="sr" role="status"></span>
    ${detail ? controls : ''}</figure>`
}

function buttons(title, values, selected) {
  return `<div class="group" role="group" aria-label="${title}">${values.map((v,i) =>
    `<button data-choice="${i}" aria-pressed="${i === selected}">${v}</button>`).join('')}</div>`
}

function panel(r, detail) {
  const grain = r.type === 'texture'
  const opaque = !r.files[0].alpha
  const title = opaque ? 'View' : 'Backdrop'
  const opts = opaque ? ['Drawing','On deck'] : ['Light','Dark','On deck']
  let cls = 'drawing', attrs = `data-bg="${grain ? 2 : 0}"`
  let controls = `<span>${title}</span>${buttons(title,opts,grain ? 2 : 0)}`
  let img = `<img class="layer" loading="lazy" src="${r.preview}" alt="${e(r.previewText)}">
    <img class="context" loading="lazy" src="${r.context}" alt="In the scene" ${grain ? '' : 'hidden'}>`
  let overlay = grain ? '<button class="grain-toggle enhance">Hide grain</button>' : ''
  let note = opaque ? 'The bank fills the whole frame.' : 'Switch the background to inspect the transparent areas.'
  if (grain) note = 'Compare the same frame with and without grain at full strength.'
  if (r.stills || r.withoutProp) {
    cls = 'preview ' + r.type
    attrs = r.stills ? `data-stills="${json(r.stills)}"` : 'data-backdrop="0"'
    img = `<img class="art" alt="${e(r.previewText)}" src="${r.preview}">`
    if (r.stills) {
      controls = `<div>Depth ${buttons('Depth',[0,1],1)}</div><div>Travel ${buttons('Travel',[0,1],0)}</div><span class="sr" role="status"></span>`
      note = 'These are stills from Flux. Switch Travel at Depth 1, then try it at 0.'
    } else {
      img += `<img class="in-scene" alt="Mooring lines in front of Bones" src="${r.context}" hidden>`
      overlay = `<button class="compare" data-without="${r.withoutProp}" data-with="${r.context}" hidden>Hide rope</button>`
      note = 'Light and Dark show the full PNG. Choose On deck to hide and show the rope.'
    }
    if (!detail) img = `<a class="picture" data-detail href="${r.page}">${img}</a>`
  }
  return `<figure class="${cls}" ${attrs}><div class="frame">${img}${overlay}</div>
    <div class="controls"><div class="strip enhance">${controls}</div></div>
    ${detail ? `<figcaption>${note}</figcaption>` : ''}</figure>`
}

const sample = (r,detail = false) => (r.type === 'character' ? film : r.type === 'sound-effect' ? sound : panel)(r,detail)

function card(r) {
  const f = r.files[0]
  const effect = r.type === 'sound-effect'
  const fields = [r.title,r.description,r.label,...r.tags,...r.aliases,...Object.keys(r.controls || {}),
    ...r.projects,...r.collections,...r.files.map(v => v.format)]
  const action = ({character:'Stage',template:'.flux'})[r.type] || f.format
  const copy = `<div class="copy">${effect ? '' : label(r)}<h3><a data-detail href="${r.page}">${e(r.name)}</a></h3>
    <p>${r.warning ? '<strong class="warning">Sharp attack</strong> · ' : ''}${e(r.description)}</p></div>`
  return `<article data-kind="${r.type}" data-id="${r.id}" data-tags="${r.tags.join(' ')}"
    data-search="${e(fields.join(' '))}" data-title="${e(r.name)}">
    ${effect ? copy : ''}${sample(r)}${effect ? '' : copy}
    <div class="actions">${download(f,effect ? action+' · '+f.size : 'Download '+action,r.name,effect ? 'get-sound':'download')}
    <a data-detail class="guide" aria-label="Use ${e(r.name)} in Flux" href="${r.page}">Use in Flux ${icon('arrow')}</a></div>
    </article>`
}

const links = collections => collections.map(c => `<a href="${c.page}">${e(c.name)}</a>`).join(' · ')

// A collection pins each asset once. Multiple file roles and the ZIP never
// contribute extra entries, and a shared asset belongs to each of its sets.
function collectionEntry(c, index) {
  const members = c.groups.flatMap(g => g.items.map(pin => index.get(pin.split('@')[0])))
  const count = new Set(members.map(r => r.id)).size
  const sections = c.groups.map(g => `<li>${icon(g.id)}${e(g.label)}</li>`).join('')
  // Use real guide previews. Prefer a mix of characters, scenery and props.
  const candidates = [members.find(r => r.type === 'character'), members.find(r => r.type === 'scenery'),
    members.find(r => r.withoutProp), ...members]
  const seen = new Set([c.cover])
  const frames = []
  for (const r of candidates) {
    if (!r?.preview || r.type === 'sound-effect' || seen.has(r.preview)) continue
    seen.add(r.preview)
    // Show the prop in place instead of a mostly transparent cutout.
    const scene = r.withoutProp && r.context
    frames.push(`<a href="${r.page}?from=${c.id}" title="${e(r.name)}">
      <img${scene ? ' class="prop-detail"' : ''} loading="lazy" src="${scene || r.preview}" alt="${e(r.name)}"></a>`)
    if (frames.length === 3) break
  }
  return `<article data-collection="${c.id}" aria-labelledby="collection-${c.id}">
    <div class="artwork">
      <a class="cover" data-collection href="${c.page}" aria-label="Explore ${e(c.name)}"><img src="${c.cover}" alt=""></a>
      ${frames.length ? `<div class="filmstrip">${frames.join('')}</div>` : ''}
    </div>
    <div class="overview">
      <h2 id="collection-${c.id}">${e(c.name)}</h2><p>${e(c.summary)}</p>
      <ul>${sections}</ul>
      <div class="explore"><a data-collection href="${c.page}" aria-label="Explore collection · ${e(c.name)}">Explore collection ${icon('arrow')}</a>
        <span class="asset-count">${count} ${count === 1 ? 'asset' : 'assets'}</span></div>
    </div>
  </article>`
}

function collectionsPage(data, index) {
  return `<div class="mast"><h1>Collections</h1>
    <p>Explore the art, sounds and scenes behind Flux projects.</p></div>
    <div class="editions">${data.collections.map(c => collectionEntry(c,index)).join('')}</div>`
}

function browse(data, collection, index) {
  const items = data.items.filter(r => !collection || r.collections.includes(collection.id))
  const shelves = collection?.groups ?? Object.entries(groups).map(([id,[label,...kinds]]) =>
    ({id,label,items:items.filter(r => kinds.includes(r.type)).map(r => r.id)}))
  const notes = {sounds:'Start quietly. Playing a new sound stops the previous one.',
    cast:'Open a character to try its gestures and get the rehearsal files.'}
  const sections = shelves.filter(g => g.items.length).map(g =>
    `<section class="shelf ${g.id}" aria-label="${e(g.label)}"><div class="sub"><h2>${e(g.label)}</h2>
    ${notes[g.id] ? `<p>${notes[g.id]}</p>` : ''}</div><div class="rows">
    ${g.items.map(pin => card(index.get(pin.split('@')[0]))).join('')}</div></section>`).join('')
  const tags = [...new Set(items.flatMap(r => r.tags))].sort()
  const filters = Object.entries(types).filter(([k]) => items.some(r => r.type === k)).map(([k,title]) =>
    `<button data-kind-filter="${k}" aria-pressed="false">${title}</button>`).join('')
  return `<div class="mast"><h1>${e(collection?.name || 'Asset catalog')}</h1>
    <p>${e(collection?.summary || 'Find a sound, try a gesture or build a scene in Flux.')}</p>
    <nav class="collections" aria-label="Collections">${collection ?
      `<a data-collection href="${gallery}">All collections</a> · <a data-collection href="${base}">Asset catalog</a> · <a href="${project(collection.projects[0])}">Source project</a>` :
      `<a data-collection href="${gallery}">Browse collections</a>`}</nav></div>
    <div class="toolbar enhance"><div class="tools">
    <div class="filters" role="group" aria-label="Filter by asset type">
      <button data-kind-filter="" aria-pressed="true">All assets</button>${filters}</div>
    <div class="find"><button class="tags-toggle" aria-expanded="false" aria-controls="choices">${icon('tag')} Tags</button>
      <div class="search">${icon('search')}<input type="search" aria-label="Search assets" maxlength="120"
      autocomplete="off" placeholder="Search assets or tags"><button aria-label="Clear search" hidden>${icon('reset')}</button></div>
    </div></div><div id="choices" hidden><p>Match all selected tags</p>
    ${tags.map(t => `<button data-tag="${t}" aria-pressed="false">${t}</button>`).join('')}</div>
    <div class="selected" hidden><div class="chosen"></div><button class="clear">Clear filters</button></div></div>
    <p class="sr" role="status" id="result"></p><div id="library" data-collection="${collection?.id || ''}">${sections}</div>
    <section id="empty" hidden><h2>No matches</h2><p>Try fewer tags or a different search.</p><button class="clear">Clear filters</button></section>
    <div class="end"><a href="#main">Back to top ↑</a><a href="${base}catalog.v1.json">Catalog data</a></div>`
}

function detail(r, index, collections, actors) {
  const instructions = steps => `<ol>${steps.map(([k,v]) =>
    `<li><h3>${e(k)}</h3><p>${e(v)}</p></li>`).join('')}</ol>`
  const alternatives = r.files.filter(f=>f.guide).map(f =>
    `<details class="alternate"><summary>${f.role === 'player' ? 'Player loop · Flux Player' : 'Editable rehearsal · Flux Editor'}</summary>
      ${instructions(f.guide)}</details>`).join('')
  const tags = r.tags.map(t => `<a href="${base}#tag=${t}">${t}</a>`).join('')
  const related = r.related.map(k => index.get(k)).map(v =>
    `<a href="${v.page}">${icon(v.type)}${e(v.name)} ${icon('arrow')}</a>`).join('')
  const labels = {stage:'Stage',player:'Player loop',rehearsal:'Edit rehearsal'}
  const rows = r.files.map(f => `<div>${download(f,labels[f.role] || 'Download '+f.format,r.name)}
    <small>.${f.format.toLowerCase()} · ${e(f.size)}</small></div>`).join('')
  const facts = r.files.map(f => `<p>${f.name}<br>In ZIP · ${f.member}<br>${f.bytes.toLocaleString('en-US')} bytes<br>SHA-256<br>
    <code>${f.sha256}</code>${f.reason ? e(f.reason) : ''}</p>`).join('')
  const role = actors.has(r.characterId) ? ` · <a href="/flux-community/characters/#actor-${r.characterId}">Character library with Voice</a>` : ''
  return `<a href="${base}" class="back" data-back>${icon('back')} Back to assets</a>
    <div class="detail"><section class="spec">${sample(r,true)}<div class="facts">${r.facts.map(e).join(' · ')}</div>
    <div class="tags" aria-label="Find similar assets">${tags}</div></section>
    <section class="recipe">${label(r)}<h1>${e(r.title)}</h1><p class="desc">${e(r.description)}</p>
    <div class="actions">${rows}</div><h2>${icon('book')} Use in Flux</h2>
    ${alternatives ? '<p class="choose">Choose one starting file. Each path works on its own.</p>' : ''}
    ${alternatives ? '<details open class="alternate"><summary>Manual Stage · Flux Editor</summary>' : ''}
    ${instructions(r.steps)}
    <p class="hint">${e(r.hint)}</p>
    ${alternatives ? '</details>'+alternatives : ''}
    <p class="collections">${links(collections)} · <a href="${project(r.projects[0])}">Source project</a>${role}</p>
    <details class="credits"><summary>File details and credits</summary><p>${e(r.credit)} · Version ${r.version}<br>${e(r.tools)}</p>
    ${facts}<p>${e(r.origin)}</p><p>${e(r.terms)} ${license}</p></details></section></div>
    <nav class="related" aria-label="Related assets">Related assets ${related}</nav>`
}

function pack(c) {
  const f = c.bundle
  const files = Object.keys(f.members).sort().map(k => `<li>${k}</li>`).join('')
  const save = download(f,'Download ZIP · '+f.size,c.name)
  if (f.reason) return `<span class="withdrawn"><strong>Collection ZIP unavailable</strong> ${e(f.reason)}</span>`
  return `<button class="bundle enhance" aria-haspopup="dialog">${icon('zip')} Collection ZIP <span>· ${e(f.size)}</span></button>
    <dialog aria-labelledby="pack-title"><form method="dialog"><button aria-label="Close">${icon('reset')}</button></form>
    <h2 id="pack-title">${e(c.name)} collection</h2><p>Edition ${c.edition} · ${e(f.size)}</p>
    <p>Unzip the folder and open <b>index.html</b> to browse offline.</p>
    <p>${c.groups.map(g => e(g.label)).join(' · ')}</p>
    ${c.id === 'steamboat' ? '<p>The character files are silent. Recorded whistling and music stay with the demo.</p>' : ''}
    <details><summary>All files and checksum</summary><ul>${files}</ul>
    <p>ZIP SHA-256<br><code>${f.sha256}</code></p></details>
    <p class="terms">${license}</p>${save}</dialog><noscript>${save}</noscript>`
}

export function render(data, actors = new Set()) {
  const pages = new Map()
  const index = new Map(data.items.map(r => [r.id,r]))
  function page(url,title,body,c) {
    const isGallery = url === gallery
    const nav = isGallery ? `<nav aria-label="Community">
      <a href="${gallery}" aria-current="page">Collections</a>
      <a data-collection href="${base}">Asset catalog</a>
      <a href="/flux-community/characters/">Character library</a></nav>` :
      `<a class="division" href="${base}">Asset catalog</a>
      <a class="source" href="/flux-community/characters/">Character library</a>${c ? pack(c) : ''}`
    pages.set(url, `<!doctype html>
<html lang="en"><head><meta charset="utf-8"><meta name="viewport" content="width=device-width,initial-scale=1">
<title>${e(title)} · Flux Community</title><link rel="canonical" href="https://revivission.github.io${url}">
<link rel="icon" href="/flux-community/mark.svg" type="image/svg+xml">
<link rel="stylesheet" href="${base}catalog.css"><script defer src="${base}catalog.js"></script></head>
<body${isGallery ? ' class="gallery"' : ''}><a class="skip" href="#main">Skip to content</a>
<header><a class="brand" href="/flux-community/">${icon('layers')}Flux Community</a>
${nav}</header>
<main id="main" data-pagefind-body>${body}</main>
<footer><div class="seal">Revivission Studio</div><a href="/flux-community/library/">Project library</a>
${isGallery ? '' : `<a href="${gallery}">Collections</a><a href="/flux-community/characters/">Character library</a>`}${license}</footer></body></html>\n`)
  }
  page(base,'Asset catalog',browse(data,null,index),data.collections.length === 1 ? data.collections[0] : null)
  page(gallery,'Collections',collectionsPage(data,index))
  for (const c of data.collections) page(c.page,c.name+' collection',browse(data,c,index),c)
  for (const r of data.items) {
    const collections = data.collections.filter(c => r.collections.includes(c.id))
    page(r.page,r.name,detail(r,index,collections,actors),collections.length === 1 ? collections[0] : null)
  }
  return pages
}
