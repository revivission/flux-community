import assert from 'node:assert/strict'
import { cpSync, existsSync, mkdirSync, mkdtempSync, readFileSync, rmSync, symlinkSync, writeFileSync } from 'node:fs'
import { tmpdir } from 'node:os'
import { join } from 'node:path'
import test from 'node:test'
import { stageCharacters } from './characters.mjs'
import { withVoice } from './voice.mjs'

const repo = join(import.meta.dirname, '..')
const revision = 'a'.repeat(40)
const read = path => readFileSync(path, 'utf8')
const json = path => JSON.parse(read(path))

function fixture(t, small = false) {
  const root = mkdtempSync(join(tmpdir(), 'flux-characters-'))
  t.after(() => rmSync(root, { recursive: true, force: true }))
  const site = join(root, 'site')
  for (const f of ['index.html', 'library/index.html', 'library/one-more-touch/index.html',
    'skills/index.html', 'sitemap-0.xml']) {
    cpSync(join(repo, 'docs', f), join(site, f))
  }
  const source = join(repo, 'demos/character-stages')
  const index = json(join(source, 'poses/index.json'))
  if (!small) return { site, source, index }
  const dest = join(root, 'demos/character-stages')
  cpSync(join(source, 'cast/mark'), join(dest, 'cast/mark'), { recursive:true })
  mkdirSync(join(dest, 'poses'))
  cpSync(join(source, 'poses/mark.webp'), join(dest, 'poses/mark.webp'))
  const mark = index.find(a => a.slug==='mark')
  return { site, dest, mark, publish(actors = [mark]) {
    writeFileSync(join(dest, 'poses/index.json'), JSON.stringify(actors))
    stageCharacters(root, site, revision)
  } }
}

test('every character ships with its own voice input, gesture preview, portrait and two unchanged exercises', t => {
  const { site, source, index } = fixture(t)
  stageCharacters(repo, site, revision)
  const html = read(join(site, 'characters/index.html'))
  assert.equal(html.match(/<article /g).length, index.length)
  assert.equal(html.match(/ download=/g).length, 3*index.length)
  for (const demo of ['character-stages', 'duet']) {
    for (const ext of ['.flux', '.fluxpack']) {
      assert.ok(html.includes('href="https://github.com/revivission/flux-community/releases/download/library-2/' + demo + ext + '"'))
    }
  }
  assert.equal(html.match(/data-row=/g).length, index.reduce((sum,a) => sum+Object.keys(a.controls).length,0))
  assert.ok(!html.includes('document.querySelector(".library .filters")'))
  assert.match(html, /<h1[^>]*>Character library<\/h1>/)
  assert.match(html, /href="\/flux-community\/characters\/" aria-current="page"/)
  assert.ok(!html.includes('/library/" aria-current="page"'))
  for (const f of ['index.html','skills/index.html','library/index.html','library/one-more-touch/index.html']) {
    const links = read(join(site,f)).match(/<a [^>]*href="\/flux-community\/characters\/"/g)
    assert.equal(links?.length,1,f)
  }
  assert.match(read(join(site,'sitemap-0.xml')), /\/flux-community\/characters\/<\/loc>/)
  for (const {slug,voice} of index) {
    const folder = join(source, 'cast', slug)
    const target = join(site, 'characters', slug)
    const original = json(join(folder,slug+'.flux'))
    const stage = json(join(target,slug+'.flux'))
    assert.deepEqual(stage.ports.slice(0,-3), original.ports)
    assert.deepEqual(stage.ports.slice(-3).map(p=>[p.label,p.direction,p.signal]), [
      ['Voice','input','audio'],['Sensitivity','input','number'],['Through','output','audio']])
    assert.ok(stage.patches.some(p => p.title===voice+' with voice'))
    assert.ok(!stage.patches.some(p => ['Sample Player','Audio Input','Audio Output'].includes(p.kind)))
    assert.ok(existsSync(join(target, 'poses.webp')))
    for (const file of [slug+'-practice.flux',slug+'-practice.fluxpack','preview.jpg']) {
      assert.deepEqual(readFileSync(join(target,file)),readFileSync(join(folder,file)))
    }
    for (const ext of ['.flux','-practice.flux','-practice.fluxpack']) {
      assert.ok(html.includes(`href="/flux-community/characters/${slug}/${slug}${ext}"`))
    }
  }
})

test('the voice circuit is deterministic and preserves the manual input', t => {
  const { source } = fixture(t)
  const stage = json(join(source,'cast/mark/mark.flux'))
  const before = structuredClone(stage)
  const patch = withVoice(stage,'Look')
  assert.deepEqual(stage,before)
  assert.deepEqual(withVoice(stage,'Look'),patch)
  const manual = stage.ports.find(p => p.label==='Look').socket.id
  const mix = patch.patches.find(p => p.title==='Look with voice')
  assert.ok(patch.links.some(l => l.source.id===manual && l.target.id===mix.id && l.target.name==='hand'))
  assert.throws(() => withVoice(stage,'Missing'), /manual Number/)
  assert.throws(() => withVoice(patch,'Look'), /manual Number/)
})

test('escape contributed labels and keep readable directions without scripting', t => {
  const { mark, publish, site } = fixture(t,true)
  mark.name = '<img onerror="bad">'
  publish()
  const html = read(join(site,'characters/index.html'))
  assert.ok(html.includes('&lt;img onerror=&quot;bad&quot;&gt;'))
  assert.ok(!html.includes('<img onerror='))
  assert.ok(html.includes(mark.controls.Bow))
})
test('reject missing, duplicate and unsafe performer IDs', t => {
  const { mark, publish } = fixture(t,true)
  for (const bad of [[],[mark,mark],[{ ...mark, slug:'../trick' }]]) {
    assert.throws(() => publish(bad), /unsafe cast/)
  }
})
test('reject hash drift before release', t => {
  const { publish, dest } = fixture(t,true)
  writeFileSync(join(dest,'cast/mark/mark-practice.fluxpack'), 'changed')
  assert.throws(() => publish(), /Changed character file/)
})
test('do not follow symlinks in an actor folder', t => {
  const { publish, dest } = fixture(t,true)
  const f = join(dest,'cast/mark/mark.flux')
  rmSync(f)
  symlinkSync(join(dest,'poses/index.json'),f)
  assert.throws(() => publish(), /regular file/)
})
