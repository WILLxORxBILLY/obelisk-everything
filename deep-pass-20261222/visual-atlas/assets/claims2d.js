/* The claim graph as a 2D schematic. One function draws both the plate inside claims.html and the print plate, from the same grid and the
   same wires as the 3D view (data/claims-layout.js). Agent-written. */
(function () {
  'use strict';
  const A = window.Atlas;
  const f = (n) => +n.toFixed(2);
  let ctx;
  const width = (s, font) => { ctx = ctx || document.createElement('canvas').getContext('2d'); ctx.font = font; return ctx.measureText(s).width; };
  A.wrap = function (s, font, max, lines) {
    const out = [];
    let line = '';
    for (const w of String(s).split(/\s+/)) {
      const t = line ? line + ' ' + w : w;
      if (line && width(t, font) > max) { out.push(line); line = w; } else line = t;
    }
    if (line) out.push(line);
    if (lines && out.length > lines) { out.length = lines; let l = out[lines - 1]; while (l && width(l + '\u2026', font) > max) l = l.slice(0, -1); out[lines - 1] = l.trimEnd() + '\u2026'; }
    return out;
  };
  A.roundPath = function (p, r) {
    let d = `M${f(p[0][0])} ${f(p[0][1])}`;
    for (let i = 1; i < p.length - 1; i++) {
      const [ax, ay] = p[i - 1], [bx, by] = p[i], [cx, cy] = p[i + 1];
      const l1 = Math.hypot(bx - ax, by - ay), l2 = Math.hypot(cx - bx, cy - by), q = Math.min(r, l1 / 2, l2 / 2);
      d += `L${f(bx - ((bx - ax) / l1) * q)} ${f(by - ((by - ay) / l1) * q)}Q${f(bx)} ${f(by)} ${f(bx + ((cx - bx) / l2) * q)} ${f(by + ((cy - by) / l2) * q)}`;
    }
    const e = p[p.length - 1];
    return d + `L${f(e[0])} ${f(e[1])}`;
  };
  /* who carries the verdict for each obligation: countermodels with a solid line into Q, and later claims that agree */
  A.carriers = function (claims) {
    const by = new Map(claims.nodes.map((n) => [n.id, n])), out = {};
    for (const o of ['O1', 'O2', 'O3', 'O4']) out[o] = { rests: [], agrees: [] };
    for (const e of claims.edges) if (e.target === 'Q' && out[by.get(e.source).obligation]) (out[by.get(e.source).obligation][e.kind === 'rests' ? 'rests' : 'agrees']).push(e.source);
    return out;
  };
  /* what was rechecked for the verdict, obligation by obligation: AUDIT.md section 1, the verdict line */
  A.VERDICT_EV = { O1: 'full', O2: 'none', O3: 'part', O4: 'none' };
  A.VERDICT_SAY = { O1: 'rechecked here in Lean', O2: 'written proofs, reported', O3: 'rechecked here in part, own exact code', O4: 'written proofs, reported' };

  /* the revision triangle of engineering drawings: how many later editions changed this claim */
  A.revision = (n, x, y, col, k) => `<g class="rev"><path d="M${f(x)} ${f(y - 7.4 * k)}L${f(x + 7.2 * k)} ${f(y + 5 * k)}H${f(x - 7.2 * k)}z" fill="${col('surface')}" stroke="${col('ink-2')}" stroke-width="${f(1.1 * k)}" stroke-linejoin="round"/><text x="${f(x)}" y="${f(y + 3.3 * k)}" font-size="${f(7.6 * k)}" font-weight="640" text-anchor="middle" fill="${col('ink-2')}">${n}</text></g>`;

  A.claimPlate = function (claims, L, opt) {
    opt = opt || {};
    const print = !!opt.print, col = opt.col || ((c) => 'var(--' + c + ')');
    const font = "'Inter Atlas', system-ui, sans-serif", mono = "'Mono Atlas', ui-monospace, monospace";
    const by = new Map(claims.nodes.map((n) => [n.id, n]));
    const S = [], esc = A.esc;
    const txt = (x, y, s, size, o) => { o = o || {}; return `<text x="${f(x)}" y="${f(y)}" font-size="${size}"${o.w ? ` font-weight="${o.w}"` : ''}${o.a ? ` text-anchor="${o.a}"` : ''}${o.m ? ` style="font-family:${mono}"` : ''} fill="${col(o.c || 'ink')}"${o.x || ''}>${esc(s)}</text>`; };
    const bays = L.bays, rows = L.rows, kinds = L.rowkind, Qb = L.boxes['Q'], Jb = L.boxes['Q-join'];
    const supTop = rows[kinds.findIndex((k) => k[1] === 'sup')][0], H = L.h, W = L.w;
    /* floor band for supplied premises, and the separators between obligations */
    S.push(`<g class="zones"><rect x="0" y="${f(supTop - 12)}" width="${f(W)}" height="${f(H - supTop + 12 + 26)}" rx="10" fill="${col('supplied')}" fill-opacity="0.06"/>`);
    for (const o of ['O2', 'O3', 'O4']) S.push(`<path d="M${f(bays[o][0])} ${f(Qb[1] + Qb[3] + 8)}V${f(H + 8)}" stroke="${col('line-2')}" stroke-width="1" fill="none"/>`);
    S.push(txt(12, H + 17, 'Supplied premises: stated by someone, not forced and not adopted', print ? 13 : 12, { c: 'supplied-line', w: 600 }) + txt(12, Qb[1] - (print ? 16 : 13), 'Between the beams: what bears on the join', print ? 13 : 12, { c: 'ink-3', w: 600 }) + '</g>');
    /* wires, each with a casing so that crossings read as one wire passing over another */
    S.push('<g class="wires">');
    claims.edges.forEach((e, i) => {
      const p = L.paths[i], n = p.length, [x1, y1] = p[n - 1], [x0, y0] = p[n - 2], l = Math.hypot(x1 - x0, y1 - y0) || 1, dx = (x1 - x0) / l, dy = (y1 - y0) / l, s = print ? 5.4 : 5;
      const back = { rests: s * 1.5, restricts: s * 0.3, refines: s * 1.45, agrees: s * 0.7, analogy: s * 0.3 }[e.kind];
      const q = p.slice(0, n - 1).concat([[x1 - dx * back, y1 - dy * back]]), d = A.roundPath(q, 7), K = A.EDGE[e.kind], ink = col('ink-2');
      const round = e.kind === 'agrees' || e.kind === 'analogy';
      S.push(`<g class="w" data-e="${i}" data-a="${esc(e.source)}" data-b="${esc(e.target)}"><path d="${d}" stroke="${col('surface')}" stroke-width="5.5" fill="none"/><path class="l" d="${d}" stroke="${ink}" stroke-width="${e.kind === 'rests' ? 1.7 : round ? 2 : 1.6}"${K.dash ? ` stroke-dasharray="${K.dash}"` : ''} stroke-linecap="${round ? 'round' : 'butt'}" fill="none"/>${A.edgeEnd(e.kind, x1, y1, dx, dy, s, ink)}${print ? '' : `<path class="hit" d="${d}" stroke="transparent" stroke-width="13" fill="none"/>`}</g>`);
    });
    S.push('</g><g class="cards">');
    /* the two beams */
    const car = A.carriers(claims), gap = 5;
    const beam = (id, inner, label) => S.push(`<g class="n beam" data-n="${id}"${print ? '' : ` tabindex="0" role="button" aria-label="${esc(label)}"`}>${inner}</g>`);
    let s = '';
    const edges4 = ['O1', 'O2', 'O3', 'O4'].map((o) => [o, Math.max(Qb[0], bays[o][0]) + (o === 'O1' ? 0 : gap / 2), Math.min(Qb[0] + Qb[2], bays[o][1]) - (o === 'O4' ? 0 : gap / 2)]);
    for (const [o, a, b] of edges4) {
      const y = Qb[1], hh = Qb[3], c = car[o], cy = y + hh / 2, big = print ? 15.5 : 13.5;
      s += `<rect x="${f(a)}" y="${f(y)}" width="${f(b - a)}" height="${f(hh)}" rx="8" fill="${col('surface')}" stroke="${col('countermodel')}" stroke-width="1.8"/>`;
      s += A.glyph('countermodel', A.VERDICT_EV[o], a + 24, cy, print ? 10.5 : 9, col);
      const narrow = b - a < 300;
      s += txt(a + 47, cy - (print ? 9 : 5), `${o} ${A.OBL[o].name}: not forced`, big, { w: 640 });
      const line = `${c.rests.length} countermodel${c.rests.length === 1 ? '' : 's'}${c.agrees.length ? `, ${c.agrees.length} later ${narrow && !print ? '' : c.agrees.length === 1 ? 'claim ' : 'claims '}agree${c.agrees.length === 1 ? 's' : ''}` : ''}`;
      s += txt(a + 47, cy + (print ? 10 : 12.5), narrow ? line : `${line}; ${A.VERDICT_SAY[o]}`, print ? 12.5 : 11.5, { c: 'ink-2' });
      if (print && narrow) s += txt(a + 47, cy + 26, A.VERDICT_SAY[o], 12, { c: 'ink-2' });
    }
    if (by.get('Q').changes) s += A.revision(by.get('Q').changes, Qb[0] + Qb[2] - 14, Qb[1] + 14, col, 1);
    beam('Q', s, 'Verdict: under the existing primitives none of the four obligations is forced');
    {
      /* the outline does not close: a gap in the top and the bottom edge, in the widest stretch where no wire arrives */
      const [x, y, w, hh] = Jb, t = 'Open: do minimal supplies for the four join into one contract?', fs = print ? 17 : 15, tw = width(t, `640 ${fs}px ${font}`), mid = x + w / 2, o = col('open-line');
      const hits = [x + 40, x + w - 40].concat(claims.edges.map((e, i) => (e.target === 'Q-join' ? L.paths[i][L.paths[i].length - 1][0] : null)).filter((v) => v != null)).sort((p, q) => p - q);
      let best = [0, mid];
      for (let i = 1; i < hits.length; i++) { const g = hits[i] - hits[i - 1], m = (hits[i] + hits[i - 1]) / 2, k = Math.min(g, 260) - Math.abs(m - mid) * 0.12; if (k > best[0]) best = [k, m]; }
      const a = best[1] - 46, b = best[1] + 46, yb = y + hh, xr = x + w;
      let j = `<rect x="${f(x)}" y="${f(y)}" width="${f(w)}" height="${f(hh)}" rx="8" fill="${col('surface')}" stroke="none"/>`;
      j += `<path d="M${f(a)} ${f(y)}H${f(x + 8)}A8 8 0 0 0 ${f(x)} ${f(y + 8)}V${f(yb - 8)}A8 8 0 0 0 ${f(x + 8)} ${f(yb)}H${f(a)}M${f(b)} ${f(y)}H${f(xr - 8)}A8 8 0 0 1 ${f(xr)} ${f(y + 8)}V${f(yb - 8)}A8 8 0 0 1 ${f(xr - 8)} ${f(yb)}H${f(b)}" fill="none" stroke="${o}" stroke-width="2.4" stroke-linecap="round"/>`;
      j += A.glyph('open', 'none', mid - tw / 2 - 22, y + hh / 2, print ? 11 : 9.5, col) + txt(mid - tw / 2, y + hh / 2 + fs * 0.35, t, fs, { w: 640 });
      if (by.get('Q-join').changes) j += A.revision(by.get('Q-join').changes, xr - 15, y + 15, col, 1);
      beam('Q-join', j, 'Open: whether minimal supplies for the four obligations join into one contract');
    }
    /* cards */
    for (const n of claims.nodes) {
      if (n.id === 'Q' || n.id === 'Q-join') continue;
      const [x, y, w, hh] = L.boxes[n.id], sup = n.status === 'supplied', gx = x + (print ? 25 : 21), gy = print ? y + 27 : y + hh / 2, tx = x + (print ? 50 : 42), tw = w - (tx - x) - 8;
      let c = `<rect class="bx" x="${f(x)}" y="${f(y)}" width="${f(w)}" height="${f(hh)}" rx="8" fill="${sup ? col('surface') : col('surface')}"${sup ? ' fill-opacity="0.72"' : ''} stroke="${sup ? col('supplied-line') : col('line-2')}" stroke-width="${sup ? 1.3 : 1}"${sup ? ' stroke-dasharray="5 3.4"' : ''}/>`;
      c += A.glyph(n.status, n.recheck, gx, gy, print ? 9.5 : 8.4, col);
      const tag = n.round !== 'night' ? A.roundName(n.round).toLowerCase() : '';
      if (print) {
        const fs = 13, ti = A.wrap(n.short || n.label, `640 ${fs}px ${font}`, tw - (n.changes ? 12 : 0), 2);
        ti.forEach((t, i) => (c += txt(tx, y + 20 + i * 15.5, t, fs, { w: 640 })));
        const y2 = y + 20 + ti.length * 15.5 + 1, room = Math.floor((y + hh - 7 - y2) / 12.2) + 1; // the title keeps clear of the revision triangle
        A.wrap(n.label, `400 10.4px ${font}`, tw, room).forEach((t, i) => (c += txt(tx, y2 + 1 + i * 12.2, t, 10.4, { c: 'ink-2' }))); // the label of dag.json, word for word
        c += txt(x + 25, y + hh - 9, tag.replace(' round', ''), 9, { c: 'ink-3', a: 'middle' }) + txt(x + 25, y + hh - 20, n.id, n.id.length > 8 ? 7.4 : 8.6, { c: 'ink-3', a: 'middle', m: true });
      } else {
        const fs = 12.2, ti = A.wrap(n.short || n.label, `560 ${fs}px ${font}`, tw - (n.changes ? 9 : 0), 3), lh = 14.6, y0 = y + hh / 2 - ((ti.length - 1) * lh) / 2 + fs * 0.35 - (tag && ti.length < 3 ? 5 : 0);
        ti.forEach((t, i) => (c += txt(tx, y0 + i * lh, t, fs, { w: 560 })));
        if (tag && ti.length < 3) c += txt(tx, y0 + ti.length * lh - 0.5, tag, 10.4, { c: 'ink-3' });
      }
      if (n.changes) c += A.revision(n.changes, x + w - 11, y + 11.5, col, print ? 1 : 0.92);
      S.push(`<g class="n" data-n="${esc(n.id)}"${print ? '' : ` tabindex="0" role="button" aria-label="${esc(A.ROLE[n.status].name + ', ' + A.EVID[n.recheck].name + ': ' + (n.short || n.label))}"`}>${c}</g>`);
    }
    S.push('</g>');
    return { svg: S.join('\n'), w: W, h: H + 26 };
  };
})();
