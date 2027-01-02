/* Print plates: the same drawings as the pages, in light colours, with a key and a title block like an engineering sheet. Agent-written.
   window.atlasPlate() gives the finished SVG, self-contained apart from the font, and its size in millimetres. */
(function () {
  'use strict';
  const A = window.Atlas, D = window.ATLAS, f = (n) => +n.toFixed(2), esc = A.esc;
  A.setTheme('light', true);
  const HEX = D.encodings.hex.light;
  const col = (c) => HEX[c] || '#000', plain = (s) => s.replace(/var\(--([\w-]+)\)/g, (m, c) => HEX[c] || '#000');
  /* the rows of the key for a sheet: a mark that is only on the page has the field 'paper' empty, and one that says something else on paper has it there */
  const onPaper = (v) => D.encodings.views[v].filter((r) => r.paper !== '').map((r) => ({ look: A.toned(r.look, false), fact: A.toned(r.paper || r.fact, false), map: A.toned(r.map, false) }));
  const T = (x, y, s, size, o) => { o = o || {}; return `<text x="${f(x)}" y="${f(y)}" font-size="${size}"${o.w ? ` font-weight="${o.w}"` : ''}${o.a ? ` text-anchor="${o.a}"` : ''}${o.m ? ` font-family="'Mono Atlas', ui-monospace, monospace"` : ''} fill="${col(o.c || 'ink')}">${esc(s)}</text>`; };
  const block = (bx, by, o) => {
    const S = [], bh = 216, M = D.meta, rows = [['Drawing', o.title], ['Source', o.source], ['Checksum', o.sum], ['Counts', o.counts], ['Built from', `deep pass v${M.deep_pass_version}, commit ${M.deep_pass_commit.slice(0, 12)}`], ['Made by', 'tools/build.py, agent-written']];
    S.push(`<rect x="${f(bx)}" y="${f(by)}" width="440" height="${bh}" fill="none" stroke="${col('ink')}" stroke-width="1.2"/><path d="M${f(bx + 84)} ${f(by)}v${bh}" stroke="${col('ink')}" stroke-width="0.7"/>`);
    rows.forEach(([a, b], i) => { const yy = by + (i * bh) / rows.length; if (i) S.push(`<path d="M${f(bx)} ${f(yy)}h440" stroke="${col('ink')}" stroke-width="0.7"/>`); S.push(T(bx + 9, yy + 22, a, 10.5, { c: 'ink-2' }), ...A.wrap(b, `${i ? 400 : 640} ${i === 2 ? 8 : 11.2}px 'Inter Atlas'`, 340, 2).map((t, k, l) => T(bx + 93, yy + (l.length > 1 ? 15 : 22) + k * 12.5, t, i === 2 ? 8 : 11.2, { w: i ? 400 : 640, m: i === 2 }))); });
    return S.join('');
  };
  /* sheet: drawing on top, key and title block below */
  A.sheet = function (draw, o) {
    const pad = 44, W = draw.w + 2 * pad, y0 = 96, ky = y0 + draw.h + 34, S = [];
    S.push(T(pad, 46, o.title, 30, { w: 660 }), ...A.wrap(o.sub, "400 15px 'Inter Atlas'", W - 2 * pad, 2).map((t, i) => T(pad, 70 + i * 19, t, 15, { c: 'ink-2' })));
    S.push(`<g transform="translate(${pad} ${y0})">${draw.svg}</g>`);
    /* key: the same contract as on the pages */
    const colw = (W - 2 * pad - 470) / 4, head = (t, xx) => S.push(T(xx, ky, t, 13, { w: 640 })), body = (t, xx, yy, wd, n, size) => A.wrap(t, `400 ${size || 10.2}px 'Inter Atlas'`, wd, n).forEach((l, k) => S.push(T(xx, yy + k * ((size || 10.2) + 2.2), l, size || 10.2, { c: 'ink-2' }))), y = ky + 22;
    let x = pad;
    head('Colour is a map of two answers', x);
    S.push(A.planeSVG(Math.min(330, colw - 24)).replace('<svg ', `<svg x="${f(x - 4)}" y="${f(ky + 2)}" height="206" preserveAspectRatio="xMinYMin meet" `).replace(/ role="img" aria-label="[^"]*"/, ''));
    x += colw;
    head('Shape and colour: what kind of claim', x);
    Object.entries(A.ROLE).forEach(([k, v], i) => { S.push(A.glyph(k, 'none', x + 11, y + i * 37, 8, col), T(x + 31, y + i * 37 + 1, v.name, 12.2, { w: 600 })); body(v.say, x + 31, y + i * 37 + 13, colw - 46, 2, 9.4); });
    x += colw;
    head('Ring: how much was rechecked here', x);
    Object.entries(A.EVID).forEach(([k, v], i) => { S.push(A.glyph('derived', k, x + 13, y + i * 36, 7.6, col), T(x + 37, y + i * 36 + 1, v.name, 12.2, { w: 600 })); body(v.say, x + 37, y + i * 36 + 13.5, colw - 56, 2, 9.4); });
    S.push(A.revision(2, x + 13, y + 113, col, 1.1).replace('class="rev"', 'class="sample"'), T(x + 37, y + 112, 'Changed since it was first written', 12.2, { w: 600 }));
    body('The number says how many later editions changed the claim.', x + 37, y + 124.5, colw - 56, 2, 9.4);
    if (o.edges !== false) { S.push(`<path class="sample" d="${A.breakLine(x + 13, y + 148, 1)}" stroke="${col('ink-2')}" stroke-width="1.5" fill="none" stroke-linejoin="round"/>`, T(x + 37, y + 149, 'No support is drawn', 12.2, { w: 600 })); body('The graph names nothing that the claim rests on. That is a gap in the record.', x + 37, y + 161.5, colw - 56, 2, 9.4); }
    body('There are no adopted laws here. A premise is supplied, never forced. Batches are collection metadata. No plate draws time as part of the theory.', x, y + (o.edges !== false ? 190 : 156), colw - 34, 4, 10.2);
    x += colw;
    if (o.edges !== false) {
      head('Lines: how tightly two claims are tied', x);
      Object.entries(A.EDGE).forEach(([k, v], i) => { const yy = y + i * 36; S.push(A.edgeSVG(k).replace('<svg ', `<svg x="${f(x)}" y="${f(yy - 8)}" `), T(x + 78, yy + 1, v.name, 12.2, { w: 600 })); body(v.say, x + 78, yy + 13.5, colw - 96, 2, 9.4); });
    }
    S.push(block(W - pad - 440, ky - 14, o));
    const H = ky + 20 + 6 * 37 + 22, mmw = o.mm || 841;
    return { svg: `<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 ${f(W)} ${f(H)}" width="${mmw}mm" height="${f((mmw * H) / W)}mm" font-family="'Inter Atlas', Inter, system-ui, 'Segoe UI', sans-serif"><title>${esc(o.title)}</title><desc>${esc(o.sub)}</desc><rect width="100%" height="100%" fill="#fff"/>${plain(S.join('\n'))}</svg>`, mm: [mmw, f((mmw * H) / W)] };
  };
  const figure = (n) => { const d = A.gmFigures[n]((c) => (c === 'page' ? '#fff' : col(c))), mm = 183, h = f((mm * (d.h + 12)) / (d.w + 12)); return { svg: `<svg xmlns="http://www.w3.org/2000/svg" viewBox="-6 -6 ${d.w + 12} ${f(d.h + 12)}" width="${mm}mm" height="${h}mm" font-family="'Inter Atlas', Inter, system-ui, 'Segoe UI', sans-serif"><title>Figure ${n} of GAUSSIAN.md</title><desc>${A.esc(d.label)}</desc><rect x="-6" y="-6" width="${d.w + 12}" height="${f(d.h + 12)}" fill="#fff"/>${d.svg}</svg>`, mm: [mm, h] }; };
  function algebraSheet(no) {
    const two = no === 2, X = D.algebra, W = 1720, H = two ? 2136 : 1310, pad = 44, S = [], cw = (W - 2 * pad) / 3, body = (t, x, y, w, n, size, c) => { const l = A.wrap(t, `400 ${size}px 'Inter Atlas'`, w, n); l.forEach((q, i) => S.push(T(x, y + i * (size + 3), q, size, { c: c || 'ink-2' }))); return y + l.length * (size + 3); };
    const V = two ? { charts: [0, 0, 0.3, 0.19, 3.2, -8], lap: [0, 1, 0.1, 0.38, 2.66, -14], apart: [0, 2, 0.59, 0.24, 2.3, 4] } : { cover: [0, 0, 0.3, 0.16, 3.3, -22], cross: [1, 0, 0.36, 0.14, 1.8, -12], turns: [2, 0, 0.42, 0.2, 2.75, -14], band: [0, 1, 0.1, 0.56, 2.06, -36], ring: [1, 1, 0.16, 0.66, 3.6, -46] }, rowY = two ? [112, 712, 1288] : [112, 660], down = two ? [424, 378, 392] : [388, 330], title = `The algebra as solid objects, sheet ${no} of 2`;
    const sub = `${two ? 'Three' : 'Five'} of eight objects, computed exactly and drawn in parallel projection from the same geometry as the CAD files. Grey: no sign is given. White: +1. Black: \u22121. Amber dashes: the premises under the object are supplied. Nothing here is derived from the primitives alone.`;
    S.push(T(pad, 46, title, 30, { w: 660 }), ...A.wrap(sub, "400 15px 'Inter Atlas'", W - 2 * pad, 2).map((t, i) => T(pad, 70 + i * 19, t, 15, { c: 'ink-2' })));
    const head = (x, y, t, say, n) => { S.push(T(x, y + 8, t, 16, { w: 640 })); body(say, x, y + 26, cw - 44, n || 3, 11.2); };
    for (const [id, [cx, cy, yaw, pitch, scale, dy]] of Object.entries(V)) {
      const x = pad + cx * cw, y = rowY[cy], n = X.notes[id], ty = y + down[cy], x1 = x + cw + 6, x2 = x + 2 * cw + 6;
      if (id === 'cross') { S.push(A.crossMap(x + cw - 200, y + 96, 0.74, col)); body('The same sixteen, flat, so that none hides another. Number: the fewest contacts for a hidden sign. It occurs in the first row, the first column and on the diagonal only.', x + cw - 199, y + 250, 190, 6, 10.2); }
      S.push(`<g transform="translate(${f(x + (id === 'cross' ? 132 : cw / 2 - 12))} ${f(y + 190 + dy)})">${A.objectDrawing(id, { yaw, pitch, scale }, col, A.objectLabels(id))}</g>`);
      if (id === 'charts') {
        head(x1, y, 'Why exactly 153', 'One square for each of the 729 charts in which every two contacts share a mark. White: it hides no sign. Half black: it hides one. All other 14,896 charts hide a sign too.'); S.push(A.chartsMap(x1, y + 60, 1.42, col));
        const E = X.exhibits.charts, c3 = [60, 250, 400], line = (yy, l, o) => l.forEach((q, i) => S.push(T(x2 + c3[i], yy, q, 11.2, { a: 'end', c: 'ink-2', ...o })));
        head(x2, y, 'Any number of marks', 'With n marks, 1 + 4\u00b7n(n\u22121)/2 + 32\u00b7n(n\u22121)(n\u22122)/6 charts hide no sign: the empty chart, one contact, or two or three contacts on three marks. It is a count after the rule of the source. By search it was checked for 2 to 7 marks.', 5);
        line(y + 104, ['Marks', 'Sign charts', 'Hide no sign'], { w: 600, c: 'ink' }); E.any.forEach(([m, all, k], i) => line(y + 124 + 17 * i, [String(m), A.fmt(all), A.fmt(k)], m === 4 ? { w: 600, c: 'ink' } : {})); S.push(`<path d="M${f(x2 + 20)} ${f(y + 110)}h${f(c3[2] - 20)}" stroke="${col('ink-3')}" stroke-width="0.7"/>`);
      }
      if (id === 'lap') { head(x1, y, 'What holds the two acts', 'The four marks come home in every case. What one lap leaves is another thing. Small pictures: the parents of 32 on the left, of 64 on the right, and a line where two are other.'); S.push(A.lapCases(x1, y + 88, col, body)); head(x2, y, 'The fifteen as operators on two qubits', 'Row: the operator on the first qubit. Column: on the second. The lap is the block in the middle. The act 32 swaps X and Y on the first qubit, the act 64 on the second.'); S.push(A.lapGrid(x2, y + 92, col)); }
      if (id === 'apart') {
        const E = X.exhibits.apart, c3 = [52, 124, 200, 274, 340, 424, 506], row = (yy, l, o) => l.forEach((q, i) => S.push(T(x2 + c3[i], yy, q, 11.2, { a: 'end', c: 'ink-2', ...o })));
        head(x1, y, 'From one order to its reverse', 'Three contacts, done in four orders. Each swap of two neighbours pushes the path across one square, and the sign changes. Backwards takes three swaps.'); S.push(A.apartSteps(x1 - 6, y + 74, cw - 20, col));
        head(x2, y, 'One to six contacts', 'Two literal acts stand over each signed act, so the cube has two copies. Every square needs an odd number of steps that lead from one copy to the other. Crossing: the fewest such steps. Known for the fully frustrated cube of statistical physics: Derrida, Pomeau, Toulouse and Vannimenus, 1979. Matrices: the least size in which the contacts can be written, 2 to the power of half their number, rounded down.', 7);
        row(y + 150, ['Contacts', 'Signed', 'Literal', 'Squares', 'Steps', 'Crossing', 'Matrices'], { w: 600, c: 'ink' }); S.push(`<path d="M${f(x2)} ${f(y + 156)}h${f(c3[6])}" stroke="${col('ink-3')}" stroke-width="0.7"/>`);
        E.bound.forEach((b, i) => { const k = i + 1; row(y + 172 + 17 * i, [k, 2 ** k, 2 ** (k + 1), k * (k - 1) * 2 ** (k - 3), k * 2 ** (k - 1), b, 2 ** Math.floor(k / 2)].map(String)); });
      }
      S.push(T(x, ty, n.title, 16, { w: 640 }));
      const e = body(n.lead, x, ty + 19, cw - 30, 9, 11.2);
      S.push(A.glyph('supplied', 'none', x + 7, e + 7, 6.4, col));
      body('Stands on: ' + n.conditions.map((c) => c[1]).join(' '), x + 21, e + 11, cw - 52, 6, 10.4);
    }
    /* the key: only the marks that stand on this sheet. live: marks that only the page has, because they belong to a choice */
    const live = /other copy|Whole line|Cone above|Pane|Black frame|Thick track|beside a step/, only1 = /meeting|Half white|Hexagon|Hairline|Bar with a bead/, only2 = /[Bb]lock|real lap|operators|resident|cube of contacts/, R = onPaper('algebra').filter((r) => !live.test(r.look) && !(two ? only1 : only2).test(r.look)), cols = two ? 4 : 2, kw = two ? (2 * cw) / 4 : cw / 2 + 4, kx = two ? pad : pad + 2 * cw, ky = two ? 1866 : rowY[1] - 6, per = Math.ceil(R.length / cols);
    S.push(T(kx, ky + 12, 'What each mark stands for', 13, { w: 640 }));
    for (let c = 0; c < cols; c++) { let yy = ky + 32; const x = kx + c * kw; for (const r of R.slice(c * per, (c + 1) * per)) { const q = A.wrap(r.look, "600 11.6px 'Inter Atlas'", kw - 18, 2); q.forEach((t, j) => S.push(T(x, yy + 14 * j, t, 11.6, { w: 600 }))); yy = body(r.fact, x, yy + 13.5 + 14 * (q.length - 1), kw - 18, 5, 10.4) + 8; } }
    const src = D.meta.sources.find((q) => q.file.endsWith('dag.json')), mm = 594;
    S.push(block(W - pad - 440, H - 216 - 44, { title, source: 'tools/algebra.py, exact integer arithmetic; claims from ' + src.file, sum: 'sha256 ' + src.sha256, counts: Object.keys(V).map((k) => `${X.notes[k].name.toLowerCase().replace(/^(the|all) /, '')} ${X.exhibits[k].groups.reduce((n, g) => n + g.data.length, 0)}`).join(', ') + ' parts' }));
    return { svg: `<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 ${W} ${H}" width="${mm}mm" height="${f((mm * H) / W)}mm" font-family="'Inter Atlas', Inter, system-ui, 'Segoe UI', sans-serif"><title>${esc(title)}</title><desc>${esc(sub)}</desc><rect width="100%" height="100%" fill="#fff"/>${plain(S.join('\n'))}</svg>`, mm: [mm, f((mm * H) / W)] };
  }
  const PLATES = {
    /* the three figures of GAUSSIAN.md as files of their own, as wide as a journal page (183 mm). The smallest letters are about 8 points high */
    'figure-1': () => figure(1), 'figure-2': () => figure(2), 'figure-3': () => figure(3), 'figure-4': () => figure(4),
    claims: () => {
      const C = D.claims, src = D.meta.sources.find((s) => s.file.endsWith('dag.json'));
      return A.sheet(A.claimPlate(C, D.claimsLayout.print, { print: true, col }), { title: 'What rests on what', sub: 'The claim graph of the joint primitive-closure audit. Across: the obligation. Up: the support level, so each claim stands above what it rests on. In a box: by role, then round, then name. Countermodels carry the verdict: under the existing primitives none of the four obligations is forced.', source: src.file, sum: 'sha256 ' + src.sha256, counts: `${C.nodes.length} claims, ${C.edges.length} relations, ${C.releases.length} releases`, mm: 841 });
    },
    /* the eight objects of the algebra on two sheets, each object with what it says and what it stands on */
    algebra: () => algebraSheet(1), 'algebra-2': () => algebraSheet(2),
    /* the trials of the join: the tetrahedron, the grid, and every trial by name with its record */
    join: () => {
      const X = D.join, W = 1760, pad = 44, S = [], cw = (W - 2 * pad) / 4, n = (o) => X.cases.filter((c) => c.out === o).length, body = (t, x, y, w, k, size, c) => { const l = A.wrap(t, `400 ${size}px 'Inter Atlas'`, w, k); l.forEach((q, i) => S.push(T(x, y + i * (size + 2.6), q, size, { c: c || 'ink-2' }))); return y + l.length * (size + 2.6); };
      const sub = `None of the four obligations is forced, so each must be supplied. Do the least supplies join into one contract? That is open. Here are the ${X.cases.length} trials on record, each in one supplied model: ${X.sets.filter((s) => s.of.length === 1).reduce((a, s) => a + s.cases.length, 0)} stay inside one obligation, and the others join two or three. In ${n('fits')} the supplies fit, in ${n('clash') + n('record')} they do not as they stand, and one is open. No trial joins all four. In one abstract class of models two additions settle all four (Results, Proposition 13).`;
      S.push(T(pad, 46, X.title, 30, { w: 660 }), ...A.wrap(sub, "400 15px 'Inter Atlas'", W - 2 * pad, 2).map((t, i) => T(pad, 70 + i * 19, t, 15, { c: 'ink-2' })));
      const v = { yaw: 0.3, pitch: 0.3, scale: 2.7 }, cx = pad + 262, cy = 322, at = { O1: [-4, 31, 'middle'], O2: [22, 32, 'middle'], O3: [0, 33, 'middle'], O4: [-18, 6, 'end'] };
      S.push(`<g transform="translate(${cx} ${cy})">${A.joinDrawing(v, col)}</g>`);
      for (const [o, [dx, dy, a]] of Object.entries(at)) { const p = A.joinSpot(A.joinCorner(o), v), t = `${o} ${A.OBL[o].name}`, w = 7.6 * t.length + 10; S.push(`<rect x="${f(cx + p[0] + dx - (a === 'end' ? w - 4 : a === 'middle' ? w / 2 : 4))}" y="${f(cy + p[1] + dy - 13)}" width="${f(w)}" height="18" rx="4" fill="#fff" fill-opacity="0.86"/>`, T(cx + p[0] + dx, cy + p[1] + dy, t, 13.6, { w: 640, a })); }
      S.push(T(cx - 16, cy + 31, 'all four: no trial', 11.2, { a: 'middle', c: 'ink-2' }));
      const g = A.joinGrid({ w: W - pad - (pad + 580), col, size: 13, left: 176 });
      S.push(`<g data-object="join-grid" transform="translate(${pad + 580} 130)">${g.svg}</g>`);
      let x = pad + 580 + 176, y = 130 + g.h + 30;
      Object.entries(X.outs).forEach(([o, r], i) => { const ox = x + (i % 2) * 470, oy = y + Math.floor(i / 2) * 76; S.push(A.joinToken(o, ox + 13, oy - 4, col('ink')), T(ox + 34, oy, r.name, 12.6, { w: 640 })); body(r.say, ox + 34, oy + 15, 408, 4, 10.6); });
      /* every trial, in the order of the grid */
      const list = X.sets.flatMap((s) => (s.cases.length ? [{ s }, ...s.cases.map((i) => ({ c: X.cases[i] }))] : [])), tall = list.reduce((k, q) => k + (q.s ? 25 : 51), 0), top = 606, most = tall / 4 + 30;
      let k = 0, yy = top;
      list.forEach((q, i) => {
        const need = q.s ? 25 + 51 : 51;
        if (yy + need > top + most && k < 3) { k++; yy = top; }
        const lx = pad + k * cw;
        if (q.s) { yy += 8; S.push(T(lx, yy, q.s.of.map((o) => `${o} ${A.OBL[o].name}`).join(' with '), 12, { w: 640, c: 'ink-2' }), `<path d="M${f(lx)} ${f(yy + 5)}h${f(cw - 26)}" stroke="${col('line-2')}" stroke-width="0.8"/>`); yy += 17; return; }
        const c = q.c; S.push(`<g data-trial="${c.id}">${A.joinToken(c.out, lx + 13, yy + 6, A.joinInk(c, col))}</g>`, T(lx + 34, yy + 10, c.name, 12, { w: 600 }), T(lx + cw - 26, yy + 10, c.records[0], 9, { a: 'end', m: 1, c: 'ink-2' })); body(c.sides.join(' \u00b7 '), lx + 34, yy + 23, cw - 62, 2, 10.2); yy += 51;
      });
      const low = top + most + 26; x = pad;
      S.push(`<path d="M${pad} ${f(low - 20)}H${W - pad}" stroke="${col('line-2')}" stroke-width=".8"/>`, T(pad, low, `By analogy only: ${X.likes.length}`, 13, { w: 640 }));
      let a = body(X.like, pad, low + 15, cw - 30, 3, 10.2) + 5;
      const two = (l, x0, y0) => l.reduce((q, c) => { S.push(T(x0, q, c.records[0], 8.6, { m: 1, c: 'ink-2' })); return body(c.say, x0 + 46, q, cw - 74, 3, 10.2, 'ink') + 3; }, y0);
      const a1 = two(X.likes.slice(0, 7), pad, a + 4), a2 = two(X.likes.slice(7), pad + cw, low + 2);
      S.push(T(pad + 2 * cw, low, `In general: ${X.facts.length}`, 13, { w: 640 }));
      a = body(X.fact, pad + 2 * cw, low + 15, cw - 30, 3, 10.2) + 5;
      const a3 = two(X.facts, pad + 2 * cw, a + 4);
      S.push(T(pad + 2 * cw, a3 + 14, 'What the picture does not say', 13, { w: 640 }));
      const a4 = X.limits.reduce((q, t) => body(t, pad + 2 * cw, q, cw - 30, 4, 10.2) + 3, a3 + 30);
      S.push(T(pad + 3 * cw, low, 'What each mark stands for', 13, { w: 640 }));
      const a5 = onPaper('join').filter((r) => !/^(Light|Pale)/.test(r.look)).reduce((q, r) => { const l = A.wrap(r.look, "600 10.4px 'Inter Atlas'", 148, 3); l.forEach((t, i) => S.push(T(pad + 3 * cw, q + i * 12.6, t, 10.4, { w: 600 }))); return Math.max(q + l.length * 12.6, body(r.fact, pad + 3 * cw + 156, q, cw - 160, 5, 10.2)) + 3; }, low + 18);
      const src = D.meta.sources.find((q) => q.file.endsWith('dag.json')), by = Math.max(a1, a2, a4, a5) + 14, H = by + 216 + 40;
      S.push(block(W - pad - 440, by, { title: X.title, source: 'the deep pass\u2019s own list, AUDIT.md and BACKFILL-20261231.md; tools/join_notes.json', sum: 'sha256 ' + src.sha256, counts: `${X.cases.length} trials from ${X.lanes.length} lanes, ${X.likes.length} by analogy, ${X.facts.length} in general` }));
      body(X.scope, pad, by + 20, 900, 4, 12);
      const mm = 594;
      return { svg: `<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 ${W} ${f(H)}" width="${mm}mm" height="${f((mm * H) / W)}mm" font-family="'Inter Atlas', Inter, system-ui, 'Segoe UI', sans-serif"><title>${esc(X.title)}</title><desc>${esc(sub)}</desc><rect width="100%" height="100%" fill="#fff"/>${plain(S.join('\n'))}</svg>`, mm: [mm, f((mm * H) / W)] };
    },
    /* every small world: all of them as graphs in groups by where they end, and three of them run */
    worlds: () => {
      const X = D.worlds, L = A.worlds, W = 1760, pad = 44, S = [], body = (t, x, y, w, k, size, c) => { const l = A.wrap(t, `400 ${size}px 'Inter Atlas'`, w, k); l.forEach((q, i) => S.push(T(x, y + i * (size + 2.8), q, size, { c: c || 'ink-2' }))); return y + l.length * (size + 2.8); };
      const whole = X.ends.filter((e) => e.parts.length === 1), loose = L.filter((w) => !w.fate.startsWith('all')).length, title = `All ${L.length} worlds with up to six things, and where each one ends`, sub = `A world is a few things, and which two of them are other. Two that are other can act: they make one new thing, and its meaning is their sum. Nothing forces them to. If they go on acting, ${L.length - loose} worlds fill one of five families of meanings, and ${loose} fall into parts that no comparison joins.`;
      S.push(T(pad, 46, title, 30, { w: 660 }), ...A.wrap(sub, "400 15px 'Inter Atlas'", W - 2 * pad, 2).map((t, i) => T(pad, 70 + i * 19, t, 15, { c: 'ink-2' })));
      /* left: the groups. Each picture has the number that the page shows */
      const lw = 1090, tx = pad + 262, pitch = 34.4, per = Math.floor((lw - 262) / pitch); let y = 128;
      X.ends.forEach((e, k) => {
        const mine = L.filter((w) => w.end === k), rows = Math.ceil(mine.length / per), s = [0, 17, 17, 14][e.axes], [pw, ph] = A.worldSize(k, s), tall = Math.max(rows * 40 + 20, ph + 14, 74);
        S.push(`<path d="M${pad} ${f(y - 14)}h${lw}" stroke="${col('line-2')}" stroke-width=".8"/>`, `<g data-end="${e.id}">${A.worldPlaces(k, pad + 38, y + ph / 2 + 2, s, col)}</g>`, T(pad + 92, y + 5, e.name, 14, { w: 660 }), T(tx, y + 5, `${mine.length} ${mine.length === 1 ? 'world' : 'worlds'}: ${A.worldDoes(e)}`, 11.4, { w: 600 }));
        body(`${e.marks} ${e.say}`, pad + 92, y + 20, 158, 6, 9.6);
        mine.forEach((w, i) => { const x = tx + 13 + (i % per) * pitch, v = y + 29 + Math.floor(i / per) * 40; S.push(`<g data-world="${w.id}">${A.worldGraph(w, x, v, 11.4, col, 2.1)}</g>`, T(x, v + 20.5, String(w.i + 1), 7, { a: 'middle', c: 'ink-3' })); });
        y += tall + 22;
      });
      S.push(`<path d="M${pad} ${f(y - 14)}h${lw}" stroke="${col('line-2')}" stroke-width=".8"/>`, T(pad, y + 5, 'The five families in numbers', 14, { w: 660 }), T(tx, 107, 'What the shares do if each pair acts once, in rounds:', 10.4, { c: 'ink-2' }));
      body('Every meaning is other to the same number of the rest. Any two that are other have the same number of partners in common, and so have any two that are silent. Such a graph is called strongly regular. The last column says what one round does to a small gap between the shares.', pad, y + 21, 205, 9, 9.6);
      const cx5 = [70, 190, 380, 575, 790], line5 = (l, o) => l.forEach((t, i) => S.push(T(tx + cx5[i], y, t, 10.8, { a: 'end', c: 'ink-2', ...o }))); y += 5;
      line5(['Meanings', 'Each is other to', 'Partners in common, if other', 'Partners in common, if silent', 'The gap after one more round'], { w: 600, c: 'ink' }); S.push(`<path d="M${f(tx)} ${f(y + 6)}h${f(cx5[4] + 2)}" stroke="${col('ink-3')}" stroke-width="0.7"/>`); y += 21;
      for (const e of whole) { const [n, k, l, m] = e.regular[0], [a, b] = e.shrink[0]; line5([String(n), String(k), String(l), n === 3 ? 'no two are silent' : String(m), a === b ? 'as before' : `${a}/${b} of before`]); y += 15.5; }
      const low = y + 12;
      /* right: three worlds in rounds */
      const rx = pad + lw + 42, rw = W - pad - rx, RUN = [['6-4153', 'once', [0, 2, 3, 4, 5, 8], 15, 3.2], ['6-4153', 'meanings', [0, 1, 2, 3, 4, 5], 15, 3.2], ['2-1', 'once', [0, 1, 2, 3, 4, 5], 19, 2], ['2-1', 'again', [0, 1, 2, 3, 4, 5], 19, 2]], step = rw / 6; let v = 128;
      S.push(T(rx, v + 5, 'Two worlds, and two laws for each', 14, { w: 660 })); v = body('The register gives no law of acts. So each law here is supplied, and the same world does other things under another law. Volume of a ball and height of a bar: the share of a meaning. Dark: it was there at the start. Dashed line: the equal share.', rx, v + 21, rw - 10, 3, 10.4) + 10;
      for (const [id, lw, at, d, top] of RUN) {
        const w = L.find((q) => q.id === id); if (!w) continue;
        const rule = X.laws.find((l) => l.id === lw); let s = A.worldStart(w, lw); const list = []; for (let r = 0; r <= Math.max(...at); r++) { if (at.includes(r)) list.push([r, s]); s = A.worldRound(s); }
        S.push(T(rx, v + 8, `World ${w.i + 1}`, 12, { w: 640 })); S.push(T(rx + 72, v + 8, rule.name, 11.4, { w: 600 })); body(lw === 'meanings' ? 'It ends. Of each meaning came ten things, in whatever order one acts.' : X.fates[lw === 'again' ? w.again : w.fate], rx + 72, v + 21, rw - 80, 2, 10.2);
        const ph = A.worldSize(w.end, d)[1], mid = v + 44 + ph / 2, by = v + 44 + ph + 46;
        list.forEach(([r, t], i) => { const x = rx + i * step; S.push(`<g data-run="${id}/${lw}/${r}">${A.worldCube(t, w.end, x + step / 2 - 4, mid, d, col)}${A.worldBars(t, w.end, x, by, step - 9, 34, col, top)}</g>`, T(x + (step - 9) / 2, by + 13, r ? `round ${r}` : 'start', 9.6, { a: 'middle', c: 'ink-2' }), T(x + (step - 9) / 2, by + 24.5, `${A.big(A.worldTotal(t))} things`, 8.8, { a: 'middle', c: 'ink-3' })); });
        v = by + 44;
      }
      /* questions with their numbers, and the second count */
      S.push(T(rx, v + 4, 'How many worlds, if each pair acts once?', 13, { w: 640 })); v += 22;
      for (const a of X.asks) { S.push(T(rx + 26, v, String(a.worlds), 13, { a: 'end', w: 660 }), T(rx + 38, v, a.name, 11.4, { w: 600 })); v = body(a.say, rx + 38, v + 13.5, rw - 44, 3, 10) + 6; }
      const end = Math.max(low, v) + 12, kw = (W - 2 * pad - 470) / 3, R = onPaper('worlds').filter((r) => !/^(Light|Faded|Small ball|Stick|Number)/.test(r.look)), half = Math.ceil(R.length / 2); let kb = end;
      S.push(`<path d="M${pad} ${f(end - 20)}H${W - pad}" stroke="${col('line-2')}" stroke-width=".8"/>`, T(pad, end, 'What each mark stands for', 13, { w: 640 }));
      for (let c = 0; c < 2; c++) { let q = end + 20; for (const r of R.slice(c * half, (c + 1) * half)) { const x = pad + c * kw, l = A.wrap(r.look, "600 10.4px 'Inter Atlas'", 118, 3); l.forEach((t, i) => S.push(T(x, q + i * 12.6, t, 10.4, { w: 600 }))); q = Math.max(q + l.length * 12.6, body(r.fact, x + 126, q, kw - 150, 6, 10)) + 5; } kb = Math.max(kb, q); }
      S.push(T(pad + 2 * kw, end, 'In standard terms', 13, { w: 640 }));
      let q = body('A world is a simple graph with at least one edge, up to isomorphism. Meanings are vectors over the field with two elements, the comparison is a symplectic form, and an act adds one vector to another by a transvection. So the families are orbits of groups generated by transvections, and these are classified. Where a world ends was known before. That the shares even out after complete rounds is Theorem 5 of the results; the entropy lane has a proof too.', pad + 2 * kw, end + 18, kw - 24, 12, 10.2) + 6;
      for (const r of X.refs) q = body(`${r.cite}.`, pad + 2 * kw, q, kw - 24, 4, 9) + 3;
      const src = D.meta.sources.find((z) => z.file.endsWith('STATE.md')), by = end - 14, H = Math.max(kb, q, by + 216) + 30;
      S.push(block(W - pad - 440, by, { title, source: 'tools/worlds.py: every table of otherness on two to six things, counted with exact whole numbers', sum: 'sha256 ' + src.sha256, counts: `${L.length} worlds, ${X.ends.length} ends, ${X.ends.reduce((n, e) => n + e.places.length, 0)} places` }));
      const mm = 594;
      return { svg: `<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 ${W} ${f(H)}" width="${mm}mm" height="${f((mm * H) / W)}mm" font-family="'Inter Atlas', Inter, system-ui, 'Segoe UI', sans-serif"><title>${esc(title)}</title><desc>${esc(sub)}</desc><rect width="100%" height="100%" fill="#fff"/>${plain(S.join('\n'))}</svg>`, mm: [mm, f((mm * H) / W)] };
    },
    /* what each result costs: the towers from the front, the same as a grid, and every result with its premises and its places */
    ledger: () => {
      const X = D.ledger, R = X.results, W = 1760, pad = 44, S = [], n0 = R.filter((r) => !r.needs.length).length, body = (t, x, y, w, k, size, c) => { const l = A.wrap(t, `400 ${size}px 'Inter Atlas'`, w, k); l.forEach((q, i) => S.push(T(x, y + i * (size + 2.6), q, size, { c: c || 'ink-2' }))); return y + l.length * (size + 2.6); };
      const title = 'What each result costs, and who supplied it', sub = `The deep pass keeps a ledger of every premise that it uses. ${n0} of its ${R.length} main results stand on the register alone. The others stand on ${Math.min(...R.filter((r) => r.needs.length).map((r) => r.needs.length))} to ${Math.max(...R.map((r) => r.needs.length))} premises that were supplied: interpretations of the register, and what sessions added. Nothing here says that a premise is true. Nobody adopted them.`;
      S.push(T(pad, 46, title, 30, { w: 660 }), ...A.wrap(sub, "400 15px 'Inter Atlas'", W - 2 * pad, 2).map((t, i) => T(pad, 70 + i * 19, t, 15, { c: 'ink-2' })));
      const k = 1.27, left = (A.ledgerPitch * R.length + 24) * k, ground = 702;
      S.push(`<g data-object="ledger-front">${A.ledgerFront(pad, ground, k, col, 1.62)}</g>`);
      /* the grid, with the names of the results upright over it */
      const gx = pad + left + 46, gw = W - pad - gx, lead = 292, cw = (gw - lead - A.ledgerSum) / R.length, gy = 318;
      R.forEach((r, j) => { const x = gx + lead + cw * (j + 0.5) + 4; S.push(`<text x="${f(x)}" y="${gy - 8}" font-size="11.5" font-weight="560" transform="rotate(-90 ${f(x)} ${gy - 8})" fill="${col('ink')}">${esc(r.name)}</text>`); });
      S.push(`<text x="${f(W - pad - 4)}" y="${gy - 8}" font-size="11.5" font-weight="560" transform="rotate(-90 ${f(W - pad - 4)} ${gy - 8})" fill="${col('ink-2')}">Results that need it</text>`);
      const g = A.ledgerGrid(gx, gy, gw, 15.6, lead, col);
      S.push(`<g data-object="ledger-grid">${g.svg}</g>`, T(gx, g.end + 9, 'Premises supplied', 11, { w: 640, c: 'ink-2' }));
      R.forEach((r, j) => S.push(T(gx + lead + cw * (j + 0.5), g.end + 9, String(r.needs.length), 11.5, { a: 'middle', w: 600 })));
      /* every result: what it says, what it needs, where that stands */
      const top = Math.max(ground + 86, g.end + 52), cw4 = (W - 2 * pad) / 4;
      S.push(`<path d="M${pad} ${f(top - 24)}H${W - pad}" stroke="${col('line-2')}" stroke-width=".8"/>`);
      const place = (at) => at.replace('deep-pass-20261222/', ''), tall = R.map((r) => 17 + A.wrap(r.say, "400 10.6px 'Inter Atlas'", cw4 - 30, 5).length * 13.2 + 15 + Math.ceil(new Set(r.quotes.map((q) => q.at)).size / 3) * 11 + 14), share = tall.reduce((a, b) => a + b, 0) / 4;
      let c4 = 0, y = top, low = top, sum = 0;
      R.forEach((r, j) => {
        if (sum + tall[j] / 2 > share * (c4 + 1) && c4 < 3) { c4++; y = top; }
        sum += tall[j];
        const x = pad + c4 * cw4; S.push(`<g data-entry="${r.id}">${A.ledgerGlyph(r, x + 7, y - 5, 6.2, col)}</g>`, T(x + 22, y, r.name, 12.6, { w: 640 }));
        let q = body(r.say, x + 22, y + 15, cw4 - 52, 6, 10.6);
        S.push(T(x + 22, q + 1, r.needs.length ? 'Supplied: ' + r.needs.join(', ') : 'Supplied: nothing', 10.6, { w: 600 })); q += 13;
        const P = [...new Set(r.quotes.map((v) => place(v.at)))]; for (let i = 0; i < P.length; i += 2) { S.push(T(x + 22, q, P.slice(i, i + 2).join('   '), 8.6, { m: 1, c: 'ink-2' })); q += 11; }
        y = q + 13; low = Math.max(low, y);
      });
      const ky = low + 14;
      S.push(`<path d="M${pad} ${f(ky - 20)}H${W - pad}" stroke="${col('line-2')}" stroke-width=".8"/>`, T(pad, ky, 'What each mark stands for', 13, { w: 640 }));
      const M = onPaper('ledger').filter((r) => !/^(Light|Crossed|Faded)/.test(r.look)), kw = (W - 2 * pad - 470) / 3, per = Math.ceil(M.length / 3); let ke = ky;
      for (let c = 0; c < 3; c++) { let yy = ky + 20; for (const r of M.slice(c * per, (c + 1) * per)) { const x = pad + c * kw, l = A.wrap(r.look, "600 10.6px 'Inter Atlas'", 132, 3); l.forEach((t, i) => S.push(T(x, yy + i * 12.6, t, 10.6, { w: 600 }))); yy = Math.max(yy + l.length * 12.6, body(r.fact, x + 140, yy, kw - 164, 5, 10.4)) + 5; } ke = Math.max(ke, yy); }
      S.push(T(pad, ke + 12, 'What the picture does not say', 13, { w: 640 })); let e1 = ke + 28; for (const t of X.limits) e1 = body(t, pad, e1, kw - 20, 3, 10.4) + 3;
      S.push(T(pad + kw, ke + 12, 'Named in the ledger and not drawn', 13, { w: 640 })); let e2 = ke + 28; for (const t of X.left) e2 = body(t.say, pad + kw, e2, kw - 20, 3, 10.4) + 3;
      const idle = X.premises.filter((p) => p.state !== 'used'); S.push(T(pad + 2 * kw, ke + 12, 'Premises that none of these results needs', 13, { w: 640 })); let e3 = ke + 28; for (const p of idle) e3 = body(`${p.id}: ${p.name}${p.state === 'withdrawn' ? ' (withdrawn)' : ''}`, pad + 2 * kw, e3, kw - 20, 2, 10.4) + 3;
      const src = D.meta.sources.find((q) => q.file.endsWith('PREMISE-LEDGER.md')), by = ky - 14, H = Math.max(e1, e2, e3, by + 216) + 34;
      S.push(block(W - pad - 440, by, { title, source: 'PREMISE-LEDGER.md and STATE.md of the deep pass; tools/ledger_notes.json', sum: 'sha256 ' + src.sha256, counts: `${R.length} results, ${X.premises.length} premises, ${R.reduce((n, r) => n + r.needs.length, 0)} cages, ${X.stones.length} stones` }));
      const mm = 594;
      return { svg: `<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 ${W} ${f(H)}" width="${mm}mm" height="${f((mm * H) / W)}mm" font-family="'Inter Atlas', Inter, system-ui, 'Segoe UI', sans-serif"><title>${esc(title)}</title><desc>${esc(sub)}</desc><rect width="100%" height="100%" fill="#fff"/>${plain(S.join('\n'))}</svg>`, mm: [mm, f((mm * H) / W)] };
    },
    /* who read whom: the reading table, one commit with its past, and the agreements */
    lanes: () => {
      const X = D.lanes, R = A.reading, W = 1760, pad = 44, S = [], body = (t, x, y, w, n, size, c) => { const l = A.wrap(t, `400 ${size}px 'Inter Atlas'`, w, n); l.forEach((q, i) => S.push(T(x, y + i * (size + 3), q, size, { c: c || 'ink-2' }))); return y + l.length * (size + 3); };
      const sub = `${X.lanes.length} lanes and ${A.fmt(X.commits)} commits. Who names whose commit gives an order of reading, and no clock is used. Every lane had other lanes in its past, and each pair of lanes shares a past. So no agreement between them is independent.`;
      S.push(T(pad, 46, 'Whose work lay in whose past', 30, { w: 660 }), ...A.wrap(sub, "400 15px 'Inter Atlas'", W - 2 * pad, 2).map((t, i) => T(pad, 70 + i * 19, t, 15, { c: 'ink-2' })));
      const t = A.readingTable({ cell: 19.2, font: 11, left: 176, top: 160, col }), rx = pad + t.w + 30, rw = W - pad - rx;
      S.push(`<g data-object="table" data-rows="${t.counts.rows}" data-fills="${t.counts.fills}" data-lists="${t.counts.lists}" transform="translate(${pad} 92)">${t.svg}</g>`);
      const best = X.lanes.map((l, i) => i).filter((i) => R.last(i).round !== 'audit').reduce((a, b) => (R.last(b).rank > R.last(a).rank ? b : a)), p = R.last(best), th = A.threadsDrawing(best, p, { w: rw, h: 372, col });
      S.push(T(rx, 122, `The past of one commit: ${X.lanes[best].id}, ${p.commit}`, 14, { w: 640 }));
      let y = body(`Across: the lanes, in the order of the table. Up: hand-overs before a commit. Dark: what lay in its past, ${R.others(p, best)} of ${X.lanes.length - 1} other lanes. Lines: what it holds itself (whole) or names (broken).`, rx, 139, rw, 3, 10.4);
      S.push(`<g data-object="threads" data-threads="${th.counts.threads}" data-beads="${th.counts.beads}" data-past="${th.counts.past}" transform="translate(${f(rx)} ${f(y - 4)})">${th.svg}</g>`);
      y += 372 + 24;
      const by = new Map(D.claims.nodes.map((n) => [n.id, n])), inLines = (s, n) => s.match(new RegExp(`.{1,${n}}$|.{1,${n}}(?<=[ /])`, 'g')); // nothing is cut: a long place goes on in the next line
      S.push(T(rx, y, `${X.agree.length} agreements in the claim graph, ${X.agree.filter((a) => a.verdict === 'none').length || 'none'} independent`, 14, { w: 640 }));
      y = body('For each, the lanes on its two sides, and what the record says.', rx, y + 17, rw, 1, 10.4) + 4;
      for (const a of X.agree) {
        const q = a.tests.find((u) => u.say === a.verdict), [m, n] = q.who === 'b' ? ['b', 'a'] : ['a', 'b'], c = q.chain && q.chain[0];
        const l1 = A.wrap(`${by.get(a.source).short} ~ ${by.get(a.target).short}`, "560 9.6px 'Inter Atlas'", rw - 4), l2 = inLines(a.verdict === 'same' ? `One lane, ${X.lanes[q.la].id}, agreeing with itself` : `${X.lanes[q['l' + m]].id} had ${X.lanes[q['l' + n]].id} ${q['c' + n]} before it wrote ${q['c' + m]}${c ? `: ${c[0]}${c[3] ? ':' + c[3] + ':' + c[4] : ' ' + c[2]}` : ''}`, Math.floor(rw / 4.6));
        S.push(`<g data-agree="${a.source}>${a.target}">${l1.map((u, i) => T(rx, y + 11 * i, u, 9.6, { w: 560 })).join('')}${l2.map((u, i) => T(rx, y + 11 * l1.length + 9.6 * i, u, 7.6, { m: 1, c: 'ink-2' })).join('')}</g>`);
        y += 11 * (l1.length - 1) + 9.6 * (l2.length - 1);
        y += 23.6;
      }
      const ky = 92 + t.h + 26, H = Math.max(1408, Math.ceil(y + 216 + 30 + 12)); // the title block stands below the list
      S.push(T(pad, ky, 'What each mark stands for', 13, { w: 640 }));
      const V = onPaper('lanes').filter((r) => !/Skin|3D|Ring|Light and shadow/.test(r.look)), cw = (rx - pad - 30) / 4;
      let col_ = 0, yy = ky + 19;
      for (const r of V) { const need = 17 + 13 * Math.min(3, A.wrap(r.fact, "400 9.6px 'Inter Atlas'", cw - 18, 3).length); if (yy + need > H - 20) { col_++; yy = ky + 19; } S.push(T(pad + col_ * cw, yy, r.look, 10.6, { w: 600 })); yy = body(r.fact, pad + col_ * cw, yy + 12.5, cw - 18, 3, 9.6) + 7; }
      const src = D.meta.sources.find((q) => q.file.endsWith('PINNED-COMMITS.tsv'));
      S.push(block(W - pad - 440, H - 216 - 30, { title: 'Whose work lay in whose past', source: 'the lanes\u2019 own git history, tools/scan_lanes.py; pins from ' + src.file, sum: 'sha256 ' + src.sha256, counts: `${X.lanes.length} lanes, ${A.fmt(X.commits)} commits, ${A.fmt(X.readings)} places of reading` }));
      const mm = 594;
      return { svg: `<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 ${W} ${H}" width="${mm}mm" height="${f((mm * H) / W)}mm" font-family="'Inter Atlas', Inter, system-ui, 'Segoe UI', sans-serif"><title>Whose work lay in whose past</title><desc>${esc(sub)}</desc><rect width="${W}" height="${H}" fill="${col('surface')}"/>${plain(S.join(''))}</svg>`, mm: [mm, f((mm * H) / W)] };
    },
    /* islands: the landscape of all quotes from above, with its largest groups by number */
    islands: () => {
      const X = D.islands, I = A.isle, t = 0.35, W = 1760, pad = 44, M = 1040, S = [], body = (s, x, y, w, n, size, c, o) => { const l = A.wrap(s, `${(o && o.w) || 400} ${size}px 'Inter Atlas'`, w, n); l.forEach((q, i) => S.push(T(x, y + i * (size + 3), q, size, { c: c || 'ink-2', ...o }))); return y + l.length * (size + 3); };
      const G = A.isleGroups(t), C = X.curve.find((c) => c[0] === 35), sub = `All ${A.fmt(I.N)} quotes that AI readers recorded, seen from above. Each hexagon is one quote. The darker it is, the more it is like the quote that it is most like. A line runs round each group at the level ${t}: ${G.length} groups with ${C[2]} quotes, ${C[3]} of them with quotes from more than one lane. Likeness counts words, not meaning. A scientist\u2019s name in a quote or for a lane is only the name of an AI session.`;
      S.push(T(pad, 46, 'Which quotes are alike', 30, { w: 660 }), ...A.wrap(sub, "400 15px 'Inter Atlas'", W - 2 * pad, 2).map((q, i) => T(pad, 70 + i * 19, q, 15, { c: 'ink-2' })));
      const m = A.isleMap(M, col, t), my = 118, rx = pad + M + 40, rw = W - pad - rx;
      S.push(`<g transform="translate(${pad} ${my})">${m.svg}</g>`);
      const least = Math.min(...X.typical.map(([q]) => q.length)); S.push(T(rx, 134, `The groups of ${['two', 'three', 'four', 'five', 'six', 'seven', 'eight', 'nine'][least - 2] || least} or more at this level`, 15, { w: 640 }));
      let y = body('Number on the map, and number of quotes. Then the words that weigh most, one of the quotes, and who had read whom.', rx, 153, rw, 2, 10.6) + 10;
      X.typical.forEach(([q, i, text], k) => {
        const cs = q.map((j) => I.of[j]), cx = cs.reduce((s, c) => s + m.X0(c), 0) / cs.length + pad, top = Math.min(...cs.map((c) => m.Y0(c))) + my, n = String(k + 1), who = A.isleWho(q);
        S.push(`<rect x="${f(cx - 4 - n.length * 3.4)}" y="${f(top - 19.5)}" width="${f(8 + n.length * 6.8)}" height="14" rx="3" fill="#fff" stroke="${col('ink')}" stroke-width=".7"/>`, T(cx, top - 9, n, 10.6, { a: 'middle', w: 640 }));
        S.push(`<g data-group="${q.length}" data-who="${[who.lanes, who.had, who.pairs, who.unknown].join(' ')}">`, T(rx, y, n, 11.4, { w: 640 }), T(rx + 40, y, String(q.length), 11.4, { a: 'end' }));
        y = body(A.isleWords(q, 5).join(', '), rx + 54, y, rw - 54, 2, 11.4, 'ink', { w: 600 });
        y = body(`${X.ids[i]}: \u201c${A.plain(text).replace(/\*\*|`/g, '').replace(/\]\([^)\s]*\)/g, ']').replace(/\s+/g, ' ')}\u201d`, rx + 54, y - 0.5, rw - 54, 0, 9.6);
        y = body(A.isleWhoText(q), rx + 54, y - 0.5, rw - 54, 2, 9.6) + 6.5; S.push('</g>');
      });
      const by = my + M + 34, cw = 300, H = Math.max(by + 190 + 40, y + 216 + 50);
      [['groups', 'Groups of two or more, at each level'], ['quotes', 'Quotes that they hold']].forEach(([k, n], j) => { const d = A.isleCurve(cw, 150, col, t, k); S.push(T(pad + j * (cw + 30), by, n, 12, { w: 600 }), `<g transform="translate(${pad + j * (cw + 30)} ${by + 8})">${d.svg}</g>`); });
      const V = onPaper('islands').filter((r) => /^(Height|Pale ground|Colour|Place)/.test(r.look)), vx = pad + 2 * (cw + 30);
      S.push(T(vx, by, 'What each mark stands for', 13, { w: 640 })); let yy = by + 19;
      for (const [look, fact] of [['Hexagon and its tone', 'One quote. Its likeness to the quote that it is most like, in seven tones. Each number is where a tone begins'], ['Dot', 'The role that the reader gave, if it is exactly one, in the colours of the claim graph'], ['White ground', 'No quote. It keeps two groups apart'], ['Dark line', 'The edge of a group at the level ' + t], ['Place', V.find((r) => r.look.startsWith('Place')).fact]]) { S.push(T(vx, yy, look, 10.6, { w: 600 })); yy = body(fact, vx, yy + 12.5, pad + M - vx, 3, 9.6) + 6; if (look.startsWith('Hexagon')) { A.ISLE_TONES.forEach((c, k) => { const u = vx + k * 46; S.push(`<path d="M${[0, 1, 2, 3, 4, 5].map((q) => `${f(u + 7 + 6.4 * Math.cos(Math.PI / 6 + (q * Math.PI) / 3))} ${f(yy + 1 + 6.4 * Math.sin(Math.PI / 6 + (q * Math.PI) / 3))}`).join('L')}z" fill="${c}" stroke="${col('line-2')}" stroke-width=".5"/>`, T(u + 16, yy + 4.4, k < 6 ? (0.12 + (0.48 * k) / 7).toFixed(2) : '0.53+', 8.6, { c: 'ink-2' })); }); yy += 27; } }
      S.push(block(W - pad - 440, H - 216 - 30, { title: 'Which quotes are alike', source: 'the reader files of the deep pass, through tools/islands.py', sum: 'sha256 ' + X.sum, counts: `${A.fmt(I.N)} quotes, ${G.length} groups at the level ${t}` }));
      const mm = 594;
      return { svg: `<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 ${W} ${f(H)}" width="${mm}mm" height="${f((mm * H) / W)}mm" font-family="'Inter Atlas', Inter, system-ui, 'Segoe UI', sans-serif"><title>Which quotes are alike</title><desc>${esc(sub)}</desc><rect width="${W}" height="${f(H)}" fill="${col('surface')}"/>${plain(S.join(''))}</svg>`, mm: [mm, f((mm * H) / W)] };
    },
    /* corrections: every finding of every audit, STATE.md through its editions, and what it says was withdrawn */
    corrections: () => {
      const C = A.corr, X = C.X, d = C.byName.get('STATE'), W = 1760, pad = 44, S = [], body = (s, x, y, w, n, size, c, o) => { const l = A.wrap(s, `${(o && o.w) || 400} ${size}px 'Inter Atlas'`, w, n); l.forEach((q, i) => S.push(T(x, y + i * (size + 3), q, size, { c: c || 'ink-2', ...o }))); return y + l.length * (size + 3); };
      const ch = C.docs.reduce((s, q) => s + q.joints, 0), out = C.docs.reduce((s, q) => s + q.out, 0), by = (k) => X.findings.filter((q) => q.grade === k).length, nums = C.docs.reduce((s, q) => s + q.nums, 0), sub = `${X.audits.length} audits of the deep pass found ${A.fmt(X.findings.length - by('confirmed'))} faults and gaps in it, and ${by('confirmed')} times that something is right. In ${C.docs.length} documents the words of a passage changed ${A.fmt(ch - nums)} times, and only its numbers ${nums} times. ${out} passages were taken out. Everything here is read from git. The order of the editions is that of the commits. It is no clock, and no part of the theory.`;
      S.push(T(pad, 46, 'What was corrected', 30, { w: 660 }), ...A.wrap(sub, "400 15px 'Inter Atlas'", W - 2 * pad, 2).map((q, i) => T(pad, 70 + i * 19, q, 15, { c: 'ink-2' })));
      S.push(T(pad, 134, 'Every finding of every audit', 15, { w: 640 })); body('One dot for each finding, one column for each audit, in the order in which they were committed.', pad, 153, 900, 1, 10.6);
      const dt = C.dots(1130, col, { r: 3.5, dy: 7.7, fs: 8.6 }); S.push(`<g transform="translate(${pad} 166)">${dt.svg}</g>`);
      const kx = pad + 1130 + 56, kw = W - pad - kx; S.push(T(kx, 134, 'How serious, and named or not', 15, { w: 640 })); let y = 160;
      for (const k of C.GRADES) for (const on of k === 'confirmed' ? [true, false] : [true, false]) { const q = X.findings.filter((z) => z.grade === k && !!z.cites.length === on); if (!q.length) continue; S.push(C.dot({ id: 'key', grade: k, cites: on ? [1] : [] }, kx + 6, y - 4, 4.6, col).replace(/data-\w+="[^"]*"/g, ''), T(kx + 22, y, `${k === 'confirmed' ? 'Checked and right' : k[0].toUpperCase() + k.slice(1)}${on ? ', named in a text' : ', not named in a text'}`, 11.4), T(kx + kw, y, String(q.length), 11.4, { a: 'end', w: 600 })); y += 21; }
      y = body('A full dot: a text of the deep pass holds the number of the finding, in any edition. For many of the others only the title of a commit says that the audit was applied.', kx, y + 8, kw, 5, 10.6) + 14;
      S.push(T(kx, y, `Withdrawn, in the words of STATE`, 15, { w: 640 })); y += 20;
      const wd = C.withdrawn(), top2 = 166 + dt.h + 46, rowH = 6.1, rows = C.rows(d, 1130, rowH, col, { left: 190 });
      for (const l of wd) { const t = C.bare(l.v[l.v.length - 1].text); S.push(`<g data-withdrawn="${l.k}">`, `<rect x="${kx}" y="${f(y - 7)}" width="5" height="1.6" fill="${col('ink')}"/>`); y = body(t, kx + 14, y, kw - 14, 0, 9.9) + 6; S.push('</g>'); }
      S.push(T(pad, top2, `${d.short}: every passage through ${d.last + 1} editions`, 15, { w: 640 })); body('One row for each passage, in the order of the text. From left to right the editions, from the first one in git to the newest.', pad, top2 + 19, 1130, 1, 10.6);
      const ry = top2 + 44; S.push(`<g transform="translate(${pad} ${ry})">${rows.svg}</g>`); let lastY = -99; for (const [l, c] of rows.marks) { if (c - lastY < 11) continue; lastY = c; const t = C.bare(l.v[l.v.length - 1].text).replace(/\s*\(.*$/, ''); S.push(T(pad + 180, ry + c + 3.4, t, 9.9, { a: 'end', c: l.out ? 'ink-2' : 'ink' })); }
      const ey = ry + rows.h + 16; for (let e = 0; e <= d.last; e++) if (!((e + 1) % 5) || !e) S.push(T(pad + rows.x(e) + (rows.x(1) - rows.x(0)) / 2, ey, String(e + 1), 9.9, { a: 'middle', c: 'ink-2' }));
      S.push(T(pad + 180, ey, 'edition', 9.9, { a: 'end', c: 'ink-2' }));
      let ky = Math.max(ey + 40, y + 20); S.push(T(pad, ky, 'What each mark of the rows stands for', 13, { w: 640 })); const K = [['now', 'Words that stand in the newest edition'], ['old', 'Words that were changed later'], ['out', 'A passage that was taken out at the end of the stroke'], ['other', 'The words changed here'], ['num', 'Only numbers changed here'], ['named', 'The words changed here, and the new ones name a finding of an audit']];
      K.forEach(([k, t], i) => { const x = pad + (i % 3) * 372, yy = ky + 24 + Math.floor(i / 3) * 20; S.push(k === 'other' || k === 'named' || k === 'num' ? `<path d="M${x + 12} ${yy - (k === 'num' ? 6.3 : 9)}v${k === 'num' ? 5.6 : 11}" stroke="${k === 'named' ? col('ink') : col('ink-3')}" stroke-width="${k === 'named' ? 2 : 1.1}"/>` : `<rect x="${x}" y="${yy - 5.6}" width="24" height="3.6" fill="${{ now: col('line-2'), old: col('ink-3'), out: col('ink-2') }[k]}"/>`, T(x + 32, yy, t, 10.6, { c: 'ink-2' })); });
      const H = Math.max(ky + 70, y + 216 + 60);
      S.push(block(W - pad - 440, H - 216 - 30, { title: 'What was corrected', source: 'the git history and the audits of the deep pass, through tools/corrections.py', sum: 'commit ' + X.head, counts: `${A.fmt(X.findings.length)} findings, ${A.fmt(ch)} changes, ${d.lines.length} passages of ${d.short}` }));
      const mm = 594;
      return { svg: `<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 ${W} ${f(H)}" width="${mm}mm" height="${f((mm * H) / W)}mm" font-family="'Inter Atlas', Inter, system-ui, 'Segoe UI', sans-serif"><title>What was corrected</title><desc>${esc(sub)}</desc><rect width="${W}" height="${f(H)}" fill="${col('surface')}"/>${plain(S.join(''))}</svg>`, mm: [mm, f((mm * H) / W)] };
    },
    /* shares: five orders of the same acts as five tetrahedra, then the walks inside a level, and how far back a rule must look */
    shares: () => {
      const X = D.shares, N = X.notes, W = 1760, pad = 44, S = [], by = new Map(D.claims.nodes.map((n) => [n.id, n])), role = (c) => (N[c].claim ? by.get(N[c].claim).status : N[c].role), body = (t, x, y, w, n, size, c) => { const l = A.wrap(t, `400 ${size}px 'Inter Atlas'`, w, n); l.forEach((q, i) => S.push(T(x, y + i * (size + 3.2), q, size, { c: c || 'ink-2' }))); return y + l.length * (size + 3.2); };
      const sub = 'Every act makes a new thing, so each meaning has a share of all things. Two questions are put to every thing: is it other to A, is it other to B? The four shares of the answers are one point in a tetrahedron, and each corner means that all things give that answer. Every order of acts is supplied, and nothing in the primitives picks one. The first and the third picture show the same rounds: at their ends, and inside them. By lot most pairs never act.';
      S.push(T(pad, 46, 'Shares: what the order of acts does to them', 30, { w: 660 }), ...A.wrap(sub, "400 15px 'Inter Atlas'", W - 2 * pad, 2).map((t, i) => T(pad, 70 + i * 19, t, 15, { c: 'ink-2' })));
      const cw = (W - 2 * pad) / 5, tw = cw - 26, y0 = 126, v = { spin: -0.42, pitch: 0.2, scale: 1.42 };
      let deep = 0;
      A.SHARE_CASES.forEach((c, i) => {
        const x = pad + i * cw, n = N[c], runs = A.shareRuns(c, 'all').filter((r) => !r.control);
        S.push(role(c) === 'simulated' ? `<circle cx="${f(x + 8)}" cy="${y0 + 9}" r="3.4" fill="${col('ink-3')}"/>` : A.glyph(role(c), 'none', x + 8, y0 + 9, 6.8, col), T(x + 24, y0 + 14, n.nav, 15, { w: 640 }), T(x + 24 + A.textWidth(n.nav, "640 15px 'Inter Atlas'") + 8, y0 + 14, n.short, 12.5, { c: 'ink-2' }), T(x + 24, y0 + 31, A.shareN(c), 10.6, { c: 'ink-2' }));
        S.push(`<g transform="translate(${f(x + tw / 2)} ${y0 + 190})">${A.simplexDrawing(runs, v, col, { id: c, width: c === 'levels' ? 0.9 : 1.3, cloud: c === 'lot' })}</g>`);
        let y = y0 + 290;
        S.push(A.glyph('supplied', 'none', x + 7, y - 3.5, 5.4, col));
        y = body(n.order, x + 20, y, tw - 20, 9, 10.6, 'ink') + 7;
        y = body(n.title + '.', x, y, tw, 4, 10.6, 'ink') + 3;
        y = body(n.print || n.lead, x, y, tw, 11, 10.6) + 7;
        y = body('On these terms: ' + n.conditions.join(' '), x, y, tw, 16, 9.4) + 3;
        y = body(n.cites.join(', ') + '.' + (n.result ? ` Exact statement and proof: ${n.result.replace('-', ' ').replace('t', 'T')}.` : ''), x, y, tw, 2, 9.4, 'ink');
        deep = Math.max(deep, y);
      });
      /* second row */
      const y1 = deep + 26, rule = (y) => S.push(`<path d="M${pad} ${f(y)}H${W - pad}" stroke="${col('line-2')}" stroke-width=".8"/>`);
      rule(y1 - 18);
      S.push(T(pad, y1 + 4, 'Inside rounds: each set of one piece that holds the equal point can come out', 13.5, { w: 640 }));
      ['knot', 'edges', 'point'].forEach((s, i) => { const x = pad + i * 196; S.push(T(x, y1 + 26, N.levels.sets[s].name, 11.4, { w: 600 }), `<g transform="translate(${x + 88} ${y1 + 156})">${A.simplexDrawing(A.shareRuns('levels', s), { ...v, scale: 1.02 }, col, { id: 'levels/' + s, width: 1.2, names: ['', '', '', ''] })}</g>`); body(N.levels.sets[s].text, x, y1 + 228, 176, 4, 9.6); });
      const sx = pad + 3 * 196 + 26, sw = W - pad - sx, half = (sw - 40) / 2;
      S.push(T(sx, y1 + 4, 'The shares on the walk through everything', 13.5, { w: 640 }), `<g transform="translate(${f(sx)} ${y1 + 18})">${A.shareCharts(A.shareRuns('levels', 'all'), { w: half, h: 262, col, cols: 2, size: 9.8, gap: 20 })}</g>`);
      S.push(T(sx + half + 40, y1 + 4, N.rule.look.title, 13.5, { w: 640 }), `<g transform="translate(${f(sx + half + 40)} ${y1 + 18})">${A.lookChart({ w: half, h: 232, col, cols: 3, size: 9.8 })}</g>`);
      body('Across: the number of things. Equal steps double the number of its digits. Up: the share of all things that give this answer. Dark line: the equal share.', sx, y1 + 292, half, 2, 9.6);
      body('Across: the round. ' + N.rule.look.text + ' 34 of the 36 heights agree with the log of the framework lane (step 306). Two are larger here: 25.7% and 9.4%, where the log has 21.7% and 6.2%.', sx + half + 40, y1 + 264, half, 5, 9.3);
      /* key and block */
      const y2 = y1 + 330, H = y2 + 232, src = D.meta.sources.find((q) => q.file.endsWith('AUDIT.md'));
      rule(y2 - 14);
      S.push(T(pad, y2 + 8, 'What each mark stands for', 13, { w: 640 }));
      const kw = (W - 2 * pad - 470) / 4;
      let cc = 0, yy = y2 + 28;
      for (const m of onPaper('shares')) { const need = 17 + 12.6 * Math.min(3, A.wrap(m.fact, "400 9.6px 'Inter Atlas'", kw - 18, 3).length); if (yy + need > H - 14) { cc++; yy = y2 + 28; } S.push(T(pad + cc * kw, yy, A.wrap(m.look, "600 10.4px 'Inter Atlas'", kw - 14, 1)[0], 10.4, { w: 600 })); yy = body(m.fact, pad + cc * kw, yy + 12.5, kw - 18, 3, 9.6) + 7; }
      S.push(block(W - pad - 440, H - 216 - 12, { title: 'Shares', source: 'tools/shares.py, exact integer arithmetic; ' + src.file, sum: 'sha256 ' + src.sha256, counts: `5 orders, ${X.rounds.length + 1 + X.single.length + 4 + X.rule.length + X.lot.length} runs` }));
      const mm = 594;
      return { svg: `<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 ${W} ${f(H)}" width="${mm}mm" height="${f((mm * H) / W)}mm" font-family="'Inter Atlas', Inter, system-ui, 'Segoe UI', sans-serif"><title>Shares</title><desc>${esc(sub)}</desc><rect width="${W}" height="${f(H)}" fill="${col('surface')}"/>${plain(S.join(''))}</svg>`, mm: [mm, f((mm * H) / W)] };
    },
    /* the three papers: eleven figures, every claim with its two verdicts, and the key */
    papers: () => {
      const X = D.papers, W = 1760, pad = 44, S = [], body = (t, x, y, w, n, size, c) => { const l = A.wrap(t, `400 ${size}px 'Inter Atlas'`, w, n); l.forEach((q, i) => S.push(T(x, y + i * (size + 3.2), q, size, { c: c || 'ink-2' }))); return y + l.length * (size + 3.2); };
      const sub = 'Three manuscripts of 19 December 2026 answer questions from published papers. The deep pass of 1 January 2027 checked them against the sources and with its own exact code. Much was known before. One new theorem came out, and this atlas extends it. Figures a to g are computed from exact formulas, h to k in double precision. Agent-written; no human expert has reviewed them.';
      S.push(T(pad, 46, 'Three papers, checked against their sources', 30, { w: 660 }), ...A.wrap(sub, "400 15px 'Inter Atlas'", W - 2 * pad).map((t, i) => T(pad, 70 + i * 19, t, 15, { c: 'ink-2' })));
      const panel = (l, t, x, y, w, text, d, dy) => { S.push(T(x, y, l, 15, { w: 700 }), T(x + 20, y, t, 13.5, { w: 640 })); const e = body(text, x + 20, y + 18, w - 30, 0, 10.6); S.push(`<g data-figure="${l}" transform="translate(${f(x + (w - d.w) / 2)} ${f(y + (dy || 78))})">${d.svg}</g>`); return e; };
      const r1 = 142, r2 = 612, cw = (W - 2 * pad) / 4;
      panel('a', 'One particle, three parties', pad, r1, cw, 'The corners say in which party the particle is. Each line joins states with the same amount of three-party correlation, in steps of 0.02. It is zero on the sides and largest in the middle: one half of log(125/81).', A.gmFace(360, col, 11));
      panel('b', 'One party maximally mixed', pad + cw, r1, cw, 'Three single modes, and party A is empty as often as it is filled. Dots: the amount is zero. Crosses: saddles. The theorem of the deep pass is about these states, with any number of modes.', A.gmSquare(372, col, 10.5));
      const wy = { w: 440, h: 300, svg: A.gmWays({ w: 440, h: 300, col, size: 11 }) };
      panel('c', 'Three ways from the centre', pad + 2 * cw, r1, cw + 30, 'From the state in which each two parties share one pair of Majorana halves. No way to an edge stays below the pass.', wy);
      panel('d', 'Eight hidden states are enough', pad + 3 * cw + 40, r1, cw - 40, 'Black: the corners of a 16-cell in four dimensions, seen in its plane of largest symmetry. Each of the 24 states is the middle of one of its 24 edges.', A.cellFlat(346, col, {}));
      const la = A.ladder({ w: 380, col, size: 11.5, row: 46 });
      panel('e', 'How much noise makes room for hidden states', pad, r2, cw, 'The largest visibility up to which hidden states can treat alike what looks alike, both for states and for questions.', la, 76);
      panel('f', 'Bell outcomes of two equal copies', pad + cw, r2, cw, 'The state (1, 2, 2, 3i) on two qubits. Area: probability. Cross: excluded by a quadratic rule.', A.bellTable('same', 318, col, 11), 66);
      panel('g', 'The same with the second copy conjugated', pad + 2 * cw, r2, cw, 'This is the definition in paper 07. All 16 outcomes occur, so there is no rule, and its example fails.', A.bellTable('conjugate', 318, col, 11), 66);
      S.push(T(pad + 3 * cw + 20, r2, 'The new theorems, and what is open', 13.5, { w: 640 }));
      let y = r2 + 24;
      for (const [k, t] of [['proved', 'GM2 is the R\u00e9nyi-2 genuine multi-entropy of a pure fermionic Gaussian state of three parties. If one party is maximally mixed, then GM2 is never negative. Deep pass, 1 January.'], ['proved', 'The same for every such state. And 16 times GM2 is at least the sum of the squares of three products of correlations; 16 is the best number. So GM2 is zero exactly if the covariance is a direct sum of blocks that each involve at most two parties. This atlas, 2 January; confirmed by the audit X6 of the deep pass.'], ['here', 'The reason: GM2 is one half of the total correlation of three groups of ordinary Gaussian random numbers. The same proof bounds the third moment of the fermionic partial transpose. This atlas, 2 January.'], ['proved', 'GM2 is at most k/2 times log(125/81), with k the number of modes of the smallest party. Copies of the state in the middle of figure a reach this. This atlas, 2 January; the same audit, which had read this proof, derived it again and found no error.'], ['here', 'For any number of parties: the R\u00e9nyi-2 multi-entropy, with the signs that fermions need, is at least one half of the sum of the entropies of the single parties, and equal to it exactly for states that are built from pairs. This atlas, 2 January.'], ['here', 'In matrices, for positive a + b + c = 1: the square of det(a\u03c3x + b\u03c3y + c\u03c3z) is at most the product of det(a\u00b2 + (1\u2212a)\u00b2), det(b\u00b2 + (1\u2212b)\u00b2) and det(c\u00b2 + (1\u2212c)\u00b2).'], ['here', 'If one party is maximally mixed, GM2 is at least one quarter of Tr(P \u2212 P\u00b2), with P from its correlations with a second party; one quarter is the best number. The deep pass had left this open. This atlas, 2 January.'], ['here', 'Three sectors of an insulator that meet in one point: GM2 is at least one half of |\u03bd| times log(125/108), with the Chern number \u03bd. This atlas, 2 January.'], ['open', 'More exact upper bounds for a given covariance of one party, the best number for an insulator, and other contractions.']]) { S.push(A.glyph(X.holds[k].role, X.holds[k].recheck, pad + 3 * cw + 30, y - 4, 7.4, col)); y = body(t, pad + 3 * cw + 50, y, cw - 52, 0, 11.4, 'ink') + 10; }
      y = body('Statements and complete proofs: GAUSSIAN.md. The first theorem is from the deep pass, CROSS-FAMILY.md.', pad + 3 * cw + 50, y, cw - 52, 0, 10.4);
      /* every claim, in two columns */
      const r3 = Math.max(1030, y + 34), cs = A.chernSheet(300, col, { size: 11, margin: 4 }), cg = A.chernSheet(300, col, { size: 11, margin: 4, what: 'gm' });
      panel('h', 'An insulator, cut in three', pad, r3, cw, 'A square with 28 places a side and the Chern number 1. White: the filled orbital at the meeting point. Each party holds one third of it. Black: its partner on the edge. Area: share.', cs, 66);
      panel('i', 'Where GM2 sits', pad + cw, r3, cw, 'The same square. The area is the contour of the place: its part of GM2. One half of it sits near the centre, the other half where the cuts run into the edge.', cg, 66);
      panel('j', 'One meeting point, for 59 insulators', pad + 2 * cw, r3, cw, 'Below the curve: what is proved for the Chern number 1. Dashed: one eighth of log 2, which was expected to be the least value. Hollow: the size still matters.', A.chernCurve(400, 300, col, { size: 11 }), 66);
      panel('k', 'The same near its lowest point', pad + 3 * cw, r3, cw, 'Four points lie below the expected least value. Dotted: the least value that a search found, also away from this family.', A.chernCurve(400, 300, col, { size: 11, zoom: 1 }), 66);
      const y3 = r3 + 424; S.push(`<path d="M${pad} ${y3 - 26}H${W - pad}" stroke="${col('line-2')}" stroke-width=".8"/>`, T(pad, y3, 'Every claim: does it hold, and was it known?', 15, { w: 640 }), ...[0, 1].flatMap((c) => { const x = pad + c * (W / 2 - pad + 12); return [T(x + 420, y3 + 24, 'Does it hold?', 10.4, { c: 'ink-2', w: 600 }), T(x + 590, y3 + 24, 'Was it known?', 10.4, { c: 'ink-2', w: 600 })]; }));
      const colw = W / 2 - pad + 12, yy = [y3 + 46, y3 + 46], order = ['gauss', 'cell', 'bell'], where = { gauss: 0, cell: 1, bell: 1 };
      for (const q of order) { const c = where[q], x = pad + c * colw; S.push(T(x, yy[c], `${X.papers[q].name}. ${X.papers[q].no}`, 12, { w: 640 })); yy[c] += 20;
        for (const k of X.claims.filter((u) => u.paper === q)) { const l = A.wrap(k.claim + (k.extra ? (q === 'gauss' ? ' (new, not in the paper)' : ' (found by the checker)') : ''), "400 11.2px 'Inter Atlas'", 380), v = X.holds[k.holds], m = A.wrap(k.by + '.', "400 9.8px 'Inter Atlas'", 232), o = A.wrap(v.name, "400 11.2px 'Inter Atlas'", 150), was = k.was ? A.wrap(`Until version ${k.was[1]}: ${X.holds[k.was[0]].name.toLowerCase()}`, "400 9.8px 'Inter Atlas'", 150) : [];
          S.push(`<g data-claim="${q}" data-holds="${k.holds}" data-known="${k.known}">${A.glyph(v.role, v.recheck, x + 8, yy[c] - 4, 6.6, col)}${k.holds === 'sketch' ? A.cut(x + 8, yy[c] - 4, 6.6, col) : ''}${l.map((t, i) => T(x + 26, yy[c] + 14 * i, t, 11.2)).join('')}${o.map((t, i) => T(x + 420, yy[c] + 14 * i, t, 11.2)).join('')}${was.map((t, i) => T(x + 420, yy[c] + 14 * o.length + 12 * i, t, 9.8, { c: 'ink-2' })).join('')}${A.knownMark(k.known, x + 594, yy[c] - 4, col)}${T(x + 644, yy[c], X.known[k.known].name, 11.2)}${m.map((t, i) => T(x + 590, yy[c] + 14 + 12 * i, t, 9.8, { c: 'ink-2' })).join('')}</g>`);
          yy[c] += Math.max(14 * l.length, 14 * o.length + 12 * was.length, 14 + 12 * m.length) + 8; }
        yy[c] += 10; }
      const y4 = Math.max(...yy) + 8, V = onPaper('papers').filter((r) => !/Grey solid|Dark edges|Small ring|Grey ball|Ring in place|Small pale|Light and shadow|Place of a point|the box|the ellipsoid|over the number|that tetrahedron|chart of the two lines/.test(r.look)), kw = (W - 2 * pad - 470) / 3, H = y4 + 262;
      S.push(`<path d="M${pad} ${y4 - 20}H${W - pad}" stroke="${col('line-2')}" stroke-width=".8"/>`, T(pad, y4 + 4, 'What each mark stands for', 13, { w: 640 }));
      let cc = 0, ky = y4 + 24;
      for (const m of V) { const n = A.wrap(m.fact, "400 9.8px 'Inter Atlas'", kw - 20).length; if (ky + 17 + 13 * n > H - 14) { cc++; ky = y4 + 24; } S.push(T(pad + cc * kw, ky, m.look, 10.6, { w: 600 })); ky = body(m.fact, pad + cc * kw, ky + 13, kw - 20, 0, 9.8) + 8; }
      const src = D.meta.sources.find((q) => q.file.endsWith('REGISTER-UPDATE.md'));
      S.push(block(W - pad - 440, H - 216 - 14, { title: 'Three papers', source: 'papers.py, gaussian.py: exact. Figures h to k: insulator.py, double precision. ' + src.file.replace(/^deep-pass-\d+\//, ''), sum: 'sha256 ' + src.sha256, counts: `${X.claims.length} claims, ${X.claims.reduce((n, c) => n + c.quotes.length, 0)} quotes, 11 figures` }));
      const mm = 594;
      return { svg: `<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 ${W} ${f(H)}" width="${mm}mm" height="${f((mm * H) / W)}mm" font-family="'Inter Atlas', Inter, system-ui, 'Segoe UI', sans-serif"><title>Three papers, checked against their sources</title><desc>${esc(sub)}</desc><rect width="${W}" height="${f(H)}" fill="${col('surface')}"/>${plain(S.join(''))}</svg>`, mm: [mm, f((mm * H) / W)] };
    },
    /* the twin worlds: one row for each obligation, the common face, the two insides, and what tells them apart */
    twins: () => {
      const X = D.twins, W = 1760, rowh = 322, pad = 44, H = 120 + 4 * rowh + 20, S = [], body = (t, x, y, w, n, size, c) => { const l = A.wrap(t, `400 ${size}px 'Inter Atlas'`, w, n); l.forEach((q, i) => S.push(T(x, y + i * (size + 3), q, size, { c: c || 'ink-2' }))); return y + l.length * (size + 3); };
      const sub = 'For each of the four obligations, two models that keep the same rules. What had to be added before the question can be asked is named. The face of each box is computed from the world behind it. The two faces are equal, and the insides differ in one fact. So the rules and the face do not fix that fact. Each addition that tells the two apart is supplied.';
      S.push(T(pad, 46, 'Twin worlds: the same face, a different inside', 30, { w: 660 }), ...A.wrap(sub, "400 15px 'Inter Atlas'", W - 2 * pad, 2).map((t, i) => T(pad, 70 + i * 19, t, 15, { c: 'ink-2' })));
      const by = new Map(D.claims.nodes.map((n) => [n.id, n])), half = (k, x, y) => (k ? `<path d="M${x - 3} ${y - 7.4}a7.4 7.4 0 0 1 0 14.8z" fill="none" stroke="${col('countermodel')}" stroke-width="1.4"/>` : `<path d="M${x + 3} ${y - 8}a8 8 0 0 0 0 16z" fill="${col('countermodel')}"/>`);
      Object.keys(X.pairs).forEach((id, r) => {
        const n = X.notes[id], y0 = 122 + r * rowh, v = { spin: -1, pitch: 0.24, scale: 1.6, pull: 48 };
        S.push(`<path d="M${pad} ${y0 - 8}H${W - pad}" stroke="${col('line-2')}" stroke-width=".8"/>`);
        S.push(T(pad, y0 + 16, `${id} ${A.OBL[id].name}: ${n.title}`, 16, { w: 640 }));
        let y = body(n.lead, pad, y0 + 37, 318, 12, 10.6) + 6;
        y = body('Added first: ' + n.given, pad, y, 318, 5, 9.4, 'ink') + 4;
        y = body('Not on the face: ' + n.omits, pad, y, 318, 5, 9.4) + 4;
        y = body('On these terms: ' + n.conditions.join(' '), pad, y, 318, 11, 9.4) + 4;
        body('Free: ' + n.free.join(' ') + ` Exact statement and proof: Theorem ${id[1]}.`, pad, y, 318, 5, 9.4);
        [0, 1].forEach((k) => { const cx = 600 + k * 392, cy = y0 + 176; S.push(half(k, cx - 150, y0 + 15), T(cx - 136, y0 + 20, n.worlds[k][0], 14, { w: 640 }), ...A.wrap(n.worlds[k][1], "400 10.4px 'Inter Atlas'", 300, 2).map((t, i) => T(cx - 136, y0 + 35 + 13 * i, t, 10.4, { c: 'ink-2' })), `<g transform="translate(${cx} ${cy})">${A.twinDrawing(id, k, v, col)}</g>`); });
        const ax = 1186, aw = W - pad - ax;
        S.push(T(ax, y0 + 16, 'What would tell them apart', 13, { w: 640 }));
        let yy = y0 + 38;
        n.adds.forEach((a) => { S.push(A.glyph(a.node ? by.get(a.node).status : a.role, 'none', ax + 8, yy - 3.5, 6.6, col), T(ax + 24, yy, `${a.name} (${a.kind})`, 11.4, { w: 600 })); yy = body(`${a.kind === 'reading' ? `The faces then differ: \u201c${a.reads[0]}\u201d and \u201c${a.reads[1]}\u201d.` : a.out.length > 1 ? 'It rules out both drawn worlds.' : `It rules out \u201c${n.worlds[a.out[0]][0]}\u201d.`} ${a.text}`, ax + 24, yy + 13.5, aw - 26, 4, 9.8); yy = body('The least? ' + a.least + ' ' + a.cites.join(', ') + '.', ax + 24, yy + 1, aw - 26, 2, 9.8, 'ink') + 12; });
      });
      const src = D.meta.sources.find((q) => q.file.endsWith('AUDIT.md')), H2 = H + 232;
      S.push(`<path d="M${pad} ${H - 14}H${W - pad}" stroke="${col('line-2')}" stroke-width=".8"/>`, T(pad, H + 8, 'What each mark stands for', 13, { w: 640 }));
      const cw = (W - 2 * pad - 470) / 4;
      let cc = 0, yy = H + 28;
      for (const m of onPaper('twins')) { const need = 17 + 12.6 * Math.min(3, A.wrap(m.fact, "400 9.6px 'Inter Atlas'", cw - 18, 3).length); if (yy + need > H2 - 14) { cc++; yy = H + 28; } S.push(T(pad + cc * cw, yy, A.wrap(m.look, "600 10.4px 'Inter Atlas'", cw - 14, 1)[0], 10.4, { w: 600 })); yy = body(m.fact, pad + cc * cw, yy + 12.5, cw - 18, 3, 9.6) + 7; }
      S.push(block(W - pad - 440, H2 - 216 - 12, { title: 'Twin worlds', source: 'tools/twins.py, exact integer arithmetic; ' + src.file, sum: 'sha256 ' + src.sha256, counts: `4 pairs of worlds, ${Object.values(X.notes).reduce((s, n) => s + n.adds.length, 0)} additions` }));
      const mm = 594;
      return { svg: `<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 ${W} ${H2}" width="${mm}mm" height="${f((mm * H2) / W)}mm" font-family="'Inter Atlas', Inter, system-ui, 'Segoe UI', sans-serif"><title>Twin worlds</title><desc>${esc(sub)}</desc><rect width="${W}" height="${H2}" fill="${col('surface')}"/>${plain(S.join(''))}</svg>`, mm: [mm, f((mm * H2) / W)] };
    }
  };
  const q = new URLSearchParams(location.search);
  window.atlasReady = A.fontsReady().then(() => document.fonts.ready).then(() => { const r = PLATES[q.get('p') || 'claims'](); r.svg = A.onPaper(r.svg); document.getElementById('plate').innerHTML = r.svg; window.atlasPlate = () => r; return true; });
})();
