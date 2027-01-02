/* Papers: the amount GM2 on the tetrahedron of states and its contour lines, the 24-cell in its plane of largest symmetry, the ladder of visibilities,
   and the two Bell tables. Vector drawings for the page and for the print plate. Agent-written. Data: data/papers.js from tools/papers.py. */
(function () {
  'use strict';
  const A = window.Atlas, X = (window.ATLAS || {}).papers, X2 = () => window.ATLAS.gaussian, f = (n) => +n.toFixed(2);
  if (!X) return;
  const font = "'Inter Atlas', Inter, system-ui, sans-serif";
  A.PAPER_PARTS = ['all', 'gauss', 'box', 'four', 'chern', 'cell', 'bell'];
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

  /* ---------------------------------------------------------------- a ball and an ellipsoid in one box: Theorem 5 (c) of GAUSSIAN.md, and Theorem 9 for other numbers s.
     C holds the correlations of three ordinary random numbers, one for each party, for the state with the probabilities p: the numbers with the covariance 1 - (s / 2) S S, where S holds the
     correlations between the parties. With s = 1 the quotient of the volumes of ball and ellipsoid is GM2 (four copies of the state), with s = 3/2 it belongs to p3 (three copies).
     The ellipsoid is the set of all x with <x, C^-1 x> at most 1. Its volume is sqrt(det C) times that of the ball */
  A.gmCloud = function (p, s) {
    s = s == null ? 1 : s;
    const r = p.map(Math.sqrt), [a, b, c] = [[1, 2, 3], [2, 1, 3], [3, 1, 2]].map(([i, j, k]) => ({ u: r[j] * r[k] - r[0] * r[i], v: r[j] * r[k] + r[0] * r[i] })), d = A.gm(p).E.map((e) => 1 - s * (1 - e)), m = (x, y, i, j) => (2 * s * x.u * y.v) / Math.sqrt(d[i] * d[j]);
    const AB = m(a, b, 0, 1), BC = m(b, c, 1, 2), CA = m(c, a, 2, 0), det = Math.max(0, 1 - AB * AB - BC * BC - CA * CA + 2 * AB * BC * CA);
    return { AB, BC, CA, det, C: [[1, AB, CA], [AB, 1, BC], [CA, BC, 1]], part: Math.sqrt(det), v: -0.5 * Math.log(det) };
  };
  /* eigenvalues and eigenvectors (the columns of V) of a symmetric 3 x 3 matrix, by Jacobi's rotations */
  A.eig3 = function (M) {
    const a = M.map((r) => r.slice()), V = [[1, 0, 0], [0, 1, 0], [0, 0, 1]];
    for (let n = 0; n < 24; n++) for (const [i, j] of [[0, 1], [0, 2], [1, 2]]) {
      if (Math.abs(a[i][j]) < 1e-15) continue;
      const q = (a[j][j] - a[i][i]) / (2 * a[i][j]), t = (q >= 0 ? 1 : -1) / (Math.abs(q) + Math.sqrt(q * q + 1)), c = 1 / Math.sqrt(t * t + 1), e = t * c;
      for (let k = 0; k < 3; k++) { const x = a[k][i], y = a[k][j]; a[k][i] = c * x - e * y; a[k][j] = e * x + c * y; }
      for (let k = 0; k < 3; k++) { const x = a[i][k], y = a[j][k]; a[i][k] = c * x - e * y; a[j][k] = e * x + c * y; const z = V[k][i], w = V[k][j]; V[k][i] = c * z - e * w; V[k][j] = e * z + c * w; }
    }
    return { l: [0, 1, 2].map((i) => Math.max(0, a[i][i])), V };
  };
  /* the box, seen from the left and from above: party A to the right, party B towards the reader, party C up. Hidden edges are thin. On each of the three sides in sight: a ring in its middle, where the ball
     touches it, and a dot where the ellipsoid touches it. The two steps from the ring to the dot are the correlations with the two other parties */
  A.gmBox = function (w, col, p, o) {
    o = o || {};
    const yaw = -0.52, pitch = 0.34, [c, d, e, g] = [Math.cos(yaw), Math.sin(yaw), Math.cos(pitch), Math.sin(pitch)], near = [d, c, g].map(Math.sign), R = [c, -d, 0], U = [-d * g, -c * g, e], eye = [d * e, c * e, g], dot3 = (a, b) => a[0] * b[0] + a[1] * b[1] + a[2] * b[2];
    const K = A.gmCloud(p, o.s), k = (w - 34) / (2 * (c + Math.abs(d))), H = 2 * k * (e + (c + Math.abs(d)) * g), cx = w / 2, cy = 10 + H / 2, at = (v) => [cx + k * dot3(R, v), cy - k * dot3(U, v)], pt = (v) => at(v).map(f).join(' '), S = [], Q = K.C, on = (v) => Q.map((r) => dot3(r, v)), s = o.size || 11;
    const edges = (hidden) => { for (let i = 0; i < 3; i++) for (const a of [-1, 1]) for (const b of [-1, 1]) { const u = [0, 0, 0], v = [0, 0, 0], [x, y] = [0, 1, 2].filter((q) => q !== i); if ((a !== near[x] && b !== near[y]) !== hidden) continue; u[i] = -1; v[i] = 1; u[x] = v[x] = a; u[y] = v[y] = b; S.push(`<path data-edge="${hidden ? 'hidden' : 'seen'}" d="M${pt(u)}L${pt(v)}" stroke="${col(hidden ? 'line-2' : 'ink-3')}" stroke-width="${hidden ? 0.9 : 1.3}"/>`); } };
    edges(true);
    /* the outline of the ellipsoid is the ellipse of the 2 x 2 matrix that C becomes in this direction */
    const a = dot3(R, on(R)), b = dot3(U, on(U)), m = dot3(R, on(U)), mid = (a + b) / 2, rad = Math.hypot((a - b) / 2, m), turn = (Math.atan2(2 * m, a - b) / 2) * (180 / Math.PI);
    S.push(`<ellipse data-solid="${[K.AB, K.BC, K.CA].map((v) => v.toFixed(6)).join(',')}" cx="${f(cx)}" cy="${f(cy)}" rx="${(k * Math.sqrt(mid + rad)).toFixed(4)}" ry="${(k * Math.sqrt(Math.max(0, mid - rad))).toFixed(4)}" transform="rotate(${(-turn).toFixed(4)} ${f(cx)} ${f(cy)})" fill="${col('line-2')}" stroke="${col('ink')}" stroke-width="1.5"/>`);
    /* its three main sections, as far as they are in sight */
    const E = A.eig3(Q), ax = (i) => [0, 1, 2].map((q) => E.V[q][i]);
    for (const [i, j] of [[0, 1], [1, 2], [2, 0]]) { const u = ax(i), v = ax(j), li = Math.sqrt(E.l[i]), lj = Math.sqrt(E.l[j]); if (li * lj < 1e-6) continue; let path = '', pen = false; for (let n = 0; n <= 120; n++) { const t = (n / 120) * 2 * Math.PI, x = [0, 1, 2].map((q) => li * Math.cos(t) * u[q] + lj * Math.sin(t) * v[q]), nrm = [0, 1, 2].map((q) => (Math.cos(t) / li) * u[q] + (Math.sin(t) / lj) * v[q]); if (dot3(nrm, eye) >= 0) { path += (pen ? 'L' : 'M') + pt(x); pen = true; } else pen = false; } S.push(`<path data-section="1" d="${path}" fill="none" stroke="${col('ink-3')}" stroke-width="0.8"/>`); }
    S.push(`<circle data-ball="1" cx="${f(cx)}" cy="${f(cy)}" r="${f(k)}" fill="none" stroke="${col('ink')}" stroke-width="0.9"/>`);
    edges(false);
    for (let i = 0; i < 3; i++) { const [x, y] = [0, 1, 2].filter((q) => q !== i), m0 = [0, 0, 0], m1 = [0, 0, 0], t = [0, 0, 0]; m0[i] = m1[i] = t[i] = near[i]; m1[x] = t[x] = near[i] * Q[i][x]; t[y] = near[i] * Q[i][y]; const z = at(t), r0 = at(m0); S.push(`<path data-steps="${'ABC'[i]}" d="M${pt(m0)}L${pt(m1)}L${pt(t)}" fill="none" stroke="${col('ink')}" stroke-width="1.2"/>`, `<circle cx="${f(r0[0])}" cy="${f(r0[1])}" r="2.6" fill="${col('surface')}" stroke="${col('ink')}" stroke-width="1.1"/>`, `<circle data-touch="${'ABC'[i]}" cx="${z[0].toFixed(3)}" cy="${z[1].toFixed(3)}" r="3.4" fill="${col('ink')}"/>`); }
    const lA = at([0, 1, -1]), lB = at([-1, 0, -1]), lC = at([1, 1, 0]); S.push(T(lA[0] + 3, lA[1] + 15, 'A', s, col, { a: 'middle', c: 'ink' }), T(lB[0] - 9, lB[1] + 12, 'B', s, col, { a: 'middle', c: 'ink' }), T(lC[0] + 9, lC[1] + 4, 'C', s, col, { a: 'middle', c: 'ink' }));
    return { svg: S.join(''), w, h: H + 30, K, k };
  };
  /* ---------------------------------------------------------------- one particle that q parties share: Theorem 10 of GAUSSIAN.md. p holds the probabilities to find it with each party.
     The value is the Renyi-2 multi-entropy minus one half of the sum of the Renyi-2 entropies of the parties */
  A.share = (p) => 0.5 * p.reduce((t, v) => t + Math.log(v * v + (1 - v) * (1 - v)), 0) - Math.log(p.reduce((t, v) => t + v * v, 0));
  A.SHARE_TOP = A.share([0.25, 0.25, 0.25, 0.25]);
  /* the same if the particle is spread evenly over q parties, for q from 2 to 12: one bar each */
  A.shareBars = function (w, h, col, size, limit) {
    const s = size || 11, l = 34, r = 8, t = 16, b = 34, Q = [2, 3, 4, 5, 6, 7, 8, 9, 10, 11, 12], V = Q.map((q) => A.share(Array(q).fill(1 / q))), Y0 = 1.6, y = (v) => h - b - (v / Y0) * (h - t - b), bw = (w - l - r) / Q.length, S = [];
    for (const v of [0, 0.5, 1, 1.5]) S.push(`<path d="M${l} ${f(y(v))}H${w - r}" stroke="${col('line')}" stroke-width="1"/>`, T(l - 6, y(v) + 4, v.toFixed(1), s, col, { a: 'end' }));
    Q.forEach((q, i) => { const x = l + i * bw + bw * 0.18, k = bw * 0.64; S.push(`<rect data-share="${q}" data-v="${V[i].toFixed(9)}" x="${f(x)}" y="${f(y(V[i]))}" width="${f(k)}" height="${f(Math.max(0, y(0) - y(V[i])))}" fill="${col('ink-2')}"/>`, T(x + k / 2, h - b + 15, String(q), s, col, { a: 'middle' }), T(x + k / 2, y(V[i]) - 5, V[i].toFixed(2), s - 0.5, col, { a: 'middle', c: 'ink' })); });
    if (limit) Q.slice(1).forEach((q, i) => S.push(`<path data-limit="${q}" d="M${f(l + (i + 1) * bw + bw * 0.18)} ${y(Math.log(q) - 1).toFixed(3)}h${f(bw * 0.64)}" stroke="${col('surface')}" stroke-width="1.4"/>`));
    S.push(T(w - r, h - 4, 'number of parties that share the particle evenly', s, col, { a: 'end' }));
    return { svg: S.join(''), w, h };
  };
  /* four parties: the value along three straight lines from the centre of the tetrahedron. Across: the distance from the centre, with 1 for the middle of an edge */
  A.shareWays = function (w, h, col, size) {
    const s = size || 11, l = 34, r = 10, t = 16, b = 34, X0 = 1.8, Y0 = 0.5, x = (v) => l + (v / X0) * (w - l - r), y = (v) => h - b - (v / Y0) * (h - t - b), S = [], ways = [['face', [1 / 3, 1 / 3, 1 / 3, 0], 1 / Math.sqrt(3)], ['edge', [0.5, 0.5, 0, 0], 1], ['corner', [1, 0, 0, 0], Math.sqrt(3)]];
    for (const v of [0, 0.1, 0.2, 0.3, 0.4, 0.5]) S.push(`<path d="M${l} ${f(y(v))}H${w - r}" stroke="${col('line')}" stroke-width="1"/>`, T(l - 6, y(v) + 4, v.toFixed(1), s, col, { a: 'end' }));
    for (const [k, p, d] of ways) S.push(`<path data-way="${k}" d="${Array.from({ length: 121 }, (_, i) => { const u = i / 120; return `${i ? 'L' : 'M'}${(x(u * d)).toFixed(3)} ${y(A.share(p.map((v) => u * v + (1 - u) / 4))).toFixed(3)}`; }).join('')}" fill="none" stroke="${col('ink')}" stroke-width="1.9"/>`);
    S.push(ring(x(0), y(A.SHARE_TOP), 3.6, col), T(x(0) + 9, y(A.SHARE_TOP) - 4, `all four: ${A.SHARE_TOP.toFixed(4)}`, s, col, { c: 'ink' }), dot(x(1 / Math.sqrt(3)), y(A.share([1 / 3, 1 / 3, 1 / 3, 0])), 3, col), T(x(1 / Math.sqrt(3)) - 9, y(A.share([1 / 3, 1 / 3, 1 / 3, 0])) + 4, `three: ${A.share([1 / 3, 1 / 3, 1 / 3, 0]).toFixed(4)}`, s, col, { c: 'ink', a: 'end' }), dot(x(1), y(0), 3, col), T(x(1) + 4, y(0) - 9, 'two', s, col, { c: 'ink' }), dot(x(Math.sqrt(3)), y(0), 3, col), T(x(Math.sqrt(3)) + 4, y(0) - 9, 'one', s, col, { a: 'end', c: 'ink' }));
    S.push(T(l, h - 4, 'centre', s, col), T(w - r, h - 4, 'distance from the centre', s, col, { a: 'end' }));
    return { svg: S.join(''), w, h };
  };
  /* the logarithm of the volume of the ball divided by that of the ellipsoid, over the number s. Below it the bound s * s * (the sum) / 16 */
  A.gmCurve = function (w, h, col, p, now, size) {
    const s = size || 11, l = 40, r = 16, t = 14, b = 36, Y0 = 0.6, x = (q) => l + (q / 1.5) * (w - l - r), y = (v) => h - b - (Math.min(v, Y0 * 1.05) / Y0) * (h - t - b), S = [], sum = A.gmSum(p), run = (fn) => { let d = ''; for (let n = 0; n <= 300; n++) { const q = n / 200, v = fn(q); d += (d ? 'L' : 'M') + f(x(q)) + ' ' + f(y(Number.isFinite(v) ? v : 9)); if (v > Y0) break; } return d; };
    for (const v of [0, 0.2, 0.4, 0.6]) S.push(`<path d="M${l} ${f(y(v))}H${w - r}" stroke="${col('line')}" stroke-width="1"/>`, T(l - 7, y(v) + 4, v.toFixed(1), s, col, { a: 'end' }));
    for (const q of [0, 0.5, 1, 1.5]) S.push(T(x(q), h - b + 15, String(q), s, col, { a: q === 1.5 ? 'end' : 'middle' }));
    S.push(`<path d="M${f(x(1))} ${f(y(0))}V${t}" stroke="${col('line-2')}" stroke-width="1"/>`, `<path data-bound="1" d="${run((q) => (q * q * sum) / 16)}" fill="none" stroke="${col('ink')}" stroke-width="1" stroke-dasharray="4 3"/>`, `<path data-curve="1" d="${run((q) => A.gmCloud(p, q).v)}" fill="none" stroke="${col('ink')}" stroke-width="2"/>`, ring(x(1), y(A.gm(p).v), 3.6, col));
    if (now != null) S.push(`<path data-now="${now}" d="M${f(x(now))} ${f(y(0))}V${t}" stroke="${col('ink')}" stroke-width="1.2" stroke-dasharray="1 4" stroke-linecap="round"/>`);
    S.push(T(w - r, h - 5, 'the number s', s, col, { a: 'end' }), T(x(1) - 6, t + 8, 'four copies: GM2', s, col, { a: 'end' }), T(x(1.5) - 6, t + 8, 'three', s, col, { a: 'end' }));
    return { svg: S.join(''), w, h };
  };
  /* the sum of the squares of the three products of correlations, for three single modes: 32 times the sum over the six pairs of (p_i - p_j)^2 p_k p_l */
  A.gmSum = (p) => { let s = 0; for (let i = 0; i < 4; i++) for (let j = 0; j < i; j++) { const [k, l] = [0, 1, 2, 3].filter((q) => q !== i && q !== j); s += (p[i] - p[j]) ** 2 * p[k] * p[l]; } return 32 * s; };
  A.GM_LINES = { low: 1 / 16, seen: 0.2660206861, high: 0.2701 };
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
    const u = o.page ? 'the sum' : '\u03a3'; S.push(T(x(1.24), y(K.low * 1.24) + 25, `${u} / 16`, s, col, { a: 'end', c: 'ink' }), T(x(0.785), y(0.222), `0.2701 \u00d7 ${u}`, s, col, { c: 'ink', a: 'end' }), T(x(0.9), y(0.222), `0.266 \u00d7 ${u}`, s, col, { c: 'ink' }));
    if (o.now) S.push(ring(x(o.now[0]), y(o.now[1]), 4.6, col));
    S.push(T(w - r, h - 5, o.page ? 'sum of the squares of three products of correlations' : 'the sum \u03a3', s, col, { a: 'end' }), T(l - 7, 10, 'GM2', s, col, { a: 'end' }));
    return { svg: S.join(''), w, h, n: fanGrid.length, rings: R.length };
  };
  /* the quotient of the two in the family of states in the proof of part (c): from the middle of a face over the centre to a corner */
  A.gmQuotient = function (w, h, col, size) {
    const s = size || 11, l = 40, r = 14, t = 24, b = 36, Y0 = 0.3, x = (a) => l + ((a + 1 / 3) / (4 / 3)) * (w - l - r), y = (v) => h - b - (v / Y0) * (h - t - b), S = [], K = A.GM_LINES, q = (a) => { const p = family(a); return A.gm(p).v / A.gmSum(p); }, top = 0.16946762;
    for (const v of [0, 0.1, 0.2, 0.3]) S.push(`<path d="M${l} ${f(y(v))}H${w - r}" stroke="${col('line')}" stroke-width="1"/>`, T(l - 7, y(v) + 4, v.toFixed(1), s, col, { a: 'end' }));
    S.push(`<path data-line="low" d="M${l} ${f(y(K.low))}H${w - r}" stroke="${col('ink')}" stroke-width="1.3"/>`, `<path data-line="seen" d="M${l} ${f(y(K.seen))}H${w - r}" stroke="${col('ink')}" stroke-width="1.1" stroke-dasharray="4 4"/>`);
    const A0 = []; for (let i = 0; i <= 200; i++) { let a = -1 / 3 + (i / 200) * (4 / 3); if (Math.abs(a) < 1e-4) a = 1e-4; if (a > 0.999) a = 0.999; A0.push([x(a), y(q(a))]); }
    S.push(`<path data-family="1" d="${line({ pts: A0 })}" fill="none" stroke="${col('ink')}" stroke-width="2.2"/>`, ring(x(top), y(q(top)), 3.4, col), T(x(top), y(q(top)) - 9, q(top).toFixed(5), s, col, { a: 'middle', c: 'ink' }), T(l + 8, y(K.low) + 15, 'one sixteenth', s, col, { c: 'ink' }));
    S.push(T(x(-1 / 3), h - b + 15, 'face', s, col), T(x(0), h - b + 15, 'centre', s, col, { a: 'middle' }), T(x(1), h - b + 15, 'corner', s, col, { a: 'end' }), T(w - r, h - 5, 'the local parity \u03b1, from \u22121/3 to 1', s, col, { a: 'end' }), T(l, 10, 'GM2 divided by \u03a3', s, col));
    return { svg: S.join(''), w, h };
  };
  /* ---------------------------------------------------------------- an insulator on a square, cut in three (data/insulator.js, from tools/insulator.py) */
  const INS = () => window.ATLAS.insulator, cutLines = (kind) => (kind === 'star' ? [90, 210, 330] : [0, 180, 270]).map((d) => { const c = Math.cos((d * Math.PI) / 180), s = Math.sin((d * Math.PI) / 180), k = 1 / Math.max(Math.abs(c), Math.abs(s)); return [c * k, s * k]; });
  /* the three cuts from the centre to the edge of the square, and a place in each party for its name; in halves of the side, up is up */
  A.chernCut = (kind) => ({ lines: cutLines(kind), parties: kind === 'star' ? [[-0.56, 0.32], [0, -0.62], [0.56, 0.32]] : [[-0.5, 0.5], [-0.5, -0.5], [0.5, -0.5]] });
  A.chernNumber = (m) => (Math.abs(m) < 2 ? Math.sign(m) : 0);
  /* seen from above: one square for each place; its area is the share of the place. White: the orbital at the meeting point. Black: its partner */
  A.chernSheet = function (w, col, o) {
    o = o || {}; const I = INS(), L = I.side, key = o.key || 'star|1', M = I.maps[key], C = A.chernCut(key.split('|')[0]), m = o.margin == null ? 20 : o.margin, u = (w - 2 * m) / L, c = w / 2, top = o.what === 'gm' ? Math.max(...M.gm) : Math.max(...M.f, ...M.g), S = [], at = (i) => [m + (Math.floor(i / L) + 0.5) * u, m + (L - 0.5 - (i % L)) * u];
    S.push(`<rect x="${f(m)}" y="${f(m)}" width="${f(w - 2 * m)}" height="${f(w - 2 * m)}" fill="none" stroke="${col('line-2')}" stroke-width="1"/>`);
    for (const [k, fill] of o.what === 'gm' ? [['gm', 'surface']] : [['g', 'ink'], ['f', 'surface']]) { S.push(`<g data-share="${k}" data-scale="${(u * u / top).toPrecision(9)}">`); M[k].forEach((v, i) => { const a = u * Math.sqrt(v / top); if (a < 0.16) return; const [x, y] = at(i); S.push(`<rect x="${(x - a / 2).toFixed(3)}" y="${(y - a / 2).toFixed(3)}" width="${a.toFixed(3)}" height="${a.toFixed(3)}" fill="${col(fill)}"${k !== 'g' ? ` stroke="${col('ink')}" stroke-width="0.8"` : ''}/>`); }); S.push('</g>'); }
    for (const [x, y] of C.lines) S.push(`<path data-cut="1" d="M${f(c)} ${f(c)}L${f(c + x * (w / 2 - m))} ${f(c - y * (w / 2 - m))}" stroke="${col('ink')}" stroke-width="1" stroke-dasharray="5 3"/>`);
    C.parties.forEach(([x, y], i) => { const r = w / 2 - m; S.push(T(c + r * x, c - r * y + 4, `party ${'ABC'[i]}`, o.size || 11, col, { a: 'middle', c: 'ink', halo: 1 })); });
    return { svg: S.join(''), w, h: w };
  };
  /* the value at one meeting point against the number m of the insulator. 'zoom': the part where it is lowest, in units of one eighth of log 2 */
  A.chernCurve = function (w, h, col, o) {
    o = o || {}; const I = INS(), C = I.curve, U = I.unit, z = o.zoom, s = o.size || 11, l = 42, r = 14, t = 22, b = 36, X = z ? [1.2, 1.9] : [0, 3], Y = z ? [0.97, 1.05] : [0, 0.2], x = (v) => l + ((v - X[0]) / (X[1] - X[0])) * (w - l - r), y = (v) => h - b - ((v - Y[0]) / (Y[1] - Y[0])) * (h - t - b), S = [], k = z ? U : 1, last = C.T.length - 1;
    for (const v of z ? [0.98, 1, 1.02, 1.04] : [0, 0.05, 0.1, 0.15, 0.2]) S.push(`<path d="M${l} ${f(y(v))}H${w - r}" stroke="${col('line')}" stroke-width="1"/>`, T(l - 7, y(v) + 4, v.toFixed(2), s, col, { a: 'end' }));
    for (const v of z ? [1.2, 1.4, 1.6, 1.8] : [0, 1, 2, 3]) S.push(T(x(v), h - b + 15, String(v), s, col, { a: v === 3 ? 'end' : 'middle' }));
    const rule = (name, v, from, to, dash) => `<path data-line="${name}" d="M${f(x(from))} ${f(y(v))}H${f(x(to))}" stroke="${col('ink')}" stroke-width="1.3"${dash ? ` stroke-dasharray="${dash}"` : ''}/>`;
    if (z) S.push(rule('expected', 1, X[0], X[1], '5 4'), rule('least', I.least.value / U, X[0], X[1], '1.5 4'), T(x(X[0]) + 3, y(1) + s + 3, 'expected', s, col, { c: 'ink' }), T(x(X[0]) + 3, y(I.least.value / U) - 5, 'least value found', s, col, { c: 'ink' }));
    else S.push(`<path d="M${f(x(2))} ${f(y(0))}V${t}" stroke="${col('line-2')}" stroke-width="1"/>`, rule('proved', I.bound, 0, 2), rule('expected', U, 0, 2, '5 4'), T(x(0.06), y(I.bound) + 14, `proved: at least ${I.bound.toFixed(4)}`, s, col, { c: 'ink' }), T(x(1) - 4, y(0.008), 'Chern number 1', s, col, { a: 'middle' }), T(x(2.5), y(0.18), 'Chern number 0', s, col, { a: 'middle' }), o.narrow ? '' : T(x(2) - 5, y(0.18), 'the gap closes', s, col, { a: 'end' }));
    const P = C.m.map((m, i) => ({ m, v: C.T[last][i] / k, far: Math.abs(C.T[last][i] / C.T[last - 1][i] - 1) })).filter((p) => p.m >= X[0] - 1e-9 && p.m <= X[1] + 1e-9 && p.v <= Y[1]);
    for (const side of [(p) => p.m < 2, (p) => p.m > 2]) { const q = P.filter(side); if (q.length) S.push(`<path d="${line({ pts: q.map((p) => [x(p.m), y(p.v)]) })}" fill="none" stroke="${col('ink')}" stroke-width="1.6"/>`); }
    S.push(`<g data-points="${[x(0), y(0), x(1) - x(0), y(0) - y(1)].map((v) => v.toFixed(5)).join(',')}">`, ...P.map((p) => `<circle data-m="${p.m}" cx="${x(p.m).toFixed(3)}" cy="${y(p.v).toFixed(3)}" r="${z ? 3.1 : 2.3}" fill="${col(p.far > 0.01 ? 'surface' : 'ink')}" stroke="${col('ink')}" stroke-width="1.1"/>`), '</g>');
    if (o.now != null) { const p = P.find((q) => Math.abs(q.m - Math.abs(o.now)) < 1e-9); if (p) S.push(`<circle data-now="${p.m}" cx="${f(x(p.m))}" cy="${f(y(p.v))}" r="7" fill="none" stroke="${col('ink')}" stroke-width="1.6"/>`); }
    S.push(T(w - r, h - 5, 'the number m of the insulator', s, col, { a: 'end' }), T(z ? l - 36 : l - 36, 11, z ? (o.narrow ? '' : 'GM2 at one meeting point, ') + 'in units of one eighth of log 2' : 'GM2 at one meeting point', s, col));
    return { svg: S.join(''), w, h, points: P.length };
  };
  /* what a small singular value costs. Each dot is a state of three single modes: across the least singular value of the twist, up its GM2. Thick: the bound that holds for every state */
  A.priceLow = (s) => { const a = (1 - 2 * s) / 3; return a > 0 ? 0.5 * Math.log((1 + a * a) ** 3 / (1 + 4 * a ** 3 + 3 * a ** 4)) : 0; };
  A.priceChart = function (w, h, col, o) {
    o = o || {}; const P = X.price, s = o.size || 11, l = 42, r = 14, t = 22, b = 36, top = 0.24, x = (v) => l + v * (w - l - r), y = (v) => h - b - (v / top) * (h - t - b), S = [], low = [], high = [];
    for (const v of [0, 0.05, 0.1, 0.15, 0.2]) S.push(`<path d="M${l} ${f(y(v))}H${w - r}" stroke="${col('line')}" stroke-width="1"/>`, T(l - 7, y(v) + 4, v.toFixed(2), s, col, { a: 'end' }));
    for (const v of [0, 0.25, 0.5, 0.75, 1]) S.push(T(x(v), h - b + 15, String(v), s, col, { a: v === 1 ? 'end' : 'middle' }));
    S.push(`<g data-prices="${[x(0), y(0), x(1) - x(0), y(0) - y(1)].map((v) => v.toFixed(5)).join(',')}" fill="${col('ink-3')}">`, ...P.states.map((p) => `<circle cx="${x(p[4]).toFixed(3)}" cy="${y(p[5]).toFixed(3)}" r="${o.dot || 1.5}"/>`), '</g>');
    for (let i = 0; i <= 60; i++) { low.push([x(i / 120), y(A.priceLow(i / 120))]); const e = i / 180; high.push([x(1 - 3 * e), y(A.gm([1 - 2 * e, e, e, 0]).v)]); }
    low.push([x(1), y(0)]);
    S.push(`<path data-line="most" d="${line({ pts: high })}" fill="none" stroke="${col('ink')}" stroke-width="1.1"/>`, `<path data-line="price" d="${line({ pts: low })}" fill="none" stroke="${col('ink')}" stroke-width="2.6"/>`);
    S.push(T(w - r, y(0.068), 'one particle, in all three parties', s, col, { a: 'end', c: 'ink' }), T(x(0.016), y(0.018), 'no state is here', s, col, { c: 'ink' }), T(w - r, h - 5, 'the least singular value of the twist', s, col, { a: 'end' }), T(l - 36, 11, 'GM2', s, col));
    return { svg: S.join(''), w, h, n: P.states.length };
  };
  /* the figures of GAUSSIAN.md, by number: what is drawn, and what it says in words */
  A.gmFigures = {
    6: (col) => { const d = A.priceChart(735, 320, col, { size: 11.4, dot: 1.7 }); return { w: 735, h: 320, svg: d.svg, label: `${d.n} grey dots between two curves. The lower curve falls from 0.0731 at 0 to zero at one half and then runs along zero. The upper curve falls from 0.2169 at 0 over 0.0738 at one half to zero at 1. No dot lies below the lower curve.` }; },
    5: (col) => { const a = A.chernSheet(246, col, { size: 11, margin: 4 }), b = A.chernCurve(236, 246, col, { size: 10.6, narrow: 1 }), c = A.chernCurve(236, 246, col, { size: 10.6, zoom: 1, narrow: 1 }); return { w: 735, h: 248, svg: `${a.svg}<g transform="translate(256 0)">${b.svg}</g><g transform="translate(499 0)">${c.svg}</g>`, label: `Left: a square with 28 places a side and three dashed cuts from its centre. White squares gather around the centre, black squares lie along the edge. Middle: a curve that falls from 0.19 at m = 0.05 to 0.086 near m = 1.65, rises towards m = 2, and falls to 0.0009 at m = 3. Below it, up to m = 2, lies a line at 0.0731. Right: the curve near its lowest point. Four of its points lie below the dashed line at 1, the lowest at 0.9974, and all lie above the dotted line at 0.9844.` }; },
    4: (col) => { const a = A.shareWays(350, 262, col, 11.4), b = A.shareBars(360, 262, col, 11.4, 'ink'); return { w: 735, h: 262, svg: `${a.svg}<g transform="translate(375 0)">${b.svg}</g>`, label: 'Left: three curves that fall from 0.4463 in the centre of the tetrahedron: to 0.2169 in the middle of a face, and to zero in the middle of an edge and in a corner. Right: bars for 2 to 12 parties, from zero over 0.22 and 0.45 up to 1.49, each with a light line that comes closer and closer to its end.' }; },
    1: (col) => { const P = X2().picture, say = ['built from pairs', 'between the two', 'the largest value'], w = 245, S = [], n = (v) => v.toFixed(4); let H = 0; P.forEach((q, i) => { const p = q.p.map(([a, b]) => a / b), d = A.gmBox(w, col, p, { size: 11.4 }); H = d.h; S.push(`<g data-box="${i}" transform="translate(${i * w} 0)">${d.svg}${T(w / 2, d.h + 12, say[i], 11.8, col, { a: 'middle', c: 'ink', w: 620 })}${T(w / 2, d.h + 28, `GM2 = ${n(d.K.v)}`, 11.4, col, { a: 'middle', c: 'ink' })}${T(w / 2, d.h + 44, i ? `volume: ${(100 * d.K.part).toFixed(1)} % of the ball` : 'the ellipsoid is the ball', 11.4, col, { a: 'middle' })}</g>`); }); return { w: 735, h: H + 50, svg: S.join(''), label: 'Three boxes, each with an ellipsoid that touches all six sides, and the circle of the ball. Left: the ellipsoid is the ball, and GM2 is 0. Middle: it is a little thinner, and GM2 is 0.1039. Right: it is long and thin towards one corner, and GM2 is 0.2169, the largest value.' }; },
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
