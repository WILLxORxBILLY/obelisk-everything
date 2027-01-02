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
        const [w, h, q] = d.slice(3).map((v) => v / 2), F = [[[1, 0, 0], [[w, -h, -q], [w, h, -q], [w, h, q], [w, -h, q]], '#8f8f8f', '#dadada'], [[0, 1, 0], [[-w, h, -q], [w, h, -q], [w, h, q], [-w, h, q]], '#c4c4c4', '#ffffff'], [[0, 0, 1], [[-w, -h, q], [w, -h, q], [w, h, q], [-w, h, q]], '#a6a6a6', '#eeeeee']];
        for (const [n, p, dark, pale] of F) { const t2 = g.mat === 'white' ? pale : dark, k = dot(n, B) > 0 ? 1 : -1, m = add(c, n, k * [w, h, q][n.indexOf(1)]); put(D(m), `<path d="${poly(p.map((v) => P(add(c, v.map((z, i) => (n[i] ? z * k : z)), 1))))}" fill="${t2}" stroke="${ink}" stroke-width="0.6"/>`); }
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

  /* the 729 sign charts in which every two contacts share a mark, flat: one square for each. White: the chart hides no sign. Half black: it hides one.
     A group is one choice of contacts. Inside it the four pairs of signs of each contact run as on the axes of the solid */
  A.chartsMap = function (x, y, k, col) {
    const E = X.exhibits.charts, R = E.reach, W = 2 * R + 1, hides = (p) => { const s = E.sizes[E.cells.charCodeAt(((p[0] + R) * W + p[1] + R) * W + p[2] + R) - 97]; return s[0] > s[1]; };
    const t = (px, py, s, o) => `<text x="${f(px)}" y="${f(py)}" font-size="${o.s || 8.2}" fill="${col(o.c || 'ink-2')}"${o.w ? ` font-weight="${o.w}"` : ''}>${s}</text>`, S = [], n = [0, 0], q = 5.2, d = 6.6;
    const square = (px, py, p) => { const h = hides(p); n[0]++; if (!h) n[1]++; S.push(`<path d="M${f(px)} ${f(py)}h${q}v${q}h-${q}z" fill="#ffffff" stroke="${col('ink')}" stroke-width="0.55"/>` + (h ? `<path d="M${f(px)} ${f(py + q / 2)}h${q}v${q / 2}h-${q}z" fill="#000000"/>` : '')); };
    const head = (py, a, b) => S.push(t(0, py, a, { s: 10.4, c: 'ink', w: 600 }), t(132, py, b, { s: 9.4 })), name = (a, s) => E.axes[a][s < 0 ? 0 : 1].join(''), at = (l) => { const p = [0, 0, 0]; l.forEach(([a, s, v]) => { p[a] = s * v; }); return p; }, G = [1, 2, 3, 4], side = [-1, 1];
    head(0, 'No contact', '1 of 1'); square(0, 8, [0, 0, 0]);
    head(34, 'One contact', '24 of 24, for 4 pairs of signs');
    let i = 0;
    for (const a of [0, 1, 2]) for (const s of side) { const gx = 46 * i++; S.push(t(gx, 46, name(a, s), {})); G.forEach((v, j) => square(gx + d * j, 50, at([[a, s, v]]))); }
    head(80, 'Two contacts', '96 of 192: the signs at the shared mark differ');
    i = 0;
    for (const [a, b] of [[0, 1], [0, 2], [1, 2]]) for (const s of side) for (const r of side) { const gx = 46 * (i % 6), gy = 92 + 46 * Math.floor(i++ / 6); S.push(t(gx, gy, `${name(a, s)}, ${name(b, r)}`, {})); for (const v of G) for (const w of G) square(gx + d * (w - 1), gy + 4 + d * (v - 1), at([[a, s, v], [b, r, w]])); }
    head(192, 'Three contacts', '32 of 512: only triangles. Three contacts at one mark need three signs');
    i = 0;
    for (const s of side) for (const r of side) for (const u of side) { const gx = 69 * (i % 4), gy = 206 + 76 * Math.floor(i++ / 4), tri = s * r * u > 0; S.push(t(gx, gy, [name(0, s), name(1, r), name(2, u)].join(', '), { c: tri ? 'ink' : 'ink-2', w: tri ? 600 : 0 })); for (const c of G) for (const v of G) for (const w of G) square(gx + d * (w - 1) + (c % 2 ? 0 : 4 * d + 2.4), gy + 4 + d * (v - 1) + (c > 2 ? 4 * d + 2.4 : 0), at([[0, s, v], [1, r, w], [2, u, c]])); }
    return `<g transform="translate(${x} ${y}) scale(${k})" data-squares="${n[0]}" data-white="${n[1]}">${S.join('')}</g>`;
  };

  /* the five ways to hold the two acts of the real lap, and the words themselves: the pattern, the parents, what one lap leaves, and the words of the source */
  A.lapCases = function (x, y, col, body) {
    const E = X.exhibits.lap, t = (px, py, s, o) => `<text x="${f(px)}" y="${f(py)}" font-size="${(o && o.s) || 11.6}" fill="${col((o && o.c) || 'ink')}"${o && o.w ? ` font-weight="${o.w}"` : ''}>${s}</text>`, S = [];
    S.push(t(x + 46, y, '32 held by', { c: 'ink-2', s: 10.6 }), t(x + 124, y, '64 held by', { c: 'ink-2', s: 10.6 }), t(x + 204, y, 'one lap leaves', { c: 'ink-2', s: 10.6 }), t(x + 312, y, 'in the words of the source', { c: 'ink-2', s: 10.6 }));
    [...E.held, null].forEach((q, i) => {
      const yy = y + 12 + 40 * i, m = yy + 21;
      if (q) S.push(`<g transform="translate(${x} ${yy}) scale(0.78)" data-hold="${q.m}">${A.crossMini(q.m, col('ink'), '#a6a6a6')}</g>`);
      S.push(t(x + 46, m, q ? q.u.join(', ') : '32 itself'), t(x + 124, m, q ? q.v.join(', ') : '64 itself'));
      if (q && q.sign) S.push(`<rect x="${x + 204}" y="${m - 13}" width="17" height="17" rx="4.5" fill="#808080"/><circle cx="${x + 212.5}" cy="${m - 4.5}" r="5" fill="${q.sign > 0 ? '#ffffff' : '#000000'}"/>`);
      S.push(t(x + 204 + (q && q.sign ? 23 : 0), m, q ? (q.sign ? (q.sign > 0 ? '+1' : MINUS + '1') : `the word ${q.word}`) : `+1 or ${MINUS}1`, { w: 600 }));
      body(q ? `${q.says} (line ${q.line})` : 'Kept as words, with equal squares, Origin\u2019s lap is hidden from the sign too. And: If the two squares differ, the lap of four shows (record R36-29)', x + 312, m - 6, 218, 4, 10.4);
    });
    return S.join('');
  };

  /* the fifteen meanings as operators on two qubits: row, the first one; column, the second one. The lap is the block in the middle */
  A.lapGrid = function (x, y, col) {
    const E = X.exhibits.lap, N = ['I', 'X', 'Y', 'Z'], show = (c) => (c === 'I' ? '1' : c), w = 58, r = 30, S = [], t = (px, py, s, o) => `<text x="${px}" y="${py}" font-size="${o.s || 12.5}" text-anchor="middle" fill="${col(o.c || 'ink')}"${o.w ? ` font-weight="${o.w}"` : ''}>${s}</text>`;
    N.forEach((c, i) => S.push(t(x + 30 + w * (i + 0.5), y, show(c), { c: 'ink-2' }), t(x + 12, y + 29 + r * i, show(c), { c: 'ink-2' })));
    N.forEach((a, i) => N.forEach((b, j) => { const p = E.points.find((q) => q.op === a + b), on = p && E.round.includes(p.v); S.push(`<rect x="${x + 30 + w * j}" y="${y + 9 + r * i}" width="${w}" height="${r}" fill="none" stroke="${col('ink-3')}" stroke-width="0.6"/>`, t(x + 30 + w * (j + 0.5), y + 29 + r * i, p ? String(p.v) : '0', { w: on ? 700 : 0, c: on ? 'ink' : 'ink-2' })); }));
    S.push(`<rect x="${x + 30 + w}" y="${y + 9 + r}" width="${2 * w}" height="${2 * r}" fill="none" stroke="${col('ink')}" stroke-width="2"/>`);
    return `<g data-grid="${E.points.length}">${S.join('')}</g>`;
  };

  /* three contacts that share no mark: from one order to its reverse, one swap after the other. Each swap pushes the path across one square */
  A.apartSteps = function (x, y, w, col) {
    const E = X.exhibits.apart, at = E.at[2], Q = E.squares[2], c = Math.cos(0.22), s = Math.sin(0.22), cp = Math.cos(0.3), sp = Math.sin(0.3), k = w / 4 / 138, S = [], over = [];
    const orders = [[0, 1, 2], [1, 0, 2], [1, 2, 0], [2, 1, 0]], path = (o) => o.reduce((l, i) => [...l, l[l.length - 1] | 1 << i], [0]);
    orders.forEach((o, n) => {
      const cx = x + (w / 4) * (n + 0.5), cy = y + 78, P = (v) => [cx + (at[v][0] * c - at[v][2] * s) * k, cy - (at[v][1] * cp - (at[v][0] * s + at[v][2] * c) * sp) * k], line = (l) => 'M' + l.map((v) => P(v).map(f).join(' ')).join('L');
      if (n) { const a = path(orders[n - 1]), b = path(o), i = a.findIndex((v, j) => v !== b[j]), ring = new Set([a[i - 1], a[i], b[i], a[i + 1]]); over.push(Q.find((q) => q.ring.every((v) => ring.has(v)))); }
      for (const q of over) S.push(`<path d="${line(q.ring)}Z" fill="#dedede"/>`);
      for (let v = 0; v < 8; v++) for (let i = 0; i < 3; i++) if (!(v >> i & 1)) S.push(`<path d="${line([v, v | 1 << i])}" stroke="${col('ink-3')}" stroke-width="0.8" fill="none"/>`);
      for (const q of over) { const m = q.ring.map(P), g = [0, 1].map((i) => (m[0][i] + m[2][i]) / 2); S.push(`<circle cx="${f(g[0])}" cy="${f(g[1])}" r="4.2" fill="#000"/>`); }
      S.push(`<path d="${line(path(o))}" stroke="${col('ink')}" stroke-width="3.2" stroke-linejoin="round" stroke-linecap="round" fill="none"/>`);
      path(o).forEach((v, i) => { const [a, b] = P(v); S.push(`<circle cx="${f(a)}" cy="${f(b)}" r="${i === 0 || i === 3 ? 4.6 : 3.4}" fill="#a6a6a6" stroke="${col('ink')}" stroke-width="0.8"/>`); });
      const g = n % 2 ? -1 : 1, ty = y + 176;
      S.push(`<text x="${f(cx)}" y="${f(ty)}" font-size="13" font-weight="640" text-anchor="middle" fill="${col('ink')}">${o.map((i) => i + 1).join(' ')}</text><rect x="${f(cx - 23)}" y="${f(ty + 8)}" width="17" height="17" rx="4.5" fill="#808080"/><circle cx="${f(cx - 14.5)}" cy="${f(ty + 16.5)}" r="5" fill="${g > 0 ? '#ffffff' : '#000000'}"/><text x="${f(cx)}" y="${f(ty + 21)}" font-size="12" font-weight="600" fill="${col('ink')}">${g > 0 ? '+1' : MINUS + '1'}</text>`);
    });
    return `<g data-steps="${over.length}">${S.join('')}</g>`;
  };

  /* what to write beside the parts of each drawing */
  A.objectLabels = function (id) {
    const E = X.exhibits[id];
    if (id === 'cover') { const d = E.dir[E.unit]; return [[d.map((v) => v * E.R[0]), 'the unit: +1', -12, 14, { a: 'end' }], [d.map((v) => v * E.R[1]), MINUS + '1', 12, -6, { a: 'start' }]]; }
    if (id === 'cross') return E.rows.filter((r) => r.first).map((r) => [E.at[r.m], String(r.first[0]), 13, 5, { a: 'start', size: 11.5 }]);
    if (id === 'turns') { const L = E.D; return [[[-L, -L - 21, L + 12], `x\u00b2 = ${MINUS}1`, 0, 26], [[L, -L - 21, L + 12], 'x\u00b2 = +1', 0, 30], [[-L - 24, -L, L], `y\u00b2 = ${MINUS}1`, -4, 0], [[-L - 24, L, L], 'y\u00b2 = +1', -4, 0]]; }
    if (id === 'band') return E.bands.flatMap((q, b) => [[q.at[0], 'start: +1', 11, 4, { a: 'start', size: 10 }], ...(q.lap < 0 ? [[q.at[q.n], `after one lap: ${MINUS}1`, 0, 17, { size: 10 }]] : []), [[E.centres[b][0], -15, 44], `${q.pair.map((p) => p.join('')).join(' and ')}: ${['equal shared signs', 'opposite shared signs', 'no shared mark'][b]}`, 0, 22, { size: 10 }]]);
    if (id === 'charts') return [...E.marks.map((p, i) => [p, String(i + 1), 0, p[1] > 0 ? -16 : 24, { size: 13 }]), ...E.axes.flatMap((pr, a) => pr.map((e, j) => { const p = [0, 0, 0]; p[a] = (j ? 1 : -1) * E.half * 1.02; return [p, e.join(''), a === 0 ? (j ? 13 : -13) : a === 2 ? (j ? -6 : 8) : 0, a === 1 ? (j ? -5 : 15) : 4, { size: 11.5 }]; }))];
    if (id === 'lap') return [...E.points.map((p) => { const d = sub(p.at, E.centre), l = len(d); return [p.at, String(p.v), l < 1 ? 15 : p.sum.length === 3 ? 0 : d[0] * 0.42, l < 1 ? 14 : d[1] > 1 ? -12 : d[1] < -1 ? 21 : 17, { size: p.sum.length > 2 ? 10 : 12 }]; }), ...E.groups.find((g) => g.name === 'a mark of the free chart').data.map((p, i) => [p, String(i + 1), 0, p[1] > 0 ? -13 : 21, { size: 12 }])];
    if (id === 'apart') return E.at[3].map((p, v) => [p, v ? [0, 1, 2, 3].filter((i) => v >> i & 1).map((i) => i + 1).join('') : 'none', v & 8 ? 0 : p[0] * 0.3, (v & 8 ? 1 : 1.25) * (p[1] > 0 ? -12 : 19), { size: v & 8 ? 9.5 : 12 }]);
    return [...E.sizes['5'].map((p, i) => [p.map((v) => v * 1.17), String(i + 1), 0, 4]), [[0, 0, 0], 'the thing', 14, -10, { a: 'start' }]];
  };
})();
