import assert from 'node:assert/strict'
import { mkdirSync, mkdtempSync, readFileSync, rmSync, writeFileSync } from 'node:fs'
import { tmpdir } from 'node:os'
import { dirname, join } from 'node:path'
import test from 'node:test'
import { stageViewing } from './viewing.mjs'

const example = 'generated/examples/chrysalis'
const project = 'library/one-more-touch'
const lesson = { id: 'aaaaaaaaaaa', title: 'Lesson', duration: '5:28', example: 'chrysalis', tutorial: 1 }
const sticker = { ...lesson, id: 'bbbbbbbbbbb', title: 'A & B', tutorial: 5, guides: ['start#make-a-four-second-sticker'] }

function fixture(t) {
  const root = mkdtempSync(join(tmpdir(), 'flux-viewing-'))
  t.after(() => rmSync(root, { recursive: true, force: true }))
  const page = path => join(root, path, 'index.html')
  for (const path of ['', 'gallery', 'library', project, example, 'start']) {
    mkdirSync(dirname(page(path)), { recursive: true })
    writeFileSync(page(path), readFileSync(join(import.meta.dirname, '../docs', path, 'index.html')))
  }
  return { root, page, read: path => readFileSync(page(path), 'utf8') }
}

test('two tutorials share one filterable card and retain the scene download', t => {
  const { root, read } = fixture(t)
  const count = html => html.match(/href="\/flux-community\/generated\/examples\//g).length
  const initial = count(read('gallery'))
  stageViewing(root, [lesson, sticker])
  assert.equal(count(read('gallery')), initial)
  assert.match(read('gallery'), /<\/a><\/div><div class="watch-links watch-tile"/)
  for (const path of ['gallery', example]) {
    assert.equal(read(path).split(lesson.id).length, 2)
    assert.equal(read(path).split(sticker.id).length, 2)
  }
  assert.match(read(example), /Tutorial 5 · A &amp; B on YouTube/)
  assert.match(read(example), /href="\/flux-community\/files\/Chrysalis.flux" download/)
  assert.match(read('start'), /id="make-a-four-second-sticker".*?watch\?v=bbbbbbbbbbb/s)
  assert.ok(!read('start').includes(lesson.id))
})

test('preserve a hand-written Short and still add a separate project card link', t => {
  const { root, page, read } = fixture(t)
  const original = read(project).replace('</body>', '<a href="https://youtube.com/shorts/ccccccccccc">Film</a></body>')
  writeFileSync(page(project), original)
  stageViewing(root, [{ id: 'ccccccccccc', title: 'Film', duration: '0:12', projects: ['one-more-touch'] }])
  assert.equal(read(project), original)
  assert.match(read('library'), /<\/a><div class="watch-links watch-project".*?watch\?v=ccccccccccc/s)
})

test('fail on duplicate videos, malformed metadata and unsafe destinations', t => {
  const { root } = fixture(t)
  assert.throws(() => stageViewing(root, [lesson, lesson]), /duplicate YouTube video/)
  for (const change of [{ id: 'bad' }, { duration: '5:75' }, { tutorial: 0 }, { example: '../bad' },
    { projects: 'demo' }, { guides: ['../bad'] }, { guides: ['start', 'start'] }]) {
    assert.throws(() => stageViewing(root, [{ ...lesson, ...change }]), /Invalid|Duplicate/)
  }
})

test('fail if a guide section or gallery card disappears', t => {
  const { root, page, read } = fixture(t)
  assert.throws(() => stageViewing(root, [{ ...lesson, guides: ['start#missing'] }]), /#missing in start/)
  writeFileSync(page('gallery'), read('gallery').replaceAll('/examples/chrysalis/', '/examples/other/'))
  assert.throws(() => stageViewing(root, [lesson]), /Missing gallery card/)
})
