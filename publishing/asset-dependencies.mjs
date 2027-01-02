// Edges point to a version AND a role. A rehearsal may include an image that
// the standalone Stage does not. Shared collection membership is not an edge.
export function filePin(item, file) {
  return `${item.id}@${item.version}/${file.role}`
}

export function resolveDependencies(items, demos, projects, prior) {
  const files = new Map()
  const titles = new Map()
  for (const item of items) for (const file of item.files) {
    const key = filePin(item,file)
    files.set(key,file)
    titles.set(key,item.name)
  }
  const visiting = new Set(), resolved = new Map()
  function visit(pin) {
    if (resolved.has(pin)) return resolved.get(pin)
    if (visiting.has(pin)) throw Error('Catalog dependency cycle at ' + pin)
    visiting.add(pin)
    const file = files.get(pin)
    const causes = affected(file,pin)
    if (file.status === 'withdrawn') causes.add(pin)
    if (causes.size) {
      file.url = null
      file.status = 'withdrawn'
      file.reason ??= explain(causes)
      file.withdrawnBy = [...causes]
    }
    visiting.delete(pin)
    resolved.set(pin,causes)
    return causes
  }
  function affected(record,key) {
    const refs = record.embeds
    if (!Array.isArray(refs) || new Set(refs).size !== refs.length)
      throw Error('Invalid embedded dependencies for ' + key)
    const causes = new Set()
    for (const ref of refs) {
      if (!files.has(ref)) throw Error('Unknown embedded file in ' + key + ': ' + ref)
      for (const cause of visit(ref)) causes.add(cause)
    }
    return causes
  }
  function explain(causes) {
    return 'Contains withdrawn material from ' + [...new Set([...causes].map(k => titles.get(k)))].join(', ') + '.'
  }
  for (const pin of files.keys()) visit(pin)

  // Existing demo downloads are owned by the library release workflow.
  // Report the affected binaries without exposing a new route to their bytes.
  const paths = new Set()
  for (const demo of demos) {
    const match = /^projects\/([a-z0-9-]+)\/[a-z0-9-]+\.(?:flux|fluxpack|fluxshow)$/.exec(demo.path)
    if (!match || !projects.has(match[1]) || paths.has(demo.path) ||
        Object.keys(demo).sort().join() !== 'embeds,path,sha256' || !/^[a-f0-9]{64}$/.test(demo.sha256) ||
        (prior.length && !prior.some(entry => entry.path === demo.path && entry.sha256 === demo.sha256)))
      throw Error('Invalid or stale original demo binding: ' + demo.path)
    paths.add(demo.path)
    const causes = affected(demo,demo.path)
    demo.withdrawnBy = [...causes]
    demo.reviewRequired = causes.size > 0
    if (causes.size) demo.reason = explain(causes)
  }

  // A newly added pack or scene must be reviewed too, even when its edge list is empty.
  const tracked = new Set(demos.map(d=>d.path.split('/')[1]))
  for (const entry of prior) {
    const project = /^projects\/([^/]+)\/[^/]+\.(?:flux|fluxpack|fluxshow)$/.exec(entry.path)
    if (project && tracked.has(project[1]) && !paths.has(entry.path))
      throw Error('Missing original demo binding: ' + entry.path)
  }

  return function checkBundle(bundle, members) {
    bundle.embeds = members
    const causes = affected(bundle,bundle.name)
    if (causes.size) {
      bundle.status = 'withdrawn'
      bundle.url = null
      bundle.reason ??= explain(causes)
      bundle.withdrawnBy = [...causes]
    }
  }
}
