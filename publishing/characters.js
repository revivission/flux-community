const gallery = document.querySelector('.cast')
const finder = gallery.querySelector('.finder')
const input = finder.querySelector('input')
const options = [...finder.querySelectorAll('[data-filter]')]
const result = finder.querySelector('[role=status]')
const empty = finder.querySelector('.empty')
const reduced = matchMedia('(prefers-reduced-motion: reduce)')
const normal = s => s.toLowerCase().replace(/[’']/g,'').trim()
const cards = [...gallery.querySelectorAll('article')].map(el => ({
  el, words: normal(el.textContent + ' ' + el.dataset.troupe),
}))
let group = ''

function filter() {
  const words = normal(input.value).split(/\s+/)
  let first
  for (const {el,words: index} of cards) {
    el.hidden = !!((group && el.dataset.troupe !== group) || !words.every(w => index.includes(w)))
    if (!el.hidden && !first) first = el
  }
  for (const option of options) option.setAttribute('aria-pressed', String(option.dataset.filter === group))
  empty.hidden = !!first
  if (!first) result.textContent = 'No matches'
  else if (group || words[0]) result.textContent = 'First match · ' + first.querySelector('h2').textContent
  else result.textContent = 'Full cast'
}

function clear() {
  input.value = group = ''
  filter()
}
for (const opt of options) opt.addEventListener('click', () => {
  group = opt.dataset.filter
  filter()
})
input.addEventListener('input',filter)
empty.querySelector('button').addEventListener('click', () => {
  clear()
  input.focus()
})
window.addEventListener('hashchange', () => {
  const card = cards.find(({el}) => '#' + el.id === location.hash)?.el
  if (card?.hidden) {
    clear()
    card.scrollIntoView()
  }
})
filter()
finder.hidden = false

function controls(card) {
  const buttons = card.querySelector('.moves')
  const reset = card.querySelector('.reset')
  const photo = card.querySelector('.portrait img')
  const cue = card.querySelector('.cue')
  const canvas = card.querySelector('canvas')
  const ctx = canvas.getContext('2d')
  if (!ctx) return
  const direction = cue.textContent
  let sheet, ticket = 0
  function stop() {
    ticket++
    for (const b of buttons.children) b.setAttribute('aria-pressed','false')
  }
  reset.addEventListener('click', () => {
    stop()
    photo.hidden = false
    canvas.hidden = reset.hidden = true
    cue.textContent = direction
    buttons.firstElementChild.focus({ preventScroll:true })
  })
  buttons.addEventListener('click', async event => {
    const btn = event.target.closest('button')
    if (!btn) return
    stop()
    const id = ticket
    cue.textContent = btn.title
    btn.setAttribute('aria-pressed','true')
    if (!sheet) {
      sheet = new Image()
      sheet.src = new URL('poses.webp', photo.src).href
    }
    try {
      await sheet.decode()
      if (sheet.width !== 9*canvas.width || sheet.height !== buttons.children.length*canvas.height) {
        throw new Error('Unexpected sheet size')
      }
    } catch {
      if (id !== ticket) return
      sheet = null
      stop()
      cue.textContent = 'Preview unavailable. Try the rehearsal in Player.'
      return
    }
    if (id !== ticket) return
    const {width:w,height:h} = canvas
    const row = Number(btn.dataset.row)
    canvas.hidden = reset.hidden = false
    photo.hidden = true
    const start = performance.now()
    function frame(now) {
      if (id !== ticket) return
      const t = reduced.matches ? 1 : Math.min(1,(now-start)/640)
      const col = Math.round(4 - 4*Math.cos(Math.PI*t))
      ctx.drawImage(sheet, col*w,row*h,w,h,0,0,w,h)
      if (t < 1) requestAnimationFrame(frame)
    }
    frame(start)
  })
  for (const b of buttons.children) b.disabled = false
  buttons.hidden = false
  card.querySelector('.all-moves').hidden = true
}

for (const {el} of cards) controls(el)
