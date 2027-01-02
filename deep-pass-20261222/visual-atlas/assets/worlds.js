/* All small worlds. Agent-written. Data: data/worlds.js, computed by tools/worlds.py. Nothing happens here by itself: the register gives no law of acts. The reader acts,
   pair by pair or in rounds, and the numbers of things are exact whole numbers. */
(function () {
  'use strict';
  const A = window.Atlas, D = window.ATLAS, X = D.worlds, W = A.worlds, h = A.h, K = window.Kit, T = K.THREE, V = (x, y, z) => new T.Vector3(x, y, z), q = new URLSearchParams(location.search), still = q.get('still') === '1', css = (n) => A.css('--' + n), many = (n, w, p) => `${n} ${n === 1 ? w : p || w + 's'}`, LAST = 12, FIRST = '6-4153';
  const S = { w: null, s: null, back: [], sel: null, ask: null, view: 'angle', law: 'once' }, by = new Map(W.map((w) => [w.id, w])), E = () => X.ends[S.w.end], words = (n) => ['no', 'one', 'two', 'three', 'four', 'five', 'six', 'seven', 'eight', 'nine', 'ten'][n] || String(n);
  A.bar('worlds', { key: () => A.openKey(['contract:worlds', 'words'], h('p', { class: 'note' }, 'Every ball has its place in a cube of 4 \u00d7 4 \u00d7 4. On each axis a meaning is silent, or one of three that are other to each other. Two meanings are other if that holds on an odd number of axes. A world that needs fewer axes shows only a sheet or a line.')) });
  const split = W.filter((w) => !w.fate.startsWith('all')).length, whole = X.ends.filter((e) => e.parts.length === 1);
  A.$('#sub').textContent = `A world is a few things, and which two of them are other. With two to six things, and at least one pair that is other, there are ${W.length}. Let the things act, and each world ends in one of ${words(whole.length)} families, or it falls into parts. ${A.builtFrom()}.`;

  /* ---------------------------------------------------------------- stage */
  const host = A.$('#stage'), stage = new K.Stage(host, { label: 'Balls in a cube of four by four by four places. Each ball is a meaning, and its volume is its share of all things. The bars below hold the same numbers, and the gallery holds all worlds. Arrow keys turn, plus and minus zoom, zero shows all.', shadowSize: 2048 }), TONES = ['start', 'made', 'dot', 'hair', 'stick'], tone = (t) => TONES.indexOf(t);
  const mat = K.solids.dimmable(stage, { roughness: 0.5, table: TONES.map(() => [[0.5, 0.5, 0.5], 0, 0.5]) }), lab = new K.Labels(stage, D.msdf, 200), pick = new K.Picker(stage), SP = 50, R1 = SP * 0.49, FLY = 720;
  const floor = new T.Mesh(new T.PlaneGeometry(1, 1).rotateX(-Math.PI / 2), new T.ShadowMaterial({ opacity: 0.18 }));
  floor.receiveShadow = true; floor.scale.set(3000, 1, 3000); stage.scene.add(floor); stage.radius = 260;
  const depth = new T.MeshDepthMaterial({ depthPacking: T.RGBADepthPacking });
  depth.onBeforeCompile = (s) => { s.vertexShader = 'attribute float dim;varying float vDim;\n' + s.vertexShader.replace('#include <begin_vertex>', '#include <begin_vertex>\nvDim=dim;'); s.fragmentShader = 'varying float vDim;\n' + s.fragmentShader.replace('void main() {', 'void main() {\nif(vDim<=.6)discard;'); };
  const crowd = (g, n, sh) => { const c = new K.solids.Crowd(stage, g, mat, n); c.mesh.castShadow = sh !== false; c.mesh.customDepthMaterial = depth; return c; }, ball = (a, b) => K.solids.part(new T.SphereGeometry(1, a, b), 0), rod = () => K.solids.part(new T.CylinderGeometry(1, 1, 1, 10), 0), UP = V(0, 1, 0), GONE = 1e-4;
  const balls = crowd(ball(36, 24), 64), dots = crowd(ball(14, 10), 64, false), net = crowd(rod(), 48, false), sticks = crowd(rod(), 64, false), fly = crowd(ball(14, 10), FLY, false);
  const axes = () => E().axes, at = (c) => { const [a, b, d] = A.worldAxes(c), n = axes(); return V((a - 1.5) * SP, (b - (n > 1 ? 1.5 : 0)) * SP, -(d - (n > 2 ? 1.5 : 0)) * SP); };
  const bar = (c, k, p, r, w) => { const d = r.clone().sub(p), l = d.length(); c.put(k, (p.x + r.x) / 2, (p.y + r.y) / 2, (p.z + r.z) / 2, V(w, l, w), new T.Quaternion().setFromUnitVectors(UP, d.normalize())); }, off = (c, from, n) => { for (let k = from; k < n; k++) c.put(k, 0, -9999, 0, GONE); };
  pick.add(balls.mesh, Array.from({ length: 64 }, (_, c) => ({ c })), 1.3); pick.add(dots.mesh, Array.from({ length: 64 }, (_, c) => ({ c })), 3);
  for (let c = 0; c < 64; c++) dots.paint(c, tone('dot')); for (let k = 0; k < 48; k++) net.paint(k, tone('hair')); for (let k = 0; k < 64; k++) sticks.paint(k, tone('stick')); for (let k = 0; k < FLY; k++) fly.paint(k, tone('made'));
  const size = new Float32Array(64), goal = new Float32Array(64);
  let flight = null, lines = 0;
  const put = (c) => { const p = at(c); balls.put(c, p.x, p.y, p.z, Math.max(GONE, size[c])); };
  stage.ticks.push((dt) => {
    let go = false;
    if (flight) { flight.t = stage.reduced ? 1 : Math.min(1, flight.t + dt / 0.62); const e = flight.t * flight.t * (3 - 2 * flight.t); flight.list.forEach(([a, b], k) => fly.put(k, a.x + (b.x - a.x) * e, a.y + (b.y - a.y) * e, a.z + (b.z - a.z) * e, flight.t < 1 ? 2.5 : GONE)); if (flight.t >= 1) { off(fly, 0, flight.list.length); flight = null; paint(); } go = true; }
    for (let c = 0; c < 64; c++) { const d = goal[c] - size[c]; if (!d) continue; size[c] = stage.reduced || Math.abs(d) < 0.02 ? goal[c] : size[c] + d * (1 - Math.exp(-dt * 9)); put(c); go = true; }
    return go;
  });
  /* the lattice: one line through every four places that differ on one axis only */
  function lattice() { let k = 0; const n = axes(), J = n > 1 ? 4 : 1, L = n > 2 ? 4 : 1, p = (a, b, c) => at(a | (b << 2) | (c << 4)), add = (a, b) => bar(net, k++, a, b, 0.28); for (let c = 0; c < L; c++) for (let b = 0; b < J; b++) add(p(0, b, c), p(3, b, c)); if (n > 1) for (let c = 0; c < L; c++) for (let a = 0; a < 4; a++) add(p(a, 0, c), p(a, 3, c)); if (n > 2) for (let b = 0; b < 4; b++) for (let a = 0; a < 4; a++) add(p(a, b, 0), p(a, b, 3)); off(net, k, 48); }

  /* ---------------------------------------------------------------- what is shown follows from the state, and from nothing else */
  const has = (c) => S.s.cnt.has(c), awake = () => [...S.s.cnt.keys()].filter((c) => c).sort((a, b) => a - b), name = (c) => A.worldAxes(c).slice(0, axes()).map((v) => v || '\u2013').join(' \u00b7 ');
  function paint() {
    const s = S.s, all = A.worldTotal(s), here = awake(), E1 = E(), lit = (c) => S.sel == null || c === S.sel || A.worldOther(c, S.sel), word = (text, p, o) => lab.add({ text, at: p, color: css('ink'), token: 'ink', ...o });
    for (let c = 0; c < 64; c++) { goal[c] = has(c) ? R1 * Math.cbrt(A.worldShare(s, c, all)) : 0; balls.paint(c, tone(s.from.has(c) ? 'start' : 'made')); balls.fade(c, lit(c) ? 1 : 0.14); const p = at(c), wait = E1.places.includes(c) && !has(c); dots.put(c, p.x, p.y, p.z, wait ? 1.9 : GONE); dots.fade(c, lit(c) ? 1 : 0.3); }
    const pairs = []; if (S.sel != null) here.forEach((c) => A.worldOther(c, S.sel) && pairs.push([S.sel, c])); else for (let i = 0; i < here.length; i++) for (let j = i + 1; j < here.length; j++) if (A.worldOther(here[i], here[j])) pairs.push([here[i], here[j]]);
    lines = pairs.length <= (S.sel != null ? 64 : 15) ? pairs.length : 0; pairs.slice(0, lines).forEach(([u, v], k) => { bar(sticks, k, at(u), at(v), 1.15); }); off(sticks, lines, 64);
    lab.clear();
    const n = axes(), far = -(n > 1 ? 1.5 : 0) * SP, back = (n > 2 ? 1.5 : 0) * SP, o = { size: 9.5, min: 11, world: true, align: 'center', token: 'ink-2', color: css('ink-2') };
    for (let v = 0; v < 4; v++) { const t = v ? String(v) : 'silent'; word(t, [(v - 1.5) * SP, far - 30, back], o); if (n > 1) word(t, [-1.5 * SP - 34, (v - 1.5) * SP, back], o); if (n > 2) word(t, [1.5 * SP + 30, far - 22, back - v * SP], o); }
    if (here.length <= 16) for (const c of s.cnt.keys()) if (s.cnt.get(c) > 1n && lit(c)) { const p = at(c); word(A.big(s.cnt.get(c)), [p.x, p.y + goal[c] + 7, p.z], { size: 8, min: 11, world: true, align: 'center' }); }
    lab.touch(); stage.invalidate();
  }
  const settle = () => { for (let c = 0; c < 64; c++) { size[c] = goal[c]; put(c); } };
  function go(next, quick) {
    if (!next) return;
    S.back.push(S.s); S.s = next; S.sel = null;
    if (!quick && !stage.reduced && !still) { if (flight) off(fly, 0, FLY); flight = { t: 0, list: next.last.slice(0, FLY / 2).flatMap(([u, v, w]) => [[at(u), at(w)], [at(v), at(w)]]) }; }
    console_(); if (!flight) paint(); else stage.invalidate(); save();
  }

  /* ---------------------------------------------------------------- acts */
  const law = () => X.laws.find((l) => l.id === S.law), setLaw = (id) => { if (S.law === id) return; S.law = id; reset(); heads(); tiles(); A.say(law().name + '. ' + law().say); };
  const round = (quick) => { if (S.s.round >= LAST || A.worldEnded(S.s)) return; go(A.worldRound(S.s), quick); say(); }, act = (u, v) => { const t = A.worldAct(S.s, u, v); if (t) { go(t); say(); } return !!t; }, undo = () => { if (!S.back.length) return; S.s = S.back.pop(); S.sel = null; flight = null; off(fly, 0, FLY); console_(); paint(); save(); say(); }, reset = () => { S.s = A.worldStart(S.w, S.law); S.back = []; S.sel = null; flight = null; off(fly, 0, FLY); console_(); paint(); save(); }, until = (r) => { while (S.s.round < r && !A.worldEnded(S.s)) { S.back.push(S.s); S.s = A.worldRound(S.s); } S.sel = null; console_(); paint(); save(); say(); };
  const say = () => A.say(`${A.big(A.worldTotal(S.s))} things. ${awake().length} of ${E().places.length} meanings.`);
  function choose(id, quick) { const w = by.get(id); if (!w) return; S.w = w; S.s = A.worldStart(w, S.law); S.back = []; S.sel = null; flight = null; off(fly, 0, FLY); lattice(); floor.position.y = -(axes() > 1 ? 1.5 : 0) * SP - 36; console_(); paint(); if (quick) settle(); else for (let c = 0; c < 64; c++) { size[c] = Math.min(size[c], goal[c]); put(c); } look(S.view, quick); tiles(); save(); }
  function click(c) {
    if (c == null || !has(c)) { S.sel = null; paint(); console_(); return; }
    if (S.sel == null) S.sel = c; else if (S.sel === c) S.sel = null; else if (A.worldOther(S.sel, c)) { if (act(S.sel, c)) return; note = { once: 'Every pair of things from these two places has acted, and in this law each pair acts once.', meanings: 'These two meanings have acted, and in this law each pair of meanings acts once.', first: 'In this law only the things of the start act, each pair once.' }[S.law]; A.say(note); } else S.sel = c;
    paint(); console_();
  }
  let note = '';
  const save = () => { if (still) return; const t = `#w=${S.w.id}${S.s.round && S.back.every((b, i) => b.round === i) ? '&r=' + S.s.round : ''}${S.law !== 'once' ? '&law=' + S.law : ''}${S.ask ? '&ask=' + S.ask : ''}`; try { history.replaceState(null, '', location.pathname + location.search + t); } catch (x) { /* file pages may refuse */ } };

  /* ---------------------------------------------------------------- the strip below: the world, its numbers, its bars */
  const V2 = (c) => `var(--${c})`;
  function barsSVG(w) {
    const P = E().places, N = P.length, s = S.s, sum = A.worldTotal(s) - (s.cnt.get(0) || 0n), v = P.map((c) => A.worldShare(s, c, sum) * N), H = 108, top = Math.max(2, ...v) * 1.04, y = (k) => H - 18 - (k / top) * (H - 26), l = 2, r = 66, bw = (w - l - r) / N;
    return { v, svg: `<svg class="bars" width="${w}" height="${H}" role="img" aria-label="One bar for each of the ${N} meanings that can come. Height: its share, where 1 is the equal share.">${v.map((k, i) => (k ? `<rect data-bar="${P[i]}" x="${(l + i * bw + bw * 0.14).toFixed(1)}" y="${y(k).toFixed(1)}" width="${(bw * 0.72).toFixed(1)}" height="${(y(0) - y(k)).toFixed(1)}" fill="${s.from.has(P[i]) ? V2('w-start') : V2('w-made')}" stroke="${V2('ink-2')}" stroke-width="0.8"/>` : `<circle cx="${(l + (i + 0.5) * bw).toFixed(1)}" cy="${y(0) - 2.5}" r="1.5" fill="${V2('ink-3')}"/>`)).join('')}<path d="M${l} ${y(0)}H${w - r}" stroke="${V2('ink-2')}"/><path d="M${l} ${y(1).toFixed(1)}H${w - r}" stroke="${V2('ink')}" stroke-width="1" stroke-dasharray="3 3"/><text x="${w - r + 5}" y="${(y(1) + 3.5).toFixed(1)}">equal share</text><text x="${l}" y="${H - 4}">Share of each meaning that it can reach</text></svg>` };
  }
  function console_() {
    const w = S.w, s = S.s, e = E(), all = A.worldTotal(s), here = awake(), m = new Set(w.codes.filter((c) => c)).size, quiet = w.codes.filter((c) => !c).length; let free = 0n; for (let i = 0; i < here.length; i++) for (let j = i + 1; j < here.length; j++) free += A.worldFree(s, here[i], here[j]);
    const box = A.$('#run'), cell = box.querySelector('.barcell'), width = Math.max(150, (cell ? cell.clientWidth : box.clientWidth - 92 - 400) || 320), B = barsSVG(width), low = Math.min(...B.v), high = Math.max(...B.v), b = (t, f, o) => h('button', { class: 'btn', onclick: f, ...o }, t);
    /* the long run is known for complete rounds only. Whoever picks an act has left them */
    const pure = S.back.every((x, i) => x.round === i) && s.round === S.back.length, ended = A.worldEnded(s), chose = s.acts && !pure && ['once', 'again'].includes(S.law);
    const fate = chose ? (S.law === 'once' ? [h('span', { id: 'chose' }, 'You chose acts one by one, so these are no complete rounds. The order decides the shares, and ', e.parts.length > 1 ? 'inside each part it can lead them anywhere: ' : 'it can lead them anywhere: '), h('a', { href: 'results.html#theorem-4' }, 'Theorem 4'), '.'] : [h('span', { id: 'chose' }, 'You chose acts one by one, so these are no complete rounds. Nothing is said here about the long run.')]) : S.law === 'once' ? X.fates[w.fate] : S.law === 'again' ? X.fates[w.again] : ended ? 'The law owes nothing any more, so here it ends.' : '', mine = s.acts && low > 0 && S.law === 'meanings' && ended ? new Set(e.parts.flatMap((p) => p.map((c) => String(s.cnt.get(c) - (s.first.get(c) || 0n))))) : null;
    const gap = low > 0 ? (high / low < 1.0005 ? 'All shares are equal, to three places after the point.' : `The largest share is ${high / low < 100 ? (high / low).toFixed(high / low < 1.1 ? 3 : 2) : Math.round(high / low).toLocaleString('en-US')} times the smallest.`) : '';
    box.replaceChildren(
      h('div', { class: 'laws', role: 'group', 'aria-label': 'The law of acts. Each is supplied' }, h('span', { class: 'lw' }, 'The law you supply'), h('div', { class: 'seg' }, X.laws.map((l) => b(l.name, () => setLaw(l.id), { class: '', 'data-law': l.id, 'aria-pressed': String(l.id === S.law), title: l.say })))),
      h('div', { html: `<svg width="92" height="92" viewBox="0 0 92 92" role="img" aria-label="The world at its start: ${w.n} things, and a stick between two that are other">${A.worldGraph(w, 46, 46, 35, V2, 5.6)}</svg>` }),
      h('div', { class: 'barcell', html: B.svg }),
      h('div', {}, h('h2', {}, `World ${w.i + 1} of ${W.length}`), h('p', {}, `${many(w.n, 'thing')}, ${many(w.pairs.length, 'pair')} that ${w.pairs.length === 1 ? 'is' : 'are'} other${quiet ? `, ${many(quiet, 'thing')} silent` : ''}${m + quiet < w.n ? `. ${words(m)[0].toUpperCase() + words(m).slice(1)} meanings, for some things mean the same` : ''}. ${S.law === 'first' ? 'If every pair acted, it would reach ' : 'It can reach '}`, h('b', {}, `${many(e.places.length, 'meaning')}.`), S.law === 'first' ? ' Under this law it stops sooner.' : null)),
      h('div', { style: 'grid-column: 1 / 3' }, h('p', { class: 'now' }, s.acts ? [h('b', {}, s.round && pure ? `Round ${s.round}. ` : ''), `${A.big(all)} things after ${A.big(s.acts)} ${s.acts === 1n ? 'act' : 'acts'}. ${here.length} of ${e.places.length} meanings are there. ${mine ? (mine.size === 1 ? `Of each meaning came ${[...mine][0]} things. ` : 'In each part every meaning came equally often. ') : gap + ' '}`, fate] : [h('b', {}, 'Nothing has happened. '), 'The register gives no law of acts, so a world stands still until someone acts. ', `${A.big(free)} ${free === 1n ? 'act is' : 'acts are'} possible.`]), note ? h('p', {}, note) : null),
      h('div', { class: 'btns', style: 'margin-top:0' }, b('A round', () => round(), { id: 'round', title: 'Key R. ' + law().say, disabled: s.round >= LAST || ended }), b(S.law === 'meanings' ? 'To the end' : 'To round 10', () => until(S.law === 'meanings' ? LAST : 10), { disabled: s.round >= 10 || ended }), b('Undo', undo, { title: 'Key U', disabled: !S.back.length }), b('Start again', reset, { disabled: !S.back.length })));
    note = '';
  }

  /* ---------------------------------------------------------------- all worlds */
  const con = A.$('#all'), tile = new Map();
  function gallery() {
    con.replaceChildren(
      h('div', { class: 'asks', role: 'group', 'aria-label': 'Light up the worlds of which something is true' }),
      h('p', { class: 'why' }),
      ...X.ends.map((e, k) => { const s = [0, 15, 13, 10][e.axes], [pw, ph] = A.worldSize(k, s); return h('div', { class: 'end', 'data-end': e.id }, h('div', { class: 'pic', 'aria-hidden': 'true', html: `<svg width="62" height="${Math.max(30, Math.ceil(ph))}" viewBox="${-31} ${-Math.max(30, Math.ceil(ph)) / 2} 62 ${Math.max(30, Math.ceil(ph))}">${A.worldPlaces(k, 0, 0, s, V2)}</svg>` }), h('h3', {}, e.name, h('span', { class: 'does' })), h('div', { class: 'tiles', role: 'group', 'aria-label': `${e.name}: ${many(e.worlds, 'world')}` }, W.filter((w) => w.end === k).map((w) => { const t = h('button', { 'data-w': w.id, 'aria-pressed': 'false', tabindex: '-1', 'aria-label': `World ${w.i + 1}: ${many(w.n, 'thing')}, ${many(w.pairs.length, 'pair')}`, title: `World ${w.i + 1}`, onclick: () => choose(w.id), html: `<svg width="27" height="27" viewBox="0 0 27 27">${A.worldGraph(w, 13.5, 13.5, 9.6, V2, 1.9)}</svg>` }); tile.set(w.id, t); return t; }))); }));
    con.addEventListener('keydown', (ev) => { const w = ev.target.closest && ev.target.closest('.tiles button'); if (!w) return; const L = [...tile.values()], i = L.indexOf(w), r = w.getBoundingClientRect(), row = (d) => { let best = null, far = 1e9; for (const t of L) { const b = t.getBoundingClientRect(), dy = (b.top - r.top) * d; if (dy < 8) continue; const k = dy * 50 + Math.abs(b.left - r.left); if (k < far) { far = k; best = t; } } return best; }, to = { ArrowRight: L[i + 1], ArrowLeft: L[i - 1], ArrowDown: row(1), ArrowUp: row(-1) }[ev.key]; if (!to) return; ev.preventDefault(); ev.stopPropagation(); choose(to.dataset.w); to.focus(); });
  }
  const heads = () => { const L = A.worldAsks(S.law); if (S.ask && !L.some((a) => a.id === S.ask)) S.ask = null; con.querySelector('.asks').replaceChildren(...L.map((a) => h('button', { 'data-ask': a.id, 'aria-pressed': 'false', onclick: () => askFor(a.id) }, a.name, h('b', {}, String(a.worlds))))); con.querySelectorAll('.end').forEach((d, k) => { d.querySelector('.does').textContent = `${many(X.ends[k].worlds, 'world')}: ${A.worldDoes(X.ends[k], S.law)}`; }); };
  function tiles() { for (const [id, t] of tile) { const on = S.w && id === S.w.id, w = by.get(id); t.setAttribute('aria-pressed', String(on)); t.tabIndex = on ? 0 : -1; t.classList.toggle('dim', !!S.ask && !A.worldAsk[S.ask](w, S.law)); } con.querySelectorAll('[data-ask]').forEach((b) => b.setAttribute('aria-pressed', String(b.dataset.ask === S.ask))); const a = A.worldAsks(S.law).find((x) => x.id === S.ask); con.querySelector('.why').replaceChildren(...(a ? [h('b', {}, `${a.worlds} of ${W.length}. `), a.say] : ['Each small picture is one world: a dot is a thing, and a stick joins two that are other. They stand in groups by what they can reach. Choose one.'])); }
  const askFor = (id) => { S.ask = S.ask === id ? null : id; tiles(); save(); };

  /* ---------------------------------------------------------------- panel and table */
  const main = A.$('.main'), drawer = A.drawer(A.$('#drawer'), () => { A.$('#info').setAttribute('aria-pressed', 'false'); main.classList.remove('open'); setTimeout(() => { stage.resize(); console_(); }, 20); });
  function panel() {
    const li = (l) => h('ul', { class: 'free', style: 'color:var(--ink)' }, l.map((t) => h('li', {}, t)));
    drawer.open([h('div', { class: 'chips' }, h('span', { class: 'chip' }, h('span', { html: A.glyphSVG('derived', 'none', 16), 'aria-hidden': 'true' }), A.ROLE.derived.name)), h('h2', { style: 'margin-top:8px' }, 'What a world is, and what was added')], [
      h('p', { class: 'lead2' }, 'The register gives things, and which two of them are other. What a thing means is its row in that table: to which things it is other. Two things with the same row mean the same. Meanings can be added, and the sum of two again has a row. All this lies on the ground of the page ', h('a', { href: 'ledger.html' }, 'Premises'), '.'),
      h('p', { class: 'lead2' }, 'The register does not say that anything happens. Here acts are supplied: two things that are other make one new thing, and its meaning is their sum. Which pairs act, and how often, is a law that you choose below the picture.'),
      A.section('Four laws, and none of them is given', h('p', { class: 'note' }, 'The same world does four different things under four laws. So the register alone does not say whether it goes on, nor how much there is of each.'), h('ul', { class: 'free' }, X.laws.map((l) => h('li', {}, h('b', { style: 'color:var(--ink);font-weight:620' }, l.name + '. '), l.say + ' ', l.stands, h('span', { class: 'mono', style: 'display:block;font-size:11px' }, l.at)))), h('p', { class: 'note', style: 'margin-top:7px' }, h('a', { href: 'ledger.html#r=equal' }, 'See what each premise says, and what falls without it'))),
      A.section('What is seen here', li([`There are ${W.length} tables with two to six things and at least one pair that is other. Worlds that differ only by the names of the things are one world.`, `${W.length - split} of them reach one of ${words(whole.length)} families, of ${whole.map((e) => e.places.length).join(', ').replace(/, (\d+)$/, ' or $1')} meanings. The other ${split} fall into parts that no comparison joins.`, 'If each pair acts once, in complete rounds: with more than three meanings in one part, the shares tend to equal. With three they swing for ever, unless they begin equal. Inside a round, and if someone picks the acts one by one, the shares can go anywhere.', 'Only in five worlds is there just one act that can come first.']), h('p', { class: 'note', style: 'margin-top:7px' }, 'For which families the shares even out after complete rounds, of any size and from every start, is ', h('a', { href: 'results.html#theorem-5' }, 'Theorem 5 of the results'), '. Its proof stands there.')),
      A.section('One act or two for a pair', h('p', { class: 'note' }, 'Here x with y and y with x are one act. On the page ', h('a', { href: 'shares.html#rounds' }, 'Shares'), ' and in the results they are two, as in the framework lane. So the same start has more things there: five things in a line come to 9, 25 and 169 things here, and to 13, 85 and 3,653 there. The long run is the same, for a common factor does not change a share. We ran all ', String(W.length), ' worlds in both ways, and each has the same fate.')),
      A.section('A second count', h('p', { class: 'note' }, 'The deep pass counted these worlds with its own programs. This atlas counted them again with another program, tools/worlds.py. Both give the same numbers, and the check of this atlas compares them line by line.'), h('p', { class: 'src mono', style: 'font-size:11px;color:var(--ink-2);overflow-wrap:anywhere' }, 'deep-pass-20261222/tools/: whole_fibre_check.log, sequential_forcing_check.log, enlistment_check.log, contract_check.log')),
      A.section('In standard terms', h('p', { class: 'note' }, 'A world is a simple graph with at least one edge, up to isomorphism. Meanings are vectors over the field with two elements, and the comparison is a symplectic form. The new meaning is the image of one maker under the transvection by the other. So the families are the orbits of groups generated by transvections. Such orbits are classified, so where a world ends was known before, and it is no discovery of this page.'), li(X.ends.filter((e) => e.parts.length === 1).map((e) => `${e.places.length}: ${e.marks}`)), h('p', { class: 'note', style: 'margin-top:7px' }, 'As operators on qubits, the places 1, 2 and 3 of an axis are X, Z and Y, and silent is the identity. Two are other if the operators do not commute. The register only proposes this reading.')),
      D.models && D.models.families ? A.section('The five families as solid models', ['light', 'dark'].map((t) => h('img', { class: t === 'light' ? 'lt' : 'dk', src: `stills/families-${t}.webp`, alt: t === 'light' ? 'Five white and grey models in a row: a line with three balls, two square grids with ten and fifteen balls, two cubes with twenty-one and thirty-six balls. A ring marks the silent place.' : '', loading: 'lazy', style: 'width:100%;border-radius:8px' })), h('div', { class: 'dl' }, [['glb', 'GLB', 'for viewers, with materials'], ['step', 'STEP', 'exact solids, for CAD'], ['stl', 'STL', 'mesh, for print']].map(([e, t, w]) => h('a', { href: `models/families.${e}`, download: '' }, h('b', {}, t), h('span', {}, w, `, ${(D.models.families[e].bytes / 1e6).toFixed(1)} MB`)))), h('p', { class: 'note' }, 'A ball at each place of the family, a ring at the silent place, and the lines of the cube.')) : null,
      A.section('Works', h('ul', { class: 'free' }, X.refs.map((r) => h('li', {}, h('span', { style: 'color:var(--ink)' }, r.cite), `. doi:${r.doi}. ${r.what}`)))),
      A.section('Free in this drawing: it carries no fact', h('ul', { class: 'free' }, ['Which axis is which, and which of the three awake places is 1, 2 or 3. Another choice gives the same picture with the places renamed.', 'The place of a thing on the circle in a small picture.', 'Light and shadow.'].map((t) => h('li', {}, t))))]);
    main.classList.add('open'); A.$('#info').setAttribute('aria-pressed', 'true'); setTimeout(() => { stage.resize(); console_(); }, 20);
  }
  const FATE = { 'all/equal': 'even out', 'all/swing': 'swing for ever', 'one/equal': 'one part leads, and is even inside', 'one/swing': 'one part leads, and swings inside', 'tie/equal': 'parts alike, and even', 'tie/swing': 'parts alike, and each swings' };
  function table() { A.$('#twin').replaceChildren(h('table', { class: 't' }, h('caption', {}, `All ${W.length} worlds with two to six things and at least one pair that is other.`), h('thead', {}, h('tr', {}, ['World', 'Things', 'Pairs that are other', 'Which', 'Meanings at the start', 'Meanings it can reach', 'Shares after complete rounds', 'Pairs that symmetry leaves in place', 'Renamings that change nothing'].map((t) => h('th', { scope: 'col' }, t)))), h('tbody', {}, W.map((w) => h('tr', {}, h('td', { class: 'num' }, String(w.i + 1)), h('td', { class: 'num' }, String(w.n)), h('td', { class: 'num' }, String(w.pairs.length)), h('td', {}, w.pairs.map(([a, b]) => `${a + 1}-${b + 1}`).join(', ')), h('td', { class: 'num' }, String(new Set(w.codes.filter((c) => c)).size)), h('td', { class: 'num' }, X.ends[w.end].id.slice(1)), h('td', {}, FATE[w.fate]), h('td', { class: 'num' }, String(w.alone)), h('td', { class: 'num' }, String(w.same))))))); }

  /* ---------------------------------------------------------------- pointing, views and keys */
  const tip = (c) => { const k = S.s.cnt.get(c), e = E(), part = e.parts.find((p) => p.includes(c)); if (!c) return { h: 'Silent', m: `${many(Number(k), 'thing')} here. Other to nothing`, c: '' }; return { h: `Meaning ${name(c)}`, m: `${k ? `${A.big(k)} ${k === 1n ? 'thing' : 'things'}, ${(100 * A.worldShare(S.s, c)).toFixed(1)} percent` : 'It can come, and is not there yet'}. Other to ${part ? part.filter((d) => A.worldOther(c, d)).length : 0} of the ${e.places.length}`, c: !k ? '' : S.sel == null ? 'Click to choose it' : S.sel === c ? '' : A.worldOther(S.sel, c) ? 'Click: one thing of each makes a new one' : 'Silent to the chosen one' }; };
  const VIEW = { angle: [{ yaw: -0.28, pitch: 0.14, persp: 0.6 }, { yaw: -0.5, pitch: 0.2, persp: 0.7 }, { yaw: -0.52, pitch: 0.3, persp: 0.75 }], front: Array(3).fill({ yaw: 0, pitch: 0, persp: 0 }) }, box = () => { const n = axes(), y = (n > 1 ? 1.5 : 0) * SP, z = (n > 2 ? 1.5 : 0) * SP; return new T.Box3(V(-1.5 * SP - (n > 1 ? 44 : 26), -y - 38, -z - 24), V(1.5 * SP + (n > 2 ? 40 : 26), y + 32, z + 24)); }, home = () => stage.rig.frame(box(), VIEW[S.view][axes() - 1], 1);
  const look = (v, now) => { S.view = v; document.querySelectorAll('#cam button').forEach((b) => b.setAttribute('aria-pressed', String(b.dataset.v === v))); stage.rig.go(home(), now); };
  let busy = false;
  stage.canvas.addEventListener('pointermove', (ev) => { if (stage.rig.dragging) { A.tip.hide(); return; } if (busy) return; busy = true; requestAnimationFrame(() => { busy = false; const b = stage.canvas.getBoundingClientRect(), t = pick.at(ev.clientX - b.left, ev.clientY - b.top); stage.canvas.style.cursor = t && has(t.c) ? 'pointer' : ''; if (t && (has(t.c) || t.c)) A.tip.show(ev.clientX, ev.clientY, tip(t.c)); else A.tip.hide(); }); });
  stage.canvas.addEventListener('pointerleave', () => A.tip.hide());
  stage.onclick = (x, y) => { const t = pick.at(x, y); click(t ? t.c : null); };
  stage.rig.home = home; stage.onresize = () => stage.rig.go(home(), true);
  A.$('#cam').addEventListener('click', (ev) => { const b = ev.target.closest('button'); if (b) look(b.dataset.v); });
  A.$('#info').addEventListener('click', () => (drawer.isOpen ? drawer.close() : panel()));
  A.$('#table').addEventListener('click', (ev) => { const t = A.$('#twin'); t.hidden = !t.hidden; ev.target.setAttribute('aria-pressed', String(!t.hidden)); if (!t.hidden) table(); });
  addEventListener('keydown', (ev) => { if (ev.target.closest && ev.target.closest('input,select,dialog')) return; if (ev.ctrlKey || ev.metaKey || ev.altKey) return; if (ev.key === 'Escape') { if (drawer.isOpen) drawer.close(); else if (S.sel != null) { S.sel = null; paint(); console_(); } } const v = { a: 'angle', f: 'front' }[ev.key]; if (v) look(v); if (ev.key === 'r') round(); if (ev.key === 'u') undo(); if (ev.key === 's') reset(); });
  addEventListener('atlas-layout', () => { setTimeout(() => stage.resize(), 30); setTimeout(() => stage.resize(), 240); });
  addEventListener('resize', () => console_());
  function theme() {
    const dark = A.theme() === 'dark', C = dark ? { start: '#767676', made: '#f2f2f2', dot: '#8d8d8d', hair: '#4a4a4a', stick: '#9a9a9a' } : { start: '#4a4a4a', made: '#fbfbfb', dot: '#8b8b8b', hair: '#b9b9b9', stick: '#7d7d7d' };
    stage.theme(dark, dark ? '#131313' : '#e4e4e4');
    TONES.forEach((t, i) => mat.userData.u.tC.value[i].set(C[t]));
    document.documentElement.style.setProperty('--w-start', C.start); document.documentElement.style.setProperty('--w-made', dark ? C.made : '#ffffff');
    floor.material.opacity = dark ? 0.4 : 0.16;
    stage.aim(V(-0.5, 1.5, 1), 260, V(0, 0, 0));
    if (S.w) { paint(); console_(); }
  }
  addEventListener('atlas-theme', theme);
  gallery();
  const [, l0] = /law=(\w+)/.exec(location.hash) || [], [, wid] = /w=(\d-\d+)/.exec(location.hash) || [], [, r0] = /r=(\d+)/.exec(location.hash) || [], [, a0] = /ask=(\w+)/.exec(location.hash) || [], start = by.has(wid) ? wid : by.has(q.get('w')) ? q.get('w') : FIRST, turns = Math.min(LAST, +(r0 || q.get('r') || 0));
  if (still) { A.$('#hint').hidden = true; A.$('#run').style.display = 'none'; con.style.display = 'none'; }
  if (a0 && A.worldAsk[a0]) S.ask = a0;
  if (X.laws.some((l) => l.id === (l0 || q.get('law')))) S.law = l0 || q.get('law');
  heads();
  choose(start, true); theme();
  for (let k = 0; k < turns && !A.worldEnded(S.s); k++) { S.back.push(S.s); S.s = A.worldRound(S.s); }
  paint(); settle(); console_(); save();
  const drawn = (c) => { const m = new T.Matrix4(); let n = 0; for (let i = 0; i < c.goal.length; i++) { c.mesh.getMatrixAt(i, m); if (m.getMaxScaleOnAxis() > 0.02) n++; } return n; };
  window.atlasCounts = () => ({ worlds: con.querySelectorAll('.tiles button').length, groups: con.querySelectorAll('.end').length, balls: drawn(balls), dots: drawn(dots), sticks: lines, net: drawn(net), bars: document.querySelectorAll('[data-bar]').length, lit: con.querySelectorAll('.tiles button:not(.dim)').length, stats: stage.stats() });
  window.atlasReady = Promise.all([document.fonts.ready, lab.ready]).then(() => { console_(); return true; });
  window.atlasView = { S, W, choose, round, act, click, undo, reset, until, askFor, look, panel, setLaw, at, stage, paint, settle, size, goal, T3: () => ({ stage }) };
})();
