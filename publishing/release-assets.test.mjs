import assert from 'node:assert/strict'
import { createHash } from 'node:crypto'
import { mkdirSync, mkdtempSync, readFileSync, readdirSync, rmSync, symlinkSync, writeFileSync } from 'node:fs'
import { tmpdir } from 'node:os'
import { basename, dirname, join } from 'node:path'
import test from 'node:test'
import { checkSize } from './check-size.mjs'
import { stageReleaseAssets } from './release-assets.mjs'

const zip = 'files/Flux-examples.zip'
const scene = 'projects/marks-audition/marks-audition.flux'
const release = 'https://github.com/revivission/flux-community/releases/download/'

function fixture(t) {
  const output = mkdtempSync(join(tmpdir(), 'flux-releases-'))
  t.after(() => rmSync(output, { recursive: true, force: true }))
  const file = path => join(output, path)
  function write(path, text) {
    mkdirSync(dirname(file(path)), { recursive: true })
    writeFileSync(file(path), text)
  }
  function add(path, tag = 'library-1') {
    write(path, 'bytes of ' + path)
    return { path, tag, sha256: createHash('sha256').update(readFileSync(file(path))).digest('hex') }
  }
  const assets = [add(zip)]
  write('index.html', `<a href="/flux-community/${zip}" download>All examples</a>`)
  return { assets, file, write, add, stage: () => stageReleaseAssets(output, assets) }
}

test('rewrites repeated and absolute download links and keeps other files on Pages', t => {
  const { assets, file, write, add, stage } = fixture(t)
  assets.push(add(scene, 'library-2'))
  const other = 'projects/marks-audition/marks-audition.fluxpack'
  const page = 'library/marks-audition/index.html'
  write(other, 'local pack')
  write(page, `<a href="https://revivission.github.io/flux-community/${zip}">Collection</a>
    <a download="marks-audition.flux" href="/flux-community/${scene}">Edit</a>
    <a href="/flux-community/${other}">Play</a>`)
  stage()
  const archive = release + 'library-1/Flux-examples.zip'
  const html = readFileSync(file(page), 'utf8')
  assert.ok(readFileSync(file('index.html'), 'utf8').includes(`href="${archive}"`))
  assert.ok(html.includes(`href="${archive}"`))
  assert.ok(html.includes(`href="${release}library-2/marks-audition.flux"`))
  assert.ok(html.includes(`href="/flux-community/${other}"`))
  assert.equal(readFileSync(file(other), 'utf8'), 'local pack')
})

test('old download paths serve a browser redirect and a direct fallback to the pinned asset', t => {
  const { assets, file, write, add, stage } = fixture(t)
  assets.push(add(scene, 'library-2'), add(scene + 'pack'), add('projects/show/show.fluxshow'))
  write('index.html', assets.map(({ path }) => `<a href="/flux-community/${path}">Get</a>`).join(''))
  stage()
  for (const { path, tag } of assets) {
    const name = basename(path)
    const url = release + tag + '/' + name
    assert.deepEqual(readdirSync(file(path)), ['index.html'])
    const html = readFileSync(file(path + '/index.html'), 'utf8')
    assert.ok(html.includes(`<meta http-equiv="refresh" content="0;url=${url}">`))
    assert.ok(html.includes(`<a href="${url}">Download ${name}</a>`))
    assert.ok(html.includes('<meta name="robots" content="noindex">'))
    assert.ok(html.includes('<link rel="icon" href="/flux-community/mark.svg"'))
    assert.ok(html.includes('data-pagefind-ignore'))
    assert.doesNotMatch(html, /<script/i)
  }
})

for (const [problem, change] of [
  ['changed bytes', f => f.write(zip, 'new collection')],
  ['missing file', f => rmSync(f.file(zip))],
  ['no download link', f => f.write('index.html', '<p>Collection</p>')],
  ['duplicate path', f => f.assets.push({ ...f.assets[0], tag: 'library-2' })],
  ['duplicate destination', f => {
    const path = 'projects/samples/Flux-examples.zip'
    f.assets.push(f.add(path))
    f.write('samples.html', `<a href="/flux-community/${path}">Samples</a>`)
  }],
  ['path traversal', f => {
    f.assets[0].path = 'files/../' + zip
    f.write('index.html', `<a href="/flux-community/files/../${zip}">Samples</a>`)
  }],
  ['unsafe tag', f => { f.assets[0].tag = '../other' }],
  ['symlinked download', f => {
    f.write('source.zip', 'bytes of ' + zip)
    rmSync(f.file(zip))
    symlinkSync('../source.zip', f.file(zip))
  }],
]) {
  test('rejects release asset with ' + problem, t => {
    const f = fixture(t)
    change(f)
    assert.throws(f.stage)
  })
}

test('the Pages budget counts the final HTML, bookmark pages and search index', t => {
  const { file, stage, write } = fixture(t)
  stage()
  const size = readFileSync(file('index.html')).length + readFileSync(file(zip + '/index.html')).length
  assert.equal(checkSize(file('.'), size + 1), size)
  write('pagefind/index/part.pf_index', '1')
  assert.throws(() => checkSize(file('.'), size + 1), /size budget/)
})

test('preserves neighboring markup and rejects an incomplete migration before changing the site', t => {
  const { assets, file, write, add, stage } = fixture(t)
  const source = `<script>const old = '/flux-community/${zip}'</script><a href='../${zip}?x=1&amp;y=2#notes'>ZIP</a>`
  write('gallery/index.html', source)
  assets.push(add(scene))
  assert.throws(stage, /Missing download link/)
  assert.equal(readFileSync(file('gallery/index.html'), 'utf8'), source)
  assert.equal(readFileSync(file(zip), 'utf8'), 'bytes of ' + zip)
  write('scene.html', `<a href="/flux-community/${scene}">Edit</a>`)
  stage()
  assert.equal(readFileSync(file('gallery/index.html'), 'utf8'),
    source.replace(`'../${zip}?x=1&amp;y=2#notes'`, `"${release}library-1/Flux-examples.zip?x=1&amp;y=2#notes"`))
})

test('uses safe release filenames for encoded examples, skills, characters, films and captions', t => {
  const { assets, add, file, write, stage } = fixture(t)
  const cases = [
    ['files/Ink & Echo.flux', 'Ink-and-Echo.flux'],
    ['files/Doppelgänger.flux', 'Doppelganger.flux'],
    ['files/Living Matter.fluxshow', 'Living-Matter.fluxshow'],
    ['skills/flux-picture/flux-picture.zip'],
    ['characters/reader/reader-practice.fluxpack'],
    ['projects/bird/bird.flux.zip'],
    ['projects/film/voice.mp4', 'the-callback-voice.mp4'],
    ['projects/film/english.vtt', 'the-callback-english.vtt'],
  ]
  const watch = '<a href="https://www.youtube.com/watch?v=YJUxYV_qMG8">Watch</a>'
  const links = cases.map(([path, asset]) => {
    assets.push({ ...add(path, 'library-3'), asset })
    const href = path.split('/').map(encodeURIComponent).join('/')
    return `<a href="/flux-community/${href}?quality=1&amp;retry=2#part">Get</a>`
  })
  write('guide.html', watch + links.join(''))
  stage()
  const html = readFileSync(file('guide.html'), 'utf8')
  assert.ok(html.startsWith(watch))
  for (const [path, name = basename(path)] of cases) {
    const url = release + 'library-3/' + name
    assert.ok(html.includes(`href="${url}?quality=1&amp;retry=2#part"`))
    assert.ok(readFileSync(file(path + '/index.html'), 'utf8').includes(`content="0;url=${url}"`))
  }
  assert.ok(checkSize(file('.')) > 0)
})

test('preserves old unlinked studies only when explicitly declared', t => {
  const { assets, add, file, stage } = fixture(t)
  const studies = ['luma-key', 'region-mask', 'text', 'trackpad'].map(id => add('files/study-' + id + '.flux'))
  assets.push(...studies)
  assert.throws(stage, /Missing download link/)
  for (const study of studies) study.bookmarkOnly = true
  stage()
  for (const { path } of studies) assert.deepEqual(readdirSync(file(path)), ['index.html'])
})

for (const [problem, change, error] of [
  ['an unsafe alias', f => { f.assets[0].asset = '../archive.zip' }, /Invalid library/],
  ['an alias changing file type', f => { f.assets[0].asset = 'archive.mp4' }, /Invalid library/],
  ['a URL in an alias', f => { f.assets[0].asset = 'archive.zip?x=.zip' }, /Invalid library/],
  ['an encoded path separator', f => {
    f.write('index.html', '<a href="/flux-community/files%2FFlux-examples.zip">Get</a>')
  }, /Missing download link/],
  ['a bookmark exception for another file', f => { f.assets[0].bookmarkOnly = true }, /Invalid library/],
  ['case-insensitive collisions', f => {
    f.assets.push({ ...f.add('skills/flux-demo/demo.zip'), asset: 'flux-examples.zip' })
  }, /Duplicate library/],
]) {
  test('rejects ' + problem, t => {
    const f = fixture(t)
    change(f)
    assert.throws(f.stage, error)
    assert.equal(readFileSync(f.file(zip), 'utf8'), 'bytes of ' + zip)
  })
}

test('final Pages check flags all leftover downloads, videos and unknown formats even below budget', t => {
  const { write, stage, file } = fixture(t)
  stage()
  for (const name of ['.nojekyll', 'files/pose.webp', 'pagefind/pagefind.en_1.pf_meta', 'images/poster.jpg']) {
    write(name, 'website asset')
  }
  const check = () => checkSize(file('.'))
  assert.ok(check() > 0)
  const leftovers = [
    'files/A.flux', 'files/B.fluxshow', 'characters/a/actor.fluxpack', 'skills/new/demo.ZIP',
    'projects/demo/film.mp4', 'projects/demo/film.vtt', 'video.mov', 'video.webm', 'sample.tar.gz', 'unknown.bin',
  ]
  for (const name of leftovers) write(name, 'small download')
  assert.throws(check, err => err.message.includes('GitHub Releases') && leftovers.every(name => err.message.includes(name)))
})

test('final Pages check rejects symlinks even with a permitted extension', t => {
  const { stage, file } = fixture(t)
  stage()
  symlinkSync('index.html', file('again.html'))
  assert.throws(() => checkSize(file('.')), /regular Pages file/)
})
