// The two links still open the films directly without JavaScript.
const panel = document.querySelector('.screening')
const player = panel.querySelector('video')
const cuts = panel.querySelectorAll('.cuts a')
const moments = panel.querySelector('.moments')
moments.hidden = false

// During a source change the media element temporarily reports time zero.
// Retain the intended frame across quick switches, even on a slow connection.
let pending
player.addEventListener('loadedmetadata', () => {
  if (pending !== undefined) {
    player.currentTime = pending
    pending = undefined
  }
})

for (const link of cuts) {
  link.addEventListener('click', event => {
    if (event.ctrlKey || event.metaKey || event.shiftKey || event.altKey) return
    event.preventDefault()
    if (link.href === player.src) return
    const playing = !player.paused
    pending ??= player.ended ? 0 : player.currentTime
    for (const item of cuts) item.removeAttribute('aria-current')
    link.setAttribute('aria-current', 'true')
    player.setAttribute('aria-label', link.textContent)
    player.removeAttribute('poster')
    player.preload = 'auto'
    player.src = link.href
    player.load()
    if (playing) player.play().catch(() => {}) // Native controls remain available.
  })
}

for (const button of moments.querySelectorAll('button')) {
  button.addEventListener('click', () => {
    const time = Number(button.dataset.time)
    if (player.readyState) player.currentTime = time
    else pending = time
    player.play().catch(() => {})
  })
}
