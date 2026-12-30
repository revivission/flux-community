import { createHash } from 'node:crypto'
import { copyFileSync, existsSync, lstatSync, mkdirSync, readFileSync, readdirSync, writeFileSync } from 'node:fs'
import { join } from 'node:path'
import { parse } from 'parse5'
import { withVoice } from './voice.mjs'

const base = '/flux-community/'
const path = base + 'characters/'
const repo = 'https://github.com/revivission/flux-community'
const text = s => s.replaceAll('&','&amp;').replaceAll('<','&lt;').replaceAll('>','&gt;').replaceAll('"','&quot;')
const read = p => readFileSync(p, 'utf8')
const digest = data => createHash('sha256').update(data).digest('hex')

function directory(parent, name) {
  const folder = join(parent, name)
  if (!lstatSync(folder).isDirectory()) throw new Error('Expected a directory: ' + folder)
  return folder
}

function file(folder, name, hashes) {
  const src = join(folder, name)
  if (!lstatSync(src).isFile()) throw new Error('Expected a regular file: ' + src)
  const bytes = readFileSync(src)
  if (hashes && digest(bytes) !== hashes[name]) throw new Error('Changed character file: ' + name)
  return bytes
}

function publishActor(folder, poses, target, actor) {
  const { slug, controls, hashes, voice, gain } = actor
  const input = directory(folder, slug)
  const out = join(target, slug)
  mkdirSync(out)
  const raw = JSON.parse(file(input, slug + '.flux', hashes))
  const keys = Object.keys(controls)
  const ports = raw.ports.filter(p => p.direction === 'input')
  if (!keys.length || keys.length !== ports.length || keys.some((k,i) => k !== ports[i].label) ||
      !raw.ports.some(p => p.label === 'Art' && p.direction === 'output' && p.signal === 'image')) {
    throw new Error('Gesture list does not match ' + slug)
  }
  const stage = JSON.stringify(withVoice(raw, voice, gain))
  writeFileSync(join(out, slug + '.flux'), stage)
  for (const name of [slug + '-practice.flux', slug + '-practice.fluxpack', 'preview.jpg']) {
    writeFileSync(join(out, name), file(input, name, hashes))
  }
  const strip = file(poses, slug + '.webp', hashes)
  if (strip.toString('ascii', 0, 4) !== 'RIFF' || strip.toString('ascii', 8, 12) !== 'WEBP') {
    throw new Error('Expected WebP for ' + slug)
  }
  writeFileSync(join(out, 'poses.webp'), strip)
}

const download = '<svg aria-hidden="true" width="17" height="17" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2" stroke-linecap="round" stroke-linejoin="round"><path d="M12 3v12m-5-5 5 5 5-5M4 15v5h16v-5"/></svg>'
const play = '<svg aria-hidden="true" width="11" height="12" viewBox="0 0 12 14" fill="currentColor"><path d="M1 1v12l10-6z"/></svg>'
const wave = '<svg aria-hidden="true" width="16" height="16" viewBox="0 0 16 16" fill="none" stroke="currentColor" stroke-linecap="round" stroke-width="1.7"><path d="M2 7v2m3-5v8m3-10v12m3-9v6m3-4v2"/></svg>'

function card(a, index) {
  const root = path + a.slug + '/'
  const name = text(a.name)
  const key = 'actor-' + a.slug
  const moves = Object.entries(a.controls).map(([gesture,tip],i) => `
    <button type="button" disabled data-row="${i}" aria-label="Try ${name} · ${text(gesture)}" aria-pressed="false" title="${text(tip)}">
      ${play}${text(gesture)}
    </button>`).join('')
  const descriptions = Object.entries(a.controls).map(([k,v]) => `<li><strong>${text(k)}</strong> · ${text(v)}</li>`).join('')
  return `<article id="${key}" data-troupe="${text(a.group)}" aria-labelledby="${key}-name">
    <div class="portrait">
      <img loading="${index < 3 ? 'eager' : 'lazy'}" width="320" height="180" src="${root}preview.jpg" alt="${name} in rehearsal">
      <canvas width="384" height="216" hidden aria-hidden="true"></canvas>
      <button type="button" class="reset" hidden aria-label="Reset ${name}">Reset</button>
    </div>
    <div class="part">
      <p class="production">${text(a.origin)}</p>
      <h2 id="${key}-name"><a href="#${key}">${name}</a></h2>
      <div class="moves" role="group" aria-label="Try a gesture" hidden>${moves}</div>
      <p class="cue" aria-live="polite">${text(a.cue)}</p>
      <ul class="all-moves">${descriptions}</ul>
      <p class="voice">${wave} Voice moves <strong>${text(a.voice)}</strong></p>
    </div>
    <div class="get">
      <a class="primary" download="${a.slug}.flux" aria-label="Download ${name} patch" href="${root}${a.slug}.flux">${download} Download patch</a>
      <div class="rehearse">
        <a download="${a.slug}-practice.fluxpack" aria-label="Try ${name} in Player" href="${root}${a.slug}-practice.fluxpack">Try in Player</a>
        <a download="${a.slug}-practice.flux" aria-label="Edit ${name} rehearsal" href="${root}${a.slug}-practice.flux">Edit rehearsal</a>
      </div>
    </div>
  </article>`
}

function content(actors, rev) {
  const groups = [...new Set(actors.map(a => a.group))]
  const release = repo + '/releases/download/library-2/'
  const guide = repo + '/blob/' + rev + '/demos/character-stages/'
  return `<div class="cast library not-content">
    <p class="cast-lead">Try a gesture, then download the character to direct it in Flux. Give it a voice or let it act in silence.</p>
    <details id="how-to">
      <summary>How to use a patch or connect a voice</summary>
      <p><strong>Try a gesture here.</strong> Select a gesture to see a short preview rendered in Flux. Select it again to replay it. Reset returns the portrait. Some gestures change the light.</p>
      <p><strong>Cast a character.</strong> Download the patch. In Flux Editor on Mac, add a Stage, choose Load .flux… and open the file. Connect Art to the Layer of a Blend over your background. Connect the result to Render. The manual controls run from 0 to 1.</p>
      <p><strong>Let it speak.</strong> Connect Sample Player Audio to Stage Voice. Send Through to Audio Output once. Enable sound and start the player. Use one isolated voice per actor. Speech volume drives the gesture named on its card. Start that control at zero and adjust Sensitivity. Leave Voice unplugged for manual acting. Recordings stay in your scene.</p>
      <p><strong>Rehearse.</strong> Try in Player downloads a six-second silent loop. Edit rehearsal downloads the same exercise for Editor. Set Perform to 0 to pose by hand. These original exercises cover manual gestures. Use Download patch for the optional audio input.</p>
      <p><strong>Mark hits his mark.</strong> Watch a sneaker miss its cue in this silent ten-second film. <a href="${release}character-stages.fluxpack">Play the film</a> · <a href="${release}character-stages.flux">Edit the film</a></p>
      <p><strong>After you.</strong> Try directing two actors at once. Raise Left look and see who moves. <a href="${release}duet.fluxpack">Play the duet</a> · <a href="${release}duet.flux">Edit the duet</a></p>
      <p><a href="${base}library/marks-audition/">Mark’s audition</a> · <a href="${guide}guide.md">Make a patch</a> · <a href="${repo}/tree/${rev}/skills/flux-waveform-lip-sync">Tune speech</a></p>
    </details>
    <div class="finder" hidden data-pagefind-ignore>
      <div class="query">
        <label><svg aria-hidden="true" width="18" height="18" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2"><circle cx="10" cy="10" r="7"/><path d="m15 15 6 6"/></svg>
          <input type="search" aria-label="Find a character" placeholder="Name, show or gesture" autocomplete="off">
        </label>
        <span role="status"></span>
      </div>
      <div class="companies" role="group" aria-label="Filter by cast">
        <button type="button" data-filter="" aria-pressed="true">All</button>
        ${groups.map(g => `<button type="button" data-filter="${text(g)}" aria-pressed="false">${text(g)}</button>`).join('')}
      </div>
      <p class="empty" hidden>No characters match. <button type="button">Clear filters</button></p>
    </div>
    <div class="players">${actors.map(card).join('')}</div>
    <p class="credits">Tested with Flux Editor CLI 1.8 beta 3 on Mac. Pico’s six gestures also passed offline checks with Editor and Player 1.8 beta 5 (build 31). · Revivission Studio · Made with AI assistance. <a href="${guide}README.md">Cast credits</a> · <a href="${base}generated/sample-license/">Flux sample license</a> · <a href="${repo}/discussions">Share a character</a></p>
  </div><script type="module" src="${path}library.js"></script>`
}

function body(node) {
  if (node.attrs?.some(a => a.name === 'class' && a.value.split(/\s+/).includes('sl-markdown-content'))) {
    return node.sourceCodeLocation
  }
  for (const child of node.childNodes ?? []) {
    const hit = body(child)
    if (hit) return hit
  }
}

// Use the exported layout and its own scoped sidebar markup. Change the built
// files only, so the next Astro export never needs hundreds of manual edits.
function template(html, actors, rev) {
  const loc = body(parse(html, { sourceCodeLocationInfo: true }))
  if (!loc?.endTag || !html.includes('>Project library</h1>')) throw new Error('Missing Project library template')
  const page = html.slice(0, loc.startTag.endOffset) + content(actors, rev) + html.slice(loc.endTag.startOffset)
  return page.replaceAll('https://revivission.github.io' + base + 'library/', 'https://revivission.github.io' + path)
    .replaceAll('Project library', 'Character library')
    .replace('Character library</span>', 'Project library</span>')
    .replaceAll('Download Flux community projects to play a demo or try a hands-on experiment in Editor.',
      'Preview character gestures, download reusable Flux Stages and try silent rehearsals with the cast.')
    .replace('</head>', `<link rel="stylesheet" href="${path}library.css"></head>`)
}

function navigation(output) {
  const sidebar = /<li\b[^>]*>\s*<a href="\/flux-community\/library\/"[^>]*>\s*<span[^>]*>Project library<\/span>\s*<\/a>\s*<\/li>/
  let linked = 0
  for (const file of readdirSync(output, { recursive: true })) {
    if (!file.endsWith('index.html')) continue
    const where = join(output,file)
    const original = read(where)
    const current = file === 'characters/index.html'
    let html = original.replace(sidebar, item => {
      linked++
      const other = item.replace(base + 'library/', path).replace('Project library','Character library')
      const inactive = s => s.replace(' aria-current="page"', '')
      return current ? inactive(item) + other : item + inactive(other)
    })
    if (file === 'index.html') {
      html = html.replace(/<a class="skills [^"]+" href="\/flux-community\/skills\/">Skills library[^]*?<\/a>/,
        link => link + link.replace(base+'skills/',path).replace('Skills library','Character library'))
    }
    if (file === 'library/index.html' || current || file === 'index.html') {
      if (!html.includes(`href="${path}"`)) throw new Error('Character navigation missing in ' + file)
    }
    if (original !== html) writeFileSync(where,html)
  }
  return linked
}

export function stageCharacters(root, output, revision) {
  const source = join(root,'demos','character-stages')
  if (!existsSync(source)) return
  const library = directory(directory(root,'demos'),'character-stages')
  const folder = directory(library, 'cast')
  const poses = directory(library, 'poses')
  const actors = JSON.parse(file(poses, 'index.json'))
  const slugs = new Set(actors.map(a => a.slug))
  if (!actors.length || slugs.size !== actors.length || actors.some(a => !/^[a-z0-9]+(-[a-z0-9]+)*$/.test(a.slug)) ||
      readdirSync(folder).some(s => !slugs.has(s))) throw new Error('Incomplete or unsafe cast index')
  const target = join(output,'characters')
  mkdirSync(target)
  for (const a of actors) publishActor(folder, poses, target, a)
  for (const ext of ['js','css']) copyFileSync(join(import.meta.dirname,'characters.'+ext), join(target,'library.'+ext))
  writeFileSync(join(target,'index.html'), template(read(join(output,'library/index.html')), actors, revision))
  const sitemap = join(output,'sitemap-0.xml')
  const xml = read(sitemap)
  if (!xml.includes('</urlset>')) throw new Error('Expected a sitemap URL set')
  writeFileSync(sitemap,xml.replace('</urlset>',`<url><loc>https://revivission.github.io${path}</loc></url></urlset>`))
  console.log(`Character library: ${actors.length} performers, ${navigation(output)} sidebar links`)
}
