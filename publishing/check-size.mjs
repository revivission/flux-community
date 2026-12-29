import { lstatSync, readdirSync } from 'node:fs'
import { join } from 'node:path'

// Measure exactly what the workflow uploads, including the fresh Pagefind index.
export function checkSize(output, budget = 1_000_000_000) {
  let bytes = 0
  for (const name of readdirSync(output, { recursive: true })) {
    const info = lstatSync(join(output, name))
    if (info.isFile()) bytes += info.size
  }
  console.log(`Indexed Pages site: ${bytes} bytes, ${budget - bytes} bytes remaining`)
  if (bytes >= budget) throw new Error('Staged site exceeds the GitHub Pages size budget')
  return bytes
}

if (import.meta.main) checkSize(join(import.meta.dirname, '../_site'))
