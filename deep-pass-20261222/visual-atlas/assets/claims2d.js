/* The claim graph as a 2D schematic. One function draws both the plate inside claims.html and the print plate, from the same grid and the
   same wires as the 3D view (data/claims-layout.js). Agent-written. */
(function () {
  'use strict';
  const A = window.Atlas;
  const f = (n) => +n.toFixed(2);
  let ctx;
  const width = (s, font) => { ctx = ctx || document.createElement('canvas').getContext('2d'); ctx.font = font; return ctx.measureText(s).width; };
  A.textWidth = width;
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
  /* read off the verdict in AUDIT.md by tools/build_data.py */
  A.VERDICT_EV = Object.fromEntries(Object.entries((window.ATLAS.claims || {}).evidence || {}).map(([o, e]) => [o, e.state]));
  A.VERDICT_SAY = { O1: 'rechecked here in Lean', O2: 'written proofs, reported', O3: 'rechecked here in part, own exact code', O4: 'written proofs, reported' };

  /* the revision triangle of engineering drawings: how many later editions changed this claim */
  A.revision = (n, x, y, col, k) => `<g class="rev"><path d="M${f(x)} ${f(y - 7.4 * k)}L${f(x + 7.2 * k)} ${f(y + 5 * k)}H${f(x - 7.2 * k)}z" fill="${col('surface')}" stroke="${col('ink-2')}" stroke-width="${f(1.1 * k)}" stroke-linejoin="round"/><text x="${f(x)}" y="${f(y + 3.3 * k)}" font-size="${f(7.6 * k)}" font-weight="640" text-anchor="middle" fill="${col('ink-2')}">${n}</text></g>`;

  /* an outline that does not close: a rounded box with one gap in its top edge, from x = a to x = b */
  A.brokenBox = (x, y, w, h, r, a, b) => `M${f(a)} ${f(y)}H${f(x + r)}A${r} ${r} 0 0 0 ${f(x)} ${f(y + r)}V${f(y + h - r)}A${r} ${r} 0 0 0 ${f(x + r)} ${f(y + h)}H${f(x + w - r)}A${r} ${r} 0 0 0 ${f(x + w)} ${f(y + h - r)}V${f(y + r)}A${r} ${r} 0 0 0 ${f(x + w - r)} ${f(y)}H${f(b)}`;
  /* names of the floors: storey, level, and what the level means */
  A.LEVEL_SAY = (k, l) => (k === 'sup' ? ['Level 0', 'Supplied: put in, not forced and not adopted'] : ['Level ' + l, l === 1 ? 'Stands on its own stated premises, or on supplied ones' : `Rests on a claim of level ${l - 1}`]);

  A.claimPlate = function (claims, L, opt) {
    opt = opt || {};
    const print = !!opt.print, col = opt.col || ((c) => 'var(--' + c + ')');
    const font = "'Inter Atlas', system-ui, sans-serif", mono = "'Mono Atlas', ui-monospace, monospace";
    const by = new Map(claims.nodes.map((n) => [n.id, n]));
    const S = [], esc = A.esc;
    const txt = (x, y, s, size, o) => { o = o || {}; return `<text x="${f(x)}" y="${f(y)}" font-size="${size}"${o.w ? ` font-weight="${o.w}"` : ''}${o.a ? ` text-anchor="${o.a}"` : ''}${o.m ? ` style="font-family:${mono}"` : ''} fill="${col(o.c || 'ink')}"${o.x || ''}>${esc(s)}</text>`; };
    const bays = L.bays, rows = L.rows, kinds = L.rowkind, Qb = L.boxes['Q'], Jb = L.boxes['Q-join'], H = L.h, W = L.w, M = L.margin, mw = M - (print ? 22 : 18);
    /* the floors, named in the margin, and the separators between obligations */
    S.push('<g class="zones">');
    const floors = [];
    kinds.forEach((k, i) => { if (k[0] !== 'cards') return; const z = floors[floors.length - 1]; if (z && z.k === k[1] && z.l === k[2]) z.b = rows[i][1]; else floors.push({ k: k[1], l: k[2], a: rows[i][0], b: rows[i][1] }); });
    const note = (y, head, body, n) => { const s1 = print ? 13 : 12.4, s2 = print ? 11.5 : 10.8; let t = txt(0, y + s1, head, s1, { w: 640 }); A.wrap(body, `400 ${s2}px ${font}`, mw, n || 6).forEach((l, i) => (t += txt(0, y + s1 + 15 + i * (s2 + 2.9), l, s2, { c: 'ink-2' }))); return t; };
    for (const z of floors) S.push(`<path d="M0 ${f(z.b + 13)}H${f(W)}" stroke="${col('line')}" stroke-width="1" fill="none"/>` + note(z.a, ...A.LEVEL_SAY(z.k, z.l)));
    S.push(note(Jb[1], 'Do they join?', 'Claims about the four together, or only about the join', 3), note(Qb[1], 'Is it forced?', 'One answer for each obligation', 3));
    for (const o of ['O2', 'O3', 'O4']) S.push(`<path d="M${f(bays[o][0])} ${f(Qb[1] + Qb[3] + 8)}V${f(H + 8)}" stroke="${col('line-2')}" stroke-width="1" fill="none"/>`);
    S.push('</g>');
    /* wires, each with a casing so that crossings read as one wire passing over another */
    S.push('<g class="wires">');
    claims.edges.forEach((e, i) => {
      const p = L.paths[i], n = p.length, s = print ? 5.4 : 5, ink = col('ink-2'), bg = col('surface'), K = A.EDGE[e.kind], both = !A.DIRECTED(e.kind), back = A.edgeBack(e.kind, s);
      const dir = (q, r) => { const l = Math.hypot(r[0] - q[0], r[1] - q[1]) || 1; return [(r[0] - q[0]) / l, (r[1] - q[1]) / l]; };
      const end = p[n - 1], de = dir(p[n - 2], end), st = p[0], ds = dir(p[1], st);
      const q = [both ? [st[0] - ds[0] * back, st[1] - ds[1] * back] : st, ...p.slice(1, n - 1), [end[0] - de[0] * back, end[1] - de[1] * back]], d = A.roundPath(q, 7);
      S.push(`<g class="w" data-e="${i}" data-a="${esc(e.source)}" data-b="${esc(e.target)}" data-k="${e.kind}"><path d="${d}" stroke="${bg}" stroke-width="5.5" fill="none"/><path class="l" d="${d}" stroke="${ink}" stroke-width="${e.kind === 'analogy' ? 2.2 : 1.7}"${K.dash ? ` stroke-dasharray="${K.dash}"` : ''} stroke-linecap="${e.kind === 'analogy' ? 'round' : 'butt'}" fill="none"/>${A.edgeEnd(e.kind, ...end, ...de, s, ink, bg)}${both ? A.edgeEnd(e.kind, ...st, ...ds, s, ink, bg) : ''}${print ? '' : `<path class="hit" d="${d}" stroke="transparent" stroke-width="13" fill="none"/>`}</g>`);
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
      const long = `${c.rests.length} countermodels, ${c.agrees.length} later claims agree; ${A.VERDICT_SAY[o]}`, narrow = width(long, `400 ${print ? 12.5 : 11.5}px ${font}`) > b - a - 60;
      s += txt(a + 47, cy - (print ? 9 : 5), `${o} ${A.OBL[o].name}: not forced`, big, { w: 640 });
      const line = `${c.rests.length} countermodel${c.rests.length === 1 ? '' : 's'}${c.agrees.length ? `, ${c.agrees.length} later ${narrow && !print ? '' : c.agrees.length === 1 ? 'claim ' : 'claims '}agree${c.agrees.length === 1 ? 's' : ''}` : ''}`;
      s += txt(a + 47, cy + (print ? 10 : 12.5), narrow ? line : `${line}; ${A.VERDICT_SAY[o]}`, print ? 12.5 : 11.5, { c: 'ink-2' });
      if (print && narrow) s += txt(a + 47, cy + 26, A.VERDICT_SAY[o], 12, { c: 'ink-2' });
    }
    if (by.get('Q').changes) s += A.revision(by.get('Q').changes, Qb[0] + Qb[2] - 14, Qb[1] + 14, col, 1);
    beam('Q', s, 'Verdict: ' + claims.verdict_short.charAt(0).toLowerCase() + claims.verdict_short.slice(1));
    {
      const [x, y, w, hh] = Jb, t = 'Open: do minimal supplies for the four join into one contract?', fs = print ? 17 : 15, tw = width(t, `640 ${fs}px ${font}`), mid = x + w / 2, o = col('open');
      let j = `<rect x="${f(x)}" y="${f(y)}" width="${f(w)}" height="${f(hh)}" rx="8" fill="${col('surface')}" stroke="none"/><path class="bx" d="${A.brokenBox(x, y, w, hh, 8, mid - 46, mid + 46)}" fill="none" stroke="${o}" stroke-width="2.4" stroke-linecap="round"/>`;
      j += A.glyph('open', 'none', mid - tw / 2 - 22, y + hh / 2, print ? 11 : 9.5, col) + txt(mid - tw / 2, y + hh / 2 + fs * 0.35, t, fs, { w: 640 });
      if (by.get('Q-join').changes) j += A.revision(by.get('Q-join').changes, x + w - 15, y + 15, col, 1);
      beam('Q-join', j, 'Open: whether minimal supplies for the four obligations join into one contract');
    }
    /* cards, and bars for the claims about all four */
    for (const n of claims.nodes) {
      if (n.id === 'Q' || n.id === 'Q-join') continue;
      const [x, y, w, hh] = L.boxes[n.id], sup = n.status === 'supplied', open = n.status === 'open', bar = n.obligation === 'all', gx = x + (print ? 25 : 21), gy = print && !bar ? y + 27 : y + hh / 2, tx = x + (print ? 50 : 42), tw = w - (tx - x) - 8;
      let c = open ? `<rect x="${f(x)}" y="${f(y)}" width="${f(w)}" height="${f(hh)}" rx="8" fill="${col('surface')}"/><path class="bx" d="${A.brokenBox(x, y, w, hh, 8, x + w / 2 - 16, x + w / 2 + 16)}" fill="none" stroke="${col('open')}" stroke-width="1.5" stroke-linecap="round"/>`
        : `<rect class="bx" x="${f(x)}" y="${f(y)}" width="${f(w)}" height="${f(hh)}" rx="8" fill="${col('surface')}" stroke="${col(sup ? 'supplied' : 'line-2')}" stroke-width="${sup ? 1.5 : 1}"${sup ? ' stroke-dasharray="5 3.4"' : ''}/>`;
      c += A.glyph(n.status, n.recheck, gx, gy, print ? 9.5 : 8.4, col);
      const tag = n.round !== 'night' ? A.roundName(n.round).toLowerCase() : '';
      if (bar) {
        const fs = print ? 14 : 12.6, t = n.short, l = width(t, `640 ${fs}px ${font}`);
        c += txt(tx, y + hh / 2 + fs * 0.35, t, fs, { w: 640 });
        if (print) { const a = tx + l + 16, k = A.wrap(n.label, `400 10.8px ${font}`, x + w - a - 150); k.forEach((q, i) => (c += txt(a, y + hh / 2 + 3.8 + (i - (k.length - 1) / 2) * 12.6, q, 10.8, { c: 'ink-2' }))); }
        c += txt(x + w - 28, y + hh / 2 + 3.7, (print ? n.id + '  ' : '') + tag.replace(' round', print ? '' : ' round'), print ? 9.6 : 10.4, { c: 'ink-3', a: 'end' });
      } else if (print) {
        const fs = 13, ti = A.wrap(n.short || n.label, `640 ${fs}px ${font}`, tw - (n.changes ? 12 : 0)); /* nothing is cut: tools/layout_claims.py makes each row as high as its longest text needs */
        ti.forEach((t, i) => (c += txt(tx, y + 20 + i * 15.5, t, fs, { w: 640 })));
        const y2 = y + 20 + ti.length * 15.5 + 1; // the title keeps clear of the revision triangle
        A.wrap(n.label, `400 10.4px ${font}`, tw).forEach((t, i) => (c += txt(tx, y2 + 1 + i * 12.2, t, 10.4, { c: 'ink-2' }))); // the label of dag.json, word for word
        c += txt(tx, y + hh - 9, n.id, 8.8, { c: 'ink-2', m: true }) + txt(x + w - 8, y + hh - 9, tag, 9.2, { c: 'ink-2', a: 'end' }); // the record, and the round that wrote it
      } else {
        const fs = 12.2, ti = A.wrap(n.short || n.label, `560 ${fs}px ${font}`, tw - (n.changes ? 9 : 0), 3), lh = 14.6, y0 = y + hh / 2 - ((ti.length - 1) * lh) / 2 + fs * 0.35 - (tag && ti.length < 3 ? 5 : 0);
        ti.forEach((t, i) => (c += txt(tx, y0 + i * lh, t, fs, { w: 560 })));
        if (tag && ti.length < 3) c += txt(tx, y0 + ti.length * lh - 0.5, tag, 10.4, { c: 'ink-3' });
      }
      if (!print) c += `<path class="xo" d="M${f(x + 4)} ${f(y + 4)}L${f(x + w - 4)} ${f(y + hh - 4)}M${f(x + w - 4)} ${f(y + 4)}L${f(x + 4)} ${f(y + hh - 4)}"/>`; // the cross-out, shown when a premise is withdrawn
      if (n.changes) c += A.revision(n.changes, x + w - 11, bar ? y + hh / 2 : y + 11.5, col, print ? 1 : 0.92);
      S.push(`<g class="n" data-n="${esc(n.id)}" data-role="${n.status}" data-ev="${n.recheck}"${print ? '' : ` tabindex="0" role="button" aria-label="${esc(A.ROLE[n.status].name + ', ' + A.EVID[n.recheck].name + ': ' + (n.short || n.label))}"`}>${c}</g>`);
    }
    S.push('</g>');
    return { svg: S.join('\n'), w: W, h: H + 14 };
  };
})();
