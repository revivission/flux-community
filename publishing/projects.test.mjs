import assert from 'node:assert/strict'
import { execFileSync } from 'node:child_process'
import { createHash } from 'node:crypto'
import { cpSync, existsSync, mkdirSync, mkdtempSync, readFileSync, rmSync, symlinkSync, writeFileSync } from 'node:fs'
import { tmpdir } from 'node:os'
import { join } from 'node:path'
import test from 'node:test'
import { stageProjects } from './projects.mjs'
import { stageReleaseAssets } from './release-assets.mjs'

const revision = 'a'.repeat(40)
const docs = join(import.meta.dirname, '../docs')
const slug = 'paper-planes'
const scene = slug + '.flux'
const pack = slug + '.fluxpack'
const preview = join(docs, 'projects/one-more-touch/preview.jpg')

function fixture(t) {
  const root = mkdtempSync(join(tmpdir(), 'flux-projects-'))
  t.after(() => rmSync(root, { recursive: true, force: true }))
  const output = join(root, '_site')
  for (const file of ['library', 'sitemap-0.xml']) {
    cpSync(join(docs, file), join(output, file), { recursive: true })
  }
  const dir = join(root, 'demos', slug)
  mkdirSync(dir, { recursive: true })
  cpSync(preview, join(dir, 'preview.jpg'))
  const sha256 = {}
  for (const name of [scene, pack]) {
    const bytes = Buffer.from('Test file ' + name)
    writeFileSync(join(dir, name), bytes)
    sha256[name] = createHash('sha256').update(bytes).digest('hex')
  }
  writeFileSync(join(dir, 'regression.json'), JSON.stringify({
    title: 'Paper Planes', edition: 'Flight', scene, pack, sha256,
    reference: { version: '1.8 beta 3', build: 25, duration_seconds: 5, fps: 30, frames: 150 },
    change: { control: 'Wind', from: 1, to: 0, restore: 1, observe_seconds: 3,
      expect: 'The plane lands.', keep: 'The sound stays the same.', unchanged_decoded_track: 'audio' },
  }))
  writeFileSync(join(dir, 'README.md'), `# Paper Planes

**Flight · 5 seconds · Stereo** · [All demos](../README.md)

Fly a plane over the lake.

![A paper plane above a lake.](preview.jpg)

Includes flashing lights. The scene plays offline on a Mac with Flux. All media are embedded. Tested on build 25.

[Player pack](${pack}) · [Editable scene](${scene})

## First play

Open either file link on GitHub and choose **Download raw file**. Open the pack in Flux Player.

Watch <script>test()</script> as text.

## Change one thing

1. Start with **Wind** at **1**.
2. Set it to **0**. The plane lands.

## Make it yours

Can you make the plane turn?

## Repeat the check

Read the [test case](regression.json).

**Credits and reuse** · Test Studio made the paper plane. See *Flight* ([original](https://example.org/flight)).
`)
  return { dir, output, stage: () => stageProjects(root, output, revision) }
}

test('adds a searchable project with filters, instructions and exact downloads', t => {
  const { dir, output, stage } = fixture(t)
  stage()
  const read = name => readFileSync(join(output, name), 'utf8')
  const index = read('library/index.html')
  const original = readFileSync(join(docs, 'library/index.html'), 'utf8')
  assert.ok(index.includes(original.match(/<article\b[\s\S]*?<\/article>/)[0]))
  const card = index.match(/<article\b[\s\S]*?<\/article>/g).find(c => c.includes('Paper Planes'))
  assert.match(card, /data-demo="[^"]+"/)
  assert.ok(card.includes('data-experiment="Can you make the plane turn?"'))
  const path = `/flux-community/library/${slug}/`
  assert.ok(card.includes(`href="${path}"`))
  const page = read(`library/${slug}/index.html`)
  assert.doesNotMatch(page, /<video|screening\.js/)
  assert.doesNotMatch(page, /\.fluxshow|id="running-order"/)
  assert.match(page, /<main[^>]*data-pagefind-body/)
  assert.match(page, /<h1[^>]*>Paper Planes<\/h1>/)
  assert.match(page, /&lt;script&gt;test\(\)&lt;\/script&gt;/)
  assert.match(page, /<strong>Wind<\/strong>/)
  assert.ok(page.includes('Includes flashing lights.'))
  assert.ok(page.includes('Tested on build 25.'))
  assert.match(page, /Test Studio made the paper plane/)
  assert.ok(page.includes('<em>Flight</em> (<a href="https://example.org/flight">original</a>)'))
  assert.doesNotMatch(page, /one-more-touch|One More Touch|Mimic|Download raw file/)
  assert.ok(page.includes(`/tree/${revision}/demos/${slug}`))
  const url = 'https://revivission.github.io' + path
  assert.ok(page.includes(`rel="canonical" href="${url}"`))
  assert.ok(read('sitemap-0.xml').includes(`<loc>${url}</loc>`))
  for (const name of ['preview.jpg', scene, pack]) {
    const file = `projects/${slug}/${name}`
    assert.ok(page.includes(`/flux-community/${file}`))
    assert.deepEqual(readFileSync(join(output, file)), readFileSync(join(dir, name)))
  }
})

function lesson(dir, id, title, extraFile = false) {
  const folder = join(dir, '..', id)
  mkdirSync(folder)
  cpSync(preview, join(folder, 'preview.jpg'))
  const guide = readFileSync(join(dir, 'README.md'), 'utf8')
    .replace('# Paper Planes', '# ' + title)
    .replace('Fly a plane over the lake.', 'Change *cave* to **stadium**.')
    .replace('Watch <script>test()</script> as text.', 'Watch **the lamp**.')
  writeFileSync(join(folder, 'README.md'), guide)
  const data = JSON.parse(readFileSync(join(dir, 'regression.json')))
  data.title = title
  data.scene = id + '.flux'
  data.pack = id + '.fluxpack'
  cpSync(join(dir, scene), join(folder, data.scene))
  cpSync(join(dir, pack), join(folder, data.pack))
  if (id === 'next-word' || id === 'two-qubits') {
    execFileSync('zip', ['-q', data.scene + '.zip', data.scene, ...(extraFile ? ['preview.jpg'] : [])], { cwd: folder })
    rmSync(join(folder, data.scene))
    data.scene += '.zip'
  }
  data.sha256 = {}
  for (const name of [data.scene, data.pack])
    data.sha256[name] = createHash('sha256').update(readFileSync(join(folder, name))).digest('hex')
  writeFileSync(join(folder, 'regression.json'), JSON.stringify(data))
  return data
}

test('features all four Inside the Machine lessons in order with filters, navigation and verified ZIPs', t => {
  const { dir, stage, output } = fixture(t)
  const qubits = lesson(dir, 'two-qubits', 'Two qubits · How quantum computers work')
  const next = lesson(dir, 'next-word', 'The Next Word · How an LLM works')
  lesson(dir, 'turing-machine', 'One More · The Turing Machine')
  lesson(dir, 'exactly-one', 'Exactly One · The neural network')
  stage()
  const read = name => readFileSync(join(output, 'library', name), 'utf8')
  const index = read('index.html')
  assert.match(index, /id="inside-the-machine"/)
  assert.match(index, /inside-the-machine\.css/)
  assert.ok(read('inside-the-machine.css').includes('@container'))
  assert.equal(index.match(/<article\b/g).length, 6)
  const ids = ['turing-machine', 'exactly-one', 'next-word', 'two-qubits']
  const links = ids.map(id => `href="/flux-community/library/${id}/"`)
  for (const [i, id] of ids.entries()) {
    const entries = index.match(/<article\b[\s\S]*?<\/article>/g)
    assert.ok(entries[i].includes(links[i]))
    assert.match(entries[i], /data-demo="Watch the lamp\."/)
    assert.match(entries[i], /data-experiment="Can you make the plane turn\?"/)
    assert.match(entries[i], /Change cave to stadium\./)
    const page = read(id + '/index.html')
    const nav = page.match(/<nav class="machine-nav"[\s\S]*?<\/nav>/)[0]
    assert.match(nav, /href="\/flux-community\/library\/#inside-the-machine"/)
    for (const link of links) assert.ok(nav.includes(link))
    assert.ok(nav.includes(links[i] + ' aria-current="page">0' + (i + 1)))
  }
  assert.doesNotMatch(read(slug + '/index.html'), /machine-nav/)
  const page = read('next-word/index.html')
  assert.match(page, /download="next-word\.flux\.zip"/)
  assert.match(page, /Unzip the scene/)
  assert.doesNotMatch(page, /next-word\.flux"/)
  assert.match(read('two-qubits/index.html'), /download="two-qubits\.flux\.zip"/)
  stageReleaseAssets(output, [
    { path: 'projects/next-word/' + next.scene, tag: 'library-2', sha256: next.sha256[next.scene] },
    { path: 'projects/two-qubits/' + qubits.scene, tag: 'library-4', sha256: qubits.sha256[qubits.scene] },
    { path: 'projects/two-qubits/' + qubits.pack, tag: 'library-4', sha256: qubits.sha256[qubits.pack] },
  ])
  assert.ok(read('next-word/index.html').includes('/releases/download/library-2/next-word.flux.zip'))
  for (const file of [qubits.scene, qubits.pack])
    assert.ok(read('two-qubits/index.html').includes('/releases/download/library-4/' + file))
})

test('publishes only available lessons and keeps YouTube links clickable', t => {
  const { dir, stage, output } = fixture(t)
  lesson(dir, 'turing-machine', 'One More')
  const guide = join(dir, 'README.md')
  const video = 'https://youtu.be/bGuSYp3YaRM'
  writeFileSync(guide, readFileSync(guide, 'utf8').replace('Open the pack', `[Watch on YouTube](${video}). Open the pack`))
  stage()
  const index = readFileSync(join(output, 'library/index.html'), 'utf8')
  assert.match(index, /library\/turing-machine\//)
  assert.doesNotMatch(index, /inside-the-machine|library\/next-word\//)
  const page = readFileSync(join(output, 'library', slug, 'index.html'), 'utf8')
  assert.ok(page.includes(`<a href="${video}">Watch on YouTube</a>`))
})

test('rejects a scene ZIP with an extra file even if the hash matches', t => {
  const { dir, stage } = fixture(t)
  lesson(dir, 'next-word', 'The Next Word', true)
  assert.throws(stage, /Expected only next-word\.flux/)
})

for (const [problem, change, error] of [
  ['missing scene', dir => rmSync(join(dir, scene)), /ENOENT/],
  ['pack hash mismatch', dir => writeFileSync(join(dir, pack), 'different bytes'), /does not match/],
  ['missing credits', dir => {
    const guide = join(dir, 'README.md')
    writeFileSync(guide, readFileSync(guide, 'utf8').split('**Credits and reuse**')[0])
  }, /credits/],
  ['symlinked preview', dir => {
    rmSync(join(dir, 'preview.jpg'))
    symlinkSync(preview, join(dir, 'preview.jpg'))
  }, /regular file/],
]) {
  test('rejects ' + problem, t => {
    const { dir, stage } = fixture(t)
    change(dir)
    assert.throws(stage, error)
  })
}

const watchUrl = 'https://www.youtube.com/watch?v=YJUxYV_qMG8'

function addScreening(dir, url = watchUrl) {
  const guide = join(dir, 'README.md')
  const watch = `[Watch <em>Planes</em> on YouTube · 4:42](${url})`
  writeFileSync(guide, readFileSync(guide, 'utf8').replace('## First play', watch + '\n\n## First play'))
  const path = join(dir, 'regression.json')
  const manifest = JSON.parse(readFileSync(path))
  manifest.screening = { duration_seconds: 12, moments: [{ seconds: 3.5, label: '<em>Plane</em>' }] }
  for (const file of ['voice.mp4', 'comparison.mp4', 'english.vtt']) {
    const bytes = Buffer.from(file.endsWith('.vtt') ? 'WEBVTT\n\n' : '0000ftyp' + file)
    writeFileSync(join(dir, file), bytes)
    manifest.sha256[file] = createHash('sha256').update(bytes).digest('hex')
  }
  writeFileSync(path, JSON.stringify(manifest))
}

test('links to YouTube and stages both cuts and captions for release without a web player', t => {
  const { dir, stage, output } = fixture(t)
  addScreening(dir)
  stage()
  const html = readFileSync(join(output, 'library', slug, 'index.html'), 'utf8')
  assert.doesNotMatch(html, /<video|<track|<iframe|screening\.(js|css)/)
  assert.ok(html.includes(`href="${watchUrl}"`))
  assert.match(html, /Watch &lt;em&gt;Planes&lt;\/em&gt; on YouTube · 4:42/)
  assert.match(html, /Download the remake · MP4 · 0:12/)
  assert.match(html, /Download the side-by-side comparison · MP4 · 0:12/)
  assert.match(html, /Download English captions · VTT/)
  assert.match(html, /0:04 &lt;em&gt;Plane&lt;\/em&gt;/)
  for (const file of ['voice.mp4', 'comparison.mp4', 'english.vtt']) {
    assert.ok(html.includes(`<a href="/flux-community/projects/${slug}/${file}">`))
    assert.deepEqual(readFileSync(join(output, 'projects', slug, file)), readFileSync(join(dir, file)))
  }
  for (const file of ['screening.js', 'screening.css']) {
    assert.equal(existsSync(join(output, 'projects', slug, file)), false)
  }
})

test('a screening requires an unambiguous YouTube watch URL', t => {
  const { dir, stage } = fixture(t)
  addScreening(dir, 'https://www.youtube.com.example.org/watch?v=YJUxYV_qMG8')
  assert.throws(stage, /Missing YouTube watch link/)
})

for (const file of ['voice.mp4', 'comparison.mp4', 'english.vtt']) {
  test('rejects modified ' + file, t => {
    const { dir, stage } = fixture(t)
    addScreening(dir)
    writeFileSync(join(dir, file), file.endsWith('.vtt') ? 'WEBVTT\nchanged' : '0000ftypchanged')
    assert.throws(stage, /does not match/)
  })
}

test('rejects screening bookmarks outside the film', t => {
  const { dir, stage } = fixture(t)
  addScreening(dir)
  const file = join(dir, 'regression.json')
  const manifest = JSON.parse(readFileSync(file))
  manifest.screening.moments[0].seconds = manifest.screening.duration_seconds
  writeFileSync(file, JSON.stringify(manifest))
  assert.throws(stage, /Invalid screening/)
})

function addShow(dir) {
  const folder = join(dir, 'cues')
  mkdirSync(folder)
  const hash = bytes => createHash('sha256').update(bytes).digest('hex')
  const cues = [3, 8].map((seconds, i) => {
    const key = ['takeoff', 'landing'][i]
    const graph = { surface: { duration: seconds }, patches: [{ kind: 'Render' }] }
    const bytes = JSON.stringify(graph) + '\n'
    writeFileSync(join(folder, key + '.flux'), bytes)
    cpSync(preview, join(folder, key + '.jpg'))
    return { key, id: '00000000-0000-4000-b000-00000000000' + i, seconds,
      name: i ? 'Landing' : 'Takeoff', caption: 'Look <up> & down.', alt: 'A wing "above" the trees.',
      sha256: hash(bytes) }
  })
  const body = cues.map(({ id, name, seconds: hold, key }) => {
    const data = readFileSync(join(folder, key + '.flux'), 'utf8')
    return `{"id":"${id}","name":"${name}","follow":"Seconds","hold":${hold},"fade":{"duration":0,"style":"Dissolve","unit":"Beats"},"graph":${data}}`
  })
  const bytes = '{"version":3,"bpm":120,"grid":"Now","cascade":false,"loop":false,' +
    '"size":{"width":1920,"height":1080},"cues":[' + body.join(',') + ']}\n'
  const manifest = { version: 1, seconds: 11, cues, sha256: hash(bytes) }
  const guide = join(dir, 'README.md')
  writeFileSync(guide, readFileSync(guide, 'utf8').replace('## Change one thing',
    '## Quick edit\n\nTry the short flight\n\n## Change one thing'))
  return { manifest, bytes }
}

test('offers the checked full show first and links each timed source at this revision', t => {
  const { dir, output, stage } = fixture(t)
  const { manifest, bytes } = addShow(dir)
  writeFileSync(join(dir, 'show.json'), JSON.stringify(manifest))
  stage()
  const page = readFileSync(join(output, 'library', slug, 'index.html'), 'utf8')
  const target = join(output, 'projects', slug)
  assert.equal(readFileSync(join(target, slug + '.fluxshow'), 'utf8'), bytes)
  assert.match(page, /Full show · 0:11/)
  assert.match(page, /Try the short flight/)
  assert.match(page, /Short scene tested with Flux 1\.8 beta 3 CLI \(build 25\)/)
  assert.ok(page.indexOf('download="paper-planes.fluxshow"') < page.indexOf('download="paper-planes.fluxpack"'))
  assert.match(page, /0:03 · Landing/)
  assert.match(page, /Look &lt;up&gt; &amp; down/)
  assert.match(page, /A wing &quot;above&quot; the trees/)
  for (const { key } of manifest.cues) {
    assert.ok(page.includes(`/blob/${revision}/demos/${slug}/cues/${key}.flux`))
    assert.deepEqual(readFileSync(join(target, 'cue-' + key + '.jpg')), readFileSync(preview))
  }
})

for (const [problem, change, error] of [
  ['unsafe source key', m => { m.cues[0].key = '../x' }, /Invalid or duplicate/],
  ['duplicate ID', m => { m.cues[1].id = m.cues[0].id }, /Invalid or duplicate/],
  ['duplicate key', m => { m.cues[1].key = m.cues[0].key }, /Invalid or duplicate/],
  ['source hash', m => { m.cues[0].sha256 = 'bad' }, /Cue hash mismatch/],
  ['source duration', m => { m.cues[0].seconds++ }, /duration or Render/],
  ['show duration', m => { m.seconds++ }, /Show duration mismatch/],
  ['reordered cues', m => m.cues.reverse(), /Show hash mismatch/],
  ['missing still', (m, dir) => rmSync(join(dir, 'cues', 'takeoff.jpg')), /ENOENT/],
  ['symlinked scene', (m, dir) => {
    const file = join(dir, 'cues', 'takeoff.flux')
    rmSync(file)
    symlinkSync(join(dir, scene), file)
  }, /Invalid cue file/],
]) {
  test('rejects show with ' + problem, t => {
    const { dir, output, stage } = fixture(t)
    const { manifest } = addShow(dir)
    change(manifest, dir)
    writeFileSync(join(dir, 'show.json'), JSON.stringify(manifest))
    assert.throws(stage, error)
    assert.throws(() => readFileSync(join(output, 'projects', slug, slug + '.fluxshow')), /ENOENT/)
  })
}
