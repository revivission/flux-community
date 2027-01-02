import assert from 'node:assert/strict'
import { copyFileSync, mkdtempSync, readFileSync, rmSync } from 'node:fs'
import { tmpdir } from 'node:os'
import { join } from 'node:path'
import test from 'node:test'
import { stagePlayerIdeas } from './roadmap.mjs'

function preview(t, raw) {
  const dir = mkdtempSync(join(tmpdir(), 'player-ideas-'))
  t.after(() => rmSync(dir, { recursive: true, force: true }))
  const file = join(dir, 'index.html')
  copyFileSync(join(import.meta.dirname, '../docs/roadmap/index.html'), file)
  stagePlayerIdeas(dir, raw, 'site-revision')
  const html = readFileSync(file, 'utf8')
  assert.ok(html.includes('data-stage="ideas"'))
  assert.ok(html.indexOf('id="player-ideas"') < html.indexOf('id="gap-analysis"'))
  const panel = html.split('<section aria-labelledby="player-ideas">')[1].split('</section>')[0]
  assert.match(panel, /href="https:\/\/github.com\/revivission\/flux-community\/discussions\/85">\s*<span><b>iPad Player<\/b>/)
  assert.match(panel, /href="https:\/\/github.com\/revivission\/flux-community\/discussions\/86">\s*<span><b>Browser Player<\/b>/)
  const snapshot = JSON.parse(readFileSync(join(dir, 'player-votes.json'), 'utf8'))
  assert.equal(snapshot.revision, 'site-revision')
  return { panel, counts: snapshot.counts }
}

test('The roadmap pairs each player with its own discussion count, including zero', t => {
  const { panel, counts } = preview(t, '{"86":0,"85":1,"other":12}')
  assert.match(panel, /iPad Player<\/b><strong>1 upvote<\/strong>/)
  assert.match(panel, /Browser Player<\/b><strong>0 upvotes<\/strong>/)
  assert.deepEqual(counts, { 85: 1, 86: 0 })
})

test('Missing or invalid votes leave both links and never invent a count', t => {
  for (const raw of [undefined, 'bad json', '{"85":-1,"86":"<script>"}', 'null']) {
    const { panel, counts } = preview(t, raw)
    assert.doesNotMatch(panel, /<strong>|<script>|hourly/)
    assert.deepEqual(counts, {})
  }
  const { panel, counts } = preview(t, '{"85":null,"86":24}')
  assert.match(panel, /Browser Player<\/b><strong>24 upvotes<\/strong>/)
  assert.deepEqual(counts, { 86: 24 })
})
