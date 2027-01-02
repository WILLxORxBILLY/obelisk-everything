/* Islands: the likeness of all quotes, their groups at a level, who had read whom, and the flat drawings. Agent-written. Data: data/islands.js, made by tools/islands.py */
(function () {
  'use strict';
  const A = window.Atlas, X = window.ATLAS.islands, f = (n) => +n.toFixed(2), R3 = Math.sqrt(3) / 2;
  if (!X) return;
  const N = X.role.length, cells = [], of = new Array(N), key = (q, r) => (q + 500) * 1000 + r + 500, at = new Map();
  for (let k = 0; k < X.cells.length; k += 4) { const c = { q: X.cells[k], r: X.cells[k + 1], h: X.cells[k + 2] / 1e4, i: X.cells[k + 3] }; c.x = c.q + c.r / 2; c.y = c.r * R3; c.k = cells.length; cells.push(c); at.set(key(c.q, c.r), c); if (c.i >= 0) of[c.i] = c; }
  const size = Math.max(...cells.map((c) => Math.hypot(c.x, c.y))) + 1;
  A.isle = { N, cells, of, size, at: (q, r) => at.get(key(q, r)), near: new Array(N) };
  /* the quote that each quote is most like: the other end of its strongest line in the tree */
  for (const [c, a, b] of X.edges) for (const [i, j] of [[a, b], [b, a]]) if (!A.isle.near[i]) A.isle.near[i] = { j, c: c / 1e4 };
  /* all groups of two or more at a level, the largest first. Each group: its quotes, and the lines of the tree that hold it together */
  A.isleGroups = function (t) {
    const up = Array.from({ length: N }, (_, i) => i), root = (i) => { while (up[i] !== i) i = up[i] = up[up[i]]; return i; }, used = [], lim = t * 1e4 - 1e-6;
    for (const e of X.edges) { if (e[0] < lim) break; used.push(e); up[root(e[1])] = root(e[2]); }
    const G = new Map();
    for (const e of used) { const r = root(e[1]); if (!G.has(r)) G.set(r, { q: new Set(), lines: [] }); const g = G.get(r); g.q.add(e[1]); g.q.add(e[2]); g.lines.push(e); }
    return [...G.values()].map((g) => ({ q: [...g.q], lines: g.lines })).sort((a, b) => b.q.length - a.q.length || a.q[0] - b.q[0]);
  };
  /* the words that weigh most in a group, all its quotes together */
  A.isleWords = function (q, n) { const s = new Map(); for (const i of q) { const t = X.top[i]; for (let k = 0; k < t.length; k += 2) s.set(t[k], (s.get(t[k]) || 0) + t[k + 1]); } return [...s].sort((a, b) => b[1] - a[1] || a[0] - b[0]).slice(0, n || 3).map((v) => X.words[v[0]]); };
  /* how the sources of two quotes stand to each other. lane: the lane of each quote */
  const OUTSIDE = new Set(['Drive notes', 'collected files', 'other']);                    /* not lanes: they have no history in git */
  A.isleTie = function (i, j) {
    const a = X.commit[i], b = X.commit[j];
    if (a < 0 || b < 0) return X.file[i] >= 0 && X.file[i] === X.file[j] ? 'file' : 'unknown';
    if (a === b) return 'same';
    if (X.lane[i] === X.lane[j]) return 'lane';
    return X.past[a][b] === '2' || X.past[b][a] === '2' ? 'had' : X.past[a][b] === '1' ? 'shared' : 'apart';
  };
  A.ISLE_TIE = { same: 'Both stand in one commit.', lane: 'Both are from one lane.', had: 'One lane had the other\u2019s text in its past. So this is no independent agreement.', shared: 'No record shows that one lane had the other\u2019s text. Both build on earlier text that they share.', file: 'Both stand in one file.', unknown: 'At least one of the two comes from a Drive note or a collected file. These have no history in git, so the record cannot tell who had whom.', apart: 'The two share no earlier text.' };
  /* quotes from two lanes in nearly the same words, and no record that one lane had read the other */
  A.isleCopies = (least) => X.edges.filter(([c, a, b]) => c >= least * 1e4 && A.isleTie(a, b) === 'shared').map(([c, a, b]) => ({ c: c / 1e4, a, b }));
  /* a group: from how many lanes, and in how many pairs one had the other's text. 'one' stands for pairs from one commit, one file or one lane */
  A.isleWho = function (q) {
    const n = { one: 0, had: 0, shared: 0, apart: 0, unknown: 0 }, lanes = new Set(q.map((i) => X.lanes[X.lane[i]]));
    for (let a = 0; a < q.length; a++) for (let b = a + 1; b < q.length; b++) { const k = A.isleTie(q[a], q[b]); n[k === 'same' || k === 'lane' || k === 'file' ? 'one' : k]++; }
    n.lanes = [...lanes].filter((l) => !OUTSIDE.has(l)).length; n.outside = lanes.size > n.lanes; n.pairs = n.had + n.shared + n.apart; return n;
  };
  A.isleWhoText = function (q) {
    const n = A.isleWho(q), s = [n.lanes ? `${n.lanes === 1 ? 'One lane' : n.lanes + ' lanes'}${n.outside ? ' and notes outside the lanes' : ''}.` : 'Notes outside the lanes.'];
    if (n.pairs === 1) s.push(n.had ? 'One of the two had the other\u2019s text in its past.' : 'No record shows that one had the other\u2019s text.');
    if (n.pairs > 1) s.push(`In ${n.had} of the ${n.pairs} pairs from different lanes, one had the other\u2019s text in its past.`);
    if (n.unknown) s.push(`For ${n.unknown}${n.pairs ? ' more' : ''} ${n.unknown === 1 ? 'pair' : 'pairs'} the record cannot tell.`);
    return s.join(' ');
  };
  A.isleFirst = (i) => (X.commit[i] < 0 ? 1e9 : X.before[X.commit[i]]);
  /* how many groups there are at each level, and how many quotes they hold */
  A.isleCurve = function (w, h, col, t, what) {
    const k = { groups: 1, quotes: 2, lanes: 3 }[what], C = X.curve, l = 42, r = w - 12, b = h - 24, top = 10, max = Math.max(...C.map((c) => c[k])), step = [50, 100, 500, 1000].find((s) => max / s <= 4) || 1000, x = (v) => l + ((v - 12) / 88) * (r - l), y = (v) => b - (v / max) * (b - top), S = [], T = (a, c, s, o) => `<text x="${f(a)}" y="${f(c)}" font-size="11" fill="${col((o && o.c) || 'ink-2')}"${o && o.a ? ` text-anchor="${o.a}"` : ''}${o && o.w ? ` font-weight="${o.w}"` : ''}>${s}</text>`;
    for (let v = 0; v <= max; v += step) S.push(`<path d="M${l} ${f(y(v))}H${r}" stroke="${col('line')}" stroke-width="1"/>`, T(l - 7, y(v) + 4, v.toLocaleString('en'), { a: 'end' }));
    for (const v of [20, 40, 60, 80, 100]) S.push(T(x(v), b + 16, (v / 100).toFixed(1), { a: 'middle' }));
    S.push(`<path data-curve="${what}" d="M${C.map((c) => f(x(c[0])) + ' ' + f(y(c[k]))).join('L')}" fill="none" stroke="${col('ink')}" stroke-width="1.8"/>`);
    if (t != null) { const c = C[Math.max(0, Math.min(C.length - 1, Math.round(t * 100) - 12))]; S.push(`<path d="M${f(x(t * 100))} ${top}V${b}" stroke="${col('ink-2')}" stroke-width="1" stroke-dasharray="2 3"/><circle cx="${f(x(c[0]))}" cy="${f(y(c[k]))}" r="4" fill="${col('ink')}"/>`); }
    return { svg: S.join(''), w, h, x, l, r };
  };
  /* the landscape from above. Tone: height. Dot: the role, if the reader gave one. A line round each group that the level leaves on land */
  /* the seven tones of the map for print: equal steps of likeness from 0.12 to 0.60, and the last one for all above */
  A.ISLE_TONES = ['#ececec', '#dedede', '#cdcdcd', '#b8b8b8', '#9d9d9d', '#7c7c7c', '#565656'];
  A.isleMap = function (w, col, t, o) {
    o = o || {};
    const k = w / 2 / size, rad = (k / Math.sqrt(3)) * 0.95, X0 = (c) => w / 2 + c.x * k, Y0 = (c) => w / 2 + c.y * k, hex = (c, s) => { const p = []; for (let i = 0; i < 6; i++) { const a = Math.PI / 6 + (i * Math.PI) / 3; p.push(f(X0(c) + s * Math.cos(a)) + ' ' + f(Y0(c) + s * Math.sin(a))); } return 'M' + p.join('L') + 'Z'; }, S = [], tones = 7, bin = Array.from({ length: tones }, () => []), low = o.low || A.ISLE_TONES;
    for (const c of cells) if (c.i >= 0) bin[Math.min(tones - 1, Math.max(0, Math.floor(((c.h - 0.12) / 0.48) * tones)))].push(c);
    bin.forEach((b, i) => S.push(`<path data-tone="${i}" data-n="${b.length}" d="${b.map((c) => hex(c, rad)).join('')}" fill="${low[i]}"/>`));
    A.isle.cells.filter((c) => c.i >= 0 && X.role[c.i] >= 0).forEach((c) => S.push(`<circle data-role="${X.roles[X.role[c.i]]}" cx="${f(X0(c))}" cy="${f(Y0(c))}" r="${f(rad * 0.46)}" fill="${col(X.roles[X.role[c.i]])}"/>`));
    /* the coast: each side of a land cell whose neighbour lies below the level */
    const NB = [[1, 0], [0, 1], [-1, 1], [-1, 0], [0, -1], [1, -1]], seg = [];
    for (const c of cells) if (c.h >= t) NB.forEach(([q, r], i) => { const n = A.isle.at(c.q + q, c.r + r); if (n && n.h >= t) return; const a = (i * Math.PI) / 3, s = k / Math.sqrt(3), p = [a - Math.PI / 6, a + Math.PI / 6].map((v) => f(X0(c) + s * Math.cos(v)) + ' ' + f(Y0(c) + s * Math.sin(v))); seg.push('M' + p.join('L')); });
    S.push(`<path data-coast="${t}" d="${seg.join('')}" fill="none" stroke="${col('ink')}" stroke-width="${o.coast || 1.1}" stroke-linecap="round"/>`);
    return { svg: S.join(''), w, h: w, X0, Y0, k };
  };
})();
