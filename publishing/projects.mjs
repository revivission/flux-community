import { execFileSync } from 'node:child_process'
import { createHash } from 'node:crypto'
import { existsSync, lstatSync, mkdirSync, readdirSync, readFileSync, writeFileSync } from 'node:fs'
import { join } from 'node:path'
import { stageShow } from './shows.mjs'
import { renderProjects } from './project-pages.mjs'

// Filtered cards and metadata are plain text, even when the guide uses Markdown.
const plain = source => source.replace(/\[([^\]]+)\]\([^)]+\)/g, '$1')
  .replace(/\*\*([^*\n]+)\*\*|\*([^*\n]+)\*|`([^`\n]+)`/g, '$1$2$3')

// A regression case opts a demo into the library. Keep the contributor's
// warnings, instructions and credits together with the exact tested files.
function project(dir, slug, output, revision) {
  function read(name) {
    const path = join(dir, name)
    if (!lstatSync(path).isFile()) throw new Error(`Expected a regular file: ${path}`)
    return readFileSync(path)
  }
  const { title, scene, pack, sha256, reference, change, screening } = JSON.parse(read('regression.json'))
  if (![slug + '.flux', slug + '.flux.zip'].includes(scene) || pack !== slug + '.fluxpack' ||
      !change?.control || !change.expect ||
      !reference?.version || !Number.isInteger(reference.build) ||
      !Number.isFinite(reference.duration_seconds) || reference.duration_seconds <= 0)
    throw new Error(`Invalid regression case for ${slug}`)

  const guide = read('README.md').toString('utf8').replaceAll('\r\n', '\n').trim()
  const [intro, ...sections] = guide.split(/^## /m)
  const section = name => {
    const part = sections.find(s => s.startsWith(name + '\n'))?.slice(name.length).trim()
    if (!part) throw new Error(`Missing "${name}" in ${slug}/README.md`)
    return part
  }
  const [heading, , description, image, notice] = intro.trim().split(/\n\s*\n/)
  const alt = /^!\[(.+)\]\(preview\.jpg\)$/.exec(image)?.[1]
  const credits = guide.match(/^\*\*Credits and reuse\*\*\s*·\s*([\s\S]+)$/m)?.[1]
  if (!title || heading !== '# ' + title || !description || !alt || !notice || !credits)
    throw new Error(`Check the title, description, preview, requirements and credits in ${slug}/README.md`)
  const play = section('First play').replace(/^Open either file link on GitHub and choose \*\*Download raw file\*\*\.\s*/, '')
  const experiment = section('Make it yours').split('\n\n')[0]
  const changeText = section('Change one thing')
  if (!changeText.includes(change.control)) throw new Error(`Missing control ${change.control} in ${slug}`)

  const target = join(output, 'projects', slug)
  mkdirSync(target, { recursive: true })
  const jpg = read('preview.jpg')
  if (jpg.subarray(0, 3).toString('hex') !== 'ffd8ff') throw new Error(`Expected JPEG preview for ${slug}`)
  writeFileSync(join(target, 'preview.jpg'), jpg)
  const downloads = [scene, pack]
  if (screening !== undefined) {
    const { duration_seconds: seconds, moments } = screening ?? {}
    if (!Number.isFinite(seconds) || seconds <= 0 || !Array.isArray(moments) ||
        moments.some(m => !Number.isFinite(m?.seconds) || m.seconds < 0 || m.seconds >= seconds ||
          typeof m.label !== 'string' || !m.label.trim()))
      throw new Error(`Invalid screening for ${slug}`)
    // Keep the viewing link separate from the two timed downloads. Only a
    // canonical YouTube watch URL on its own line in the guide can supply it.
    const watch = intro.match(/^\[([^\]\n]+)\]\((https:\/\/www\.youtube\.com\/watch\?v=[\w-]{11})\)$/m)
    if (!watch?.[1].trim()) throw new Error(`Missing YouTube watch link in ${slug}/README.md`)
    screening.watch = { label: watch[1], url: watch[2] }
    // File names are fixed. Neither paths nor scripts come from the manifest.
    downloads.push('voice.mp4', 'comparison.mp4', 'english.vtt')
  }
  for (const name of downloads) {
    const bytes = read(name)
    if (name.endsWith('.mp4') && bytes.toString('ascii', 4, 8) !== 'ftyp')
      throw new Error(`Expected MP4 for ${slug}/${name}`)
    if (name.endsWith('.vtt') && !/^WEBVTT\r?\n/.test(bytes.toString('utf8')))
      throw new Error(`Expected WebVTT for ${slug}/${name}`)
    if (createHash('sha256').update(bytes).digest('hex') !== sha256[name])
      throw new Error(`Download does not match regression.json: ${name}`)
    // Oversized scenes may ship as a single-file ZIP. Inspect the member
    // list only, never extract a contributor's archive into the site.
    if (name.endsWith('.zip')) {
      const members = execFileSync('unzip', ['-Z1', join(dir, name)], { encoding: 'utf8', maxBuffer: 4096 })
      if (members !== slug + '.flux\n') throw new Error(`Expected only ${slug}.flux in ${name}`)
    }
    writeFileSync(join(target, name), bytes)
  }

  const show = stageShow(dir, slug, target)
  const seconds = reference.duration_seconds
  const duration = seconds >= 60 && Number.isInteger(seconds)
    ? Math.floor(seconds / 60) + ' min' + (seconds % 60 ? ' ' + (seconds % 60) + ' sec' : '')
    : seconds + ' seconds'
  const [warning, versions] = notice.split(' The scene plays offline on a Mac with Flux. All media are embedded.')
  return {
    slug, title, description: plain(description), alt, revision, show, screening, scene,
    short: show ? section('Quick edit').split('\n\n')[0] : undefined,
    requirements: `${show ? show.cues.length + ' cues · Flux Editor' : reference.duration_seconds + ' seconds'} · Stereo · Offline on Mac. ${warning} ${show ? 'Short scene tested' : 'Tested'} with Flux ${reference.version} CLI (build ${reference.build}).`,
    demo: plain(play.split('\n\n')[1] ?? description),
    experiment: plain(experiment),
    play,
    change: changeText + '\n\n' + experiment,
    credits: [versions?.trim().replace(/\[([^\]]+)\]\([^)]+\)/g, '$1'), credits].filter(Boolean).join('\n\n'),
  }
}

export function stageProjects(root, output, revision) {
  const demos = join(root, 'demos')
  if (!existsSync(demos)) return
  if (!lstatSync(demos).isDirectory()) throw new Error('Expected a demos directory')
  const projects = []
  for (const dir of readdirSync(demos, { withFileTypes: true })) {
    const slug = dir.name
    const source = join(demos, slug)
    if (dir.isSymbolicLink()) throw new Error(`Unexpected demo symlink: ${slug}`)
    if (!dir.isDirectory() || !existsSync(join(source, 'regression.json'))) continue
    if (!/^[a-z0-9]+(-[a-z0-9]+)*$/.test(slug) || existsSync(join(output, 'projects', slug)))
      throw new Error(`Invalid or already published project: ${slug}`)
    projects.push(project(source, slug, output, revision))
  }
  if (!projects.length) return
  renderProjects(output, projects)
  const sitemap = join(output, 'sitemap-0.xml')
  const xml = readFileSync(sitemap, 'utf8')
  if (!xml.includes('</urlset>')) throw new Error('Expected a sitemap URL set')
  const links = projects.map(({ slug }) =>
    `<url><loc>https://revivission.github.io/flux-community/library/${slug}/</loc></url>`)
  writeFileSync(sitemap, xml.replace('</urlset>', links.join('') + '</urlset>'))
  if (projects.some(p => p.show || p.screening)) {
    const bytes = readdirSync(output, { recursive: true }).reduce((sum, name) => {
      const info = lstatSync(join(output, name))
      return sum + (info.isFile() ? info.size : 0)
    }, 0)
    console.log(`Full site before moving release assets and indexing search: ${bytes} bytes`)
  }
  console.log(`Project library: ${projects.length} generated`)
}
