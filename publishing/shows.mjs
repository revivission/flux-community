import { createHash } from 'node:crypto'
import { closeSync, lstatSync, openSync, readFileSync, renameSync, unlinkSync, writeFileSync } from 'node:fs'
import { join } from 'node:path'

// Emit a v3 Flux show one graph at a time. Scene bytes include embedded audio
// and artwork. Never run a contributor's code or resolve a path from a graph.
export function stageShow(dir, slug, target) {
  const file = join(dir, 'show.json')
  const stat = lstatSync(file, { throwIfNoEntry: false })
  if (!stat) return
  if (!stat.isFile() || stat.size > 256 * 1024) throw new Error('Invalid show manifest')
  const { version, cues, seconds, sha256 } = JSON.parse(readFileSync(file))
  const source = join(dir, 'cues')
  if (version !== 1 || !Array.isArray(cues) || !cues.length || cues.length > 128 ||
      !Number.isSafeInteger(seconds) || seconds <= 0 || !lstatSync(source).isDirectory()) {
    throw new Error(`Invalid show for ${slug}`)
  }
  const keys = new Set()
  const ids = new Set()
  const digest = createHash('sha256')
  const path = join(target, slug + '.fluxshow')
  const part = path + '.part'
  const fd = openSync(part, 'wx')
  let size = 0
  let elapsed = 0
  function emit(data) {
    size += Buffer.byteLength(data)
    if (size > 512 * 1024 * 1024) throw new Error('Show exceeds 512 MiB')
    digest.update(data)
    writeFileSync(fd, data)
  }
  function read(name, limit) {
    const input = join(source, name)
    const info = lstatSync(input)
    if (!info.isFile() || info.size > limit) throw new Error(`Invalid cue file: ${name}`)
    return readFileSync(input)
  }
  try {
    const header = { version: 3, bpm: 120, grid: 'Now', cascade: false, loop: false,
      size: { width: 1920, height: 1080 } }
    emit(JSON.stringify(header).slice(0, -1) + ',"cues":[')
    for (const [index, cue] of cues.entries()) {
      const { id, name, key, seconds: hold, caption, alt } = cue
      if (typeof key !== 'string' || !/^[a-z0-9]+(-[a-z0-9]+)*$/.test(key) || keys.has(key) ||
          typeof id !== 'string' || !/^[a-f\d]{8}(-[a-f\d]{4}){3}-[a-f\d]{12}$/.test(id) || ids.has(id) ||
          !Number.isSafeInteger(hold) || hold <= 0 || ![name, caption, alt].every(s => typeof s === 'string' && s.trim())) {
        throw new Error(`Invalid or duplicate cue ${index + 1}`)
      }
      keys.add(key)
      ids.add(id)
      const raw = read(key + '.flux', 100 * 1024 * 1024)
      if (createHash('sha256').update(raw).digest('hex') !== cue.sha256)
        throw new Error(`Cue hash mismatch: ${key}`)
      const graph = JSON.parse(raw)
      if (graph.surface?.duration !== hold || !Array.isArray(graph.patches) ||
          !graph.patches.some(patch => patch.kind === 'Render')) throw new Error(`Check duration or Render for ${key}`)
      const still = read(key + '.jpg', 1024 * 1024)
      if (still.subarray(0, 3).toString('hex') !== 'ffd8ff') throw new Error(`Expected JPEG for ${key}`)
      writeFileSync(join(target, 'cue-' + key + '.jpg'), still, { flag: 'wx' })
      const row = { id, name, follow: 'Seconds', hold,
        fade: { duration: 0, style: 'Dissolve', unit: 'Beats' } }
      if (index) emit(',')
      emit(JSON.stringify(row).slice(0, -1) + ',"graph":')
      emit(raw)
      emit('}')
      cue.start = elapsed
      elapsed += hold
    }
    emit(']}\n')
    if (elapsed !== seconds) throw new Error('Show duration mismatch')
    const actual = digest.digest('hex')
    if (actual !== sha256) throw new Error(`Show hash mismatch for ${slug}. Computed SHA-256 ${actual}`)
    renameSync(part, path)
  } catch (error) {
    unlinkSync(part)
    throw error
  } finally {
    closeSync(fd)
  }
  console.log(`Show: ${slug} · ${cues.length} cues · ${seconds}s · ${size} bytes · ${sha256}`)
  return { cues, seconds, size }
}
