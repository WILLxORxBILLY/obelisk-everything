/* Papers: the amount GM2 on the tetrahedron of states and its contour lines, the 24-cell in its plane of largest symmetry, the ladder of visibilities,
   and the two Bell tables. Vector drawings for the page and for the print plate. Agent-written. Data: data/papers.js from tools/papers.py. */
(function () {
  'use strict';
  const A = window.Atlas, X = (window.ATLAS || {}).papers, f = (n) => +n.toFixed(2);
  if (!X) return;
  const font = "'Inter Atlas', Inter, system-ui, sans-serif";
  A.PAPER_PARTS = ['all', 'gauss', 'cell', 'bell'];
  const T = (x, y, s, size, col, o) => { o = o || {}; return `<text x="${f(x)}" y="${f(y)}" font-size="${size}"${o.w ? ` font-weight="${o.w}"` : ''}${o.a ? ` text-anchor="${o.a}"` : ''}${o.r ? ` transform="rotate(${o.r} ${f(x)} ${f(y)})"` : ''}${o.halo ? ` stroke="${col(o.halo === 1 ? 'surface' : o.halo)}" stroke-width="3.4" stroke-linejoin="round" paint-order="stroke"` : ''} fill="${col(o.c || 'ink-2')}">${A.esc(s)}</text>`; };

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
      const e = pt[n]; S.push(q.id === 'face' ? ring(...e, 3.4, col) + T(e[0] + 9, e[1] + 4, `${o.small ? 'to a face' : q.name}: ${A.GM_TOP.toFixed(4)}`, s, col, { c: 'ink', halo: o.small ? 'page' : 1 }) : dot(...e, 3.2, col));
    }
    const pass = [[Math.sqrt(3) * (Math.SQRT2 - 1), A.GM_PASS[0]], [Math.sqrt(Math.SQRT2 - 1), A.GM_PASS[1]]];
    pass.forEach(([d, v], i) => { const px = x(d), py = y(v); S.push(`<path d="M${f(px - 3.6)} ${f(py - 3.6)}l7.2 7.2m0 -7.2l-7.2 7.2" stroke="${col('ink')}" stroke-width="1.6"/>`, T(i ? px + 4 : o.small ? w - 1 : x(1.02), i ? py - 9 : y(0.0705), o.small ? `to ${i ? 'an edge' : 'a corner'}: ${v.toFixed(4)}` : `${A.GM_WAYS[i ? 1 : 2].name}, ${i ? 'saddle' : 'pass'} at ${v.toFixed(4)}`, s, col, { c: 'ink', halo: o.small ? 'page' : 1, a: !i && o.small ? 'end' : 'start' })); });
    S.push(dot(x(0), y(0), 3.6, col), T(l, h - 6, 'centre', s, col), T(w - r, h - 6, 'distance from the centre', s, col, { a: 'end' }));
    return S.join('');
  };

  /* Figure 1 of GAUSSIAN.md. For a party with one mode each block is the mean of points, one for each eigenvalue of h. Three panels on one scale, for the three sides of (2).
     Data: ATLAS.gaussian.picture, exact fractions from tools/gaussian.py */
  /* the blocks on A for eigenvalues u with weights p: the means of y, of 1/y, of G and of its square, and the three sides of (2) */
  A.gmChain = (P) => {
    const sum = (fn) => P.reduce((t, q) => t + q.p * fn(q.u), 0), n = (z) => z[0] * z[0] + z[1] * z[1], d = (u) => 1 + u * u, one = sum((u) => u), two = sum((u) => u * u);
    const m = { O: [sum((u) => (1 - u * u) / d(u)), sum((u) => (2 * u) / d(u))], y: [1, -one], inverse: [sum((u) => 1 / d(u)), sum((u) => u / d(u))] }, squares = [1 + two, sum((u) => 1 / d(u))];
    const q = (1 + n(m.O)) / 2, second = n(m.y) / squares[0], third = n(m.inverse) / squares[1], parts = [second / q, third / q, squares[0] * squares[1]].map((v) => Math.log(v) / 2);
    /* the bound of Theorem 2 (a), one sixteenth of the three squares, for these numbers */
    const floor = (sum((u) => u ** 4) - two * two + sum((u) => (u - one) ** 2 * (1 - u * u)) + (1 - two) * (two - one * one)) / 8;
    return { P, m, squares, q, second, third, parts, amount: Math.log(Math.sqrt(n(m.y) * n(m.inverse)) / q), floor };
  };
  A.gmMeans = function (w, col, size, points) {
    const v = (q) => q[0] / q[1], s = size || 11, pw = w / 3, k = Math.min((pw - 58) / 1.06, 150), top = 34, y0 = top + 1.04 * k, S = [], H = y0 + 1.04 * k + 30, len = (z) => Math.hypot(...z), C = A.gmChain(points || window.ATLAS.gaussian.picture.points.map(([u, p]) => ({ u: v(u), p: v(p) }))), n3 = (x) => x.toFixed(3);
    const panel = (i, title, pts, name, fn, sum) => {
      const x0 = i * pw + 24, at = (z) => [x0 + z[0] * k, y0 - z[1] * k], m = at(C.m[name]);
      S.push(T(i * pw + 8, 13, title, s + 0.6, col, { c: 'ink', w: 640 }), `<path d="M${f(x0)} ${f(y0)}H${f(x0 + 1.06 * k)}" stroke="${col('line-2')}" stroke-width="1"/>`, T(x0 - 9, y0 + 4, '0', s - 0.6, col, { a: 'middle' }), `<path data-place="${i}" d="${line({ pts: pts.map(at) })}" fill="none" stroke="${col('ink-3')}" stroke-width="1.3"/>`);
      for (const q of C.P) { const z = at(fn(q.u)); S.push(`<circle data-point="${name}" cx="${f(z[0])}" cy="${f(z[1])}" r="${f(11 * Math.sqrt(q.p))}" fill="${col('ink-3')}" stroke="${col('surface')}" stroke-width="1"/>`); }
      S.push(`<path data-length="${name}" d="M${f(x0)} ${f(y0)}L${f(m[0])} ${f(m[1])}" stroke="${col('ink')}" stroke-width="2"/>`, dot(...m, 4.2, col), T(i * pw + 8, H - 6, sum, s, col, { c: 'ink' }));
    };
    const arc = (r, c) => Array.from({ length: 61 }, (_, i) => { const t = (Math.PI / 2) * (i / 30 - 1); return [c + r * Math.cos(t), r * Math.sin(t)]; }), d = (u) => 1 + u * u;
    panel(0, 'O, on half a circle', arc(1, 0), 'O', (u) => [(1 - u * u) / d(u), (2 * u) / d(u)], `q = \u00bd(1 + ${n3(len(C.m.O))}\u00b2) = ${n3(C.q)}`);
    panel(1, 'y, on a line', [[1, -1], [1, 1]], 'y', (u) => [1, -u], `q \u2264 ${n3(len(C.m.y))}\u00b2/${n3(C.squares[0])} = ${n3(C.second)}`);
    panel(2, '1/y, on a circle', arc(0.5, 0.5), 'inverse', (u) => [1 / d(u), u / d(u)], `q \u2264 ${n3(len(C.m.inverse))}\u00b2/${n3(C.squares[1])} = ${n3(C.third)}`);
    return { svg: S.join(''), w, h: H, amount: C.amount, chain: C };
  };
  /* the amount as a bar of three parts, on a line from its least to its largest value, with the bound of Theorem 2 below it */
  A.gmScale = function (w, C, col, wide) {
    const l = 14, r = w - 14, at = (v) => l + (Math.max(0, Math.min(A.GM_TOP, v)) / A.GM_TOP) * (r - l), n3 = (x) => Math.abs(x).toFixed(3), S = [`<path d="M${l} 13H${r}M${l} 4V22M${r} 4V22" stroke="${col('ink-3')}" stroke-width="1.3" fill="none"/>`], x = at(C.floor), fill = ['ink', 'ink-3', 'surface'], say = [`\u00bd log(${n3(C.second)}/${n3(C.q)})`, `\u00bd log(${n3(C.third)}/${n3(C.q)})`, `\u00bd log(${n3(C.squares[0])} \u00d7 ${n3(C.squares[1])})`];
    let sum = 0;
    C.parts.forEach((v, i) => { const a = at(sum), b = at((sum += Math.max(0, v))); S.push(`<rect data-part="${i}" data-v="${v.toFixed(9)}" x="${f(a)}" y="6" width="${f(b - a)}" height="14" fill="${col(fill[i])}" stroke="${col('ink')}" stroke-width="${b - a > 0.5 ? 1 : 0}"/>`); });
    if (C.floor > 5e-4) S.push(`<path data-floor="${C.floor.toFixed(9)}" d="M${f(x)} 24V33" stroke="${col('ink')}" stroke-width="1.6"/>`, T(x + (x > w - 190 ? 4 : -4), 46, `at least ${C.floor.toFixed(3)}: Theorem 2`, 11, col, { a: x > w - 190 ? 'end' : 'start' }));
    S.push(T(l, 64, '0: built from pairs', 11, col), T(r, 64, `at most ${A.GM_TOP.toFixed(4)}: half of log(125/81)`, 11, col, { a: 'end' }));
    say.forEach((t, i) => { const X0 = wide ? l + i * ((r - l) / 3) : l, Y0 = wide ? 88 : 86 + i * 17; S.push(`<rect x="${f(X0)}" y="${Y0 - 9.5}" width="11" height="11" fill="${col(fill[i])}" stroke="${col('ink')}" stroke-width="1"/>`, T(X0 + 18, Y0, `${n3(C.parts[i])} = ${t}`, 11, col, { c: 'ink' })); });
    return { svg: S.join(''), w, h: wide ? 96 : 128, label: `GM2 is ${C.amount.toFixed(4)}. The bar has three parts: ${C.parts.map(n3).join(', ')}. Theorem 2 says at least ${C.floor.toFixed(4)}, and the largest value is ${A.GM_TOP.toFixed(4)}.` };
  };
  /* the sum of the squares of the three products of correlations, for three single modes: 32 times the sum over the six pairs of (p_i - p_j)^2 p_k p_l */
  A.gmSum = (p) => { let s = 0; for (let i = 0; i < 4; i++) for (let j = 0; j < i; j++) { const [k, l] = [0, 1, 2, 3].filter((q) => q !== i && q !== j); s += (p[i] - p[j]) ** 2 * p[k] * p[l]; } return 32 * s; };
  A.GM_LINES = { low: 1 / 16, seen: 0.2660206861, high: (8 + 9 * Math.log(9 / 8)) / 12 };
  const FAN = 36, fanGrid = []; for (let a = FAN; a >= 0; a--) for (let b = Math.min(a, FAN - a); b >= 0; b--) for (let c = Math.min(b, FAN - a - b); c >= 0; c--) { const d = FAN - a - b - c; if (d >= 0 && d <= c) fanGrid.push([a, b, c, d]); }
  const family = (al) => { const e = (1 - al) / 4; return [1 - 3 * e, e, e, e]; };
  /* the sum across, the amount up. One point for each state of three single modes on a grid, with all orders of the four numbers once. Every state of every size lies between the two straight lines */
  A.gmFan = function (w, h, col, o) {
    o = o || {}; const s = o.size || 11, l = 40, r = 12, t = 14, b = 36, X0 = 1.25, Y0 = 0.235, x = (v) => l + (v / X0) * (w - l - r), y = (v) => h - b - (v / Y0) * (h - t - b), S = [], K = A.GM_LINES, ray = (k) => { const e = Math.min(X0, Y0 / k); return `M${f(x(0))} ${f(y(0))}L${f(x(e))} ${f(y(k * e))}`; };
    for (const v of [0, 0.05, 0.1, 0.15, 0.2]) S.push(`<path d="M${l} ${f(y(v))}H${w - r}" stroke="${col('line')}" stroke-width="1"/>`, T(l - 7, y(v) + 4, v.toFixed(2), s, col, { a: 'end' }));
    for (const v of [0, 0.5, 1]) S.push(T(x(v), h - b + 15, String(v), s, col, { a: 'middle' }));
    S.push(`<g data-fan="${[x(0), y(0), x(1) - x(0), y(0) - y(1)].map((v) => v.toFixed(5)).join(',')}">`, ...fanGrid.map((g) => { const p = g.map((v) => v / FAN); return `<circle data-p="${g.join(',')}" cx="${f(x(A.gmSum(p)))}" cy="${f(y(A.gm(p).v))}" r="1.25" fill="${col('ink-3')}"/>`; }), '</g>');
    S.push(`<path data-line="low" d="${ray(K.low)}" stroke="${col('ink')}" stroke-width="1.3"/>`, `<path data-line="high" d="${ray(K.high)}" stroke="${col('ink')}" stroke-width="1.3"/>`, `<path data-line="seen" d="${ray(K.seen)}" stroke="${col('ink')}" stroke-width="1.1" stroke-dasharray="4 4"/>`);
    S.push(`<path data-family="1" d="${line({ pts: Array.from({ length: 241 }, (_, i) => { const p = family(1 - (i / 240) * (4 / 3)); return [x(A.gmSum(p)), y(A.gm(p).v)]; }) })}" fill="none" stroke="${col('ink')}" stroke-width="2.2"/>`);
    /* large systems lie there too: the critical ring, whose limit is known from conformal field theory */
    const R = X.ring, sq = (cx, cy, a) => `<rect ${a}x="${f(cx - 2.7)}" y="${f(cy - 2.7)}" width="5.4" height="5.4" fill="${col('ink')}" stroke="${col(o.page ? 'surface' : 'page')}" stroke-width="0.9"/>`; S.push(...R.map(([m, s, g]) => sq(x(s), y(g), `data-ring="${m}" `)), sq(x(0.4), y(0.0105), ''), T(x(0.4) + 9, y(0.0105) + 4, `critical ring, 3 to ${3 * R[R.length - 1][0]} modes`, s, col, { c: 'ink' }));
    const u = o.page ? 'the sum' : '\u03a3'; S.push(T(x(1.24), y(K.low * 1.24) + 25, `${u} / 16`, s, col, { a: 'end', c: 'ink' }), T(x(0.32), y(0.222), `0.755 \u00d7 ${u}`, s, col, { c: 'ink' }), T(x(0.905), y(0.222), `0.266 \u00d7 ${u}`, s, col, { c: 'ink' }));
    if (o.now) S.push(ring(x(o.now[0]), y(o.now[1]), 4.6, col));
    S.push(T(w - r, h - 5, o.page ? 'sum of the squares of three products of correlations' : 'the sum \u03a3', s, col, { a: 'end' }), T(l - 7, 10, 'GM2', s, col, { a: 'end' }));
    return { svg: S.join(''), w, h, n: fanGrid.length, rings: R.length };
  };
  /* the quotient of the two in the family of part (c): from the middle of a face over the centre to a corner */
  A.gmQuotient = function (w, h, col, size) {
    const s = size || 11, l = 40, r = 14, t = 24, b = 36, Y0 = 0.3, x = (a) => l + ((a + 1 / 3) / (4 / 3)) * (w - l - r), y = (v) => h - b - (v / Y0) * (h - t - b), S = [], K = A.GM_LINES, q = (a) => { const p = family(a); return A.gm(p).v / A.gmSum(p); }, top = 0.16946762;
    for (const v of [0, 0.1, 0.2, 0.3]) S.push(`<path d="M${l} ${f(y(v))}H${w - r}" stroke="${col('line')}" stroke-width="1"/>`, T(l - 7, y(v) + 4, v.toFixed(1), s, col, { a: 'end' }));
    S.push(`<path data-line="low" d="M${l} ${f(y(K.low))}H${w - r}" stroke="${col('ink')}" stroke-width="1.3"/>`, `<path data-line="seen" d="M${l} ${f(y(K.seen))}H${w - r}" stroke="${col('ink')}" stroke-width="1.1" stroke-dasharray="4 4"/>`);
    const A0 = []; for (let i = 0; i <= 200; i++) { let a = -1 / 3 + (i / 200) * (4 / 3); if (Math.abs(a) < 1e-4) a = 1e-4; if (a > 0.999) a = 0.999; A0.push([x(a), y(q(a))]); }
    S.push(`<path data-family="1" d="${line({ pts: A0 })}" fill="none" stroke="${col('ink')}" stroke-width="2.2"/>`, ring(x(top), y(q(top)), 3.4, col), T(x(top), y(q(top)) - 9, q(top).toFixed(5), s, col, { a: 'middle', c: 'ink' }), T(l + 8, y(K.low) + 15, 'one sixteenth', s, col, { c: 'ink' }));
    S.push(T(x(-1 / 3), h - b + 15, 'face', s, col), T(x(0), h - b + 15, 'centre', s, col, { a: 'middle' }), T(x(1), h - b + 15, 'corner', s, col, { a: 'end' }), T(w - r, h - 5, 'the local parity \u03b1, from \u22121/3 to 1', s, col, { a: 'end' }), T(l, 10, 'GM2 divided by \u03a3', s, col));
    return { svg: S.join(''), w, h };
  };
  /* the figures of GAUSSIAN.md, by number: what is drawn, and what it says in words */
  A.gmFigures = {
    1: (col) => { const d = A.gmMeans(735, col, 11.5), b = A.gmScale(735, d.chain, col, 1); return { w: 735, h: d.h + 14 + b.h, svg: `${d.svg}<g transform="translate(0 ${f(d.h + 14)})">${b.svg}</g>`, label: 'Three panels in the complex plane. In each, three grey points lie on a curve, and a black line runs from 0 to their mean. The first number is 0.785. It is at most 0.858 and at most 0.861. Below: ' + b.label }; },
    2: (col) => { const a = A.gmFace(228, col, 11.4), b = A.gmSquare(252, col, 11), c = { w: 252, h: 236, svg: A.gmWays({ w: 252, h: 236, col, size: 11, small: 1 }) }, H = 262; return { w: 735, h: H, svg: `<g transform="translate(0 ${f((H - a.h) / 2)})">${a.svg}</g><g transform="translate(226 ${f((H - b.h) / 2)})">${b.svg}</g><g transform="translate(483 ${f((H - c.h) / 2)})">${c.svg}</g>`, label: 'Left: contour lines on a triangle, zero on the sides and largest in the middle. Middle: contour lines on a square, zero in the centre and in the corners. Right: the amount along three straight ways from the centre, two of them over a saddle.' }; },
    3: (col) => { const a = A.gmFan(400, 300, col, { size: 11.4 }), b = A.gmQuotient(310, 300, col, 11.4); return { w: 735, h: 300, svg: `${a.svg}<g transform="translate(425 0)">${b.svg}</g>`, label: `Left: ${a.n} grey points between two straight lines through zero, a thick curve that begins and returns at zero, and ${a.rings} squares for the critical ring that come to rest at 0.087. Right: a curve that rises from 0.183 over 0.25 to 0.266 and falls to one sixteenth.` }; },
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
