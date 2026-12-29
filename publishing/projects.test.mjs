import assert from 'node:assert/strict'
import { createHash } from 'node:crypto'
import { cpSync, mkdirSync, mkdtempSync, readFileSync, rmSync, symlinkSync, writeFileSync } from 'node:fs'
import { tmpdir } from 'node:os'
import { join } from 'node:path'
import test from 'node:test'
import { stageProjects } from './projects.mjs'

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
