/* The join as drawings: where each trial runs in the tetrahedron of the four obligations, the grid of the fifteen ways to take some of four,
   and the same tetrahedron in parallel projection for the print plate. Agent-written. Data: data/join.js. */
(function () {
  'use strict';
  const A = window.Atlas, X = window.ATLAS.join, f = (n) => +n.toFixed(2);
  if (!X) return;
  const OBL = ['O1', 'O2', 'O3', 'O4'], R = 60, BOW = 17, LOOP = 33, WIDE = 5.4, GAP = { clash: 3.1, record: 5.2 }, UNIT = { O1: [-Math.sqrt(2 / 3), 1 / 3, Math.SQRT2 / 3], O2: [Math.sqrt(2 / 3), 1 / 3, Math.SQRT2 / 3], O3: [0, 1 / 3, -Math.sqrt(8) / 3], O4: [0, -1, 0] };
  const add = (...v) => [0, 1, 2].map((i) => v.reduce((s, p) => s + p[i], 0)), mul = (k, v) => v.map((x) => k * x), dot = (a, b) => a[0] * b[0] + a[1] * b[1] + a[2] * b[2], cross = (a, b) => [a[1] * b[2] - a[2] * b[1], a[2] * b[0] - a[0] * b[2], a[0] * b[1] - a[1] * b[0]], len = (v) => Math.hypot(...v), unit = (v) => mul(1 / len(v), v), gap = (a, b) => len(add(a, mul(-1, b)));
  const corner = (A.joinCorner = (o) => mul(R, UNIT[o])), middle = (l) => mul(1 / l.length, add(...l.map(corner)));
  /* the place for a trial of three obligations: over the middle of their face. An empty ring stands there when there is none */
  A.joinHub = (l) => (l.length === 4 ? [0, 0, 0] : add(middle(l), mul(l.length === 3 ? 13 : 0, unit(middle(l)))));
  /* a curve as points at equal steps, without the part that lies nearer than 'hole' to its middle */
  function cut(curve, hole) {
    const P = Array.from({ length: 241 }, (_, i) => curve(i / 240)), L = [0];
    for (let i = 1; i < P.length; i++) L.push(L[i - 1] + gap(P[i], P[i - 1]));
    const all = L[240], at = (s) => { let i = 1; while (i < 240 && L[i] < s) i++; const t = (s - L[i - 1]) / (L[i] - L[i - 1] || 1); return add(mul(1 - t, P[i - 1]), mul(t, P[i])); }, leg = (a, b) => { const n = 2 * Math.max(1, Math.round((b - a) / 2.9)); return Array.from({ length: n + 1 }, (_, i) => at(a + ((b - a) * i) / n)); };
    return hole ? { legs: [leg(0, all / 2 - hole), leg(all / 2 + hole, all)], mid: at(all / 2) } : { legs: [leg(0, all)], mid: at(all / 2) };
  }
  /* where trial i runs: between two corners in a bundle, as a loop at one corner, or from three corners to the middle of their face */
  A.joinPath = function (i) {
    const c = X.cases[i], l = c.sets, all = X.sets.find((s) => s.cases.includes(i)).cases, n = all.length, k = all.indexOf(i), hole = GAP[c.out] || 0;
    if (l.length === 2) {
      const [a, b] = l.map(corner), m = unit(middle(l)), s = cross(unit(add(b, mul(-1, a))), m), w = (k - (n - 1) / 2) * Math.min(0.34, 2.3 / Math.max(1, n - 1)), bow = mul(4 * BOW, add(mul(Math.cos(w), m), mul(Math.sin(w), s)));
      return cut((t) => add(mul(1 - t, a), mul(t, b), mul(t * (1 - t), bow)), hole);
    }
    if (l.length === 1) {
      const a = corner(l[0]), out = unit(a), p = unit(cross(out, Math.abs(out[1]) > 0.9 ? [0, 0, 1] : [0, 1, 0])), q = cross(out, p), w = (2 * Math.PI * k) / n + 0.3, tilt = n > 1 ? 0.84 : 0, side = add(mul(Math.cos(w), p), mul(Math.sin(w), q)), d = add(mul(Math.cos(tilt), out), mul(Math.sin(tilt), side)), e = unit(cross(d, n > 1 ? out : p));
      return cut((t) => { const u = 2 * Math.PI * t, z = (1 - Math.cos(u)) / 2; return add(a, mul(LOOP * z, d), mul(WIDE * Math.sin(u) * z, e)); }, hole);
    }
    const hub = A.joinHub(l), m = middle(l), legs = l.map((o) => { const a = corner(o), g = cut((t) => add(mul(1 - t, a), mul(t, m), mul(2 * t - t * t, add(hub, mul(-1, m)))), 0).legs[0]; return hole ? g.filter((p) => gap(p, hub) > hole) : g; });
    return { legs, mid: hub };
  };

  /* ---------------------------------------------------------------- tokens and the grid */
  const mono = (c) => c || 'none';
  /* one trial as a short strand, 24 wide */
  A.joinToken = function (out, x, y, ink) {
    const l = (a, b, w, d) => `<path d="M${f(x + a)} ${f(y)}H${f(x + b)}" stroke="${ink}" stroke-width="${w}" stroke-linecap="${d ? 'butt' : 'round'}"${d ? ` stroke-dasharray="${d}"` : ''} fill="none"/>`;
    if (out === 'fits') return l(-10, 10, 4.4);
    if (out === 'clash') return l(-10, -4.4, 4.4) + l(4.4, 10, 4.4);
    if (out === 'record') return l(-10, -6.9, 4.4) + l(6.9, 10, 4.4) + `<circle cx="${f(x)}" cy="${f(y)}" r="3.5" fill="${ink}"/>`;
    if (out === 'ask') return l(-11.5, 11.5, 1.8, '3.4 2.35');
    return [-10, -5, 0, 5, 10].map((d) => `<circle cx="${f(x + d)}" cy="${f(y)}" r="1.5" fill="${ink}"/>`).join('');
  };
  const inkOf = (A.joinInk = (c, col) => col(c.role || 'ink-3'));
  A.joinSays = (c) => `${c.name}. ${c.sets.map((o) => o + ' ' + A.OBL[o].name).join(', ')}. ${X.outs[c.out].name}. Record ${c.records[0]}`;
  /* the grid: one column for each way to take some of the four, a dot for each obligation in it, and above it one token for each trial */
  A.joinGrid = function (o) {
    const w = o.w, col = o.col, left = o.left || 158, sz = o.size || 12, cw = (w - left - 8) / 15, step = 16.5, most = Math.max(...X.sets.map((s) => s.cases.length)), two = cw >= 50, rows = two ? Math.ceil(most / 2) : most, top = rows * step + 12, line = 21, S = [], live = !!o.live, on = o.on || (() => true), act = (a) => (live ? ` role="button" tabindex="0" ${a}` : '');
    const x = (j) => left + cw * (j + 0.5), y = (r) => top + 14 + line * r, H = top + 14 + line * 4 + 14;
    OBL.forEach((b, r) => S.push(`<path d="M${left - 4} ${f(y(r))}H${f(w - 4)}" stroke="${col('line-2')}" stroke-width="0.8"/><text x="0" y="${f(y(r) + 4.2)}" font-size="${sz}" fill="${col('ink')}"><tspan font-weight="640">${b}</tspan> ${A.OBL[b].name}</text>`));
    S.push(`<text x="0" y="${f(top - 3)}" font-size="${sz - 0.7}" fill="${col('ink-2')}">one strand, one trial</text><text x="0" y="${f(H - 3)}" font-size="${sz - 0.7}" fill="${col('ink-2')}">number of trials</text>`);
    X.sets.forEach((s, j) => {
      const r = s.of.map((b) => OBL.indexOf(b)), n = s.cases.length, say = `${s.of.map((b) => b + ' ' + A.OBL[b].name).join(' with ')}: ${n || 'no'} trial${n === 1 ? '' : 's'}`;
      S.push(`<g class="cl" data-s="${j}"${act(`aria-label="${say}"${o.set === j ? ' aria-pressed="true"' : ''}`)}><rect x="${f(x(j) - cw / 2 + 1)}" y="${f(top + 1)}" width="${f(cw - 2)}" height="${f(line * 4 + 26)}" rx="6" fill="${o.set === j ? col('surface-2') : 'transparent'}" stroke="${o.set === j ? col('ink') : 'none'}"/>${[0, 1, 2, 3].filter((k) => !r.includes(k)).map((k) => `<circle cx="${f(x(j))}" cy="${f(y(k))}" r="2" fill="${col('line-2')}"/>`).join('')}${r.length > 1 ? `<path d="M${f(x(j))} ${f(y(r[0]))}V${f(y(r[r.length - 1]))}" stroke="${col('ink')}" stroke-width="2"/>` : ''}${r.map((k) => `<circle cx="${f(x(j))}" cy="${f(y(k))}" r="5.2" fill="${col('ink')}"/>`).join('')}<text x="${f(x(j))}" y="${f(H - 3)}" font-size="${sz - 0.4}" text-anchor="middle" font-weight="${n ? 640 : 400}" fill="${col(n ? 'ink' : 'ink-2')}">${n}</text></g>`);
      const wide = two && n > rows - 1 ? 2 : 1;
      s.cases.forEach((i, k) => { const c = X.cases[i], px = x(j) + (wide === 2 ? (k % 2 ? 13.2 : -13.2) : 0), py = top - 9 - step * Math.floor(k / wide); S.push(`<g class="tk" data-t="${i}" data-out="${c.out}" data-role="${mono(c.role)}" data-on="${on(i) ? 1 : 0}"${act(`aria-label="${A.joinSays(c).replace(/"/g, '&quot;')}"${o.sel === i ? ' aria-pressed="true"' : ''}`)}><rect x="${f(px - 13)}" y="${f(py - step / 2)}" width="26" height="${step}" rx="4" fill="${o.sel === i ? col('surface-2') : 'transparent'}" stroke="${o.sel === i ? col('ink') : 'none'}"/>${A.joinToken(c.out, px, py, on(i) ? inkOf(c, col) : col('line-2'))}</g>`); });
    });
    return { svg: `<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 ${f(w)} ${f(H)}" width="${f(w)}" height="${f(H)}" data-trials="${X.cases.length}" data-sets="${X.sets.length}" font-family="'Inter Atlas', Inter, system-ui, sans-serif">${S.join('')}</svg>`, w, h: H };
  };

  /* ---------------------------------------------------------------- the tetrahedron on paper */
  A.joinDrawing = function (v, col) {
    const c = Math.cos(v.yaw), s = Math.sin(v.yaw), cp = Math.cos(v.pitch), sp = Math.sin(v.pitch), k = v.scale, P = (p) => [(p[0] * c - p[2] * s) * k, -(p[1] * cp - (p[0] * s + p[2] * c) * sp) * k], deep = (p) => p[1] * sp + (p[0] * s + p[2] * c) * cp, O = [], d = (l) => 'M' + l.map((p) => P(p).map(f).join(' ')).join('L');
    for (let a = 0; a < 4; a++) for (let b = 0; b < a; b++) O.push([-900, `<path d="${d([corner(OBL[a]), corner(OBL[b])])}" stroke="${col('ink-3')}" stroke-width="0.7" fill="none"/>`]);
    X.cases.forEach((q, i) => { const g = A.joinPath(i), ink = inkOf(q, col), ask = q.out === 'ask'; for (const l of g.legs) for (let j = 1; j < l.length; j += 3) { const part = l.slice(j - 1, j + 3); O.push([deep(part[part.length >> 1]), `<path d="${d(part)}" stroke="#fff" stroke-width="${ask ? 0 : 3.1 * k * 0.95}" fill="none"/>`], [deep(part[part.length >> 1]) + 0.01, `<path d="${d(part)}" stroke="${ink}" stroke-width="${ask ? 1 : 2.1 * k}" stroke-linecap="${ask ? 'butt' : 'round'}"${ask ? ' stroke-dasharray="4 3"' : ''} fill="none"/>`]); } if (q.out === 'record') { const p = P(g.mid); O.push([deep(g.mid) + 1, `<circle cx="${f(p[0])}" cy="${f(p[1])}" r="${f(2.5 * k)}" fill="${ink}" stroke="#fff" stroke-width="0.5"/>`]); } });
    for (const t of X.sets.filter((t) => t.of.length > 2 && !t.cases.length)) { const h = A.joinHub(t.of), n = t.of.length === 4 ? null : unit(h), p = n ? unit(cross(n, Math.abs(n[1]) > 0.9 ? [1, 0, 0] : [0, 1, 0])) : [1, 0, 0], q = n ? cross(n, p) : [0, 1, 0], r = n ? 5.4 : 7; O.push([deep(h), `<path d="${d(Array.from({ length: 41 }, (_, i) => add(h, mul(r * Math.cos((i * Math.PI) / 20), p), mul(r * Math.sin((i * Math.PI) / 20), q))))}z" stroke="${col('ink-2')}" stroke-width="1.1" fill="none" data-empty="${t.of.join('')}"/>`]); }
    for (const o of OBL) { const p = P(corner(o)); O.push([deep(corner(o)) + 6, `<circle cx="${f(p[0])}" cy="${f(p[1])}" r="${f(4.4 * k)}" fill="${col('ink')}"/>`]); }
    return `<g data-object="join" data-trials="${X.cases.length}">${O.sort((a, b) => a[0] - b[0]).map((o) => o[1]).join('')}</g>`;
  };
  A.joinSpot = (p, v) => { const c = Math.cos(v.yaw), s = Math.sin(v.yaw), cp = Math.cos(v.pitch), sp = Math.sin(v.pitch); return [(p[0] * c - p[2] * s) * v.scale, -(p[1] * cp - (p[0] * s + p[2] * c) * sp) * v.scale]; };
})();
