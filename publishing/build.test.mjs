import assert from 'node:assert/strict'
import { execFileSync } from 'node:child_process'
import { cpSync, existsSync, mkdirSync, mkdtempSync, readFileSync, rmSync, symlinkSync, writeFileSync } from 'node:fs'
import { tmpdir } from 'node:os'
import { join } from 'node:path'
import test from 'node:test'
import { build } from './build.mjs'

const slug = 'flux-paper-lanterns'
const metadata = `name: ${slug}
description: >-
  Light a lantern & show <script>alert(1)</script> as text.`

function fixture(t) {
  const root = mkdtempSync(join(tmpdir(), 'flux-skills-'))
  t.after(() => rmSync(root, { recursive: true, force: true }))
  const git = (...args) => execFileSync('git', args, { cwd: root, encoding: 'utf8' }).trim()
  git('init', '-q')
  for (const file of ['docs/skills/index.html', 'skills/README.md']) {
    cpSync(join(import.meta.dirname, '..', file), join(root, file))
  }
  const skill = join(root, 'skills', slug)
  function write(file, contents) {
    writeFileSync(join(skill, file), contents)
  }
  function describe(fields) {
    write('SKILL.md', `---\n${fields}\n---\n\n# Light a lantern\n`)
  }
  function commit() {
    git('add', '-A', '--', 'docs', 'skills')
    git('-c', 'user.name=Test', '-c', 'user.email=test@example.org', 'commit', '-qm', 'Fixture', '--no-gpg-sign')
    return git('rev-parse', 'HEAD')
  }
  mkdirSync(join(skill, 'examples'), { recursive: true })
  mkdirSync(join(skill, 'tests'))
  describe(metadata)
  write('examples/recipe.md', 'Raise the brightness.')
  write('tests/check.md', 'Check that the lantern lights up.')
  return { root, git, skill, write, describe, commit }
}

test('a merged recipe gets a card and a download without changing the published inputs', t => {
  const { root, git, write, commit } = fixture(t)
  const featured = 'skills/flux-living-picture'
  cpSync(join(import.meta.dirname, '..', featured), join(root, featured), { recursive: true })
  const marker = join(root, 'executed')
  write('examples/recipe.py', `open(${JSON.stringify(marker)}, "w").close()`)
  const revision = commit()
  write('notes.txt', 'This file was never committed.')
  build(root)

  const library = join(root, '_site/skills')
  const html = readFileSync(join(library, 'index.html'), 'utf8')
  const original = readFileSync(join(root, 'docs/skills/index.html'), 'utf8')
  for (const article of original.match(/<article\b[\s\S]*?<\/article>/g)) {
    assert.ok(html.includes(article), 'preserve each featured card')
  }
  assert.equal(html.match(/id="living-picture"/g)?.length, 1)
  assert.equal(html.match(/id="paper-lanterns"/g)?.length, 1)
  assert.ok(html.includes('Paper Lanterns'))
  assert.ok(html.includes('Light a lantern &amp; show &lt;script&gt;alert(1)&lt;/script&gt; as text.'))
  assert.ok(html.includes(`/blob/${revision}/skills/${slug}/SKILL.md`))
  for (const path of ['examples', 'tests']) {
    assert.ok(html.includes(`/tree/${revision}/skills/${slug}/${path}`))
  }
  assert.ok(html.includes(`/flux-community/skills/${slug}/${slug}.zip`))
  assert.ok(!html.includes(`${slug}.flux`))
  assert.ok(!html.includes(`${slug}/preview.png`))
  assert.equal(existsSync(marker), false)
  assert.equal(git('diff', '--name-only', 'HEAD'), '')

  const zip = join(library, slug, slug + '.zip')
  const unzip = (...args) => execFileSync('unzip', args, { encoding: 'utf8' })
  const files = unzip('-Z1', zip).trim().split('\n').filter(name => !name.endsWith('/'))
  assert.deepEqual(files.sort(), git('ls-files', '--', `skills/${slug}`).split('\n').map(p => p.slice('skills/'.length)))
  assert.equal(unzip('-p', zip, `${slug}/examples/recipe.md`), 'Raise the brightness.')
})

test('optional preview and editable scene are linked and copied byte for byte', t => {
  const { root, skill, commit } = fixture(t)
  const source = join(import.meta.dirname, '../docs/skills/flux-living-picture')
  cpSync(join(source, 'preview.png'), join(skill, 'examples/preview.png'))
  cpSync(join(source, 'flux-living-picture.flux'), join(skill, 'examples/scene.flux'))
  commit()
  build(root)
  const library = join(root, '_site/skills')
  const html = readFileSync(join(library, 'index.html'), 'utf8')
  for (const [input, file] of [['preview.png', 'preview.png'], ['scene.flux', slug + '.flux']]) {
    assert.ok(html.includes(`/flux-community/skills/${slug}/${file}`))
    assert.deepEqual(readFileSync(join(library, slug, file)), readFileSync(join(skill, 'examples', input)))
  }
})

test('edits and removals reach the library even after a fresh docs export', t => {
  const { root, skill, describe, commit } = fixture(t)
  const html = () => readFileSync(join(root, '_site/skills/index.html'), 'utf8')
  commit()
  build(root)
  const page = join(root, 'docs/skills/index.html')
  writeFileSync(page, readFileSync(page, 'utf8').replace(/astro-[a-z0-9]+/g, 'astro-refreshed'))
  describe(`name: ${slug}\ntitle: Lantern Parade\ndescription: Make a parade.`)
  commit()
  build(root)
  assert.ok(html().includes('class="astro-refreshed" id="paper-lanterns"'))
  assert.ok(html().includes('Lantern Parade'))
  assert.ok(html().includes('Make a parade.'))
  assert.equal(html().match(/id="paper-lanterns"/g)?.length, 1)
  rmSync(skill, { recursive: true })
  commit()
  build(root)
  assert.ok(!html().includes(slug))
  assert.equal(existsSync(join(root, '_site/skills', slug)), false)
})

for (const [reason, change, error] of [
  ['name mismatch', f => f.describe(metadata.replace(slug, 'flux-another')), /name must match/],
  ['duplicate key', f => f.describe(metadata + '\ndescription: Again'), /keys must be unique/],
  ['invalid description', f => f.describe(`name: ${slug}\ndescription: []`), /description/],
  ['missing example', f => rmSync(join(f.skill, 'examples/recipe.md')), /examples/],
  ['missing check', f => rmSync(join(f.skill, 'tests/check.md')), /tests/],
  ['missing library grid', f => writeFileSync(join(f.root, 'docs/skills/index.html'), '<main></main>'), /grid/],
  ['invalid scene', f => f.write('examples/scene.flux', '{}'), /scene\.flux/],
  ['invalid preview', f => f.write('examples/preview.png', 'no image'), /preview\.png/],
  ['skill symlink', f => symlinkSync('../SKILL.md', join(f.skill, 'examples/link.md')), /regular/],
  ['docs symlink', f => symlinkSync('../skills', join(f.root, 'docs/link')), /symlink in docs/],
]) {
  test('rejects ' + reason, t => {
    const f = fixture(t)
    change(f)
    f.commit()
    assert.throws(() => build(f.root), error)
  })
}
