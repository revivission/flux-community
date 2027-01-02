import { createHash } from 'node:crypto'
import { lstatSync, readFileSync, readdirSync } from 'node:fs'
import { join } from 'node:path'
import {filePin,resolveDependencies} from './asset-dependencies.mjs'

export const base = '/flux-community/assets/'
export const gallery = base + 'collections/'
export const types = {
  character: 'Characters', scenery: 'Scenery', prop: 'Props', texture: 'Textures',
  'sound-effect': 'Sound effects', template: 'Templates',
}
export const groups = {
  cast: ['Characters', 'character'], set: ['Scenery, props & texture', 'scenery', 'prop', 'texture'],
  glass: ['Templates', 'template'], sounds: ['Sound effects', 'sound-effect'],
}
const repo = 'https://github.com/revivission/flux-community/releases/download/'
const slug = /^[a-z0-9]+(?:-[a-z0-9]+)*$/
const hash = /^[a-f0-9]{64}$/
const text = value => typeof value === 'string' && value.trim() && !/[\0\r\n]|(?:https?|file):|\/(?:Users|private|tmp)\//i.test(value)
const id = value => text(value) && slug.test(value)
const positive = value => Number.isSafeInteger(value) && value > 0
const list = (value, check) => Array.isArray(value) && value.length && value.every(check)
const unique = array => new Set(array).size === array.length
const steps = value => list(value, pair => list(pair,text) && pair.length === 2)
const check = (ok, key) => { if (!ok) throw Error('Invalid catalog ' + key) }
function fields(record, keys, key) {
  const allowed = keys.split(' ')
  for (const name of Object.keys(record)) check(allowed.includes(name), key + ' unknown field ' + name)
}
const formats = { character: {stage:'FLUX', rehearsal:'FLUX', player:'FLUXPACK'},
  'sound-effect':{original:'WAV'}, template:{original:'FLUX'}, collection:{collection:'ZIP'} }

function file(path, directory = false) {
  const stat = lstatSync(path)
  check(directory ? stat.isDirectory() : stat.isFile(), 'file or symlink ' + path)
  return path
}

export function readCatalog(root) {
  const dir = file(join(root, 'catalog'), true)
  function read(name) {
    return JSON.parse(readFileSync(file(join(dir, name)), 'utf8'))
  }
  function records(kind) {
    return readdirSync(file(join(dir, kind), true)).sort().map(name => {
      check(/^[a-z0-9-]+\.json$/.test(name), kind + '/' + name)
      return read(kind + '/' + name)
    })
  }
  return { sources: records('assets'), collections: records('collections'),
    receipts: read('receipts.json'), previews: read('previews.json') }
}

// Validate the public index and HTML together. Downloads have no contributor-supplied URL.
export function catalog(input, projects, prior = []) {
  const { sources, collections, receipts, previews } = structuredClone(input)
  check(receipts && receipts.constructor === Object && previews && previews.constructor === Object, 'manifests')
  check(!/(?:file:|https?:|\/(?:Users|private|tmp)\/|github_pat_|ghp_)/i.test(JSON.stringify(input)), 'non-public data or URL')
  const index = new Map(), names = new Set(), used = new Set(), pinned = new Set()
  const destinations = new Set(prior.map(f => (f.tag + '/' + (f.asset ?? f.path.split('/').at(-1))).toLowerCase()))
  const checkProjects = ids => list(ids, key => id(key) && projects.has(key))
  const media = (name, ext = 'webp') => {
    check(typeof name === 'string' && /^[a-z0-9-]+\/[a-z0-9-]+\.(webp|mp3)$/.test(name) &&
      name.endsWith('.' + ext) && hash.test(previews[name]), 'preview ' + name)
    used.add(name)
    return base + 'previews/' + name
  }
  function bind(f, type, key) {
    fields(f,'role bytes size sha256 format member name width height alpha alphaRange channels sampleRate encoding durationMs members' + (type === 'collection' ? '' : ' embeds guide'),key)
    const format = (formats[type] || {original:'PNG'})[f.role]
    check(typeof format === 'string' && format === f.format && /^[a-z0-9-]+\.[a-z]+$/.test(f.name) &&
      f.name.endsWith('.' + format.toLowerCase()) && !names.has(f.name), key + ' filename or role ' + f.name)
    names.add(f.name)
    check(positive(f.bytes) && hash.test(f.sha256) && text(f.size) && !('url' in f), key + ' file identity')
    if (format !== 'ZIP') check(/^(?:[a-z0-9-]+\/)+[a-z0-9-]+\.[a-z]+$/.test(f.member) &&
      f.member.endsWith('.' + format.toLowerCase()), key + ' member path')
    if (format === 'PNG') check(positive(f.width) && positive(f.height) &&
      typeof f.alpha === 'boolean', key + ' PNG metadata')
    if (format === 'WAV') check(positive(f.channels) && positive(f.durationMs) &&
      positive(f.sampleRate) && text(f.encoding), key + ' WAV metadata')
    if (['rehearsal','player'].includes(f.role)) check(steps(f.guide), key + ' ' + f.role + ' guide')
    else check(!('guide' in f), key + ' unexpected guide')
    const receipt = receipts[f.name]
    f.url = null
    f.status = 'pending'
    if (receipt === undefined) return
    check(receipt && receipt.bytes === f.bytes && receipt.sha256 === f.sha256, key + ' receipt mismatch')
    const { tag, withdrawn } = receipt
    if (withdrawn !== undefined) {
      check(text(withdrawn) && Object.keys(receipt).sort().join() === 'bytes,sha256,withdrawn', key + ' withdrawal')
      f.status = 'withdrawn'
      f.reason = withdrawn
      return
    }
    const destination = tag + '/' + f.name
    check(/^library-[1-9]\d*$/.test(tag) && !destinations.has(destination) &&
      Object.keys(receipt).sort().join() === 'bytes,sha256,tag', key + ' receipt destination')
    destinations.add(destination)
    f.url = repo + destination
    f.status = 'released'
  }

  const demos = []
  for (const source of sources) {
    fields(source,'schemaVersion credit tools origin items projects license terms demos','source')
    check(Array.isArray(source.demos) && source.projects.every(project =>
      source.demos.some(d => d.path?.startsWith('projects/'+project+'/'))), 'original demo projects')
    demos.push(...source.demos)
    const { projects, tools, credit, origin, terms, license } = source
    check(source.schemaVersion === 1 && checkProjects(projects) && license === 'sample-license' &&
      [tools, credit, origin, terms].every(text), 'source schema, projects or credits')
    for (const r of source.items) {
      const key = r.id
      fields(r,'id version name title description label type tags aliases facts steps hint files related previewText ' +
        'characterId controls preview poses movieSheet scene context withoutProp stills warning audio waveform',key)
      check(!r.scene || id(r.scene), key + ' scene')
      check(!('withoutProp' in r) || r.type === 'prop', key + ' prop comparison')
      check(!('stills' in r) || r.type === 'template', key + ' template comparison')
      check(!('characterId' in r) || r.type === 'character', key + ' character reference')
      check(id(key) && !index.has(key) && positive(r.version) && Object.hasOwn(types,r.type), key + ' ID, version or type')
      check([r.name,r.title,r.label,r.description,r.hint,r.previewText].every(text) && list(r.facts,text) &&
        list(r.tags,id) && unique(r.tags) && list(r.aliases,text) &&
        steps(r.steps), key + ' metadata, tags or steps')
      check(list(r.files,f => f && f.role) && unique(r.files.map(f => f.role)) &&
        r.files[0].role === (r.type === 'character' ? 'stage' : 'original'), key + ' file roles')
      for (const f of r.files) bind(f,r.type,key)
      if (r.type === 'sound-effect') {
        r.audio = media(r.audio, 'mp3')
        check(typeof r.warning === 'boolean' && /^\d{1,2}( \d{1,2})+$/.test(r.waveform), key + ' waveform or warning')
      } else r.preview = media(r.preview)
      if (r.type === 'character') {
        check(id(r.characterId) && list(r.movieSheet,text) && r.movieSheet.length === 3 &&
          list(Object.keys(r.controls),k => /^[a-zA-Z0-9 ]+$/.test(k) && text(r.controls[k])) &&
          Object.keys(r.controls).join() === Object.keys(r.poses).join(), key + ' gesture controls')
        r.movieSheet = r.movieSheet.map(m => media(m))
        for (const k of Object.keys(r.poses)) r.poses[k] = media(r.poses[k])
      } else if (r.stills) {
        check(Array.isArray(r.stills) && r.stills.length === 2 && r.stills.every(row => row.length === 2), key + ' stills')
        r.stills = r.stills.map(row => row.map(m => media(m)))
      } else {
        r.context = media(r.context)
        if (r.withoutProp) r.withoutProp = media(r.withoutProp)
      }
      Object.assign(r, {projects,tools,credit,origin,terms,license, page:base+'items/'+key+'/', collections:[]})
      index.set(key,r)
    }
  }
  const checkBundle = resolveDependencies([...index.values()],demos,projects,prior)
  const keys = new Set()
  for (const c of collections) {
    const key = c.id
    fields(c,'schemaVersion id edition name summary cover projects groups bundle',key)
    for (const g of c.groups) fields(g,'id label items',key)
    check(c.schemaVersion === 1 && id(key) && !keys.has(key) && /^[1-9]\d*$/.test(c.edition) &&
      checkProjects(c.projects) && text(c.name) && text(c.summary), key + ' collection, edition or projects')
    keys.add(key)
    c.page = gallery + key + '/'
    c.cover = media(c.cover)
    const zip = c.bundle
    bind(zip,'collection',key)
    const entries = Object.entries(zip.members)
    check(entries.length && entries.every(([k,v]) =>
      /^(?:[a-z0-9-]+\/)+[a-zA-Z0-9-]+\.(?:md|html|txt|jpg|wav|png|flux|fluxpack)$/.test(k) &&
      hash.test(v)) && unique(entries.map(([k]) => k.toLowerCase())), key + ' unsafe or duplicate ZIP path')
    const extras = new Set(Object.keys(zip.members))
    const members = []
    check(list(c.groups,g => Object.hasOwn(groups,g.id) && text(g.label) && list(g.items,text)) &&
      unique(c.groups.map(g => g.id)), key + ' groups')
    for (const g of c.groups) for (const pin of g.items) {
      const r = index.get(pin.split('@')[0])
      check(r && pin === r.id+'@'+r.version && groups[g.id].includes(r.type) &&
        !r.collections.includes(key), key + ' pin ' + pin)
      r.collections.push(key)
      pinned.add(r.id)
      for (const f of r.files) {
        check(extras.delete(f.member) && zip.members[f.member] === f.sha256, key + ' member ' + f.member)
        members.push(filePin(r,f))
      }
    }
    check([...extras].every(k => /\/(?:README\.md|index\.html|sha256\.txt|preview\.jpg)$/.test(k)), key + ' undeclared member')
    checkBundle(zip,members)
  }
  for (const r of index.values()) {
    check(pinned.has(r.id) && Array.isArray(r.related) && r.related.every(k => index.has(k)), r.id + ' collection or related item')
  }
  check(keys.size && Object.keys(receipts).every(k => names.has(k)), 'collections or unused receipt')
  check(Object.keys(previews).length === used.size, 'unused previews')
  return {schemaVersion:1,types,demos,collections,items:[...index.values()],previews}
}

export function checkPreview(path, name, expected) {
  const data = readFileSync(file(path))
  const audio = name.endsWith('.mp3')
  // Approved audio is 96 kbps, 48 kHz mono MPEG-1 Layer III. Skip the optional ID3v2 header.
  let offset = 0
  if (audio && data.toString('ascii',0,3) === 'ID3') {
    offset = 10 + data.subarray(6,10).reduce((n,b) => n*128+b,0)
  }
  const valid = audio ? data.subarray(offset,offset+4).toString('hex') === 'fffb74c0'
    : data.toString('ascii',0,4) === 'RIFF' && data.toString('ascii',8,12) === 'WEBP' &&
      data.length >= 20 && data.readUInt32LE(4) === data.length - 8
  check(valid && data.length <= (audio ? 96 : 250)*1024 &&
    createHash('sha256').update(data).digest('hex') === expected, 'preview format, budget or digest ' + name)
}
