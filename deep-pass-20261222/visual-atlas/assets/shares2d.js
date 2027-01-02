/* Shares: the one linear map from four shares to a place, the state of a run at any number of things, and the vector drawings for the page and the
   print plate. Agent-written. Data: data/shares.js, computed with exact integers by tools/shares.py. */
(function () {
  'use strict';
  const A = window.Atlas, X = window.ATLAS.shares, f = (n) => +n.toFixed(2);
  if (!X) return;
  const R = 100;
  const ROLE = (id) => { const n = ((window.ATLAS.claims || {}).nodes || []).find((c) => c.id === id); return n ? n.status : 'control'; };
  A.SHARE_CASES = ['rounds', 'single', 'levels', 'rule', 'lot'];
  A.SHARE_SETS = ['point', 'knot', 'edges', 'all'];
  A.ANSWERS = ['other to neither', 'other to B only', 'other to A only', 'other to both'];
  A.EQUAL = X.size.map((s) => s / X.meanings);
  /* four shares to a place: each corner, as often as its answer is given */
  A.sharePlace = (p) => [0, 1, 2].map((k) => R * (p[0] * X.place[0][k] + p[1] * X.place[1][k] + p[2] * X.place[2][k] + p[3] * X.place[3][k]));
  A.pct = (v) => (v < 0.0005 && v > 1e-9 ? 'under 0.1%' : `${(v * 100).toFixed(v > 0.9995 && v < 1 ? 2 : 1)}%`);
  /* a number of things from its digits: exact while it is small, then two figures and a power of ten */
  const SUP = (n) => String(n).replace(/\d/g, (c) => '\u2070\u00b9\u00b2\u00b3\u2074\u2075\u2076\u2077\u2078\u2079'[c]);
  A.things = (d) => { if (d < 5.3) return A.fmt(Math.round(10 ** d)); const k = Math.floor(d + 1e-9), m = 10 ** (d - k); return m.toFixed(2) === '10.00' ? `10${SUP(k + 1)}` : `${m.toFixed(2)} \u00d7 10${SUP(k)}`; };
  A.power = (d) => (d === 1 ? '10' : `10${SUP(d)}`);

  /* the runs of a case. A run is a list of [four shares, digits of the number of things]. 'steps': only the listed states exist, nothing lies between them */
  A.shareRuns = function (id, set) {
    const N = X.notes[id], role = N.claim ? null : N.role, of = (r, more) => ({ role: role || ROLE(N.claim), ...r, ...more });
    if (id === 'rounds') return [...X.rounds.map((r, i) => of(r, { steps: true, name: `start ${i + 1}: ${r.name}` })), of(X.swing, { steps: true, role: 'countermodel', name: 'only three meanings', control: true })];
    if (id === 'single') return X.single.map((r) => of(r));
    if (id === 'levels') return X.levels[set || 'all'].map((r) => of(r, { name: `round ${r.level}: ${r.what}`, part: true }));
    /* a simulation shows and proves nothing, so it has no role and no colour */
    if (id === 'lot') return X.lot.map((r) => of(r, { name: 'simulated ' + r.name, role: 'simulated', thin: true }));
    return [...X.rule.map((r, i) => of(r, { thin: i === 1 })), of(X.otherwise, { steps: true, role: 'countermodel', control: true })];
  };
  A.shareInk = (r) => (r.role === 'simulated' ? 'ink-3' : r.role);
  /* what joins two completed rounds is no way that the shares go, so it has no role and no colour */
  A.roundInk = (r) => (r.steps ? 'line-2' : A.shareInk(r));
  /* where the rounds of a walk end: there the result for complete rounds holds, with its own role */
  A.roundEnds = (runs) => runs.filter((r) => r.part).map((r) => r.path[r.path.length - 1]);
  A.ROUND_ROLE = ROLE(X.notes.rounds.claim);
  /* how many runs a case shows, in words */
  A.shareN = (id) => ({ rounds: `${X.rounds.length} starts, ${X.rounds[0].path.length - 1} rounds each`, single: `${X.single.length} targets, up to ${upTo(X.single)} things`, levels: `${A.SHARE_SETS.length} sets, ${X.levels.all.length} rounds each`, rule: `${X.rule.length} rules, up to ${upTo(X.rule)} things`, lot: `${A.fmt(X.lots.runs.length)} simulated runs, up to ${upTo(X.lot)} things` })[id];
  const upTo = (l) => A.things(Math.max(...l.map((r) => r.path[r.path.length - 1][4])));
  /* the 1,000 simulated runs: the four shares of each at mark m, and for each answer five levels: one run in 20 lies below the first, a quarter below the
     second, half below the third, and so on upwards */
  const LOT = X.lots, Q5 = [0.05, 0.25, 0.5, 0.75, 0.95];
  A.lotShares = (k, m) => { const n = LOT.start + LOT.acts[m], r = LOT.runs[k], a = r[3 * m] / n, b = r[3 * m + 1] / n, c = r[3 * m + 2] / n; return [a, b, c, 1 - a - b - c]; };
  A.lotDigits = LOT.acts.map((t) => Math.log10(LOT.start + t));
  A.lotMark = (d) => { let m = 0; while (m + 1 < LOT.acts.length && A.lotDigits[m + 1] <= d + 1e-9) m++; return m; };
  A.lotLevels = LOT.acts.map((_, m) => { const all = LOT.runs.map((_, k) => A.lotShares(k, m)); return [0, 1, 2, 3].map((a) => { const v = all.map((p) => p[a]).sort((x, y) => x - y); return Q5.map((q) => { const t = q * (v.length - 1), i = Math.floor(t); return v[i] + (v[Math.min(i + 1, v.length - 1)] - v[i]) * (t - i); }); }); });
  /* the shares when there are 10^d things. Between two stops all acts serve one mix, so the shares move on a straight line: p = mix + (n0 / n)(p0 - mix) */
  A.shareAt = function (run, d) {
    const P = run.path, n = P.length;
    if (d >= P[n - 1][4]) return P[n - 1];
    if (d <= P[0][4]) return P[0];
    let i = 1;
    while (P[i][4] <= d) i++;
    const a = P[i - 1], b = P[i];
    if (run.steps) return a;
    const k = (1 - 10 ** (a[4] - d)) / (1 - 10 ** (a[4] - b[4]));
    return [0, 1, 2, 3].map((j) => a[j] + (b[j] - a[j]) * k).concat(d);
  };
  /* ask for shares of your own: the same recipe as in tools/shares.py, for one act at a time */
  A.shareAsk = function (t) {
    const Q = X.ask, sum = t.reduce((a, b) => a + b, 0), law = Q.answer.map((a) => t[a] / sum / X.size[a]), pt = (c) => { const g = [0, 0, 0, 0]; let n = 0; c.forEach((v, i) => { g[Q.answer[i]] += v; n += v; }); return [...g.map((v) => v / n), Math.log10(n)]; };
    let c = Q.warm, spare = 1;
    const path = [pt(c)];
    for (const k of Q.blocks) {
      const lin = (k * (k + 1)) / 2, sq = (k * (k + 1) * (2 * k + 1)) / 6, n = Q.warm.map((w, i) => w + lin + Math.floor(law[i] * sq + 1e-9));
      const ready = Q.other.map((o, i) => o.reduce((s, u) => s + c[u - 1] * c[(u ^ (i + 1)) - 1], 0));
      n.forEach((v, i) => { spare = Math.min(spare, 1 - (Q.used[i] + v - Q.warm[i]) / ready[i]); });
      c = n;
      path.push(pt(c));
    }
    return { name: 'your own target', role: 'countermodel', target: t.map((v) => v / sum), path, spare };
  };

  /* ---------------------------------------------------------------- charts */
  const LX = (d) => Math.log2(Math.max(0.6, d)), TICKS = [1, 2, 3, 4, 5, 6, 8, 10, 15, 20, 30, 50, 100, 200, 300, 500, 1000];
  A.shareSpan = (runs) => [Math.min(...runs.map((r) => r.path[0][4])), Math.max(...runs.map((r) => r.path[r.path.length - 1][4]))];
  /* four small charts side by side, one for each answer: the share against the number of things. o: {w, h, at, focus, col, size, gap} */
  A.shareCharts = function (runs, o) {
    const col = o.col, gap = o.gap || 18, L = 38, cols = o.cols || 4, cell = o.h / Math.ceil(4 / cols), W = (o.w - L - 10 - (cols - 1) * gap) / cols, top = 26, H = cell - top - 27, [d0, d1] = o.span || A.shareSpan(runs), x0 = LX(d0), x1 = LX(d1), sx = (d) => ((LX(d) - x0) / (x1 - x0 || 1)) * W, sy = (v) => top + (1 - v) * H, z = o.size || 11, S = [];
    const many = runs.length > 20, lone = o.focus >= 0 ? runs[o.focus] : runs.length === 1 ? runs[0] : null, ticks = TICKS.filter((t) => t > d0 * 1.02 && t < d1 * 0.99).reduce((l, t) => (l.length && sx(t) - sx(l[l.length - 1]) < 30 ? l : [...l, t]), []);
    for (let a = 0; a < 4; a++) {
      const X0 = L + (a % cols) * (W + gap), Y0 = Math.floor(a / cols) * cell, g = [];
      g.push(`<text x="0" y="12" font-size="${z + 0.5}" font-weight="620" fill="${col('ink')}">${A.ANSWERS[a]}</text>`);
      for (const v of [0, 0.5, 1]) g.push(`<path d="M0 ${f(sy(v))}H${f(W)}" stroke="${col('line')}" stroke-width="1"/>`, a % cols ? '' : `<text x="-7" y="${f(sy(v) + 3.6)}" font-size="${z - 1}" text-anchor="end" fill="${col('ink-2')}">${v * 100}%</text>`);
      for (const t of ticks) g.push(`<path d="M${f(sx(t))} ${f(sy(0))}v4" stroke="${col('line-2')}" stroke-width="1"/><text x="${f(sx(t))}" y="${f(sy(0) + 15)}" font-size="${z - 1}" text-anchor="middle" fill="${col('ink-2')}">${A.power(t)}</text>`);
      const e = A.EQUAL[a];
      const lines = runs.map((r, i) => {
        const on = o.focus == null || o.focus < 0 ? !r.control : o.focus === i, w = on ? (many && o.focus !== i ? 0.9 : 1.7) : 0.8, op = on ? (many && o.focus !== i ? 0.5 : 1) : 0.14;
        let d = '';
        if (r.steps) d = r.path.map((p, j) => `${j ? 'L' : 'M'}${f(sx(p[4]))} ${f(sy(p[a]))}`).join('');
        else { /* the stops, and enough points between them to show the true curve */
          const P = r.path;
          d = `M${f(sx(P[0][4]))} ${f(sy(P[0][a]))}`;
          for (let j = 1; j < P.length; j++) { const u = sx(P[j - 1][4]), v = sx(P[j][4]), n = Math.min(40, Math.ceil((v - u) / 1.2)), k = P[j][a] - P[j - 1][a]; for (let m = 1; m < n; m++) { const xx = u + ((v - u) * m) / n, dd = 2 ** (x0 + (xx / W) * (x1 - x0)); if (dd > P[j - 1][4] && dd < P[j][4] && Math.abs(k) > 1e-3) d += `L${f(xx)} ${f(sy(A.shareAt(r, dd)[a]))}`; } d += `L${f(v)} ${f(sy(P[j][a]))}`; }
        }
        const dots = r.steps && on ? r.path.map((p) => `<circle cx="${f(sx(p[4]))}" cy="${f(sy(p[a]))}" r="${!many || o.focus === i ? 2.1 : 1.25}" fill="${col(A.shareInk(r))}"/>`).join('') : '';
        return `<g opacity="${op}"><path d="${d}" stroke="${col(A.roundInk(r))}" stroke-width="${r.thin ? w * 0.45 : r.steps && many ? w * 0.6 : r.role === 'simulated' && o.focus !== i ? 0.7 : w}" stroke-linejoin="round"/>${dots}</g>`;
      });
      if (o.bands) { const m = A.lotDigits.map((d, i) => i).filter((i) => A.lotDigits[i] >= d0 - 1e-9), band = (i, j, op) => `<path data-band="${i}-${j}" d="M${m.map((k) => `${f(sx(A.lotDigits[k]))} ${f(sy(A.lotLevels[k][a][i]))}`).join('L')}L${m.slice().reverse().map((k) => `${f(sx(A.lotDigits[k]))} ${f(sy(A.lotLevels[k][a][j]))}`).join('L')}z" fill="${col('ink-3')}" opacity="${op}"/>`; g.push(band(0, 4, 0.2), band(1, 3, 0.34), `<path data-band="2" d="M${m.map((k) => `${f(sx(A.lotDigits[k]))} ${f(sy(A.lotLevels[k][a][2]))}`).join('L')}" stroke="${col('ink-2')}" stroke-width="1.6"/>`); }
      g.push(...lines, ...A.roundEnds(runs).map((p) => `<circle data-end="1" cx="${f(sx(p[4]))}" cy="${f(sy(p[a]))}" r="2.1" fill="${col(A.ROUND_ROLE)}"/>`), `<path d="M0 ${f(sy(e))}H${f(W)}" stroke="${col('ink')}" stroke-width="1"/>`, a === 3 ? `<text x="${f(W)}" y="${f(sy(e) - 4)}" font-size="${z - 1}" text-anchor="end" fill="${col('ink')}" stroke="${col('surface')}" stroke-width="3" paint-order="stroke">equal</text>` : '');
      if (o.at != null && o.at < d1) g.push(`<path d="M${f(sx(Math.max(o.at, d0)))} ${f(sy(1))}V${f(sy(0))}" stroke="${col('ink')}" stroke-width="1.2"/>`);
      if (lone) { const p = A.shareAt(lone, o.at == null ? 1e9 : o.at); g.push(`<text x="${f(W)}" y="12" font-size="${z + 0.5}" text-anchor="end" fill="${col('ink')}" font-variant-numeric="tabular-nums">${A.pct(p[a])}</text>`); }
      S.push(`<g transform="translate(${f(X0)} ${f(Y0)})" data-answer="${a}">${g.join('')}</g>`);
    }
    return `<g fill="none" data-runs="${runs.length}">${S.join('')}</g>`;
  };
  /* six small charts, one for each rule: the largest group of acts that the rule cannot tell apart, round by round */
  A.lookChart = function (o) {
    const col = o.col, N = X.notes.rule.look, rows = X.look.rows, n = rows.length, cols = o.cols || n, gap = 16, L = 38, W = (o.w - L - 10 - (cols - 1) * gap) / cols, lines = Math.ceil(n / cols), cell = o.h / lines, z = o.size || 11, S = [];
    rows.forEach((r, i) => {
      const cx = L + (i % cols) * (W + gap), cy = Math.floor(i / cols) * cell, top = 30, H = cell - top - 26, bw = W / 8, sy = (v) => top + (1 - v) * H, g = [`<text x="0" y="12" font-size="${z}" font-weight="620" fill="${col('ink')}">${N.names[i]}</text>`];
      for (const v of [0, 0.5, 1]) g.push(`<path d="M0 ${f(sy(v))}H${f(W)}" stroke="${col('line')}" stroke-width="1"/>`, i % cols ? '' : `<text x="-7" y="${f(sy(v) + 3.6)}" font-size="${z - 1}" text-anchor="end" fill="${col('ink-2')}">${v * 100}%</text>`);
      r.part.forEach((v, k) => { const h = Math.max(1, v * H), x = k * bw + 2, w = bw - 4, c = Math.min(3, w / 2, h / 2); g.push(`<path data-part="${v}" d="M${f(x)} ${f(sy(0))}v${f(-(h - c))}q0 ${f(-c)} ${f(c)} ${f(-c)}h${f(w - 2 * c)}q${f(c)} 0 ${f(c)} ${f(c)}v${f(h - c)}z" fill="${col('price')}"/>`); if (i % cols === 0 || lines > 1 || cols === n) g.push(`<text x="${f(x + w / 2)}" y="${f(sy(0) + 14)}" font-size="${z - 1.5}" text-anchor="middle" fill="${col('ink-2')}">${k + 1}</text>`); });
      r.least.forEach((v, k) => { const x = (6 + k) * bw + 2, w = bw - 4; g.push(`<path data-least="${v}" d="M${f(x + 0.6)} ${f(sy(0))}V${f(sy(v) + 0.6)}H${f(x + w - 0.6)}V${f(sy(0))}" stroke="${col('price')}" stroke-width="1.3"/><text x="${f(x + w / 2)}" y="${f(sy(0) + 14)}" font-size="${z - 1.5}" text-anchor="middle" fill="${col('ink-2')}">${k + 7}</text>`); });
      /* say the last height where it is not plain from the axis */
      const say = (v) => (v > 0.9995 ? '100%' : A.pct(v)), last = r.least.length ? r.least[1] : r.part[5], lx = r.least.length ? 7.5 : 5.5;
      g.push(`<text x="${f(Math.min(lx * bw, W - 14))}" y="${f(sy(last) - 5)}" font-size="${z - 0.5}" font-weight="600" text-anchor="${lx > 7 ? 'end' : 'middle'}" dx="${lx > 7 ? f(bw / 2) : 0}" fill="${col('ink')}">${r.least.length ? (last > 0.9995 ? '' : 'at least ') : ''}${say(last)}</text>`);
      S.push(`<g transform="translate(${f(cx)} ${f(cy)})" data-back="${r.back}">${g.join('')}</g>`);
    });
    return `<g fill="none">${S.join('')}</g>`;
  };

  /* ---------------------------------------------------------------- the tetrahedron as a vector drawing, painted from back to front */
  A.simplexDrawing = function (runs, v, col, o) {
    o = o || {};
    const c = Math.cos(v.spin), n = Math.sin(v.spin), cp = Math.cos(v.pitch), sp = Math.sin(v.pitch), s = v.scale, L = [], put = (z, t) => L.push([z, t]);
    const turn = (q) => { const x = q[0] * c + q[2] * n, z = -q[0] * n + q[2] * c; return [x * s, -(q[1] * cp - z * sp) * s, q[1] * sp + z * cp]; }, P = (p) => turn(A.sharePlace(p));
    /* a line in pieces, each at its own depth. The paper-coloured outline shows which line is in front. It lies deeper than one piece is long, so a line
       never cuts itself: a broken line would say ‘supplied’ */
    const STEP = 9, seg = (a, b, w, tone, cut) => { const q = `M${f(a[0])} ${f(a[1])}L${f(b[0])} ${f(b[1])}`, z = (a[2] + b[2]) / 2; if (cut) put(z - STEP - 1, `<path d="${q}" stroke="${col('surface')}" stroke-width="${f(w + (runs.length > 5 && o.id === 'levels' ? 0.9 : 1.8))}" stroke-linecap="butt"/>`); put(z, `<path d="${q}" stroke="${tone}" stroke-width="${f(w)}"/>`); };
    const split = (a, b, w, tone, cut) => { const k = Math.max(1, Math.ceil(Math.abs(b[2] - a[2]) / STEP)); for (let i = 0; i < k; i++) { const u = a.map((x, j) => x + ((b[j] - x) * i) / k), m = a.map((x, j) => x + ((b[j] - x) * (i + 1)) / k); seg(u, m, w, tone, cut); } };
    const C = [0, 1, 2, 3].map((a) => P([0, 1, 2, 3].map((b) => +(a === b))));
    for (let a = 0; a < 4; a++) { put(C[a][2], `<circle cx="${f(C[a][0])}" cy="${f(C[a][1])}" r="2.4" fill="${col('ink-3')}"/>`); for (let b = 0; b < a; b++) split(C[a], C[b], 1, col('ink-3'), true); }
    const e = P(A.EQUAL);
    runs.forEach((r, i) => {
      if (o.skip && o.skip(r, i)) return;
      const Q = r.path.map(P), tone = col(A.shareInk(r)), join = col(A.roundInk(r)), w = r.steps ? 0.5 : (o.width || 1.3) * (r.thin ? 0.5 : 1);
      for (let j = 1; j < Q.length; j++) { const l = Math.hypot(Q[j][0] - Q[j - 1][0], Q[j][1] - Q[j - 1][1]); if (l > 0.05) split(Q[j - 1], Q[j], r.part && !r.stops ? w * 0.5 : w, join, !r.steps); }
      if (r.steps) for (const q of Q) put(q[2] + 0.5, `<circle cx="${f(q[0])}" cy="${f(q[1])}" r="1.5" fill="${tone}"/>`);
      const z = Q[Q.length - 1];
      if (r.part) put(z[2] + 2, `<circle data-end="1" cx="${f(z[0])}" cy="${f(z[1])}" r="2" fill="${col(A.ROUND_ROLE)}"/>`);
      if (!r.part) put(z[2] + 2, `<circle cx="${f(z[0])}" cy="${f(z[1])}" r="2.6" fill="${tone}" stroke="${col('surface')}" stroke-width=".9"/>`);
      if (r.target) { const t = P(r.target), k = 5; put(t[2] + 4, `<path d="M${f(t[0] - k)} ${f(t[1] - k)}h${2 * k}v${2 * k}h${-2 * k}z" stroke="${col('supplied')}" stroke-width="1.5" stroke-dasharray="4.4 2.3" fill="none"/>`); }
    });
    if (o.cloud) LOT.runs.forEach((_, k) => { const q = P(A.lotShares(k, LOT.acts.length - 1)); put(q[2], `<circle cx="${f(q[0])}" cy="${f(q[1])}" r="0.8" fill="${col('ink-3')}"/>`); });
    put(1e3, `<circle cx="${f(e[0])}" cy="${f(e[1])}" r="6.2" stroke="${col('ink')}" stroke-width="1" fill="none"/>`);
    L.sort((a, b) => a[0] - b[0]);
    const nm = o.names || ['neither', 'only B', 'only A', 'both'], at = (a) => { const q = C[a], d = Math.hypot(q[0], q[1]) || 1; return [q[0] + (q[0] / d) * 9, q[1] + (q[1] / d) * 11 + 3.5, Math.abs(q[0]) < 8 ? 'middle' : q[0] > 0 ? 'start' : 'end']; };
    return `<g fill="none" stroke-linecap="round" data-case="${o.id || ''}" data-runs="${runs.length}">${L.map((l) => l[1]).join('')}${nm.map((t, a) => { const [x, y, k] = at(a); return `<text x="${f(x)}" y="${f(y)}" font-size="${o.size || 11}" text-anchor="${k}" fill="${col('ink-2')}">${t}</text>`; }).join('')}</g>`;
  };
})();
