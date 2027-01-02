import { readFileSync, writeFileSync } from 'node:fs'
import { join } from 'node:path'

const players = [
  [85, 'iPad Player', 'Open a Flux Pack and play offline with multitouch.'],
  [86, 'Browser Player', 'Share a playable link or embed a piece on your website.'],
]

// Apply this to the staged site so a fresh documentation export keeps the links.
export function stagePlayerIdeas(directory, raw, revision) {
  const path = join(directory, 'index.html')
  const page = readFileSync(path, 'utf8')
  const anchor = '<div class="sl-heading-wrapper level-h2"><h2 id="gap-analysis">'
  const offset = page.indexOf(anchor)
  if (offset < 0 || page.includes('id="player-ideas"')) throw Error('Check the roadmap headings')

  let data
  try { data = JSON.parse(raw || '{}') } catch { data = {} }
  const counts = {}
  const links = players.map(([id, name, detail]) => {
    const value = data?.[id]
    const valid = Number.isSafeInteger(value) && value >= 0
    if (valid) counts[id] = value
    const total = valid ? `<strong>${value} ${value === 1 ? 'upvote' : 'upvotes'}</strong>` : ''
    return `<a href="https://github.com/revivission/flux-community/discussions/${id}">
      <span><b>${name}</b>${total}</span>${detail}</a>`
  })
  const section = `<section aria-labelledby="player-ideas">
    <h2 id="player-ideas">Which player would you use?</h2>
    <p>Open a GitHub discussion to upvote an idea or tell us what you’d make.${Object.keys(counts).length ? ' We check upvotes hourly.' : ''}</p>
    <div class="player-links">${links.join('')}</div>
  </section>\n`
  const css = `<style>
    .player-links{display:grid;grid-template-columns:repeat(auto-fit,minmax(min(100%,19rem),1fr));gap:1rem}
    .player-links a{display:block;margin:0;padding:1rem;border:1px solid var(--sl-color-gray-5);border-radius:.65rem;color:var(--sl-color-text);text-decoration:none}
    .player-links a:is(:hover,:focus-visible){border-color:var(--sl-color-text-accent)}
    .player-links a span{display:flex;align-items:baseline;justify-content:space-between;gap:.5rem;flex-wrap:wrap;margin-bottom:.3rem}
    .player-links a b{color:var(--sl-color-text-accent);text-decoration:underline;text-underline-offset:.2em}
    .player-links a strong{margin:0;font-size:.9em;font-variant-numeric:tabular-nums}
  </style>`
  writeFileSync(path, page.slice(0, offset).replace('</head>', css + '</head>') + section + page.slice(offset))
  writeFileSync(join(directory, 'player-votes.json'), JSON.stringify({ revision, counts }) + '\n')
}
