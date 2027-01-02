/* Papers: the amount GM2 on the tetrahedron of states and its contour lines, the 24-cell in its plane of largest symmetry, the ladder of visibilities,
   and the two Bell tables. Vector drawings for the page and for the print plate. Agent-written. Data: data/papers.js from tools/papers.py. */
(function () {
  'use strict';
  const A = window.Atlas, X = (window.ATLAS || {}).papers, f = (n) => +n.toFixed(2);
  if (!X) return;
  const font = "'Inter Atlas', Inter, system-ui, sans-serif";
  A.PAPER_PARTS = ['all', 'gauss', 'cell', 'bell'];
  const T = (x, y, s, size, col, o) => { o = o || {}; return `<text x="${f(x)}" y="${f(y)}" font-size="${size}"${o.w ? ` font-weight="${o.w}"` : ''}${o.a ? ` text-anchor="${o.a}"` : ''}${o.r ? ` transform="rotate(${o.r} ${f(x)} ${f(y)})"` : ''}${o.halo ? ` stroke="${col('surface')}" stroke-width="3.4" stroke-linejoin="round" paint-order="stroke"` : ''} fill="${col(o.c || 'ink-2')}">${A.esc(s)}</text>`; };

  /* ---------------------------------------------------------------- three single modes: a state is four probabilities p0..p3 */
  A.gm = function (p) {
    const s = p[0] * p[0] + p[1] * p[1] + p[2] * p[2] + p[3] * p[3], Z = s * s + 16 * p[0] * p[1] * p[2] * p[3], E = [1, 2, 3].map((i) => (p[0] + p[i]) ** 2 + (1 - p[0] - p[i]) ** 2);
    return { v: Math.max(0, -0.5 * Math.log(Z / (E[0] * E[1] * E[2]))), Z, E };
  };
  /* the place of a state: for each party, how much more often it is empty than filled. The four states with certain contents are the corners */
  A.gmPlace = (p) => [p[0] + p[1] - p[2] - p[3], p[0] + p[2] - p[1] - p[3], p[0] + p[3] - p[1] - p[2]];
  A.gmState = (a, b, c) => [(1 + a + b + c) / 4, (1 + a - b - c) / 4, (1 - a + b - c) / 4, (1 - a - b + c) / 4];
  A.GM_TOP = 0.5 * Math.log(125 / 81);
  A.GM_PASS = [0.5 * Math.log(4 - 2 * Math.SQRT2), 0.5 * Math.log((1 + Math.SQRT2) / 2)];

  /* contour lines through small triangles. Two neighbours share the numbers of their common side, so the pieces join into lines without gaps */
  A.contours = function (M, h) {
    const near = new Map(), at = new Map(), cut = (i, j) => { const k = i < j ? i + '-' + j : j + '-' + i; if (!at.has(k)) { const t = (h - M.v[i]) / (M.v[j] - M.v[i]); at.set(k, [M.p[i][0] + t * (M.p[j][0] - M.p[i][0]), M.p[i][1] + t * (M.p[j][1] - M.p[i][1])]); near.set(k, []); } return k; };
    for (const [a, b, c] of M.t) {
      const e = [[a, b], [b, c], [c, a]].filter(([i, j]) => M.v[i] < h !== M.v[j] < h).map(([i, j]) => cut(i, j));
      if (e.length === 2) { near.get(e[0]).push(e[1]); near.get(e[1]).push(e[0]); }
    }
    const seen = new Set(), out = [], walk = (k) => { const l = [k]; seen.add(k); for (;;) { const n = near.get(l[l.length - 1]).find((q) => !seen.has(q)); if (!n) break; seen.add(n); l.push(n); } return l; };
    for (const pass of [1, 2]) for (const [k, n] of near) if (!seen.has(k) && (pass === 2 || n.length === 1)) { const l = walk(k); out.push({ closed: l.length > 2 && near.get(l[l.length - 1]).includes(k), pts: l.map((q) => at.get(q)) }); }
    return out;
  };
  const line = (c) => c.pts.map((q, i) => (i ? 'L' : 'M') + f(q[0]) + ' ' + f(q[1])).join('') + (c.closed ? 'z' : '');
  /* the grid on a face (one particle, or one hole: it is in A, in B or in C), and on a square (one party is maximally mixed) */
  const faceGrid = (n, P) => { const p = [], v = [], t = [], id = (i, j) => (i * (2 * n + 3 - i)) / 2 + j; for (let i = 0; i <= n; i++) for (let j = 0; j <= n - i; j++) { const a = i / n, b = j / n, c = 1 - a - b; p.push([0, 1].map((k) => a * P[0][k] + b * P[1][k] + c * P[2][k])); v.push(A.gm([0, a, b, c]).v); if (i + j < n) { t.push([id(i, j), id(i + 1, j), id(i, j + 1)]); if (i + j < n - 1) t.push([id(i + 1, j), id(i + 1, j + 1), id(i, j + 1)]); } } return { p, v, t }; };
  A.squareGrid = (n, put) => { const p = [], v = [], t = [], id = (i, j) => i * (n + 1) + j; for (let i = 0; i <= n; i++) for (let j = 0; j <= n; j++) { const b = (i - j) / n, c = (i + j) / n - 1; p.push(put(b, c)); v.push(A.gm(A.gmState(0, b, c)).v); if (i < n && j < n) { const d = (i + j) % 2; t.push(...(d ? [[id(i, j), id(i + 1, j), id(i, j + 1)], [id(i + 1, j), id(i + 1, j + 1), id(i, j + 1)]] : [[id(i, j), id(i + 1, j), id(i + 1, j + 1)], [id(i, j), id(i + 1, j + 1), id(i, j + 1)]])); } } return { p, v, t }; };
  A.GM_STEPS = [0.02, 0.04, 0.06, 0.08, 0.1, 0.12, 0.14, 0.16, 0.18, 0.2];
  const draw = (M, col, heavy) => A.GM_STEPS.map((h) => `<path data-level="${h}" d="${A.contours(M, h).map(line).join('')}" fill="none" stroke="${col('ink-2')}" stroke-width="0.9"/>`).join('') + (heavy || []).map((h) => `<path data-level="${h.toFixed(4)}" d="${A.contours(M, h).map(line).join('')}" fill="none" stroke="${col('ink')}" stroke-width="1.7"/>`).join('');
  const dot = (x, y, r, col) => `<circle cx="${f(x)}" cy="${f(y)}" r="${r}" fill="${col('ink')}"/>`, ring = (x, y, r, col) => `<circle cx="${f(x)}" cy="${f(y)}" r="${r}" fill="${col('surface')}" stroke="${col('ink')}" stroke-width="1.8"/>`;

  A.gmFace = function (w, col, size) {
    const s = size || 11, m = 30, L = w - 2 * m, H = (L * Math.sqrt(3)) / 2, P = [[m + L / 2, 20], [m, 20 + H], [m + L, 20 + H]], M = faceGrid(72, P), c = [m + L / 2, 20 + (2 * H) / 3];
    const g = `<path d="M${P.map((q) => q.map(f).join(' ')).join('L')}z" fill="${col('surface')}" stroke="${col('ink')}" stroke-width="2.6" stroke-linejoin="round"/>${draw(M, col)}${ring(...c, 3.6, col)}` + T(P[0][0], 12, 'in A', s, col, { a: 'middle' }) + T(P[1][0] - 4, P[1][1] + 16, 'in B', s, col) + T(P[2][0] + 4, P[2][1] + 16, 'in C', s, col, { a: 'end' }) + T(c[0], c[1] - 8, A.GM_TOP.toFixed(3), s, col, { a: 'middle', c: 'ink', w: 600, halo: 1 });
    return { svg: g, w, h: H + 42, lines: A.GM_STEPS.length };
  };
  A.gmSquare = function (w, col, size) {
    const s = size || 11, r = (w - 74) / 2, cx = w / 2, cy = r + 22, M = A.squareGrid(72, (b, c) => [cx + b * r, cy - c * r]), at = (b, c) => [cx + b * r, cy - c * r], P = [at(0, 1), at(1, 0), at(0, -1), at(-1, 0)], e = Math.sqrt(Math.SQRT2 - 1);
    const g = `<path d="M${P.map((q) => q.map(f).join(' ')).join('L')}z" fill="${col('surface')}" stroke="${col('derived')}" stroke-width="2.2" stroke-linejoin="round"/>${draw(M, col, [A.GM_PASS[1]])}` + [...P, at(0, 0)].map((q) => dot(...q, 3.6, col)).join('') + [[0, e], [0, -e], [e, 0], [-e, 0]].map(([b, c]) => { const q = at(b, c); return `<path d="M${f(q[0] - 3.4)} ${f(q[1] - 3.4)}l6.8 6.8m0 -6.8l-6.8 6.8" stroke="${col('ink')}" stroke-width="1.5"/>`; }).join('')
      + T(cx, cy - r - 9, 'A paired with B, C empty', s, col, { a: 'middle' }) + T(cx, cy + r + 18, 'A paired with B, C filled', s, col, { a: 'middle' }) + T(cx + r + 9, cy, 'A with C, B empty', s, col, { a: 'middle', r: 90 }) + T(cx - r - 9, cy, 'A with C, B filled', s, col, { a: 'middle', r: -90 });
    return { svg: g, w, h: 2 * r + 48 };
  };
  /* from the centre to a corner, to the middle of an edge and to the middle of a face: across, the distance as in the solid picture */
  A.GM_WAYS = [{ id: 'face', name: 'to the middle of a face', end: [-1 / 3, -1 / 3, -1 / 3] }, { id: 'edge', name: 'to the middle of an edge', end: [0, 0, 1] }, { id: 'corner', name: 'to a corner', end: [1, 1, 1] }];
  A.gmWays = function (o) {
    const { w, h, col } = o, s = o.size || 11, l = 40, r = 14, t = 12, b = 34, X0 = Math.sqrt(3), x = (v) => l + (v / X0) * (w - l - r), y = (v) => t + (1 - v / 0.24) * (h - t - b), S = [];
    for (const v of [0, 0.05, 0.1, 0.15, 0.2]) S.push(`<path d="M${l} ${f(y(v))}H${w - r}" stroke="${col('line')}" stroke-width="1"/>`, T(l - 7, y(v) + 4, v.toFixed(2), s, col, { a: 'end' }));
    if (o.level != null) S.push(`<path data-now="1" d="M${l} ${f(y(o.level))}H${w - r}" stroke="${col('ink')}" stroke-width="1.2" stroke-dasharray="1 4" stroke-linecap="round"/>`);
    for (const q of A.GM_WAYS) {
      const d = Math.hypot(...q.end), n = 90, pt = Array.from({ length: n + 1 }, (_, i) => { const k = i / n; return [x(d * k), y(A.gm(A.gmState(...q.end.map((v) => v * k))).v)]; });
      S.push(`<path data-way="${q.id}" d="${line({ pts: pt })}" fill="none" stroke="${col('ink')}" stroke-width="2"/>`);
      const e = pt[n]; S.push(q.id === 'face' ? ring(...e, 3.4, col) + T(e[0] + 9, e[1] + 4, `${q.name}: ${A.GM_TOP.toFixed(4)}`, s, col, { c: 'ink', halo: 1 }) : dot(...e, 3.2, col));
    }
    const pass = [[Math.sqrt(3) * (Math.SQRT2 - 1), A.GM_PASS[0]], [Math.sqrt(Math.SQRT2 - 1), A.GM_PASS[1]]];
    pass.forEach(([d, v], i) => { const px = x(d), py = y(v); S.push(`<path d="M${f(px - 3.6)} ${f(py - 3.6)}l7.2 7.2m0 -7.2l-7.2 7.2" stroke="${col('ink')}" stroke-width="1.6"/>`, T(i ? px + 4 : x(1.02), i ? py - 9 : y(0.0705), `${A.GM_WAYS[i ? 1 : 2].name}, ${i ? 'saddle' : 'pass'} at ${v.toFixed(4)}`, s, col, { c: 'ink', halo: 1 })); });
    S.push(dot(x(0), y(0), 3.6, col), T(l, h - 6, 'centre', s, col), T(w - r, h - 6, 'distance from the centre', s, col, { a: 'end' }));
    return S.join('');
  };

  /* ---------------------------------------------------------------- the 24-cell. Four directions in which the eight hidden states lie: plus and minus each one.
     In the first plane their corners are a regular octagon, and all 24 states are apart. The other two directions give depth, and the fourth */
  const C = X.cell, q2 = Math.SQRT1_2, F4 = [[q2, q2, 0, 0], [q2, -q2, 0, 0], [0, 0, q2, q2], [0, 0, q2, -q2]];
  A.cellPlace = (v, turn) => { const c = F4.map((g) => g.reduce((s, k, i) => s + k * v[i], 0)), on = (fn, m) => c.reduce((s, k, i) => s + k * fn((m * i * Math.PI) / 4), 0) * q2, z = on(Math.cos, 3), w = on(Math.sin, 3), t = turn || 0; return [on(Math.cos, 1), on(Math.sin, 1), z * Math.cos(t) + w * Math.sin(t)]; };
  A.cellHidden = C.hidden; A.cellStates = C.states.map((v) => v.map((k) => k / 2));
  /* the weights of the eight hidden states when state i is prepared with visibility L. 'both' rules: (1 + 2 L v.w) / 8. Only the rule for questions: half and half on the two ends, and noise spread evenly */
  A.cellWeights = (i, L, rule) => C.side[i].map((s) => (rule === 'both' ? (1 + 2 * L * s) / 8 : L * (s > 0 ? 0.5 : 0) + (1 - L) / 8));
  A.cellFlat = function (w, col, o) {
    o = o || {};
    const r = w / 2 - 20, cx = w / 2, cy = w / 2, at = (v) => { const p = A.cellPlace(v); return [cx + p[0] * r, cy - p[1] * r]; }, S = [], H = C.hidden.map(at), i = o.state == null ? -1 : o.state;
    C.edges.forEach(([a, b], k) => S.push(`<path data-edge="${k}" d="M${f(H[a][0])} ${f(H[a][1])}L${f(H[b][0])} ${f(H[b][1])}" stroke="${col(k === i ? 'ink' : 'line-2')}" stroke-width="${k === i ? 2.4 : 1.1}"/>`));
    H.forEach((p, k) => S.push(`<circle data-hidden="${k}" cx="${f(p[0])}" cy="${f(p[1])}" r="9" fill="${col('ink')}"/>`));
    A.cellStates.forEach((v, k) => { const p = at(v); S.push(`<circle data-state="${k}" cx="${f(p[0])}" cy="${f(p[1])}" r="${k === i ? 5.4 : 4.2}" fill="${col('surface')}" stroke="${col('ink')}" stroke-width="1.7"/>`); });
    return { svg: S.join(''), w, h: w };
  };
  A.ladder = function (o) {
    const { w, col } = o, s = o.size || 11.5, row = o.row || 42, l = 2, x = (v) => l + v * (w - l - 46), S = [], n = X.ladder.length, H = n * row + 22;
    for (const v of [0, 0.25, 0.5, 0.75, 1]) S.push(`<path d="M${f(x(v))} 4V${n * row + 2}" stroke="${col('line')}" stroke-width="1"/>`, T(x(v), H - 4, v, s - 0.5, col, { a: v ? (v === 1 ? 'end' : 'middle') : 'start' }));
    if (o.now != null) S.push(`<path data-now="1" d="M${f(x(o.now))} 4V${n * row + 2}" stroke="${col('ink')}" stroke-width="1.5"/>`);
    X.ladder.forEach((q, i) => { const v = q.value[0] / q.value[1], y = i * row; S.push(T(l, y + 14, q.name, s, col, { c: 'ink', halo: 1 }), `<rect data-rung="${q.value.join('/')}" x="${l}" y="${y + 20}" width="${f(x(v) - l)}" height="10" rx="0" fill="${col('derived')}"/>`, T(x(v) + 7, y + 29.5, q.value[1] === 1 ? '1' : q.value.join('/'), s, col, { c: 'ink', w: 640, halo: 1 })); });
    return { svg: S.join(''), w, h: H };
  };

  /* ---------------------------------------------------------------- the Bell tables: one cell for each pair of Pauli matrices. The area of a square is the probability */
  A.BELL_LAWS = { same: 'Two equal copies', conjugate: 'The second copy conjugated' };
  const P4 = ['I', 'X', 'Y', 'Z'], bits = { I: '00', X: '10', Y: '11', Z: '01' };
  A.bellCell = (law, a, b) => { const L = X.bell.laws[law], u = bits[a], v = bits[b], i = X.bell.labels.indexOf(u[0] + v[0] + u[1] + v[1]); return { i, v: L.values[i], p: L.values[i][0] / L.values[i][1], barred: L.allowed.some((r) => !r[i]) }; };
  A.bellTable = function (law, w, col, size) {
    const s = size || 11, l = 26, t = 24, c = (w - l) / 4, k = (c - 20) * 2, S = []; // the largest probability that occurs is 1/4, and its square fills the cell
    P4.forEach((a, i) => { S.push(T(l + (i + 0.5) * c, 15, a, s + 1, col, { a: 'middle', c: 'ink', w: 600 }), T(13, t + (i + 0.5) * c + 4, a, s + 1, col, { a: 'middle', c: 'ink', w: 600 })); });
    for (let i = 0; i <= 4; i++) S.push(`<path d="M${l} ${f(t + i * c)}H${w}M${f(l + i * c)} ${t}V${f(t + 4 * c)}" stroke="${col('line-2')}" stroke-width="1"/>`);
    P4.forEach((a, i) => P4.forEach((b, j) => {
      const q = A.bellCell(law, a, b), x = l + (j + 0.5) * c, y = t + (i + 0.5) * c - 6, d = k * Math.sqrt(q.p);
      if (q.p) S.push(`<rect data-cell="${a}${b}" x="${f(x - d / 2)}" y="${f(y - d / 2)}" width="${f(d)}" height="${f(d)}" fill="${col('ink-2')}"/>`);
      if (q.barred) S.push(`<path data-barred="${a}${b}" d="M${f(x - 7)} ${f(y - 7)}l14 14m0 -14l-14 14" stroke="${col('ink-3')}" stroke-width="1.5"/>`);
      S.push(T(x, t + (i + 1) * c - 5, q.p ? q.v.join('/') : '0', s - 1.6, col, { a: 'middle' }));
    }));
    return { svg: S.join(''), w, h: t + 4 * c + 2, seen: X.bell.laws[law].support.reduce((a, b) => a + b, 0) };
  };
  /* four steps from 'published before' to 'new as far as checked': a place on a line, no colour */
  A.KNOWN = Object.keys(X.known);
  A.knownMark = (k, x, y, col, d) => { const g = d || 12; return A.KNOWN.map((q, i) => `<circle cx="${f(x + i * g)}" cy="${f(y)}" r="3.6" fill="${q === k ? col('ink') : col('surface')}" stroke="${col(q === k ? 'ink' : 'line-2')}" stroke-width="1.2"/>`).join(''); };
  A.paperFont = font;
})();
