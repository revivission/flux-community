'use strict';

const one = (parent, selector) => parent.querySelector(selector);
const all = (parent, selector) => [...parent.querySelectorAll(selector)];
const setPressed = (button, selected) => button.setAttribute('aria-pressed', String(selected));
const params = () => new URLSearchParams(location.hash.slice(1));

function attachSound(box) {
  const audio = one(box, 'audio');
  const name = box.dataset.sound || 'whistle';
  const button = one(box, '.listen');
  const bars = all(button, 'i');
  const status = one(box, '[role=status]');
  let frame;

  function paint() {
    const played = audio.currentTime / audio.duration;
    bars.forEach((bar, i) => bar.classList.toggle('played', i / bars.length < played));
    if (!audio.paused && !audio.ended) frame = requestAnimationFrame(paint);
  }
  function refresh() {
    const running = !audio.paused && !audio.ended;
    button.classList.toggle('playing', running);
    const verb = running ? 'Pause' : audio.ended ? 'Replay' : audio.currentTime ? 'Resume' : 'Play';
    button.setAttribute('aria-label', verb + ' ' + name + ' preview');
    cancelAnimationFrame(frame);
    paint();
    status.textContent = audio.ended ? name + ' preview finished' : running ? 'Playing ' + name : 'Paused';
  }
  for (const event of ['play', 'pause', 'ended']) audio.addEventListener(event, refresh);
  button.addEventListener('click', async () => {
    if (!audio.paused) return audio.pause();
    if (audio.ended) audio.currentTime = 0;
    try {
      await audio.play();
    } catch (error) {
      if (error.name === 'AbortError') return;
      status.className = 'error';
      status.textContent = 'Preview unavailable. You can still download the WAV.';
    }
  });
  window.addEventListener('pagehide', () => audio.pause());
}

function attachStills(box) {
  const groups = all(box, '.group');
  const stills = box.dataset.stills && JSON.parse(box.dataset.stills);
  const image = one(box, '.art');
  const compare = one(box, '.compare');
  function showRope(visible) {
    const scene = one(box, '.in-scene');
    scene.src = visible ? compare.dataset.with : compare.dataset.without;
    scene.alt = visible ? 'Mooring lines in front of Bones' : 'Bones on the deck without the posts and rope';
    compare.textContent = visible ? 'Hide rope' : 'Show rope';
  }
  compare?.addEventListener('click', () => showRope(compare.textContent === 'Show rope'));
  groups.forEach(group => {
    group.addEventListener('click', event => {
      const button = event.target.closest('button');
      if (!button) return;
      all(group, 'button').forEach(b => setPressed(b, b === button));
      if (stills) {
        const [depth, travel] = groups.map(g => one(g, '[aria-pressed=true]').dataset.choice);
        image.src = stills[depth][travel];
        one(box, '[role=status]').textContent = 'Depth ' + depth + ', Travel ' + travel +
          (depth === '0' ? '. The layers stay still.' :
            travel === '0' ? '. Posts move right, bank moves left.' : '. Posts move left, bank moves right.');
      } else {
        const bg = button.dataset.choice;
        box.dataset.backdrop = bg;
        one(box, '.in-scene').hidden = bg !== '2';
        compare.hidden = bg !== '2';
        if (!compare.hidden) showRope(true);
        image.hidden = bg === '2';
      }
    });
  });
}

for (const box of all(document, '.preview')) {
  if (box.classList.contains('sound-effect')) attachSound(box);
  else attachStills(box);
}
const pack = one(document, 'dialog');
if (pack) one(document, '.bundle').onclick = () => pack.showModal();
pack?.addEventListener('click', e => {
  if (e.target === pack) {
    const rect = pack.getBoundingClientRect();
    if (e.clientX < rect.left || e.clientX > rect.right || e.clientY < rect.top || e.clientY > rect.bottom) pack.close();
  }
});
// Only one effect or rehearsal plays at a time, always by request.
const films = new Map();
const media = all(document,'audio');
function quiet(except) {
  for (const stop of films.values()) stop();
  for (const clip of media) {
    if (clip === except) continue;
    if (!clip.paused) clip.pause();
  }
}
// Stop the old clip before decoding the next one. The media play event can be delayed.
document.addEventListener('click', event => {
  const button = event.target.closest('.listen');
  if (button) quiet(one(button.closest('figure'),'audio'));
},true);
document.addEventListener('play', e=>{ if (!e.target.paused) quiet(e.target); },true);
window.addEventListener('pagehide',()=>quiet());
// Reuse the reviewed rehearsal frames. Load the WebP sheets only on request.
for (const box of all(document,'.film')) {
  const poster = one(box,'img');
  const canvas = one(box,'canvas');
  const ctx = canvas.getContext('2d');
  const button = one(box,'.watch');
  const label = one(button,'span:last-child');
  const poses = one(box,'.poses');
  const track = one(box,'.timeline span');
  const sheets = JSON.parse(box.dataset.sheets);
  const status = one(box,'[role=status]');
  const cache = new Map();
  let generation = 0, running = false, frame = 0, animation;

  function image(src) {
    if (!cache.has(src)) {
      const img = new Image();
      img.src = src;
      cache.set(src,img.decode().then(()=>img));
    }
    return cache.get(src);
  }
  function paint(img,i,cols) {
    const {width:w,height:h} = canvas;
    ctx.drawImage(img,i%cols*w,Math.floor(i/cols)*h,w,h,0,0,w,h);
    poster.hidden = true;
    canvas.hidden = false;
  }
  function sync() {
    const verb = running ? 'Pause' : frame === 48 ? 'Replay' : frame ? 'Resume' : 'Play';
    button.classList.toggle('playing',running);
    label.textContent = verb + ' rehearsal';
    button.setAttribute('aria-label',verb+' '+box.dataset.name+' rehearsal');
  }
  function stop() {
    generation++;
    running = false;
    cancelAnimationFrame(animation);
    sync();
  }
  films.set(box,stop);
  function failed(ticket) {
    if (ticket !== generation) return;
    stop();
    status.className = 'error';
    status.textContent = 'Preview unavailable. Try the Player loop.';
  }
  button.onclick = async () => {
    if (running) return stop();
    quiet();
    if (frame === 48) frame = 0;
    running = true;
    sync();
    const ticket = generation;
    try {
      const images = await Promise.all(sheets.map(image));
      if (ticket !== generation) return;
      const start = performance.now() - frame*125;
      canvas.setAttribute('aria-label',poster.alt);
      if (poses) one(poses,'p').textContent = 'Move the slider to return to individual poses.';
      function tick(now) {
        frame = Math.min(48,Math.max(0,Math.floor((now-start)/125)));
        const i = Math.min(47,frame);
        paint(images[Math.floor(i/16)],i%16,4);
        track.style.width = frame/48*100+'%';
        if (frame === 48) stop();
        else animation = requestAnimationFrame(tick);
      }
      tick(performance.now());
    } catch { failed(ticket); }
  };
  if (!poses) continue;
  const frames = JSON.parse(poses.dataset.poses);
  const hints = JSON.parse(poses.dataset.controls);
  const choice = one(poses,'select');
  const slider = one(poses,'input');
  async function showPose() {
    quiet();
    const ticket = generation;
    const key = choice.value;
    const i = Number(slider.value);
    const value = (i/8).toString();
    frame = 0;
    track.style.width = '0%';
    sync();
    one(poses,'output').textContent = value;
    slider.setAttribute('aria-valuetext',key + ' ' + value);
    one(poses,'p').textContent = (key==='Track' ? 'Action is held at 0.63. ' : '') + hints[key];
    try {
      const img = await image(frames[key]);
      if (ticket !== generation) return;
      paint(img,i,3);
      canvas.setAttribute('aria-label',box.dataset.name+' · '+key+' '+value);
    } catch { failed(ticket); }
  }
  choice.onchange = () => { slider.value = '4'; showPose(); };
  slider.oninput = showPose;
}

for (const box of all(document,'.drawing')) {
  const buttons = all(box,'.group button');
  const art = one(box,'.layer');
  const context = one(box,'.context');
  const grain = one(box,'.grain-toggle');
  buttons.forEach((button,i) => button.addEventListener('click',()=>{
    const scene = i === buttons.length-1;
    box.dataset.bg = scene ? '2' : String(i);
    buttons.forEach(b=>setPressed(b,b===button));
    context.hidden = !scene;
    art.hidden = scene && !grain;
    if (grain) {
      grain.hidden = !scene;
      grain.textContent = 'Hide grain';
    }
  }));
  if (grain) grain.onclick = () => {
    art.hidden = !art.hidden;
    grain.textContent = art.hidden ? 'Show grain' : 'Hide grain';
  };
}

function setupLibrary(root) {
  const search = one(document,'.search input');
  const reset = one(document,'.search button');
  const types = all(document,'[data-kind-filter]');
  const tagButtons = all(document,'[data-tag]');
  const menu = one(document,'.tags-toggle');
  const choices = one(document,'#choices');
  const empty = one(document,'#empty');
  const chosen = one(document,'.selected');
  const sections = all(root,'.shelf').map(s => ({ shelf:s, rows:all(s,'article') }));
  const selected = new Set();
  const tags = new Set();
  const normalize = str => str.toLowerCase().replace(/[^\p{L}\p{N}]+/gu,' ').trim();
  const live = one(document,'#result');
  const setTitle = one(root,'.set h2');
  const fullSetTitle = setTitle?.textContent;

  function toggleMenu(open) {
    choices.hidden = !open;
    menu.setAttribute('aria-expanded',String(open));
  }
  function display() {
    const query = normalize(search.value);
    const terms = query.split(' ');
    const state = new URLSearchParams();
    if (search.value) state.set('q',search.value);
    for (const t of selected) state.append('type',t);
    for (const t of tags) state.append('tag',t);
    const fragment = state.size ? '#'+state.toString() : '';
    if (location.hash !== fragment && (fragment || location.hash!=='#main')) {
      history.replaceState(null,'',location.href.split('#')[0]+fragment);
    }
    for (const a of all(document,'a[data-collection]')) a.hash = fragment;
    reset.hidden = !search.value;
    for (const b of types) setPressed(b,b.dataset.kindFilter ? selected.has(b.dataset.kindFilter) : !selected.size);
    for (const b of tagButtons) setPressed(b,tags.has(b.dataset.tag));
    chosen.hidden = !state.size;
    one(chosen,'.chosen').textContent = [...selected,...tags].map(t=>t.replaceAll('-',' ')).join(' · ') ||
      (query ? 'Search results' : '');
    let first;
    let best = Infinity;
    for (const {shelf,rows} of sections) {
      let score = Infinity;
      for (const card of rows) {
        const d = card.dataset;
        const title = normalize(d.title);
        const text = normalize(title+' '+d.search);
        const show = (!selected.size || selected.has(d.kind)) &&
          [...tags].every(t=>d.tags.split(' ').includes(t)) && terms.every(term=>text.includes(term));
        card.hidden = !show;
        if (!show) {
          one(card,'audio')?.pause();
          films.get(one(card,'.film'))?.();
          continue;
        }
        const rank = !query || title===query ? 0 : title.includes(query) ? 1 :
          terms.every(term=>d.tags.includes(term)) ? 2 : 3;
        card.style.order = rank;
        score = Math.min(score,rank);
        if (rank<best) { best=rank; first=d.title; }
        for (const a of all(card,'[data-detail]')) {
          if (root.dataset.collection) a.search = '?from='+root.dataset.collection;
          a.hash = fragment;
        }
      }
      shelf.hidden = !Number.isFinite(score);
      shelf.style.order = score;
      shelf.classList.toggle('solo',rows.filter(c=>!c.hidden).length===1);
    }
    const setTypes = new Set(all(root,'.set article:not([hidden])').map(a=>a.dataset.kind));
    if (setTitle) setTitle.textContent = setTypes.size === 1 ? types.find(b=>setTypes.has(b.dataset.kindFilter)).textContent : fullSetTitle;
    empty.hidden = !!first;
    live.textContent = !first ? 'No matches' : fragment ? 'First match · '+first : 'All assets';
  }
  function restore() {
    const p = params();
    search.value = (p.get('q') || '').slice(0,search.maxLength);
    selected.clear();
    tags.clear();
    for (const b of types) if (b.dataset.kindFilter && p.getAll('type').includes(b.dataset.kindFilter)) selected.add(b.dataset.kindFilter);
    for (const b of tagButtons) if (p.getAll('tag').includes(b.dataset.tag)) tags.add(b.dataset.tag);
    display();
  }
  function revealStart() {
    const tools = one(document,'.toolbar');
    if (tools.getBoundingClientRect().top <= 1) tools.scrollIntoView();
  }
  function toggle(set,value) {
    if (set.has(value)) set.delete(value);
    else set.add(value);
    display();
    revealStart();
  }
  for (const b of types) b.onclick = () => {
    const key = b.dataset.kindFilter;
    if (key) toggle(selected,key);
    else { selected.clear(); display(); revealStart(); }
  };
  menu.onclick = () => toggleMenu(choices.hidden);
  document.addEventListener('keydown',event=>{
    if (event.key==='Escape' && !choices.hidden) { toggleMenu(false); menu.focus(); }
  });
  for (const b of tagButtons) b.onclick = () => toggle(tags,b.dataset.tag);
  search.oninput = () => { display(); revealStart(); };
  reset.onclick = () => { search.value=''; display(); search.focus(); revealStart(); };
  for (const b of all(document,'.clear')) b.onclick = () => {
    selected.clear(); tags.clear(); search.value=''; toggleMenu(false); display(); revealStart(); search.focus();
  };
  window.addEventListener('pageshow',restore);
  window.addEventListener('hashchange',()=>{ if(location.hash!=='#main') restore(); });
  restore();
}

const library = one(document,'#library');
const back = one(document,'[data-back]');
if (library) setupLibrary(library);
else if (back) {
  const from = new URLSearchParams(location.search).get('from');
  const source = all(document,'.collections a').find(a=>a.pathname === '/flux-community/assets/collections/'+from+'/');
  if (source) {
    back.href = source.href;
    back.lastChild.textContent = ' Back to '+source.textContent;
  }
  back.hash = location.hash;
  for (const a of all(document,'.related a')) {
    if (source) a.search = '?from='+from;
    a.hash = location.hash;
  }
} else {
  // Carry a catalog search through the gallery without filtering the covers.
  const forward = () => {
    for (const a of all(document,'a[data-collection],.filmstrip a'))
      a.hash = location.hash === '#main' ? '' : location.hash;
  };
  forward();
  window.addEventListener('hashchange',forward);
}
document.documentElement.classList.add('js');
