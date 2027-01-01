// Studio runs this on a fresh, anonymous download of the new library release.
// Never upload from this script. Keep previous bindings and withdrawals intact.
import { createHash } from 'node:crypto'
import { lstatSync, readFileSync, readdirSync } from 'node:fs'
import { join } from 'node:path'
import { catalog, readCatalog } from './asset-catalog.mjs'

export function verify(root, tag, directory) {
  if (!/^library-[1-9]\d*$/.test(tag) || !lstatSync(directory).isDirectory())
    throw Error('Expected library-N and a readback directory')
  const input = readCatalog(root)
  const existing = JSON.parse(readFileSync(join(root,'publishing/release-assets.json')))
  const projects = new Set(readdirSync(join(root,'demos')))
  const data = catalog(input,projects,existing)
  const files = [...data.items.flatMap(r => r.files), ...data.collections.map(c => c.bundle)]
  let count = 0
  for (const {name, status, sha256, bytes} of files) {
    if (status !== 'pending') continue
    const path = join(directory,name)
    const info = lstatSync(path)
    if (!info.isFile() || info.size !== bytes || createHash('sha256').update(readFileSync(path)).digest('hex') !== sha256)
      throw Error('Release readback mismatch: ' + name)
    input.receipts[name] = {tag,sha256,bytes}
    count++
  }
  if (!count) throw Error('No pending downloads')
  catalog(input,projects,existing)
  return input.receipts
}

if (import.meta.main) {
  const [tag,directory] = process.argv.slice(2)
  if (!tag || !directory) throw Error('Usage: node publishing/verify-catalog.mjs library-N /path/to/public-readback')
  console.log(JSON.stringify(verify(join(import.meta.dirname,'..'),tag,directory),null,2))
}
