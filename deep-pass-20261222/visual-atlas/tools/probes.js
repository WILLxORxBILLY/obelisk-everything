/* Questions that tools/render.mjs asks each page from inside, for tools/check.py. Agent-written. Loaded only by the checks, never by a page. */
window.PROBES = {
  /* does the claim plate obey the encoding contract? The three tests of algebraic visualization design */
  claims() {
    const A = Atlas, C = ATLAS.claims, L = ATLAS.claimsLayout.screen, out = { quotes: null };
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
    for (const n of C.nodes.filter((n) => n.id !== 'Q' && n.id !== 'Q-join')) for (const o of [{ status: roles[(roles.indexOf(n.status) + 1 + Math.floor(rnd() * 5)) % 6] }, { recheck: n.recheck === 'none' ? 'part' : 'none' }, { changes: (n.changes || 0) + 1 }]) { if (o.status === n.status) continue; tried++; const d = diff(node(n.id, o)); if (!(d.length === 1 && d[0] === 'n ' + n.id)) miss.push([n.id, JSON.stringify(o), d.length]); }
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
      return out;
    })();
  },

  /* every exhibit: what is drawn, and whether what it says is what the algebra says */
  algebra() {
    const V = atlasView, E = ATLAS.algebra.exhibits, out = { stats: {}, parts: {} };
    for (const id of ['ring', 'band', 'turns', 'cross', 'cover']) { V.select(id, true); V.stage.settle(); out.stats[id] = V.stage.stats(); out.parts[id] = V.made[id].count(); }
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
    V.select('band', true);
    out.band = [0, 1].map((b) => [0, 6, 12].map((k) => V.made.band.test.at(b, k)[0]));
    V.select('cover', true);
    V.stage.settle();
    return out;
  }
};
