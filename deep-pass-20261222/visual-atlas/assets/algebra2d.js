/* The algebra exhibits as vector drawings: a parallel projection of the same specification that the 3D page and the CAD files use,
   painted from back to front. Agent-written. Tones keep their meaning on paper: grey no sign, white +1, black -1, amber supplied. */
(function () {
  'use strict';
  const A = window.Atlas, X = window.ATLAS.algebra || { exhibits: {} }, f = (n) => +n.toFixed(2), MINUS = '\u2212';
  const add = (a, b, k) => [a[0] + b[0] * k, a[1] + b[1] * k, a[2] + b[2] * k], sub = (a, b) => [a[0] - b[0], a[1] - b[1], a[2] - b[2]], len = (a) => Math.hypot(...a), cross = (a, b) => [a[1] * b[2] - a[2] * b[1], a[2] * b[0] - a[0] * b[2], a[0] * b[1] - a[1] * b[0]], unit = (a) => { const l = len(a) || 1; return a.map((v) => v / l); };
  const TONE = { grey: '#a6a6a6', white: '#ffffff', black: '#000000', countermodel: window.ATLAS.encodings.hex.light.countermodel };

  A.objectDrawing = function (id, view, col, labels) {
    const cy = Math.cos(view.yaw), sy = Math.sin(view.yaw), cp = Math.cos(view.pitch), sp = Math.sin(view.pitch), R = [cy, 0, -sy], U = [-sy * sp, cp, -cy * sp], B = [sy * cp, sp, cy * cp], s = view.scale, dot = (a, b) => a[0] * b[0] + a[1] * b[1] + a[2] * b[2];
    const P = (p) => [dot(p, R) * s, -dot(p, U) * s], D = (p) => dot(p, B), ink = col('ink'), L = [], put = (z, g) => L.push([z, g]);
    const line = (pts, w, tone, amber, round) => { const cap = round ? ' stroke-linecap="round"' : ''; for (let i = 1; i < pts.length; i++) { const [a, b] = [pts[i - 1], pts[i]], p = P(a), q = P(b), d = [q[0] - p[0], q[1] - p[1]], l = Math.hypot(...d) || 1, o = 0.35, x = (d[0] / l) * o, y = (d[1] / l) * o, seg = `M${f(p[0] - x)} ${f(p[1] - y)}L${f(q[0] + x)} ${f(q[1] + y)}`; const z = (D(a) + D(b)) / 2; if (amber) put(z, `<path d="${seg}" stroke="${col('supplied')}" stroke-width="${f(w)}"/>`); else { /* the outline lies a little deeper than the body, so the pieces of one rod join without a seam */ put(z - Math.max(w / s, 2.4), `<path d="${seg}" stroke="${ink}" stroke-width="${f(w + 1.1)}"${cap}/>`); put(z, `<path d="${seg}" stroke="${tone}" stroke-width="${f(w)}"${cap}/>`); } } };
    const pieces = (a, b, step) => { const n = Math.max(1, Math.ceil(len(sub(b, a)) / step)); return Array.from({ length: n + 1 }, (_, i) => add(a, sub(b, a), i / n)); };
    const disc = (c, n, r, k) => { const u = unit(Math.abs(n[1]) < 0.9 ? cross([0, 1, 0], n) : cross([1, 0, 0], n)), v = cross(n, u); return Array.from({ length: 44 }, (_, i) => { const a = (i / 44) * Math.PI * 2; return P(add(add(add(c, n, k), u, r * Math.cos(a)), v, r * Math.sin(a))); }); };
    const poly = (p) => 'M' + p.map((q) => f(q[0]) + ' ' + f(q[1])).join('L') + 'z';
    const E = typeof id === 'string' ? X.exhibits[id] : id;
    for (const g of E.groups) for (const d of g.data) {
      const t = TONE[g.mat], c = d.slice(0, 3);
      if (g.kind === 'ball' && /^the way of/.test(g.name)) continue; /* joints of a tube: on paper the tube is one line, and a ring here would read as a bead */
      if (g.kind === 'ball') { const p = P(c); put(D(c) + g.r, `<circle cx="${f(p[0])}" cy="${f(p[1])}" r="${f(g.r * s)}" fill="${t}" stroke="${ink}" stroke-width="0.9"/>`); }
      else if (g.kind === 'rod' && g.mat === 'hair') for (const q of [pieces(c, d.slice(3), 6)]) for (let i = 1; i < q.length; i++) { const a = P(q[i - 1]), b = P(q[i]); put((D(q[i - 1]) + D(q[i])) / 2, `<path d="M${f(a[0])} ${f(a[1])}L${f(b[0])} ${f(b[1])}" stroke="${col('ink-3')}" stroke-width="0.6"/>`); }
      else if (g.kind === 'rod') line(pieces(c, d.slice(3), 4), g.r * 2 * s, t, false, /^the way of/.test(g.name));
      else if (g.kind === 'arc') { const u = d.slice(3, 6), v = d.slice(6, 9), [q, a0, a1] = d.slice(9), n = Math.max(6, Math.ceil((Math.abs(a1 - a0) * q) / 3)); const Q = Array.from({ length: (q < 12 ? 40 : n) + 1 }, (_, i) => { const a = a0 + ((a1 - a0) * i) / (q < 12 ? 40 : n); return add(add(c, u, q * Math.cos(a)), v, q * Math.sin(a)); }); if (q < 12) { /* a small ring is one piece, so its outline never looks broken */ const e = poly(Q.map(P)), b = g.r * 2 * s; put(D(c) + g.r, `<path d="${e}" stroke="${ink}" stroke-width="${f(b + 1.1)}"/><path d="${e}" stroke="${t}" stroke-width="${f(b)}"/>`); } else line(Q, g.r * 2 * s, t); }
      else if (g.kind === 'coin') { const n = d.slice(3, 6), up = dot(n, B) > 0 ? 1 : -1; put(D(c), `<path d="${poly(disc(c, n, g.r, (-up * d[6]) / 2))}" fill="${t}" stroke="${ink}" stroke-width="0.8"/><path d="${poly(disc(c, n, g.r, (up * d[6]) / 2))}" fill="${t}" stroke="${g.mat === 'black' ? '#8a8a8a' : ink}" stroke-width="0.8"/>`); }
      else if (g.kind === 'half') { /* the half that faces away shows a half disc; the one that faces the eye also covers the cut */
        const n = d.slice(3, 6), p = P(c), m = [dot(n, R), -dot(n, U)], l = Math.hypot(...m) || 1, a = Math.atan2(m[1], m[0]), r = g.r * s, near = dot(n, B) > 0, half = `M${f(p[0] + r * Math.cos(a - Math.PI / 2))} ${f(p[1] + r * Math.sin(a - Math.PI / 2))}A${f(r)} ${f(r)} 0 0 1 ${f(p[0] + r * Math.cos(a + Math.PI / 2))} ${f(p[1] + r * Math.sin(a + Math.PI / 2))}z`;
        put(D(c) + (near ? 0.02 : 0.01), `<path d="${half}" fill="${t}" stroke="${ink}" stroke-width="0.8"/>${near ? `<ellipse cx="${f(p[0])}" cy="${f(p[1])}" rx="${f(r * Math.sqrt(Math.max(0, 1 - l * l)))}" ry="${f(r)}" transform="rotate(${f((a * 180) / Math.PI)} ${f(p[0])} ${f(p[1])})" fill="${t}"/>` : ''}`);
      } else if (g.kind === 'slab' && g.mat !== 'supplied') { /* an upright box: the three sides that face the eye */
        const [w, h, q] = d.slice(3).map((v) => v / 2), F = [[[1, 0, 0], [[w, -h, -q], [w, h, -q], [w, h, q], [w, -h, q]], '#8f8f8f'], [[0, 1, 0], [[-w, h, -q], [w, h, -q], [w, h, q], [-w, h, q]], '#c4c4c4'], [[0, 0, 1], [[-w, -h, q], [w, -h, q], [w, h, q], [-w, h, q]], '#a6a6a6']];
        for (const [n, p, t2] of F) { const k = dot(n, B) > 0 ? 1 : -1, m = add(c, n, k * [w, h, q][n.indexOf(1)]); put(D(m), `<path d="${poly(p.map((v) => P(add(c, v.map((z, i) => (n[i] ? z * k : z)), 1))))}" fill="${t2}" stroke="${ink}" stroke-width="0.6"/>`); }
      } else if (g.kind === 'slab') { const [w, , q] = d.slice(3), a = w > q ? [w / 2, 0, 0] : [0, 0, q / 2]; line([sub(c, a), add(c, a, 1)], 1.9, '', true); }
      else if (g.kind === 'band') {
        const [q, w, t2, hf] = d.slice(3), n = 120, at = (i, k) => { const a = (2 * Math.PI * i) / n, e = (a / 2) * hf, r = q + k * Math.sin(e) * (w / 2); return add([r * Math.sin(a), (k * Math.cos(e) * w) / 2, r * Math.cos(a)], c, 1); };
        for (let i = 0; i < n; i++) { const Q = [at(i, 1), at(i + 1, 1), at(i + 1, -1), at(i, -1)], m = Q.reduce((u, v) => add(u, v, 0.25), [0, 0, 0]), nn = unit(cross(sub(Q[1], Q[0]), sub(Q[3], Q[0]))), lum = Math.round(150 + 46 * Math.abs(dot(nn, unit([-0.4, 0.8, 0.6])))), g2 = `rgb(${lum},${lum},${lum})`, [a, b, e, h] = Q.map(P); put(D(m) - 0.6, `<path d="${poly([a, b, e, h])}" fill="${g2}" stroke="${g2}" stroke-width="0.5"/><path d="M${f(a[0])} ${f(a[1])}L${f(b[0])} ${f(b[1])}M${f(h[0])} ${f(h[1])}L${f(e[0])} ${f(e[1])}" stroke="${ink}" stroke-width="1" stroke-linecap="round"/>`); }
        void t2;
      }
    }
    L.sort((a, b) => a[0] - b[0]);
    const txt = (labels || []).map(([p, t, dx, dy, o]) => { const q = P(p); return `<text x="${f(q[0] + (dx || 0))}" y="${f(q[1] + (dy || 0))}" font-size="${(o && o.size) || 11}" font-weight="600" text-anchor="${(o && o.a) || 'middle'}" fill="${ink}" stroke="#fff" stroke-width="3" stroke-linejoin="round" paint-order="stroke">${A.esc(t)}</text>`; }).join('');
    return `<g fill="none" data-object="${typeof id === 'string' ? id : id.id}" data-parts="${E.groups.reduce((n, g) => n + g.data.length, 0)}">${L.map((l) => l[1]).join('')}</g>${txt}`;
  };

  /* the sixteen meetings on a flat map of four by four, where none hides another. Row: to whom x is other. Column: to whom y is other. Neighbours differ in one comparison */
  A.CROSS_SIDE = [[0, 0], [1, 0], [1, 1], [0, 1]]; A.CROSS_WHO = ['none', 'z', 'z and w', 'w'];
  A.crossCase = (i, j) => A.CROSS_SIDE[i][0] | A.CROSS_SIDE[i][1] << 1 | A.CROSS_SIDE[j][0] << 2 | A.CROSS_SIDE[j][1] << 3;
  A.crossMini = function (m, ink, bead) {
    const pt = { x: [9, 10], y: [9, 34], z: [35, 10], w: [35, 34] }, ln = (a, b) => `<path d="M${pt[a]}L${pt[b]}" stroke="${ink}" stroke-width="2.6"/>`;
    return ln('x', 'y') + ln('z', 'w') + [['x', 'z'], ['x', 'w'], ['y', 'z'], ['y', 'w']].filter((_, k) => m >> k & 1).map(([a, b]) => ln(a, b)).join('') + Object.values(pt).map(([x, y]) => `<circle cx="${x}" cy="${y}" r="4" fill="${bead}"/>`).join('');
  };
  /* for the print plate */
  A.crossMap = function (x, y, k, col) {
    const cw = 62, ch = 46, t = (px, py, s, o) => `<text x="${px}" y="${py}" font-size="${o.s || 12}" fill="${col(o.c || 'ink-2')}"${o.w ? ` font-weight="${o.w}"` : ''}${o.a ? ` text-anchor="${o.a}"` : ''}>${s}</text>`, S = [t(-8, -4, 'x other to', { a: 'end' })];
    for (let i = 0; i < 4; i++) { S.push(t(i * cw + cw / 2, -4, 'y: ' + A.CROSS_WHO[i], { a: 'middle' }), t(-8, i * ch + ch / 2 + 4, A.CROSS_WHO[i], { a: 'end' })); for (let j = 0; j < 4; j++) { const m = A.crossCase(i, j), r = X.exhibits.cross.rows[m]; S.push(`<g data-case="${m}" transform="translate(${j * cw} ${i * ch})"><rect x="1" y="1" width="${cw - 2}" height="${ch - 2}" rx="4" fill="none" stroke="${col('line-2')}"/>${A.crossMini(m, col('ink'), col('ink-3'))}${r.first ? t(50, 27, r.first[0], { a: 'middle', c: 'ink', w: 660, s: 13 }) : ''}</g>`); } }
    return `<g transform="translate(${x} ${y}) scale(${k})">${S.join('')}</g>`;
  };

  /* what to write beside the parts of each drawing */
  A.objectLabels = function (id) {
    const E = X.exhibits[id];
    if (id === 'cover') { const d = E.dir[E.unit]; return [[d.map((v) => v * E.R[0]), 'the unit: +1', -12, 14, { a: 'end' }], [d.map((v) => v * E.R[1]), MINUS + '1', 12, -6, { a: 'start' }]]; }
    if (id === 'cross') return E.rows.filter((r) => r.first).map((r) => [E.at[r.m], String(r.first[0]), 13, 5, { a: 'start', size: 11.5 }]);
    if (id === 'turns') { const L = E.D; return [[[-L, -L - 21, L + 12], `x\u00b2 = ${MINUS}1`, 0, 26], [[L, -L - 21, L + 12], 'x\u00b2 = +1', 0, 30], [[-L - 24, -L, L], `y\u00b2 = ${MINUS}1`, -4, 0], [[-L - 24, L, L], 'y\u00b2 = +1', -4, 0]]; }
    if (id === 'band') return [0, 1].flatMap((b) => [[E.bands[b].at[0], 'start: +1', 12, 5, { a: 'start' }], ...(E.bands[b].lap < 0 ? [[[E.bands[b].at[6][0], E.bands[b].at[6][1], E.bands[b].at[6][2]], `after one lap: ${MINUS}1`, 0, 20]] : []), [[E.centres[b][0], -15, 44], b ? 'opposite shared signs' : 'equal shared signs', 0, 26]]);
    return [...E.sizes['5'].map((p, i) => [p.map((v) => v * 1.17), String(i + 1), 0, 4]), [[0, 0, 0], 'the thing', 14, -10, { a: 'start' }]];
  };
})();
