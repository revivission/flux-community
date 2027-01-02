import test from 'node:test'
import assert from 'node:assert/strict'
import {createHash} from 'node:crypto'
import {join} from 'node:path'
import {tmpdir} from 'node:os'
import {mkdirSync,readFileSync,mkdtempSync,rmSync,symlinkSync,writeFileSync} from 'node:fs'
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

function checkGallery(data, pages) {
  const url = base+'collections/'
  const html = pages.get(url)
  assert.ok(html,'Missing collections gallery')
  assert.doesNotMatch(html,/releases\/download\/|href="[^"]*\.zip\b|<a\b[^>]*\sdownload\b/i)
  for (const page of [base,...data.collections.map(c=>c.page)])
    assert.ok(pages.get(page).includes(`href="${url}"`),'Missing gallery link on '+page)
  const cards = [...html.matchAll(/<article\b[^>]*data-collection="([^"]+)"[^>]*>([\s\S]*?)<\/article>/g)]
  assert.equal(cards.length,data.collections.length)
  for (const c of data.collections) {
    const card = cards.find(([,id])=>id===c.id)?.[2]
    assert.ok(card,'Missing gallery card for '+c.id)
    assert.equal(card.match(/<a\b[^>]*\shref="([^"]+)"/)?.[1],c.page)
    assert.equal(card.match(/<img\b[^>]*\ssrc="([^"]+)"/)?.[1],c.cover)
    const count = new Set(c.groups.flatMap(g=>g.items)).size
    const label = card.match(/class="asset-count"[^>]*>([^<]*)</)?.[1].trim()
    assert.equal(label,`${count} ${count===1 ? 'asset' : 'assets'}`,c.id)
  }
}

test('every catalog page uses the Community favicon under the Pages project path', () => {
  assert.match(readFileSync(join(root,'docs/mark.svg'),'utf8'), /<svg\b/)
  for (const [url,html] of render(stage(fixture()))) {
    const head = html.split('</head>')[0]
    assert.ok(head.includes('<link rel="icon" href="/flux-community/mark.svg" type="image/svg+xml">'), url)
  }
})

test('one approved identity per download in static pages and the versioned index', () => {
  const input = bind(fixture())
  const data = stage(input), pages = render(data)
  assert.deepEqual(render(stage(input)),pages)
  assert.equal(pages.size,2+data.items.length+data.collections.length)
  checkGallery(data,pages)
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

test('a shared sound counts once in each collection and withdrawal disables both ZIPs', () => {
  const input = fixture(), r = peep(input)
  const c = structuredClone(input.collections.find(c=>c.id === 'steamboat'))
  const file = r.files[0]
  c.id = 'river-sounds'
  c.name = 'River <sounds> & whistles'
  c.summary = 'Play <strong>peeps</strong> & blasts.'
  c.cover = r.context
  // Sound effects use audio previews. Only the collection cover is an image here.
  r.preview = 'unused-sound-preview.webp'
  c.groups = [{id:'sounds',label:'Whistles',items:[r.id+'@'+r.version]}]
  c.bundle = {...c.bundle,name:'river-sounds.zip',sha256:'b'.repeat(64),members:{[file.member]:file.sha256}}
  input.collections.push(c)
  const pending = stage(input)
  checkGallery(pending,render(pending))
  bind(input)
  const data = stage(input), pages = render(data)
  checkGallery(data,pages)
  const gallery = pages.get(base+'collections/')
  assert.ok(!gallery.includes(r.preview))
  assert.match(gallery,/River &lt;sounds&gt; &amp; whistles/)
  assert.match(gallery,/Play &lt;strong&gt;peeps&lt;\/strong&gt; &amp; blasts\./)
  assert.ok(!gallery.includes(c.name) && !gallery.includes(c.summary))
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
  const held = render(changed)
  checkGallery(changed,held)
  assert.ok(![...held.values()].join('').includes(item.files[0].url))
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

test('Pages permits the collections index and rejects an items index', t => {
  const site = mkdtempSync(join(tmpdir(),'asset-gallery-'))
  t.after(()=>rmSync(site,{recursive:true,force:true}))
  const gallery = join(site,'assets/collections')
  const items = join(site,'assets/items')
  mkdirSync(gallery,{recursive:true})
  writeFileSync(join(gallery,'index.html'),'<h1>Collections</h1>')
  assert.doesNotThrow(()=>checkSize(site))
  mkdirSync(items)
  writeFileSync(join(items,'index.html'),'<h1>Items</h1>')
  assert.throws(()=>checkSize(site),/Unexpected files.*\nassets\/items\/index\.html/)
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

const item = (data,id) => data.items.find(r=>r.id === 'steamboat-'+id)
const file = (data,id,role = 'original') => item(data,id).files.find(f=>f.role === role)
function withdraw(input, f, reason = 'Under review.') {
  const before = input.receipts[f.name]
  input.receipts[f.name] = {bytes:f.bytes,sha256:f.sha256,withdrawn:reason}
  return () => { input.receipts[f.name] = before }
}

test('withdrawal follows embedded copies, nested files, two ZIPs and the original demo pair', () => {
  const input = fixture()
  const source = input.sources.find(s=>s.projects.includes('steamboat'))
  // An additional bundle includes only the template, not the withdrawn file.
  const glass = file(source,'glass-deck')
  const extra = structuredClone(input.collections.find(c=>c.id==='steamboat'))
  extra.id = 'templates'
  extra.groups = [{id:'glass',label:'Templates',items:['steamboat-glass-deck@1']}]
  extra.bundle = {...extra.bundle,name:'templates.zip',sha256:'a'.repeat(64),members:{[glass.member]:glass.sha256}}
  input.collections.push(extra)
  bind(input)
  const initial = stage(input)
  const restoreRope = withdraw(input,file(initial,'moorings'),'Moorings review.')
  const held = stage(input)
  const pages = render(held)
  const html = [...pages.values()].join('')
  const affected = downloads(held).filter(f=>f.status==='withdrawn')
  const expected = [file(initial,'moorings'),file(initial,'glass-deck'),
    ...['willie','little-whistle','bones','bones-apart'].flatMap(id=>['rehearsal','player'].map(role=>file(initial,id,role))),
    ...initial.collections.filter(c=>['steamboat','templates'].includes(c.id)).map(c=>c.bundle)]
  assert.deepEqual(new Set(affected.map(f=>f.name)),new Set(expected.map(f=>f.name)))
  for (const f of expected) {
    assert.equal(affected.find(v=>v.name===f.name).url,null)
    assert.ok(!html.includes(f.url) && !JSON.stringify(held).includes(f.url))
  }
  for (const demo of held.demos.filter(d=>d.path.startsWith('projects/steamboat/'))) {
    assert.equal(demo.reviewRequired,true)
    assert.deepEqual(demo.withdrawnBy,['steamboat-moorings@1/original'])
  }
  assert.equal(held.demos.filter(d=>d.reviewRequired).length,2)
  assert.match(pages.get(item(held,'glass-deck').page),/unavailable<\/strong> Contains withdrawn material from Moorings/)
  assert.ok(html.includes(file(initial,'bones','stage').url))
  assert.ok(html.includes(file(initial,'whistle-peep').url))

  const restoreBones = withdraw(input,file(initial,'bones','stage'))
  const restoreLoop = withdraw(input,file(initial,'bones','player'),'Separate loop review.')
  restoreRope()
  const partial = stage(input)
  assert.equal(file(partial,'moorings').status,'released')
  assert.equal(file(partial,'glass-deck').status,'withdrawn')
  assert.equal(file(partial,'willie','player').status,'released')
  assert.ok(partial.collections.filter(c=>['steamboat','templates'].includes(c.id)).every(c=>c.bundle.url===null))
  // The original film uses Bones Apart. It doesn't use the manual Bones Stage.
  assert.ok(partial.demos.every(d=>!d.reviewRequired))
  restoreBones()
  const onlyLoop = stage(input)
  assert.equal(file(onlyLoop,'bones','player').reason,'Separate loop review.')
  assert.ok(file(onlyLoop,'glass-deck').url)
  assert.ok(onlyLoop.collections.find(c=>c.id==='templates').bundle.url)
  assert.equal(onlyLoop.collections.find(c=>c.id==='steamboat').bundle.url,null)
  restoreLoop()
  assert.deepEqual(stage(input),initial)
})

test('dependencies resolve across roles in any order and reject missing pins, cycles and stale demos', () => {
  const input = bind(fixture())
  const source = input.sources.find(s=>s.projects.includes('steamboat'))
  const stageFile = file(source,'bones','stage')
  stageFile.embeds = ['steamboat-whistle-peep@1/original']
  const restore = withdraw(input,file(source,'whistle-peep'))
  const data = stage(input)
  assert.equal(file(data,'bones','player').url,null)
  assert.deepEqual(file(data,'glass-deck').withdrawnBy,['steamboat-whistle-peep@1/original'])
  restore()
  for (const pin of ['steamboat-deck@2/original','steamboat-deck@1/stage','missing@1/original']) {
    stageFile.embeds = [pin]
    assert.throws(()=>stage(input),/Unknown embedded file/)
  }
  stageFile.embeds = ['steamboat-glass-deck@1/original']
  assert.throws(()=>stage(input),/dependency cycle/)
  stageFile.embeds = []
  const prior = JSON.parse(readFileSync(join(root,'publishing/release-assets.json')))
  assert.doesNotThrow(()=>catalog(input,projects,prior))
  const removed = source.demos.pop()
  assert.throws(()=>catalog(input,projects,prior),/Missing original demo binding/)
  source.demos.push(removed)
  source.demos[0].sha256 = '0'.repeat(64)
  assert.throws(()=>catalog(input,projects,prior),/demo binding/)
})

test('Moorings points to the visible Blend and Transform connections in Glass deck', () => {
  const data = stage(fixture())
  const guide = item(data,'moorings').steps.flat().join(' ')
  const graph = JSON.parse(readFileSync(join(root,'catalog/recipes/steamboat/glass-deck.json'),'utf8'))
  const stack = graph.patches.filter(p=>p.kind==='Blend').sort((a,b)=>a.position[1]-b.position[1])
  const middle = stack[1]
  const right = graph.patches.filter(p=>p.kind==='Transform').sort((a,b)=>b.position[0]-a.position[0])[0]
  function input(patch, port) {
    const link = graph.links.find(l=>l.target.id===patch.id && l.target.name===port)
    return graph.patches.find(p=>p.id===link.source.id)
  }
  assert.equal(input(middle,'Layer'),right)
  assert.match(guide,/middle Blend.*Inspector.*Opacity.*to 0.*rightmost Transform/)
  for (const [patch,port] of [[middle,'Layer'],[middle,'Base'],[right,'Image'],[right,'X']])
    assert.ok(guide.includes(input(patch,port).title),port)
  assert.match(guide,/Image output.*Image input.*Opacity to 1.*Play.*Travel.*Don’t Save/)
})

test('Steamboat guides start from named files, match app modes and separate character controls', () => {
  const data = stage(bind(fixture()))
  const pages = render(data)
  for (const r of data.items.filter(r=>r.collections.includes('steamboat'))) {
    const main = r.steps.flat().join(' ')
    const guide = pages.get(r.page)
    for (const f of r.files) {
      const steps = f.guide ?? r.steps
      const text = steps.flat().join(' ')
      assert.ok(text.includes(f.name), f.name)
      assert.equal(steps.at(-1)[0],'Reset')
      assert.match(text,/Try |Fire |Raise |Move /)
    }
    if (r.type === 'sound-effect') {
      assert.ok(main.indexOf('File → New Composition (⌘N)') >= 0 && main.indexOf('⌘N') < main.indexOf('⌘F'))
      assert.match(main,/Button → Pulse to Sample Player → Trigger/)
      assert.match(main,/Click Fire/)
    }
    if (r.files[0].format === 'PNG')
      assert.match(main,/File → Import Media….*thumbnail.*drag.*Image Loader.*Image/)
    if (r.type === 'character') {
      assert.doesNotMatch(main,/Perform/)
      assert.match(main,/Art output to Render/)
      assert.match(main,/Number.*Value output to the .* input on Stage/)
      assert.match(guide,/Manual Stage · Flux Editor/)
      for (const f of r.files.slice(1)) {
        const text = f.guide.flat().join(' ')
        assert.match(text,/Perform to 0.*Perform to 1/)
        assert.ok(text.includes(f.role==='player' ? 'Flux Player' : 'Flux Editor'))
      }
    }
    if (r.stills || r.withoutProp) assert.match(guide,/Play.*Edit.*⌘E|Play.*⌘E.*Edit/)
  }
})
