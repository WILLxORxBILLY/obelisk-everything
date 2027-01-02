/* All small worlds: the law of acts with exact numbers, and the flat drawings. Shared by the page and the poster. Agent-written. Data: data/worlds.js */
(function () {
  'use strict';
  const A = window.Atlas, X = window.ATLAS.worlds, f = (v) => (+v).toFixed(2);
  /* a place: two bits for each of three axes. 0 is silent. Two places are other if an odd number of axes has two that are awake and not the same. The sum is the exclusive or */
  const other = (A.worldOther = (u, v) => { let n = 0; for (let k = 0; k < 6; k += 2) { const a = (u >> k) & 3, b = (v >> k) & 3; if (a && b && a !== b) n++; } return n & 1; });
  A.worldAxes = (c) => [c & 3, (c >> 2) & 3, (c >> 4) & 3];
  /* the worlds, with names for the fields of the file */
  A.worlds = X.worlds.map(([n, mask, end, codes, fate, alone, same, again], i) => { const pairs = []; let b = 0; for (let x = 0; x < n; x++) for (let y = x + 1; y < n; y++) if ((mask >> b++) & 1) pairs.push([x, y]); return { i, id: `${n}-${mask}`, n, mask, pairs, end, codes, fate, alone, same, again }; });
  const fate = (w, law) => (law === 'again' ? w.again : w.fate);
  /* the questions. Two of them ask for the long run, so their answer depends on the law, and a law that ends has none */
  A.worldAsk = { one: (w) => w.pairs.length === 1, alone: (w) => w.alone === 1, equal: (w, law) => ['all/equal', 'tie/equal'].includes(fate(w, law)), swing: (w, law) => fate(w, law).endsWith('swing'), parts: (w) => X.ends[w.end].parts.length > 1 };
  A.worldAsks = (law) => X.asks.filter((a) => !['equal', 'swing'].includes(a.id) || law === 'once' || law === 'again').map((a) => ({ ...a, worlds: A.worlds.filter((w) => A.worldAsk[a.id](w, law)).length }));

  /* ------------------------------------------------------------------ the law. Numbers of things are whole numbers of any size */
  const key = (u, v) => (u < v ? u * 64 + v : v * 64 + u);
  /* law: once, again, meanings or first. Each is supplied. See tools/worlds.py, which has the same four */
  A.worldStart = (w, law) => { const cnt = new Map(); for (const c of w.codes) cnt.set(c, (cnt.get(c) || 0n) + 1n); return { law: law || 'once', cnt, done: new Map(), round: 0, acts: 0n, from: new Set(w.codes), first: new Map(cnt) }; };
  const copy = (s) => ({ ...s, cnt: new Map(s.cnt), done: new Map(s.done) });
  /* how many acts the law still owes to these two meanings. In repeat rounds: how many pairs of things there are, for each acts in every round */
  A.worldFree = (s, u, v) => { if (!other(u, v) || !s.cnt.has(u) || !s.cnt.has(v)) return 0n; const d = s.done.get(key(u, v)) || 0n, all = s.cnt.get(u) * s.cnt.get(v); return s.law === 'once' ? all - d : s.law === 'again' ? all : s.law === 'meanings' ? (d ? 0n : 1n) : (s.first.get(u) || 0n) * (s.first.get(v) || 0n) - d; };
  /* one act: two things that are other make one new thing, and its meaning is their sum */
  A.worldAct = (s, u, v) => { if (A.worldFree(s, u, v) <= 0n) return null; const t = copy(s), w = u ^ v; t.cnt.set(w, (t.cnt.get(w) || 0n) + 1n); t.done.set(key(u, v), (t.done.get(key(u, v)) || 0n) + 1n); t.acts += 1n; t.last = [[u, v, w, 1n]]; return t; };
  /* one round: every pair of things that is other and has not acted yet acts once, all at the same moment */
  A.worldRound = (s) => { const t = copy(s), P = [...s.cnt.keys()].sort((a, b) => a - b); t.last = []; for (let i = 0; i < P.length; i++) for (let j = i + 1; j < P.length; j++) { const u = P[i], v = P[j], d = A.worldFree(s, u, v); if (d > 0n) { const w = u ^ v; t.cnt.set(w, (t.cnt.get(w) || 0n) + d); t.done.set(key(u, v), (s.done.get(key(u, v)) || 0n) + d); t.acts += d; t.last.push([u, v, w, d]); } } t.round++; return t; };
  A.worldTotal = (s) => [...s.cnt.values()].reduce((a, b) => a + b, 0n);
  A.worldShare = (s, c, all) => (s.cnt.has(c) ? Number((s.cnt.get(c) << 60n) / (all || A.worldTotal(s))) / 2 ** 60 : 0);
  /* a whole number in words: in full up to a million, then as a power of ten */
  A.big = (n) => { const t = n.toString(); if (t.length < 7) return Number(n).toLocaleString('en-US'); const up = '\u2070\u00b9\u00b2\u00b3\u2074\u2075\u2076\u2077\u2078\u2079'; return `${t[0]}.${t.slice(1, 3)} \u00b7 10${[...String(t.length - 1)].map((d) => up[+d]).join('')}`; };

  /* does the law owe nothing any more? */
  A.worldEnded = (s) => { const P = [...s.cnt.keys()]; return s.law !== 'again' && P.every((u, i) => P.slice(i + 1).every((v) => A.worldFree(s, u, v) <= 0n)); };
  /* what the worlds of a group do in the long run, in a few words */
  A.worldDoes = (e, law) => { if (law === 'meanings') return e.parts.length > 1 ? 'it ends, and what comes is even in each part' : 'it ends, and what comes is even'; if (law === 'first') return 'it ends after one round'; const F = law === 'again' ? e.again : e.fates, n = (k) => F[k] || 0, L = [[n('all/equal') + n('tie/equal'), 'the shares even out after rounds'], [n('all/swing'), 'they swing for ever'], [n('one/equal') + n('one/swing'), 'one part leads'], [n('tie/swing'), 'the parts are alike, and each swings']].filter((x) => x[0]); return L.length === 1 ? L[0][1] : L.map(([k, t]) => `in ${k} ${t}`).join(', '); };
  /* the cube in parallel projection, with the shares as balls: the same geometry as on the page, for print */
  A.worldCube = (s, end, x, y, d, col) => {
    const E = X.ends[end], all = A.worldTotal(s), S = [], K = E.axes > 2 ? 4 : 1, J = E.axes > 1 ? 4 : 1, at = (a, b, c) => [x + (a - 1.5) * d + (K > 1 ? (c - 1.5) * d * 0.52 : 0), y - (b - (J > 1 ? 1.5 : 0)) * d - (K > 1 ? (c - 1.5) * d * 0.36 : 0)], L = [], line = (p, q) => L.push(`M${f(p[0])} ${f(p[1])}L${f(q[0])} ${f(q[1])}`);
    for (let c = 0; c < K; c += 3) { for (let b = 0; b < J; b++) line(at(0, b, c), at(3, b, c)); if (J > 1) for (let a = 0; a < 4; a++) line(at(a, 0, c), at(a, 3, c)); }
    if (K > 1) for (let a = 0; a < 4; a += 3) for (let b = 0; b < 4; b += 3) line(at(a, b, 0), at(a, b, 3));
    S.push(`<path d="${L.join('')}" stroke="${col('line-2')}" stroke-width="0.5" fill="none"/>`);
    for (let c = K - 1; c >= 0; c--) for (let b = 0; b < J; b++) for (let a = 0; a < 4; a++) { const k = a | (b << 2) | (c << 4), [u, v] = at(a, b, c); if (s.cnt.has(k)) S.push(`<circle data-ball="${k}" cx="${f(u)}" cy="${f(v)}" r="${f(d * 0.49 * Math.cbrt(A.worldShare(s, k, all)))}" fill="${s.from.has(k) ? '#4a4a4a' : '#fff'}" stroke="${col('ink-2')}" stroke-width="0.7"/>`); else if (E.places.includes(k)) S.push(`<circle cx="${f(u)}" cy="${f(v)}" r="1" fill="${col('ink-3')}"/>`); }
    return S.join('');
  };
  /* one bar for each meaning that can come. 1 is the equal share */
  A.worldBars = (s, end, x, y, w, hh, col, most) => { const P = X.ends[end].places, N = P.length, sum = A.worldTotal(s) - (s.cnt.get(0) || 0n), b = w / N, top = most || 2; return `<path d="M${f(x)} ${f(y)}h${f(w)}" stroke="${col('ink-2')}" stroke-width="0.7"/>${P.map((c, i) => { const v = Math.min(top, A.worldShare(s, c, sum) * N); return v ? `<rect data-share="${c}" x="${f(x + i * b + b * 0.12)}" y="${f(y - (v / top) * hh)}" width="${f(b * 0.76)}" height="${f((v / top) * hh)}" fill="${s.from.has(c) ? '#4a4a4a' : '#fff'}" stroke="${col('ink-2')}" stroke-width="0.5"/>` : ''; }).join('')}<path d="M${f(x)} ${f(y - hh / top)}h${f(w)}" stroke="${col('ink')}" stroke-width="0.7" stroke-dasharray="2.5 2.5"/>`; };

  /* ------------------------------------------------------------------ flat drawings */
  /* a world as a graph: its things on a circle, a stick between two that are other */
  A.worldSpots = (n, r) => Array.from({ length: n }, (_, i) => { const a = (n === 2 ? Math.PI : -Math.PI / 2) + (2 * Math.PI * i) / n; return [r * Math.cos(a), r * Math.sin(a)]; });
  A.worldGraph = (w, x, y, r, col, dot) => { const P = A.worldSpots(w.n, r), d = dot || r * 0.2; return `<path d="${w.pairs.map(([a, b]) => `M${f(x + P[a][0])} ${f(y + P[a][1])}L${f(x + P[b][0])} ${f(y + P[b][1])}`).join('')}" stroke="${col('ink-3')}" stroke-width="${f(Math.max(0.8, d * 0.42))}" fill="none"/>${P.map(([a, b], i) => (w.codes[i] ? `<circle cx="${f(x + a)}" cy="${f(y + b)}" r="${f(d)}" fill="${col('ink')}"/>` : `<circle cx="${f(x + a)}" cy="${f(y + b)}" r="${f(d * 0.8)}" fill="${col('surface')}" stroke="${col('ink-2')}" stroke-width="${f(d * 0.4)}"/>`)).join('')}`; };
  /* the places where worlds end, drawn slanted: across the first axis, up the second, back the third */
  A.worldPlaces = (end, x, y, s, col) => {
    const E = X.ends[end], S = [], on = new Set(E.places), at = (a, b, c) => [x + (a - (E.axes > 0 ? 1.5 : 0)) * s + (E.axes > 2 ? (c - 1.5) * s * 0.52 : 0), y - (b - (E.axes > 1 ? 1.5 : 0)) * s - (E.axes > 2 ? (c - 1.5) * s * 0.36 : 0)], K = E.axes > 2 ? 4 : 1, J = E.axes > 1 ? 4 : 1, line = (p, q) => `M${f(p[0])} ${f(p[1])}L${f(q[0])} ${f(q[1])}`, L = [];
    for (let c = 0; c < K; c++) { for (let b = 0; b < J; b++) L.push(line(at(0, b, c), at(3, b, c))); if (J > 1) for (let a = 0; a < 4; a++) L.push(line(at(a, 0, c), at(a, 3, c))); }
    if (K > 1) for (let a = 0; a < 4; a += 3) for (let b = 0; b < 4; b += 3) L.push(line(at(a, b, 0), at(a, b, 3)));
    S.push(`<path d="${L.join('')}" stroke="${col('line-2')}" stroke-width="0.6" fill="none"/>`);
    for (let c = K - 1; c >= 0; c--) for (let b = 0; b < J; b++) for (let a = 0; a < 4; a++) { const k = a | (b << 2) | (c << 4), [u, v] = at(a, b, c); if (on.has(k)) S.push(`<circle data-place="${k}" cx="${f(u)}" cy="${f(v)}" r="${f(s * (K > 1 ? 0.17 : 0.24))}" fill="${col('ink')}"/>`); else if (!k) S.push(`<circle cx="${f(u)}" cy="${f(v)}" r="${f(s * (K > 1 ? 0.13 : 0.18))}" fill="${col('surface')}" stroke="${col('ink-2')}" stroke-width="1.1"/>`); }
    return S.join('');
  };
  A.worldSize = (end, s) => { const a = X.ends[end].axes; return [s * (3 + 0.6 + (a > 2 ? 1.56 : 0)), s * ((a > 1 ? 3 : 0) + 0.6 + (a > 2 ? 1.08 : 0))]; };
})();
