/* Questions that tools/render.mjs asks each page from inside, for tools/check.py. Agent-written. Loaded only by the checks, never by a page. */
window.PROBES = {
  /* in every 3D view, as each of its buttons sets it: which names lie under the hint at the foot, and which ones does the edge of the picture cut? The exhibits and the directions are those of the buttons that the page shows */
  names(page) {
    const V = window.atlasView, out = {}; if (!V) return out;
    const seen = (q) => [...document.querySelectorAll(q)].filter((b) => b.getClientRects().length), all = (f) => (window.atlasStages || []).forEach(f);
    const see = (n, go) => { go(); all((s) => { s.resize(); s.settle(); }); go(); all((s) => { s.settle(); if (s.h > 60) out[n] = s.hidden(); }); };
    const turn = (pre) => { const C = seen('#cam button'); for (const b of C) see((pre + ' ' + b.dataset.v).trim(), () => V.look(b.dataset.v, true)); if (!C.length) see(pre, () => {}); };
    if (page === 'claims') { V.setMode('3d'); for (const v of ['angle', 'front', 'side', 'top']) see(v, () => V.T3().look(v, true)); }
    else if (page === 'lanes') { V.setMode('3d'); for (const v of [1, 0]) see(v ? 'unrolled' : 'ring', () => { V.flat(v); const t = V.T3().stage; t.rig.go(t.rig.home(), true); }); }
    else if (seen('#ex button').length) for (const b of seen('#ex button')) { V.select(b.dataset.id, true); turn(b.dataset.id); }
    else if (V.look) turn('');
    return out;
  },
  /* does the claim plate obey the encoding contract? The three tests of algebraic visualization design */
  claims() {
    /* how the page opens: on the plate alone, and no word under 11 pixels (the numbers in the triangles are signs, not words) */
    const sv = document.querySelector('#stage2 svg.plate'), px = sv.getBoundingClientRect().width / sv.viewBox.baseVal.width, opens = { mode: atlasView.S.mode, least: Math.min(...[...sv.querySelectorAll('text')].filter((t) => !t.closest('.rev')).map((t) => +t.getAttribute('font-size'))) * px, key: document.querySelectorAll('.strip span').length, cut: [...sv.querySelectorAll('text')].filter((t) => t.textContent.endsWith('\u2026')).map((t) => t.textContent) };
    /* a withdrawn premise and what falls with it are crossed out, and no role colour says so */
    atlasView.withdraw('S-lift'); const fell = [...sv.querySelectorAll('.n.fall')].map((g) => g.dataset.n).sort(), struck = [...sv.querySelectorAll('.n .xo')].filter((x) => getComputedStyle(x).display !== 'none').map((x) => x.closest('.n').dataset.n).sort(), ink = [...new Set([...sv.querySelectorAll('.n.fall .xo, .n.cut .xo')].map((x) => getComputedStyle(x).stroke))];
    const warn = document.querySelector('#banner').textContent;
    document.querySelector('#banner .btn').click();
    /* from close by: the verdict in four columns, then every claim with what it rests on, what uses it, and the break lines */
    const near = {}, ids = (s) => [...document.querySelectorAll(s)].map((e) => e.dataset.c || e.dataset.gap); atlasView.setMode('near'); atlasView.select('Q'); near.cols = atlasCounts().cols; near.panel = atlasView.drawer.isOpen; near.least = Math.min(...[...document.querySelectorAll('#near *')].filter((e) => e.childNodes.length && [...e.childNodes].some((c) => c.nodeType === 3 && c.textContent.trim())).map((e) => parseFloat(getComputedStyle(e).fontSize)));
    near.each = ATLAS.claims.nodes.filter((n) => n.id !== 'Q').map((n) => { atlasView.select(n.id); return [n.id, ids('#near .tree [data-c]'), ids('#near .tree [data-gap]'), ids('#near [data-c]').length]; }); atlasView.select(null);
    atlasView.setMode('both');
    const A = Atlas, C = ATLAS.claims, L = ATLAS.claimsLayout.screen, out = { quotes: null, opens, fell, struck, ink, warn, near }, st3 = atlasView.T3().stage;
    st3.settle(); st3.draw(); out.counts = atlasCounts(); /* the 3D view starts only when it is asked for, so it is counted here */
    /* the building alone, from its four directions: the names, whether two of them touch, and how many cards show words; then the same from near */
    atlasView.setMode('3d'); out.names = {};
    for (const d of ['angle', 'front', 'side', 'top']) {
      const t = atlasView.T3(); st3.resize(); t.look(d, true); st3.settle(); const n = t.named(), l = n.out, c = {}; for (const [k] of l) c[k] = (c[k] || 0) + 1;
      out.names[d] = { count: c, least: Math.min(...l.map((v) => v[1])), touch: l.flatMap((a, i) => l.slice(0, i).filter((b) => Math.min(a[4], b[4]) - Math.max(a[2], b[2]) > 2 && Math.min(a[5], b[5]) - Math.max(a[3], b[3]) > 5).map((b) => [a[0], b[0]])), outside: l.filter((v) => v[2] < 0 || v[3] < 0 || v[4] > n.size[0] || v[5] > n.size[1]).map((v) => v[0]), words: n.words };
    }
    { const t = atlasView.T3(); t.look('front', true); st3.rig.go({ span: st3.h / 0.6 }, true); st3.settle(); const n = t.named(); out.names.near = { names: n.out.length, words: n.words }; t.look('angle', true); st3.settle(); }
    atlasView.setMode('both'); st3.resize(); st3.settle();
    const marks = (c, l) => {
      const s = document.createElementNS('http://www.w3.org/2000/svg', 'svg');
      s.innerHTML = A.claimPlate(c, l, {}).svg;
      const m = new Map();
      s.querySelectorAll('[data-n]').forEach((g) => m.set('n ' + g.dataset.n, g.outerHTML));
      s.querySelectorAll('[data-e]').forEach((g) => { g.removeAttribute('data-e'); m.set(`e ${g.dataset.a}>${g.dataset.b}`, g.outerHTML); });
      return m;
    };
    const same = (a, b) => a.size === b.size && [...a].every(([k, v]) => b.get(k) === v), base = marks(C, L);
    let seed = 7;
    const rnd = () => (seed = (seed * 16807) % 2147483647) / 2147483647, mix = (l) => { const a = l.map((v, i) => i); for (let i = a.length - 1; i > 0; i--) { const j = Math.floor(rnd() * (i + 1)); [a[i], a[j]] = [a[j], a[i]]; } return a; };
    /* 1. nothing invented: the order of rows in the file must not show */
    out.shuffled = [0, 1, 2].map(() => { const n = mix(C.nodes), e = mix(C.edges); return same(base, marks({ ...C, nodes: n.map((i) => C.nodes[i]), edges: e.map((i) => C.edges[i]) }, { ...L, paths: e.map((i) => L.paths[i]) })); });
    /* 2. nothing hidden: change one fact of one claim or relation, and exactly that mark must change */
    const diff = (c) => [...marks(c, L)].filter(([k, v]) => base.get(k) !== v).map(([k]) => k), roles = Object.keys(A.ROLE), kinds = Object.keys(A.EDGE), miss = [];
    let tried = 0;
    const node = (id, o) => ({ ...C, nodes: C.nodes.map((n) => (n.id === id ? { ...n, ...o } : n)) });
    for (const n of C.nodes.filter((n) => n.id !== 'Q' && n.id !== 'Q-join')) for (const o of [{ status: roles[(roles.indexOf(n.status) + 1 + Math.floor(rnd() * 5)) % 6] }, { recheck: n.recheck === 'none' ? 'part' : 'none' }, { changes: (n.changes || 0) + 1 }, { terms: n.terms == null ? '' : null }]) { if (o.status === n.status) continue; tried++; const d = diff(node(n.id, o)), up = 'recheck' in o && C.edges.some((e) => e.kind === 'rests' && e.source === n.id && e.target === 'Q'), want = up ? ['n Q', 'n ' + n.id] : ['n ' + n.id]; if (d.sort().join() !== want.sort().join()) miss.push([n.id, JSON.stringify(o), d.length]); }
    C.edges.forEach((e, i) => { const k = kinds[(kinds.indexOf(e.kind) + 1 + Math.floor(rnd() * 4)) % 5]; tried++; const d = diff({ ...C, edges: C.edges.map((x, j) => (i === j ? { ...x, kind: k } : x)) }); if (!d.includes(`e ${e.source}>${e.target}`)) miss.push([e.source + '>' + e.target, k, d.length]); });
    out.changed = { tried, miss };
    /* one look per fact, by shape alone: every glyph in one ink, compared pixel by pixel */
    const cv = document.createElement('canvas'), x = cv.getContext('2d', { willReadFrequently: true }), N = 48;
    cv.width = cv.height = N;
    const draw = (svg) => new Promise((ok) => { const i = new Image(); i.onload = () => { x.fillStyle = '#fff'; x.fillRect(0, 0, N, N); x.drawImage(i, 0, 0, N, N); const d = x.getImageData(0, 0, N, N).data, v = []; for (let k = 0; k < d.length; k += 4) v.push(1 - d[k] / 255); ok(v); }; i.src = 'data:image/svg+xml;utf8,' + encodeURIComponent(svg); });
    const looks = [];
    for (const r of roles) for (const e of Object.keys(A.EVID)) looks.push([r + ' ' + e, `<svg xmlns="http://www.w3.org/2000/svg" width="${N}" height="${N}" viewBox="-12 -12 24 24">${A.glyph(r, e, 0, 0, 7.2, () => '#000')}</svg>`]);
    const ends = kinds.map((k) => [k, `<svg xmlns="http://www.w3.org/2000/svg" width="${N}" height="${N}" viewBox="0 -9 64 32"><g>${A.edgeSVG(k).replace(/^<svg[^>]*>|<\/svg>$/g, '').replace(/var\(--surface\)/g, '#fff').replace(/var\(--[\w-]+\)/g, '#000')}</g></svg>`]);
    const worst = async (l) => { const px = []; for (const [, s] of l) px.push(await draw(s)); let w = [9, '', '']; for (let i = 0; i < l.length; i++) for (let j = 0; j < i; j++) { let d = 0, a = 0; for (let k = 0; k < px[i].length; k++) { d += Math.abs(px[i][k] - px[j][k]); a += Math.max(px[i][k], px[j][k]); } if (d / a < w[0]) w = [d / a, l[i][0], l[j][0]]; } return w; };
    return (async () => {
      out.glyphs = await worst(looks);
      out.ties = await worst(ends);
      const v = atlasView;
      v.select('R1-adv');
      out.quotes = [...document.querySelectorAll('#drawer .rec')].map((e) => [e.dataset.rec, (e.querySelector('blockquote') || {}).textContent]);
      v.select(null);
      /* every line of the kind "agrees" says whether its two sides are independent */
      out.agree = C.edges.map((e, i) => [e, i]).filter(([e]) => e.kind === 'agrees').map(([e, i]) => { v.openEdge(i); const s = [...document.querySelectorAll('#drawer section')].find((x) => /independent/.test(x.querySelector('h3').textContent)); return [e.source, e.target, s ? s.querySelector('b').textContent : '']; });
      v.select(null);
      out.solid = C.nodes.filter((n) => n.solid.length).map((n) => { v.select(n.id); return [n.id, [...document.querySelectorAll('#drawer .links a[href^="algebra.html#e="]')].map((a) => a.getAttribute('href').slice(15))]; });
      v.select(null);
      return out;
    })();
  },

  /* every exhibit: what is drawn, and whether what it says is what the algebra says */
  algebra() {
    const V = atlasView, E = ATLAS.algebra.exhibits, out = { stats: {}, parts: {} };
    for (const id of ['apart', 'lap', 'charts', 'ring', 'band', 'turns', 'cross', 'cover']) { V.select(id, true); V.stage.settle(); out.stats[id] = V.stage.stats(); out.parts[id] = V.made[id].count(); }
    /* cover: every word of up to five contacts on the chain, against the shortest word to the same signed act */
    const c = V.made.cover.test, X = E.cover, ch = X.chainOf, words = [[]];
    for (let i = 0; i < words.length; i++) if (words[i].length < 5) for (const k of ch) words.push([...words[i], k]);
    const first = new Map(), cover = { pairs: 0, opposite: 0, faces: 0, paint: 0, bad: 0 };
    for (const w of words) { let x = 0; for (const k of w) x = X.next[x][k]; const v = X.vert[x]; if (!first.has(v)) first.set(v, w); const r = c.set(w, first.get(v)); cover.pairs++; if (r.rel === -1) cover.opposite++; if (r.rel === 0) cover.bad++; if ((r.faces % 2 ? -1 : 1) !== r.rel) cover.faces++; const say = document.querySelector('#console .say').textContent; if (say.startsWith('The same signed act') !== (r.rel === -1)) cover.paint++; }
    /* turn bars at random: the crossings move, the odd faces stay */
    c.set([], []);
    const g = { flips: 0, least: 99, odd: new Set() };
    let s = 11;
    for (let i = 0; i < 60; i++) { s = (s * 16807) % 2147483647; c.flip(s % 24); V.stage.settle(); const n = V.made.cover.count(); g.flips++; g.least = Math.min(g.least, n.crossed); g.odd.add(n.odd); }
    cover.gauge = { ...g, odd: [...g.odd] };
    [...document.querySelectorAll('#console button')].find((b) => b.textContent === 'Fewest crossings').click();
    V.stage.settle();
    cover.after = V.made.cover.count().crossed;
    /* the signs of the three lifts: press the buttons for each of the eight choices. What do the coins show, how few crossings can there be, and does every word of up to four contacts get the sign that the faces between say? */
    cover.signs = E.cover.signs.map((q) => {
      const press = () => { for (const b of document.querySelectorAll('[data-lift]')) { const i = [...document.querySelectorAll('[data-lift]')].indexOf(b); if ((q.lifts[i] < 0) !== (b.getAttribute('aria-pressed') === 'true')) { b.click(); return true; } } return false; };
      while (press()); c.set([], []); [...document.querySelectorAll('#console button')].find((b) => b.textContent === 'Fewest crossings').click(); V.stage.settle();
      const n = V.made.cover.count(), tones = c.tones(), said = document.querySelector('#lifts').textContent, gauge = document.querySelector('#gauge').textContent, seen = new Map(); let bad = 0, tried = 0;
      for (const w of words) { if (w.length > 4) continue; let x = 0; for (const k of w) x = X.next[x][k]; const v = X.vert[x]; if (!seen.has(v)) seen.set(v, w); const r = c.set(w, seen.get(v)); tried++; if (r.rel === 0 || (r.cost % 2 ? -1 : 1) !== r.rel) bad++; }
      return { lifts: q.lifts, crossed: n.crossed, odd: n.odd, tones, said, gauge, tried, bad };
    });
    c.set([], []); for (const b of ['12', '23', '34']) { const e = document.querySelector(`[data-lift="${b}"]`); if (e.getAttribute('aria-pressed') === 'true') e.click(); }
    /* all six contacts: eight shells */
    cover.six = [c.set([0, 5], [5, 0], true).rel, c.set([0, 1, 0], [1, 0, 1], true).rel];
    V.stage.settle();
    out.stats.six = V.stage.stats();
    out.parts.cover = V.made.cover.count();
    c.set([0, 5], [5, 0], false);
    out.cover = cover;
    /* ring: every start on 3, 5, 7 and 9, and on the even rings */
    const R = V.made.ring.test.RING, ring = { starts: 0, suits: 0, bad: 0, even: 0 };
    for (const n of [3, 5, 7, 9]) for (let h = 0; h < 1 << n; h++) { ring.starts++; const o = R.orders(n, h); if (!o) { if (R.suits(n, h)) ring.bad++; continue; } ring.suits++; const a = R.legal(n, h, o[0]), b = R.legal(n, h, o[1]); if (a == null || a !== b || R.turned(n, ...o) % 2 !== 1 || new Set(o[0]).size !== n) ring.bad++; }
    for (const n of [4, 6, 8]) for (let h = 0; h < 1 << n; h++) if (R.orders(n, h)) ring.even++;
    V.select('ring', true);
    ring.shown = V.made.ring.test.two(5, 17);
    out.ring = ring;
    V.select('turns', true);
    out.turns = E.turns.rules.map((r) => ['x', 'y', 'xy'].map((m) => V.made.turns.test.walk([r.squares[0] < 0 ? 1 : 0, r.squares[1] < 0 ? 1 : 0, r.beta[1]], m)));
    V.select('cross', true);
    out.cross = E.cross.rows.map((r) => [V.made.cross.test.set(r.m, false), V.made.cross.test.set(r.m, true)]);
    /* the flat map: each case once, its number, and a click on it chooses it */
    out.map = [...document.querySelectorAll('.mt')].map((b) => { const m = +b.dataset.m; document.querySelector(`.mt[data-m="${m}"]`).click(); const on = [...document.querySelectorAll('.mt[aria-pressed="true"]')].map((e) => +e.dataset.m); document.querySelector(`.mt[data-m="${m}"]`).click(); return [m, b.querySelector('span').textContent, on.join()]; });
    V.select('band', true);
    out.band = E.band.bands.map((q, b) => [0, q.n, 2 * q.n].map((k) => V.made.band.test.at(b, k)[0]));
    out.charts = this.charts();
    out.lap = this.lap();
    out.apart = this.apart();
    V.select('cover', true);
    V.stage.settle();
    return out;
  },

  /* contacts that share no mark: every order of up to four of them, and both copies of the cube with the bars turned at random */
  apart() {
    const V = atlasView, out = { orders: [], parts: [], copies: [] };
    V.select('apart', true);
    const X = V.made.apart, t = X.test, all = (l) => (l.length < 2 ? [l] : l.flatMap((x, i) => all(l.filter((_, j) => j !== i)).map((r) => [x, ...r])));
    for (let k = 1; k <= 4; k++) {
      for (const w of all([0, 1, 2, 3].slice(0, k))) { t.set(k, 'orders', w); out.orders.push([k, t.state.B.slice(), t.sign(), t.swept() % 2, ...t.ends()]); }
      V.stage.settle(); let c = X.count(); out.parts.push([c.balls, c.rods, c.coins]);
      t.set(k, 'copies'); [...document.querySelectorAll('#console button')].find((b) => b.textContent === 'Fewest crossings').click(); V.stage.settle(); c = X.count(); out.copies.push([c.bars, c.beads, c.tracks, t.cross(), t.odd()]);
    }
    let s = 5, fine = true, low = 99;
    for (let i = 0; i < 40; i++) { s = (s * 16807) % 2147483647; t.flip(s % 16); V.stage.settle(); fine = fine && t.odd() === t.squares(); low = Math.min(low, t.cross()); }
    out.gauge = [fine, low];
    t.set(3, 'orders', [2, 1, 0]); V.stage.settle();
    return out;
  },

  /* the real lap: what is drawn and said in each case, where the mirror puts each meaning, the rods of each bead, and the grid */
  lap() {
    const V = atlasView, E = ATLAS.algebra.exhibits.lap, out = { cases: [], pane: 0, cone: 0, tried: 0, rods: [] }, way = [...E.round, E.round[0]], far = (a, b) => Math.hypot(...a.map((v, i) => v - b[i]));
    V.select('lap', true);
    const X = V.made.lap, t = X.test, P = new Map(E.points.map((p) => [p.v, p])), hit = (a, x) => (P.get(x).other.includes(a) ? x ^ a : x);
    for (let held = 0; held <= E.held.length; held++) for (const same of held === E.held.length ? [true, false] : [true]) for (const reuse of [true, false]) { const say = t.set({ mode: 'sign', held, same, reuse, k: 4 }); V.stage.settle(); const c = X.count(); out.cases.push([held, same, reuse, c.coin, c.rods, c.bars, say]); }
    for (let k = 1; k <= 4; k++) { t.set({ held: 0, same: true, reuse: true, k }); V.stage.settle(); for (const v of P.keys()) { out.tried++; out.pane = Math.max(out.pane, far(t.mirror(t.at(v)), P.get(hit(E.acts[k - 1], v)).at)); } const a = t.here(), b = t.at(way[k]); out.cone = Math.max(out.cone, Math.abs(a[0] - b[0]), Math.abs(a[2] - b[2])); }
    out.grid = [...document.querySelectorAll('.g4 button')].map((b) => [+b.textContent, b.getAttribute('aria-label').slice(-2)]);
    for (const v of P.keys()) { t.set({}); t.state.sel = v; X.draw(); V.stage.settle(); out.rods.push(X.count().rods); }
    t.set({ mode: 'chart' }); V.stage.settle();
    const c = X.count();
    out.chart = [c.beads, c.arcs, c.heads, c.free, c.links, c.rods];
    t.set({ mode: 'sign' }); V.stage.settle();
    return out;
  },

  /* every sign chart: what each block stands for, where it is drawn, what it shows and says */
  charts() {
    const V = atlasView, E = ATLAS.algebra.exhibits.charts, out = { steps: [], off: 0, tone: 0, say: 0, drawn: 0, only: [] };
    V.select('charts', true);
    const X = V.made.charts, t = X.test, n = E.cells.length, m = new Kit.THREE.Matrix4(), code = (s) => (!s ? 0 : s[0] > 0 ? (s[1] > 0 ? 1 : 2) : s[1] > 0 ? 3 : 4);
    for (const s of [0, 1, 2, 3, 4]) { t.step(s); V.stage.settle(); const c = X.count(); out.steps.push([c.shown, c.blackShown]); }
    t.step(0); V.stage.settle();
    const hides = (i) => { const s = E.sizes[E.cells.charCodeAt(i) - 97]; return s[0] > s[1]; }, seen = new Set();
    let read = '';
    for (let i = 0; i < n; i++) {
      const ch = t.chart(i), w = t.words(i);
      read += [[1, 2], [1, 3], [1, 4], [2, 3], [2, 4], [3, 4]].map(([a, b]) => code((ch.find((c) => c.e[0] === a && c.e[1] === b) || {}).s)).join('');
      if (!!w.w !== hides(i) || w.say.includes('the word is \u22121') !== hides(i) || w.L !== E.sizes[E.cells.charCodeAt(i) - 97][0]) out.say++;
    }
    out.read = read;
    t.blocks((i, top, low, mt, ml) => { const p = t.place(i); m.fromArray(mt); const a = m.elements.slice(12, 15); m.fromArray(ml); const b = m.elements.slice(12, 15); out.off = Math.max(out.off, Math.abs(a[0] - p[0] * E.pitch), Math.abs((a[1] + b[1]) / 2 - p[1] * E.pitch), Math.abs(a[2] - p[2] * E.pitch), a[1] > b[1] ? 0 : 99); seen.add(p.join()); if (top !== 1 || low !== (hides(i) ? 2 : 1)) out.tone++; });
    out.places = seen.size;
    t.step(4); V.stage.settle();
    let s = 7;
    for (let k = 0; k < 40; k++) { s = (s * 16807) % 2147483647; const i = s % n; t.choose(i); V.stage.settle(); const ch = t.chart(i), d = t.drawn(); if (d.length !== ch.length || ch.some((c, j) => d[j][0] !== (c.s[0] > 0 ? 1 : 2) || d[j][1] !== (c.s[1] > 0 ? 1 : 2) || d[j][2] > 1e-3)) out.drawn++; }
    t.choose(null); t.step(4); V.stage.settle();
    for (const b of document.querySelectorAll('.why .lk')) { const name = b.textContent, at = () => [...document.querySelectorAll('.why .lk')].find((x) => x.textContent === name); at().click(); V.stage.settle(); out.only.push(X.count().lit); at().click(); }
    V.stage.settle();
    return out;
  },

  /* the join: does each strand run between the corners of its obligations, in the form of its outcome, and do the grid and the panels say the same? */
  join() {
    const A = Atlas, X = ATLAS.join, V = atlasView, N = X.cases.length, far = (a, b) => Math.hypot(...a.map((v, i) => v - b[i])), out = { lost: [], form: [], near: 1e9, tokens: [], panels: [], only: [], sets: [] }, q = (s) => document.querySelector(s), all = (s) => [...document.querySelectorAll(s)];
    V.reset();
    out.said = q('.said').textContent; out.sub = q('#sub').textContent;
    /* where each strand begins and ends, and whether it is broken: read from the rods that are drawn */
    const m = new Kit.THREE.Matrix4(), P = new Kit.THREE.Vector3(), rods = V.seg.map((s, k) => { V.rods.mesh.getMatrixAt(k, m); const e = m.elements, c = [e[12], e[13], e[14]], l = Math.hypot(e[4], e[5], e[6]), g = (l - (X.cases[s.i].out === 'ask' ? 0 : V.LAP)) / (2 * l), h = [e[4] * g, e[5] * g, e[6] * g]; return { i: s.i, a: c.map((v, j) => v - h[j]), b: c.map((v, j) => v + h[j]) }; });
    X.cases.forEach((c, i) => {
      const mine = rods.filter((r) => r.i === i), ends = [];
      for (const r of mine) for (const p of [r.a, r.b]) if (c.out === 'ask' ? true : mine.filter((t) => far(t.a, p) < 0.02 || far(t.b, p) < 0.02).length === 1) ends.push(p);
      const loose = c.out === 'ask' ? ends.filter((p) => c.sets.some((o) => far(p, A.joinCorner(o)) < 3)) : ends, at = loose.filter((p) => ['O1', 'O2', 'O3', 'O4'].some((o) => far(p, A.joinCorner(o)) < 3)), here = [...new Set(at.map((p) => ['O1', 'O2', 'O3', 'O4'].find((o) => far(p, A.joinCorner(o)) < 3)))].sort();
      const loop = c.sets.length === 1, meets = ['O1', 'O2', 'O3', 'O4'].filter((o) => mine.some((r) => far(r.a, A.joinCorner(o)) < 0.1 || far(r.b, A.joinCorner(o)) < 0.1));       // both halves of a loop begin at its corner, so there it has no loose end
      if (loop ? meets.join() !== c.sets[0] || loose.length !== (c.out === 'fits' ? 0 : 2) : here.join() !== [...c.sets].sort().join()) out.lost.push(c.id);
      out.form.push([c.out, c.out !== 'ask' && loose.length > at.length ? 1 : 0, V.stop.some((s) => s.i === i) ? 1 : 0]);
    });
    /* how near two strands come, away from the corners */
    const mids = V.PATH.map((p) => p.legs.flat().filter((v) => ['O1', 'O2', 'O3', 'O4'].every((o) => far(v, A.joinCorner(o)) > 24)));
    for (let i = 0; i < N; i++) for (let j = 0; j < i; j++) for (const a of mids[i]) for (const b of mids[j]) { const g = far(a, b); if (g < out.near) { out.near = g; out.pair = [X.cases[i].id, X.cases[j].id]; } }
    for (const g of all('.tk')) { const c = X.cases[+g.dataset.t], l = [...g.querySelectorAll('path')], want = { fits: [1, 0], clash: [2, 0], record: [2, 1], ask: [1, 0] }[c.out], ink = A.css('--' + (c.role || 'ink-3')); if (l.length !== want[0] || g.querySelectorAll('circle').length !== want[1] || (c.out === 'ask') !== l[0].hasAttribute('stroke-dasharray') || l.some((e) => e.getAttribute('stroke') !== ink) || !g.getAttribute('aria-label').startsWith(c.name)) out.tokens.push(c.id); }
    for (let i = 0; i < N; i++) { V.choose(i); const t = q('#drawer').textContent, c = X.cases[i]; out.panels.push([q('#drawer h2').textContent, all('#drawer .rec[data-rec]').map((e) => e.dataset.rec), t.includes(c.words.replace(/\*\*/g, '')) && t.includes(c.at) && V.seg.filter((s) => V.on(s.i)).every((s) => s.i === i)]); }
    V.choose(-1);
    for (const o of Object.keys(X.outs)) { V.only(o); out.only.push(X.cases.filter((_, i) => V.on(i)).length); V.only(o); }
    X.sets.forEach((s, j) => { V.pickSet(j); const t = q('.said'); out.sets.push([t.querySelectorAll('li').length, /No trial on record/.test(t.textContent), (/([\d,]+) name just/.exec(t.textContent) || [])[1]]); });
    V.pickSet(14);
    q('#table').click(); out.rows = all('#twin tbody tr').length; q('#table').click();
    V.reset();
    return out;
  },

  /* all small worlds: each at its start, some of them run, the law by hand, the volumes, the questions */
  worlds() {
    const A = Atlas, X = ATLAS.worlds, W = A.worlds, V = atlasView, T = Kit.THREE, m = new T.Matrix4(), q = (s) => document.querySelector(s), all = (s) => [...document.querySelectorAll(s)], out = { starts: [], runs: [], volume: 0, hand: [], asks: {} };
    out.sub = q('#sub').textContent;
    V.askFor('one'); V.askFor('one');
    for (const w of W) { V.choose(w.id, true); const c = atlasCounts(); out.starts.push([w.id, c.balls, c.dots, c.sticks, c.bars]); }
    const text = (s) => [...s.cnt.entries()].sort((a, b) => a[0] - b[0]).map(([c, n]) => `${c}:${n}`).join(' ');
    const sound = () => { const sum = A.worldTotal(V.S.s); let v = 0; for (let c = 0; c < 64; c++) { const r = V.goal[c] / 24.5; v += r ** 3; out.volume = Math.max(out.volume, Math.abs(r ** 3 - (V.S.s.cnt.has(c) ? Number((V.S.s.cnt.get(c) * 10n ** 15n) / sum) / 1e15 : 0))); } out.volume = Math.max(out.volume, Math.abs(v - 1)); };
    for (const [j, law] of ['once', 'again', 'meanings', 'first'].entries()) { V.setLaw(law); for (let k = j; k < W.length; k += 9) { const r = 3 + (((k - j) / 9) % 5); V.choose(W[k].id, true); sound(); V.until(r); sound(); out.runs.push([W[k].id, law, r, text(V.S.s)]); } }
    /* the other laws: their questions, and what a law says that ends */
    out.others = {}; for (const law of ['again', 'meanings', 'first']) { V.setLaw(law); out.others[law] = all('[data-ask] b').map((b) => +b.textContent); }
    V.setLaw('meanings'); V.choose('6-4153', true); V.until(12); out.ended = [q('#round').disabled, A.worldEnded(V.S.s), (/The law owes nothing any more, so here it ends\./.exec(q('.now').textContent) || [''])[0]];
    V.setLaw('once');
    /* where the balls are drawn. The comparison is read from the places alone */
    V.choose('6-4153', true); V.until(10); V.settle();
    const at = X.ends[V.S.w.end].places.map((c) => { const p = V.at(c); return [c, [p.x, p.y, p.z].map((v) => Math.round(v / 50 + 1.5))]; }).map(([c, [x, y, z]]) => [c, [x, y, 3 - z]]), every = new Set();
    for (let c = 0; c < 64; c++) { const p = V.at(c); every.add([p.x, p.y, p.z].map((v) => v.toFixed(1)).join()); }
    let wrong = 0; for (const [a, p] of at) for (const [b, r] of at) { const n = p.filter((v, k) => v && r[k] && v !== r[k]).length & 1; if (n !== A.worldOther(a, b)) wrong++; }
    out.places = [every.size, wrong];
    /* by hand, in the smallest world: two that are other make a third. Then the same pair once more, and a world with two silent pairs */
    V.choose('2-1', true); out.still = [V.S.s.acts === 0n, q('.now b').textContent];
    const n = () => Number(A.worldTotal(V.S.s));
    V.click(1); V.click(2); out.hand.push(n()); V.click(1); V.click(2); out.hand.push(n());
    V.choose('3-1', true); V.click(1); V.click(0); out.hand.push(n()); V.undo(); V.choose('2-1', true); V.click(1); V.click(1); out.hand.push(n());
    for (const a of X.asks) { V.askFor(a.id); out.asks[a.id] = atlasCounts().lit; V.askFor(a.id); }
    /* the long run is said for complete rounds only: after a round, after an act by hand, and after a round that follows such an act */
    { const say = () => [q('.now').textContent, !!q('#chose'), (q('.now a') || { getAttribute: () => '' }).getAttribute('href')]; V.choose('6-4153', true); V.round(true); out.long = [say()]; { const P = [...V.S.s.cnt.keys()], p = P.flatMap((u) => P.map((v) => [u, v])).find(([u, v]) => A.worldFree(V.S.s, u, v) > 0n); V.act(...p); } out.long.push(say()); V.round(true); out.long.push(say()); V.choose('2-1', true); V.click(1); V.click(2); out.long.push(say()); }
    V.panel(); out.panel = q('#drawer').textContent; q('#info').click();
    q('#table').click(); out.rows = all('#twin tbody tr').length; q('#table').click();
    V.choose('6-4153', true);
    return out;
  },

  /* what each result costs: do the towers hold what the data says, and does refusing a premise take down just what needs it? */
  ledger() {
    const A = Atlas, X = ATLAS.ledger, R = X.results, V = atlasView, T = Kit.THREE, m = new T.Matrix4(), q = (s) => document.querySelector(s), all = (s) => [...document.querySelectorAll(s)], flat = (t) => A.plain(t.replace(/\*\*/g, '')), out = { falls: {}, crosses: {}, grants: [], premises: [], results: [], grey: [] };
    V.choose(null); V.grantOnly(V.USED);
    out.sub = q('#sub').textContent;
    /* read the places of the cages back from what is drawn */
    const at = V.need.map((o, k) => { V.cages.mesh.getMatrixAt(k, m); const e = m.elements; return { id: o.id, x: e[12], y: e[13] }; });
    const mine = R.map((_, j) => at.filter((o) => Math.abs(o.x - V.TOP[j].x) < 0.5).sort((a, b) => a.y - b.y));
    out.towers = mine.map((l) => l.map((o) => o.id)); out.heights = mine.map((l) => l.map((o) => o.y));
    const down = () => all('.lg thead button.down').map((b) => R[+b.dataset.k.slice(1)].id);
    for (const i of V.USED) { V.grantOnly(V.USED.filter((k) => k !== i)); const c = atlasCounts(); out.falls[i] = down(); out.crosses[i] = [c.refused, c.fallen]; }
    for (const g of [V.USED, V.READ, []]) { V.grantOnly(g); out.grants.push(+/^(\d+) of/.exec(q('.ledger .say b').textContent)[1]); }
    V.grantOnly(V.USED);
    for (const p of X.premises) { V.choose({ p: p.id }); const t = q('#drawer').textContent; out.premises.push([p.id, t.includes(flat(p.text)) && t.includes(p.at) && t.includes(flat(p.status || p.words)) && t.includes(p.name)]); }
    R.forEach((r, j) => { V.choose({ r: j }); const t = q('#drawer').textContent; out.results.push([r.id, r.quotes.every((c) => t.includes(flat(c.words)) && t.includes(c.at)) && r.check.every(([c, l]) => t.includes(l) && t.includes(c + '.log')) && t.includes(r.say), all('#drawer .needs button').length]); const g = q('#drawer .chip svg').innerHTML; if (r.role === 'derived' && g.includes('--ink-3') && !g.includes('--supplied')) out.grey.push(r.id); });
    V.choose(null);
    const pane = q('#stage'), ends = () => ['angle', 'front'].map((v) => { V.look(v, true); V.stage.settle(); return Math.min(...V.ends()); });
    out.ends = ends(); for (const [w, h] of [[1180, 440], [390, 420]]) { pane.style.cssText = `position:absolute;flex:none;width:${w}px;height:${h}px`; V.stage.resize(); out.ends.push(...ends()); } pane.style.cssText = ''; V.stage.resize(); V.look('angle', true); V.stage.settle();
    out.sums = [all('.lg tbody td.s').map((e) => +e.textContent), all('.lg tfoot td').map((e) => +e.textContent)];
    q('#table').click(); out.rows = all('#twin table').map((t) => t.querySelectorAll('tbody tr').length); q('#table').click();
    return out;
  },

  /* who read whom: does the table obey the contract, and does the page say what the exact sets say? */
  async lanes() {
    const A = Atlas, X = ATLAS.lanes, R = A.reading, L = X.lanes, N = L.length, V = atlasView, out = {};
    V.setMode('both');                                                                                                          // the table starts only when it is asked for, one frame later
    for (let k = 0; k < 100 && !('cells' in atlasCounts()); k++) await new Promise((r) => setTimeout(r, 30));
    V.T3().stage.resize(); V.T3().stage.settle(); out.counts = atlasCounts();
    const cells = () => { const s = document.createElementNS('http://www.w3.org/2000/svg', 'svg'); s.innerHTML = A.readingTable({}).svg; const m = new Map(); s.querySelectorAll('[data-c],[data-l]').forEach((e) => { const k = e.dataset.c || e.dataset.l; m.set(k, (m.get(k) || '') + e.outerHTML); }); return m; };
    /* nothing hidden: change one fact of one cell, and exactly that cell changes */
    const base = cells(), miss = [];
    let seed = 5, tried = 0;
    const rnd = (n) => (seed = (seed * 16807) % 2147483647) % n;
    for (let u = 0; u < 90; u++) {
      const i = rnd(N), j = rnd(N), p = R.last(i);
      if (i === j) continue;
      const k0 = p.known[j], t0 = p.tight[j];
      if (u % 2) p.known[j] = k0 === L[j].n ? 0 : L[j].n; else if (k0) p.tight[j] = { 4: 3, 3: 1, 2: 3, 1: 4 }[t0]; else p.tight[j] = t0 === 2 ? 0 : 2;
      const now = cells(), d = [...new Set([...now.keys(), ...base.keys()])].filter((k) => now.get(k) !== base.get(k));
      tried++;
      if (d.length !== 1 || d[0] !== i + ',' + j) miss.push([i, j, k0, t0, d.length]);
      p.known[j] = k0; p.tight[j] = t0;
    }
    out.changed = { tried, miss };
    /* the sets: counts of each past by lane, and the meeting of two pasts, against a count bit by bit */
    const bits = (p) => { const s = atob(p.past), o = []; X.of.forEach((l, i) => { if ((s.charCodeAt(i >> 3) >> (i & 7)) & 1) o.push(i); }); return o; };
    const pins = L.flatMap((l, i) => l.pins.map((p, k) => ({ i, k, p, b: bits(p) })));
    out.sets = { pins: pins.length, bad: 0, top: 0, pairs: 0, off: 0, verdicts: {} };
    for (const c of pins) { const n = L.map(() => 0), t = L.map(() => -1); c.b.forEach((i) => { n[X.of[i]]++; t[X.of[i]] = Math.max(t[X.of[i]], X.ranks[i]); }); if (n.some((v, j) => v !== c.p.known[j])) out.sets.bad++; if (t.some((v, j) => v !== c.p.cut[j])) out.sets.top++; }
    for (let u = 0; u < 400; u++) {
      const a = pins[rnd(pins.length)], b = pins[rnd(pins.length)], s = new Set(b.b), both = a.b.filter((i) => s.has(i)).length, r = R.compare(a.i, a.p, b.i, b.p), inA = a.b.includes(b.p.bit), inB = s.has(a.p.bit);
      const want = a.i === b.i ? 'same' : inA || inB ? 'had' : a.b.some((i) => X.of[i] === b.i) || b.b.some((i) => X.of[i] === a.i) ? 'earlier' : both ? 'shared' : 'none';
      out.sets.pairs++; out.sets.verdicts[r.verdict] = (out.sets.verdicts[r.verdict] || 0) + 1;
      if (r.verdict !== want || r.sum !== both || r.only[0] !== a.b.length - both || r.only[1] !== b.b.length - both) out.sets.off++;
    }
    /* the picture of the chosen commit, and of two */
    const T3 = V.T3();
    V.choose(V.S.one, 'one'); T3.stage.settle();
    const P = (s) => { const [i, k] = s.split('.').map(Number); return L[i].pins[k]; };
    out.one = { drawn: T3.count(), want: { past: P(V.S.one).cut.filter((c) => c >= 0).length, ties: P(V.S.one).ties.length } };
    const other = L.findIndex((l) => l.id === 'entropy');
    V.choose(V.idOf(other, L[other].pins.length - 1), 'two'); T3.stage.settle();
    out.two = { drawn: T3.count().past, want: [V.S.one, V.S.two].map((s) => P(s).cut.filter((c) => c >= 0).length) };
    V.S.two = null; V.choose(V.S.one, 'one'); T3.stage.settle();
    V.openAgree();
    out.agree = { said: document.querySelector('#drawer h2').textContent, rows: document.querySelectorAll('#drawer .ag').length };
    return out;
  },

  /* the twin worlds: are the two faces equal on the glass, and are the insides different? */
  /* the papers: the drawn solid against its formula and against the count of Morse, the 24-cell in the middle of its edges, the cut, and the words */
  /* the landscape, measured from what is drawn: the height and the tone of every column, the pieces of land at five levels, the place of the sheet, and names that cover each other */
  islands() {
    const V = atlasView, A = Atlas, I = A.isle, X = ATLAS.islands, M = V.land.mesh.instanceMatrix.array, T = V.land.tone.array, UP = 48, NB = [[1, 0], [0, 1], [-1, 1], [-1, 0], [0, -1], [1, -1]], out = { n: V.land.mesh.count, levels: [] };
    const high = (k) => M[16 * k + 5], at = (k) => { const r = Math.round(M[16 * k + 14] / Math.sqrt(3)); return [Math.round(M[16 * k + 12] / 2 - r / 2), r]; }, place = new Map(I.cells.map((c, k) => [at(k).join(), k]));
    out.height = Math.max(...I.cells.map((c, k) => Math.abs(high(k) - Math.max(0.05, c.h * UP)))); out.places = place.size;
    V.choose(-1, true); V.S.who = 'all'; V.paint();
    out.tones = I.cells.reduce((o, c, k) => { const t = c.i < 0 ? 'ground' : T[k]; if (c.i < 0 && T[k] !== 7) o.wrong = (o.wrong || 0) + 1; o[t] = (o[t] || 0) + 1; return o; }, {});
    for (const t of [0.15, 0.2, 0.25, 0.35, 0.5, 0.8]) {
      V.level(t); const on = new Set(), seen = new Set(), own = []; I.cells.forEach((c, k) => { if (high(k) >= t * UP - 1e-4) on.add(k); });
      for (const s of on) { if (seen.has(s)) continue; seen.add(s); const st = [s], q = []; while (st.length) { const k = st.pop(), [x, z] = at(k); if (I.cells[k].i >= 0) q.push(I.cells[k].i); for (const [a, b] of NB) { const n = place.get([x + a, z + b].join()); if (n != null && on.has(n) && !seen.has(n)) { seen.add(n); st.push(n); } } } if (q.length > 1) own.push(q.sort((a, b) => a - b).join()); }
      const say = V.S.groups.map((g) => g.q.slice().sort((a, b) => a - b).join()); out.levels.push([t, own.length, say.length, own.sort().join('|') === say.sort().join('|'), V.stage.scene.children.some((m) => m.isMesh && !m.isInstancedMesh && Math.abs(m.position.y - t * UP - 0.02) < 1e-6)]);
    }
    /* a quote shows the claims that it backs, with the roles of the claims, and says that its own colour is a label */
    { const R = A.isle.R || ATLAS.records, at = new Map(R.map((r, i) => [r.id, i])); out.backs = Object.keys(X.claims).filter((_, i) => i % 9 === 0).map((id) => { V.choose(at.get(id), true); return [id, [...document.querySelectorAll('#label [data-claim]')].map((e) => e.dataset.claim), /AI reader gave it/.test(document.querySelector('#label').textContent)]; }); V.choose(at.get('R24-02'), true); out.put = (document.querySelector('#put') || {}).textContent || ''; V.choose(-1, true); }
    V.level(0.35); V.stage.settle(); V.stage.draw();
    const box = V.lab.items.filter((l) => l.alpha > 0).map((l) => { const [x, y] = V.stage.project(l.at), w = (l.w * l.size) / 2 + 5, h = l.size * 0.7; return [x - w, x + w, y - h, y + h]; });
    out.names = box.length; out.covered = box.reduce((s, a, i) => s + box.slice(i + 1).filter((b) => a[0] < b[1] && b[0] < a[1] && a[2] < b[3] && b[2] < a[3]).length, 0);
    const shown = new Set(); for (const o of ['O1', 'O2', 'O3', 'O4']) { V.S.who = 'ob:' + o; V.paint(); shown.add(o + ':' + I.cells.filter((c, k) => c.i >= 0 && T[k] !== 8).length); } out.questions = [...shown]; V.S.who = 'all'; V.paint();
    return out;
  },
  /* the block, measured from what is drawn: for every document how many bricks cross each layer, their widths and heights, what is solid and what is clear; and the differences, put together again */
  corrections() {
    const V = atlasView, A = Atlas, C = A.corr, M = V.crowd.mesh.instanceMatrix.array, out = { docs: {} }, at = (i) => ({ w: M[16 * i], h: M[16 * i + 5], d: M[16 * i + 10], x: M[16 * i + 12], y: M[16 * i + 13], z: M[16 * i + 14] });
    for (const d of C.docs) {
      V.S.who = 'all'; V.show(d); const L = V.S.L, B = L.bricks, r = { layers: [], wide: 0, tall: 0, kinds: {}, solid: 0, rows: L.rows, out: 0 };
      for (let e = 0; e <= d.last; e++) { V.S.level = e; V.put(); let n = 0; for (let i = 0; i < B.length; i++) { const q = at(i); if (!B[i].joint && q.y > -500 && Math.abs(q.y + q.h - (e + 1) * L.dy) < 1e-3) n++; } r.layers.push(n); }
      B.forEach((b, i) => { const q = at(i); r.kinds[b.kind] = (r.kinds[b.kind] || 0) + 1; if (!b.joint) { r.tall = Math.max(r.tall, Math.abs(q.h - (b.b - b.a) * L.dy), Math.abs(q.y - b.a * L.dy)); if (b.l.v[b.j].n * L.u > 0.35) r.wide = Math.max(r.wide, Math.abs(q.w / L.u - b.l.v[b.j].n)); } if (V.crowd.goal[i] === 1) r.solid++; if (Math.abs(q.x) + q.w / 2 > 102 || Math.abs(q.z) > L.Z / 2) r.out++; });
      /* no two passages stand in one place */
      const seats = new Map(); let same = 0; for (const l of d.lines) { const k = l.at[1].toFixed(3); for (const [a, b] of seats.get(k) || []) if (l.at[0] - l.at[2] / 2 < b - 1e-6 && a < l.at[0] + l.at[2] / 2 - 1e-6) same++; seats.set(k, [...(seats.get(k) || []), [l.at[0] - l.at[2] / 2, l.at[0] + l.at[2] / 2]]); } r.same = same; out.docs[d.short] = r;
    }
    let n = 0, bad = 0; for (const d of C.docs) for (const l of d.lines) for (let i = 1; i < l.v.length; i++) { const P = C.diff(l.v[i - 1].text, l.v[i].text); n++; if (P.filter(([k]) => k <= 0).map(([, t]) => t).join('') !== l.v[i - 1].text || P.filter(([k]) => k >= 0).map(([, t]) => t).join('') !== l.v[i].text) bad++; }
    V.show(C.byName.get('STATE')); return { ...out, diffs: n, bad };
  },
  papers() {
    const V = atlasView, A = Atlas, G = V.Grid, R = 62, rnd = (() => { let s = 7; return () => (s = (s * 16807) % 2147483647) / 2147483647; })(), out = {};
    const pts = Array.from({ length: 400 }, () => { const e = [0, 1, 2, 3].map(() => -Math.log(1 - rnd())), t = e.reduce((a, b) => a + b, 0); return e.map((v) => v / t); });
    out.same = Math.max(...pts.map((p) => Math.abs(A.gm(p).v - V.GM(...A.gmPlace(p))))); out.cloud = this.cloud(3000); out.box = this.box(); out.four = this.four(); out.chern = this.chern(); out.empty = V.lab.items.filter((t) => !(t.w > 0)).length;
    out.slope = Math.max(...pts.map((p) => { const v = A.gmPlace(p).map((x) => x * 0.9), g = V.SLOPE(...v), e = 1e-5; return Math.max(...[0, 1, 2].map((k) => { const a = v.slice(), b = v.slice(); a[k] += e; b[k] -= e; return Math.abs((V.GM(...a) - V.GM(...b)) / (2 * e) - g[k]); })); }));
    const levels = [0.03, 0.06, 0.086, 0.12, 0.2];
    out.off = 0; out.pieces = []; out.euler = [];
    for (const h of levels) {
      const s = V.solid(h);
      for (let i = 0; i < s.skin; i++) out.off = Math.max(out.off, Math.abs(V.GM(s.pos[3 * i] / R, s.pos[3 * i + 2] / R, s.pos[3 * i + 1] / R) - h));
      out.pieces.push(s.pieces);
      /* corners, edges, sides and cells of the grid that lie inside: their alternating sum */
      const M = G.W.length, low = (i) => G.W[i] <= h, E = new Set(), F = new Set(); let v = 0, c = 0;
      for (let i = 0; i < M; i++) v += low(i);
      for (let t = 0; t < G.tets.length; t += 4) { const k = [0, 1, 2, 3].map((d) => G.tets[t + d]).filter(low).sort((a, b) => a - b); for (let i = 0; i < k.length; i++) for (let j = i + 1; j < k.length; j++) { E.add(k[i] * M + k[j]); for (let l = j + 1; l < k.length; l++) F.add((k[i] * M + k[j]) * M + k[l]); } if (k.length === 4) c++; }
      out.euler.push(v - E.size + F.size - c);
    }
    out.middle = 0;
    for (const turn of [-1.2, 0, 0.35, 1.5]) ATLAS.papers.cell.edges.forEach(([a, b], i) => { const p = A.cellPlace(A.cellStates[i], turn), q = A.cellPlace(A.cellHidden[a], turn), r = A.cellPlace(A.cellHidden[b], turn); out.middle = Math.max(out.middle, ...[0, 1, 2].map((k) => Math.abs(p[k] - (q[k] + r[k]) / 2))); });
    out.weights = [0, 0.3, 0.5, 0.51, 1].every((L) => ['both', 'ask'].every((r) => A.cellStates.every((_, i) => { const w = A.cellWeights(i, L, r), m = Math.min(...w); return Math.abs(w.reduce((a, b) => a + b, 0) - 1) < 1e-12 && m < -1e-12 === (r === 'both' && L > 0.5); })));
    out.cut = []; out.lines = 0;
    for (const k of [0, 1, 2]) { V.S.party = k; V.S.h = 0.05; V.select('gauss', true); V.stage.settle(); const q = V.gauss.cap.geometry.attributes.position.array, ax = [0, 2, 1][k]; let flat = q.length > 900; for (let i = ax; i < q.length; i += 3) if (Math.abs(q[i]) > 1e-6) flat = false; out.cut.push([k, +(flat && V.gauss.cap.visible && V.gauss.body.material.clippingPlanes.length === 1)]); out.lines = Math.max(out.lines, V.gauss.used); }
    V.S.party = -1; V.select('all', true);
    out.honest = /agent-written/.test(document.querySelector('#flat').textContent) && /No human expert has reviewed them/.test(document.querySelector('#flat').textContent);
    return out;
  },
  results() {
    const A = Atlas, all = [...document.querySelectorAll('#body a[href]')], inside = all.map((a) => a.getAttribute('href')).filter((x) => x.startsWith('#'));
    return { ...atlasCounts(), dead: inside.filter((x) => !document.getElementById(x.slice(1))), records: [...document.querySelectorAll('.rid')].map((b) => b.textContent).filter((i) => !ATLAS.claims.records[i]), links: [...new Set(all.map((a) => a.getAttribute('href')).filter((x) => !x.startsWith('#') && !x.startsWith('http')))], review: document.querySelectorAll('.side').length, none: [...document.querySelectorAll('.stat:not(.Definition) .side')].filter((e) => /Review by a human expertNone yet/.test(e.textContent)).length, tested: [...document.querySelectorAll('.stat:not(.Definition) .side')].filter((e) => !/No test/.test(e.textContent)).length, boxes: this.boxes() };
  },
  /* Theorem 5 (c) and Theorem 9 at many random states of three single modes: with s = 1 the ellipsoid gives GM2, with s = 3/2 the third moment; the value divided by s * s does not fall
     while s grows, and it is never below one sixteenth of the sum */
  cloud(n) {
    let s = 7; const A = Atlas, r = () => ((s = (s * 48271) % 2147483647) / 2147483647), out = { n, gm: 0, three: 0, fall: 0, low: 9, thin: 9, off: 0, side: 0 };
    for (let i = 0; i < n; i++) {
      const w = [r(), r(), r(), r()].map((v) => -Math.log(1 - v * 0.999999)), t = w.reduce((a, b) => a + b, 0), p = w.map((v) => v / t), sum = A.gmSum(p), one = A.gmCloud(p, 1);
      out.gm = Math.max(out.gm, Math.abs(one.v - A.gm(p).v));
      const p3 = (3 * p.reduce((a, v) => a + v * v, 0) - 1) / 2, cubes = [1, 2, 3].map((k) => (p[0] + p[k]) ** 3 + (1 - p[0] - p[k]) ** 3).reduce((a, v) => a * v, 1), three = A.gmCloud(p, 1.5); out.three = Math.max(out.three, Math.abs(three.det - (p3 * p3) / cubes));
      let last = 0; for (const q of [0.2, 0.5, 0.8, 1, 1.2, 1.45]) { const m = A.gmCloud(p, q), v = m.v / (q * q), E = A.eig3(m.C); out.fall = Math.max(out.fall, last - v); last = v; out.low = Math.min(out.low, m.v - (q * q * sum) / 16); out.thin = Math.min(out.thin, ...E.l); out.off = Math.max(out.off, Math.abs(E.l[0] * E.l[1] * E.l[2] - m.det), ...[0, 1, 2].flatMap((a) => [0, 1, 2].map((b) => Math.abs([0, 1, 2].reduce((t2, k) => t2 + E.V[a][k] * E.l[k] * E.V[b][k], 0) - m.C[a][b])))); }
    }
    return out;
  },
  /* the insulator cut in three: every column of every picture against its share, its place on the square, and the three cuts against the parties */
  chern() {
    const V = atlasView, A = Atlas, I = ATLAS.insulator, L = I.side, out = { off: 0, places: 0, none: 0, n: 0, cuts: true, words: true, say: {} }, keep = [V.S.what, V.S.cut, V.S.m, V.S.id], at = (c, i) => { const m = c.mesh.instanceMatrix.array, k = i * 16; return { x: m[k + 12], y: m[k + 13], z: m[k + 14], w: m[k], h: m[k + 5] }; };
    V.select('chern', true); const cell = Math.abs(V.spot(L).x - V.spot(0).x);
    for (const cut of ['star', 'T']) for (const m of ['1', '1.65', '-1', '2.5']) for (const what of ['f', 'gm', 'tri']) {
      Object.assign(V.S, { cut, m, what, pin: -1 }); V.fill(); out.n++; const M = I.maps[`${cut}|${m}`], nu = Math.abs(m) < 2;
      for (let i = 0; i < L * L; i++) {
        const a = at(V.ins.light, i), b = at(V.ins.dark, i), t = -1.5 * Math.PI * M.tri[i], up = (what === 'f' ? (nu ? M.f[i] : 0) : what === 'gm' ? M.gm[i] / I.unit : Math.max(0, t)) * 1e-6, dn = (what === 'f' ? (nu ? M.g[i] : 0) : what === 'gm' ? 0 : Math.max(0, -t)) * 1e-6;
        out.off = Math.max(out.off, up * V.HIGH > 0.12 ? Math.abs(a.h / V.HIGH - up) : 0, b.w > 0.5 ? Math.abs(b.h / V.HIGH - dn) : dn * V.HIGH > 0.021 ? 9 : 0, a.h > 0.1201 && up * V.HIGH < 0.12 ? 9 : 0); if (what === 'f' && !nu && (a.h > 0.1201 || b.w > 0.5)) out.none++;
        out.places = Math.max(out.places, Math.abs(a.x / cell - (Math.floor(i / L) - (L - 1) / 2)), Math.abs(-a.z / cell - ((i % L) - (L - 1) / 2)), b.w > 0.5 ? Math.hypot(a.x - b.x, a.z - b.z) : 0);
      }
      if (what === 'f') out.say[`${cut}|${m}`] = document.querySelector('#pays').textContent;
      if (what === 'f' && !nu) out.words = out.words && /No such orbital|no such orbital/.test(document.querySelector('#what-say').textContent);
    }
    for (const kind of ['star', 'T']) { const C = A.chernCut(kind), who = (x, y) => I.cut[kind][Math.round((x * L) / 2 + (L - 1) / 2) * L + Math.round((y * L) / 2 + (L - 1) / 2)]; const sides = C.lines.map(([x, y]) => { const e = 1.6 / L / Math.hypot(x, y); return [who(x * 0.6 - y * e, y * 0.6 + x * e), who(x * 0.6 + y * e, y * 0.6 - x * e)]; }), mids = C.parties.map(([x, y]) => who(x, y)); if (sides.some(([a, b]) => a === b) || new Set(sides.map((p) => p.sort().join())).size !== 3 || mids.join('') !== '012') out.cuts = false; }
    { const g = document.querySelector('#chern3 [data-prices]'), dots = [...g.children].map((c) => [+c.getAttribute('cx'), +c.getAttribute('cy')]), L2 = document.querySelector('#chern3 [data-line=price]').getAttribute('d').slice(1).split('L').map((t) => t.split(/[ ,]/).map(Number));
      const on = (x) => { const i = Math.max(1, L2.findIndex((q) => q[0] >= x - 1e-9)), [a, b] = [L2[i - 1], L2[i]]; return a[1] + ((x - a[0]) / (b[0] - a[0] || 1)) * (b[1] - a[1]); };
      out.price = { frame: g.dataset.prices.split(',').map(Number), dots, below: dots.filter(([x, y]) => y > on(x) + 0.35).length }; }
    [V.S.what, V.S.cut, V.S.m] = keep; V.select(keep[3], true); return out;
  },
  /* one particle that four parties share: every point of the drawn surface has the chosen value, the slope used for the light is that of the value, no state is below zero, the edges are zero, and no
     state is above the even one. The values at some states, for an exact check by eight copies in Python */
  four() {
    const V = atlasView, A = Atlas, R = 62, rnd = (() => { let s = 11; return () => (s = (s * 16807) % 2147483647) / 2147483647; })(), val = (x, y, z) => A.share(A.gmState(x, y, z).map((v) => Math.max(0, v))), out = { off: 0, slope: 0, low: 9, high: -9, edge: 0, pieces: [], made: 0 };
    for (const h of [0.03, 0.12, 0.25, 0.4]) { const s = V.solid(-h, V.Less, V.LESS); for (let i = 0; i < s.skin; i++) out.off = Math.max(out.off, Math.abs(val(s.pos[3 * i] / R, s.pos[3 * i + 2] / R, s.pos[3 * i + 1] / R) - h)); out.pieces.push(s.pieces); out.made += s.skin; }
    for (let n = 0; n < 2000; n++) { const e = [0, 1, 2, 3].map(() => -Math.log(1 - rnd())), t = e.reduce((a, b) => a + b, 0), p = e.map((v) => v / t), v = A.share(p); out.low = Math.min(out.low, v); out.high = Math.max(out.high, v); if (n < 300) { const z = A.gmPlace(p).map((x) => 0.9 * x), g = V.LESS(...z), d = 1e-5; out.slope = Math.max(out.slope, ...[0, 1, 2].map((k) => { const a = z.slice(), b = z.slice(); a[k] += d; b[k] -= d; return Math.abs((val(...b) - val(...a)) / (2 * d) - g[k]); })); } const i = n % 4, j = (i + 1 + (n % 3)) % 4, q = [0, 0, 0, 0]; q[i] = p[0]; q[j] += 1 - p[0]; out.edge = Math.max(out.edge, Math.abs(A.share(q))); }
    out.some = [[1, 2, 3, 4], [1, 1, 1, 1], [5, 1, 1, 1], [2, 2, 2, 0], [7, 3, 0, 0]].map((w) => { const t = w.reduce((a, b) => a + b, 0); return [w, A.share(w.map((v) => v / t))]; }); out.top = A.SHARE_TOP;
    out.bars = [...document.querySelectorAll('#many [data-share]')].map((b) => [+b.dataset.share, +b.dataset.v]); return out;
  },
  /* the exhibit itself, for some states and some s: the matrix of the solid times its transpose is C, each dot lies on its side at the place that C says, and the two steps are as long as the correlations */
  box() {
    const V = atlasView, A = Atlas, R = 62, out = { shape: 0, dots: 0, steps: 0, n: 0 }, keep = [V.S.p, V.S.name, V.S.s], o = [0, 2, 1], at = (c, i) => { const m = c.mesh.instanceMatrix.array, k = i * 16; return { p: [m[k + 12], m[k + 13], m[k + 14]], len: Math.hypot(m[k + 4], m[k + 5], m[k + 6]) }; };
    for (const p of [[0.5, 0.5, 0, 0], [0, 1 / 3, 1 / 3, 1 / 3], [0.5, 0.25, 0.1875, 0.0625], [0.1, 0.2, 0.3, 0.4], [0.7, 0.1, 0.15, 0.05]]) for (const s of [0.25, 1, 1.35]) {
      V.S.p = p; V.S.s = s; V.placeBox(); const C = A.gmCloud(p, s).C, e = V.box.solid.matrix.elements, L = (i, j) => e[j * 4 + i]; out.n++;
      for (let i = 0; i < 3; i++) for (let j = 0; j < 3; j++) out.shape = Math.max(out.shape, Math.abs([0, 1, 2].reduce((t, k) => t + L(i, k) * L(j, k), 0) - C[o[i]][o[j]]));
      for (let i = 0; i < 3; i++) for (const x of [-1, 1]) { const n = 2 * i + (x + 1) / 2, q = at(V.box.dots, n).p, [j, k] = [0, 1, 2].filter((z) => z !== i); out.dots = Math.max(out.dots, ...[0, 1, 2].map((z) => Math.abs(q[o[z]] / R - x * C[i][z]))); [[0, j], [1, k]].forEach(([w, z]) => { out.steps = Math.max(out.steps, Math.abs(at(V.box.steps, 2 * n + w).len / R - Math.abs(C[i][z]))); }); }
    }
    [V.S.p, V.S.name, V.S.s] = keep; if (V.S.id === 'box') V.placeBox(); return out;
  },
  /* Figure 1 of the second paper, measured on the page: for each box the outline of the ellipsoid, the radius of the ball and the three dots, all in units of the ball */
  boxes() {
    return [...document.querySelectorAll('figure[data-figure="1"] [data-box]')].map((g) => { const e = g.querySelector('[data-solid]'), b = +g.querySelector('[data-ball]').getAttribute('r'), n = (k) => +e.getAttribute(k); return { c: e.dataset.solid.split(',').map(Number), rx: n('rx') / b, ry: n('ry') / b, turn: -parseFloat(e.getAttribute('transform').slice(7)), dots: [...g.querySelectorAll('[data-touch]')].map((d) => [(+d.getAttribute('cx') - n('cx')) / b, (n('cy') - +d.getAttribute('cy')) / b]) }; });
  },
  shares() {
    const V = atlasView, X = ATLAS.shares, A = Atlas, st = V.stage, out = { cases: {}, ask: 0, linear: 0, beads: [], solid: [], look: [], charts: {} }, near = (a, b) => Math.max(...a.map((v, i) => Math.abs(v - b[i])));
    /* same shape: the place of a mix is the mix of the places */
    for (let i = 0; i < 40; i++) { const p = X.rounds[i].path[0].slice(0, 4), q = X.rounds[63 - i].path[1].slice(0, 4), k = i / 39, mix = p.map((v, j) => v * k + q[j] * (1 - k)), a = A.sharePlace(mix), b = A.sharePlace(p).map((v, j) => v * k + A.sharePlace(q)[j] * (1 - k)); out.linear = Math.max(out.linear, near(a, b)); }
    /* the recipe in the page and the recipe in the tool give the same numbers */
    for (const r of X.single) { const m = A.shareAsk(r.weights); m.path.forEach((p, i) => { out.ask = Math.max(out.ask, near(p, r.path[i])); }); }
    const at = (crowd, i) => { const m = crowd.mesh.instanceMatrix.array, o = i * 16; return [m[o + 12], m[o + 13], m[o + 14]].map((v) => +v.toFixed(4)); };
    for (const key of ['rounds', 'single', 'levels/point', 'levels/knot', 'levels/edges', 'levels/all', 'rule', 'lot']) {
      const [id, set] = key.split('/');
      if (set) V.S.set = set;
      V.select(id, true);
      const m = V.cur(), runs = m.runs.filter((r) => !r.own);
      out.cases[key] = { runs: runs.length, points: runs.reduce((n, r) => n + r.path.length, 0), pressed: document.querySelector('#ex [aria-pressed="true"]').dataset.id, role: runs[0].role };
      for (const v of [310, 620, 880]) {
        V.scrub(v); st.settle();
        const d = V.S.at, want = m.seg.filter((s) => !m.runs[s.k].own && !m.runs[s.k].control && s.d1 <= d).length, got = m.seg.filter((s, i) => !m.runs[s.k].own && !m.runs[s.k].control && m.rods.goal[i] === 1 && m.cut[s.k] !== i).length;
        out.solid.push([key, v, want, got]);
        runs.forEach((r, k) => { if (k % 7 === 0 && m.beads.goal[k]) out.beads.push({ key, k, d, at: at(m.beads, k) }); });
      }
      V.scrub(1000);
    }
    /* a line between two complete rounds has no role; and on a walk inside the rounds a ball of the other role stands where each round ends */
    V.select('rounds', true); { const m = V.cur(); out.joins = [...new Set(m.seg.filter((s) => !m.runs[s.k].control).map((s) => m.rods.tone.array[m.seg.indexOf(s)]))]; }
    out.ends = ['point', 'knot', 'edges', 'all'].map((s) => { V.S.set = s; V.select('levels', true); const m = V.cur(), L = m.runs.map((r) => r.path[r.path.length - 1]); return [s, m.stops.mesh.count, L.length, Math.max(...L.map((p, i) => near(at(m.stops, i), A.sharePlace(p)))) < 2e-3, [...new Set(Array.from(m.stops.tone.array).slice(0, L.length))].join()]; }); V.S.set = 'all';
    /* the cloud of simulated runs at one place of the slider, and the edges of the bands by a plain count */
    V.select('lot', true); V.scrub(700); st.settle();
    { const m = V.cur(), k = A.lotMark(V.S.at), n = X.lots.start + X.lots.acts[k]; out.cloud = [m.cloud.mesh.count, X.lots.runs.filter((r, i) => { const a = r.slice(3 * k, 3 * k + 3).map((v) => v / n), p = A.sharePlace([...a, 1 - a[0] - a[1] - a[2]]); return near(at(m.cloud, i), p) < 2e-3; }).length]; }
    out.bands = Math.max(...X.lots.acts.flatMap((t, m) => [0, 1, 2].map((a) => { const v = X.lots.runs.map((r) => r[3 * m + a] / (X.lots.start + t)).sort((x, y) => x - y), pick = (q) => { const u = q * 999, i = Math.floor(u); return v[i] * (1 - u + i) + v[Math.min(999, i + 1)] * (u - i); }; return near(A.lotLevels[m][a], [0.05, 0.25, 0.5, 0.75, 0.95].map(pick)); })));
    V.scrub(1000);
    V.select('rule', true);
    document.querySelectorAll('#console svg [data-back]').forEach((g) => out.look.push([...g.querySelectorAll('[data-part]')].map((e) => +e.dataset.part)));
    /* nothing invented: the order of the runs in the file leaves the drawing the same */
    const col = (n) => A.css('--' + n), lines = (l) => [...A.shareCharts(l, { w: 640, h: 372, col, cols: 2, span: A.shareSpan(X.rounds) }).matchAll(/<path d="(M[^"]+)" stroke="[^"]+" stroke-width="[^"]+" stroke-linejoin/g)].map((m) => m[1]).sort().join('|'), R = A.shareRuns('rounds').slice(0, 40);
    out.same = lines(R) === lines(R.slice().reverse());
    V.S.set = 'all'; V.select('all', true); V.look('angle', true); st.settle();
    return out;
  },
  twins() {
    const V = atlasView, X = ATLAS.twins, [W, H, D] = V.box, st = V.stage, out = {};
    const shot = (k, spin, pitch) => { /* one box, straight in front of the eye, without perspective */
      V.turn(spin); V.S.view = '';
      st.rig.set({ yaw: 0, pitch, persp: 0, x: V.SIDE[k], y: -6, z: -D / 2, span: H + 34 });
      st.settle(); st.draw();
      const wide = spin ? 46 : -2, g = st.renderer.getContext(), r = st.renderer.getPixelRatio(), h = Math.round(st.h * r), w = Math.round(st.w * r), px = h / (H + 34), bw = Math.round((W + wide) * px), x0 = Math.round(w / 2 - bw / 2), b = new Uint8Array(bw * h * 4); /* the whole face, or the whole box */
      g.readPixels(x0, 0, bw, h, g.RGBA, g.UNSIGNED_BYTE, b);
      return b;
    };
    const diff = (a, b) => { let n = 0; for (let i = 0; i < a.length; i += 4) if (a[i] !== b[i] || a[i + 1] !== b[i + 1] || a[i + 2] !== b[i + 2]) n++; return n; };
    for (const id of Object.keys(X.pairs)) {
      V.select(id, true);
      const caps = V.cur().worlds.map((w) => w.cap), hide = () => { caps.forEach((c) => { c.alpha = 0; }); V.lab.touch(); }, two = (s, p) => { hide(); return diff(shot(0, s, p), shot(1, s, p)); };
      const o = (out[id] = { parts: V.cur().worlds.map((w) => w.inside), face: two(0, 0), turned: two(-1, 0.24), behind: two(2.6, 0.3), total: shot(0, 0, 0).length / 4, words: X.pairs[id].worlds.length, adds: [] });
      X.notes[id].adds.forEach((a, i) => { V.S.add = -1; V.choose(i); const said = document.querySelector('.ad .tx b').textContent; o.adds.push({ kind: a.kind, face: a.kind === 'reading' ? two(0, 0) : 0, gone: V.cur().worlds.map((w) => w.gone), said }); });
      V.choose(V.S.add);
    }
    V.select('O2', true); V.look('turned', true); st.settle();
    return out;
  }
};
