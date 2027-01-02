import { copyFileSync, existsSync, lstatSync, mkdirSync, readdirSync, readFileSync, writeFileSync } from 'node:fs'
import { join } from 'node:path'
import { base, gallery, catalog, checkPreview, readCatalog } from './asset-catalog.mjs'
import { render } from './asset-pages.mjs'

const read = path => readFileSync(path,'utf8')
const prefix = '/flux-community/'

// Extend the generated navigation after both libraries, without editing exported docs.
function navigation(output, collections) {
  const sidebar = /<li\b[^>]*>\s*<a href="\/flux-community\/characters\/"[^>]*>\s*<span[^>]*>Character library<\/span>\s*<\/a>\s*<\/li>/
  const landing = /<a class="skills [^"]+" href="\/flux-community\/characters\/">Character library[^]*?<\/a>/
  for (const name of readdirSync(output,{recursive:true})) {
    if (!name.endsWith('index.html')) continue
    const target = join(output,name)
    const before = read(target)
    let html = before.replace(name === 'index.html' ? landing : sidebar, link => {
      const entry = (url, title) => link.replace(prefix+'characters/',url)
        .replace('Character library',title).replace(' aria-current="page"','')
      return link + entry(gallery,'Collections') + entry(base,'Asset catalog')
    })
    if (['index.html','characters/index.html','library/index.html'].includes(name) && html === before)
      throw Error('Missing asset navigation in ' + name)
    for (const c of collections) {
      if (!c.projects.some(id => name === 'library/'+id+'/index.html')) continue
      const anchor = '<a href="/flux-community/generated/sample-license/">Flux sample license</a>'
      if (!html.includes(anchor)) throw Error('Missing asset project link in ' + name)
      html = html.replace(anchor, () => `<a href="${c.page}">Explore the ${c.name.replaceAll('&','&amp;').replaceAll('<','&lt;')} assets</a> · `+anchor)
    }
    if (html !== before) writeFileSync(target,html)
  }
}

export function stageAssets(root, output, prior) {
  if (!existsSync(join(root,'catalog'))) return
  const input = readCatalog(root)
  const projects = new Set(readdirSync(join(output,'library')).filter(id =>
    existsSync(join(output,'library',id,'index.html'))))
  const data = catalog(input,projects,prior)
  for (const demo of data.demos) {
    if (demo.reviewRequired) console.warn('Studio review required for original demo, previews and hosted files:',
      demo.path, demo.sha256, demo.withdrawnBy.join(', '))
  }
  const actors = new Set([...read(join(output,'characters/index.html')).matchAll(/<article id="actor-([a-z0-9-]+)"/g)]
    .map(m => m[1]).filter(id => prior.some(f => f.path === `characters/${id}/${id}.flux`)))
  const pages = render(data,actors)
  navigation(output,data.collections)
  const target = join(output,'assets')
  mkdirSync(target)
  for (const ext of ['js','css']) copyFileSync(join(import.meta.dirname,'assets.'+ext),join(target,'catalog.'+ext))
  for (const [url,html] of pages) {
    const folder = join(output,url.slice(prefix.length))
    mkdirSync(folder,{recursive:true})
    writeFileSync(join(folder,'index.html'),html)
  }
  const source = join(root,'catalog/previews')
  if (!lstatSync(source).isDirectory()) throw Error('Invalid preview directory')
  for (const [name,digest] of Object.entries(data.previews)) {
    const folder = name.split('/')[0]
    if (!lstatSync(join(source,folder)).isDirectory()) throw Error('Invalid preview directory ' + folder)
    checkPreview(join(source,name),name,digest)
    mkdirSync(join(target,'previews',folder),{recursive:true})
    copyFileSync(join(source,name),join(target,'previews',name))
  }
  writeFileSync(join(target,'catalog.v1.json'),JSON.stringify(data,null,2)+'\n')
  const path = join(output,'sitemap-0.xml')
  const xml = read(path)
  if (!xml.includes('</urlset>')) throw Error('Missing sitemap URL set')
  const urls = [...pages.keys()].map(url => `<url><loc>https://revivission.github.io${url}</loc></url>`)
  writeFileSync(path,xml.replace('</urlset>',urls.join('')+'</urlset>'))
  console.log('Asset catalog: '+pages.size+' pages, '+Object.keys(data.previews).length+' previews')
}
