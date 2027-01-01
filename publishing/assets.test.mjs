import test from 'node:test'
import assert from 'node:assert/strict'
import {createHash} from 'node:crypto'
import {join} from 'node:path'
import {tmpdir} from 'node:os'
import {mkdirSync,mkdtempSync,rmSync,symlinkSync,writeFileSync} from 'node:fs'
import {base,catalog,checkPreview,readCatalog} from './asset-catalog.mjs'
import {render} from './asset-pages.mjs'
import {checkSize} from './check-size.mjs'

const root = join(import.meta.dirname,'..')
const source = readCatalog(root)
const projects = new Set(source.sources.flatMap(s => s.projects))
const downloads = data => [...data.items.flatMap(r => r.files),...data.collections.map(c => c.bundle)]
const stage = input => catalog(input,projects)
const peep = input => input.sources.flatMap(s => s.items).find(r => r.id === 'steamboat-whistle-peep')
function fixture() {
  const input = structuredClone(source)
  input.receipts = {}
  return input
}
function bind(input) {
  for (const {name,bytes,sha256} of downloads(stage(input)))
    input.receipts[name] = {tag:'library-999999',bytes,sha256}
  return input
}

test('one approved identity per download in static pages and the versioned index', () => {
  const input = bind(fixture())
  const data = stage(input), pages = render(data)
  assert.deepEqual(render(stage(input)),pages)
  assert.equal(pages.size,1+data.items.length+data.collections.length)
  const html = [...pages.values()].join('')
  assert.doesNotMatch(html,/undefined|file:\/\/|attachments\/|autoplay/)
  const urls = new Set([...html.matchAll(/href="(https:\/\/github.com\/[^"]+)"/g)].map(m=>m[1]))
  assert.deepEqual(urls,new Set(downloads(data).map(f=>f.url)))
  for (const r of data.items) {
    const detail = pages.get(r.page)
    assert.match(detail,/Use in Flux/)
    assert.match(detail,/sample-license/)
    for (const f of r.files) {
      assert.ok(detail.includes(f.sha256) && detail.includes(f.url))
      assert.ok(!f.url.startsWith(base))
    }
  }
  for (const [name,digest] of Object.entries(data.previews))
    checkPreview(join(root,'catalog/previews',name),name,digest)
})

test('a sound in two editions has one page and withdrawal also disables both ZIPs', () => {
  const input = fixture(), r = peep(input)
  const c = structuredClone(input.collections.find(c=>c.id === 'steamboat'))
  const file = r.files[0]
  c.id = 'river-sounds'
  c.name = 'River sounds'
  c.groups = [{id:'sounds',label:'Whistles',items:[r.id+'@'+r.version]}]
  c.bundle = {...c.bundle,name:'river-sounds.zip',sha256:'b'.repeat(64),members:{[file.member]:file.sha256}}
  input.collections.push(c)
  bind(input)
  const data = stage(input), pages = render(data)
  const item = data.items.find(a=>a.id === r.id)
  assert.deepEqual(item.collections,['steamboat','river-sounds'])
  for (const collection of data.collections.filter(c=>item.collections.includes(c.id)))
    assert.ok(pages.get(collection.page).includes(item.files[0].url))
  const receipt = input.receipts[file.name]
  delete receipt.tag
  receipt.withdrawn = 'Under review'
  const changed = stage(input)
  assert.equal(changed.items.find(a=>a.id === r.id).page,item.page)
  for (const collection of changed.collections.filter(c=>item.collections.includes(c.id)))
    assert.equal(collection.bundle.url,null)
  assert.ok(![...render(changed).values()].join('').includes(item.files[0].url))
})

test('reject invalid sources, pins, file mappings and bindings with field diagnostics', () => {
  const changes = [
    [/schema/, (s,r,c) => {s.schemaVersion = 0}],
    [/credits/, s => {s.license = ''}],
    [/projects/, s => {s.projects = ['missing-project']}],
    [/ID/, (s,r) => s.items.push(structuredClone(r))],
    [/version/, (s,r) => {r.version = -1}],
    [/type/, (s,r) => {r.type = 'unknown'}],
    [/related/, (s,r) => r.related.push('missing')],
    [/edition/, (s,r,c) => {c.edition = 'latest'}],
    [/pin/, (s,r,c) => c.groups[0].items.push('steamboat-willie@2')],
    [/filename/, (s,r,c,f) => {f.name = '../escape.wav'}],
    [/filename/, (s,r,c,f) => {f.name = f.name.toUpperCase()}],
    [/filename/, (s,r,c,f) => {f.name = s.items.find(a=>a.id==='steamboat-valve-sputter').files[0].name}],
    [/member/, (s,r,c,f) => {c.bundle.members[f.member] = '0'.repeat(64)}],
    [/ZIP path/, (s,r,c) => {c.bundle.members['../extra'] = c.bundle.sha256}],
    [/undeclared/, (s,r,c) => {c.bundle.members['steamboat/extra.wav'] = c.bundle.sha256}],
    [/non-public/, (s,r) => {r.preview = 'file:///private/preview.webp'}],
    [/non-public/, (s,r,c,f) => {f.url = 'https://example.org/a.wav'}],
    [/receipt destination/, (s,r,c,f,b) => {b.tag = 'latest'}],
    [/receipt mismatch/, (s,r,c,f,b) => {b.bytes++}],
    [/receipt mismatch/, (s,r,c,f,b) => {b.sha256 = '0'.repeat(64)}],
    [/unknown field/, (s,r) => {r.internal = 'test'}],
  ]
  const clean = bind(fixture())
  for (const [expected,change] of changes) {
    const input = structuredClone(clean), r = peep(input), f = r.files[0]
    change(input.sources.find(s=>s.items.includes(r)), r, input.collections.find(c=>c.id==='steamboat'), f, input.receipts[f.name])
    assert.throws(()=>stage(input),expected)
  }
  assert.throws(()=>catalog(clean,projects,[{tag:'library-999999',path:'old',asset:peep(clean).files[0].name.toUpperCase()}]),/destination/)
})

test('Pages fails closed on unbound downloads, symlinks, disguised media, oversized or undeclared previews', t => {
  const site = mkdtempSync(join(tmpdir(),'asset-pages-'))
  t.after(()=>rmSync(site,{recursive:true,force:true}))
  const folder = join(site,'assets/previews/sample')
  mkdirSync(folder,{recursive:true})
  const data = stage(fixture())
  assert.ok(downloads(data).every(f=>f.url === null))
  assert.doesNotMatch([...render(data).values()].join(''),/releases\/download\//)
  const index = join(site,'assets/catalog.v1.json')
  writeFileSync(index,JSON.stringify({...data,previews:{}}))
  assert.throws(()=>checkSize(site),/Unassigned catalog downloads/)
  const name = 'sample/test.mp3'
  const path = join(folder,'test.mp3')
  const digest = bytes => createHash('sha256').update(bytes).digest('hex')
  const bytes = Buffer.from('RIFF disguised WAV')
  writeFileSync(path,bytes)
  assert.throws(()=>checkPreview(path,name,digest(bytes)),/preview format/)
  const large = Buffer.concat([Buffer.from('fffb74c0','hex'),Buffer.alloc(96*1024)])
  writeFileSync(path,large)
  assert.throws(()=>checkPreview(path,name,digest(large)),/preview format/)
  assert.throws(()=>checkSize(site),/Undeclared catalog preview/)
  const link = join(folder,'link.mp3')
  symlinkSync(path,link)
  assert.throws(()=>checkPreview(link,name,digest(large)),/symlink/)
  rmSync(link)
  rmSync(path)
  writeFileSync(join(site,'assets/original.png'),bytes)
  assert.throws(()=>checkSize(site),/Unexpected files/)
})
