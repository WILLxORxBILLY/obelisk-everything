/* Print plates: the same drawings as the pages, in light colours, with a key and a title block like an engineering sheet. Agent-written.
   window.atlasPlate() gives the finished SVG, self-contained apart from the font, and its size in millimetres. */
(function () {
  'use strict';
  const A = window.Atlas, D = window.ATLAS, f = (n) => +n.toFixed(2), esc = A.esc;
  A.setTheme('light', true);
  const HEX = { ink: '#14171c', 'ink-2': '#525b69', 'ink-3': '#7b8493', line: '#e0e4ea', 'line-2': '#c2c9d3', surface: '#ffffff', derived: '#015ef5', supplied: '#db9727', countermodel: '#d22f1d', open: '#12a298', price: '#9d3cb3', control: '#7b8493', 'supplied-line': '#a8690a', 'open-line': '#0b7d75', accent: '#015ef5' };
  const col = (c) => HEX[c] || '#000', plain = (s) => s.replace(/var\(--([\w-]+)\)/g, (m, c) => HEX[c] || '#000');
  const T = (x, y, s, size, o) => { o = o || {}; return `<text x="${f(x)}" y="${f(y)}" font-size="${size}"${o.w ? ` font-weight="${o.w}"` : ''}${o.a ? ` text-anchor="${o.a}"` : ''}${o.m ? ` font-family="'Mono Atlas', ui-monospace, monospace"` : ''} fill="${col(o.c || 'ink')}">${esc(s)}</text>`; };
  /* sheet: drawing on top, key and title block below */
  A.sheet = function (draw, o) {
    const pad = 44, W = draw.w + 2 * pad, y0 = 96, ky = y0 + draw.h + 34, S = [];
    S.push(T(pad, 46, o.title, 30, { w: 660 }), ...A.wrap(o.sub, "400 15px 'Inter Atlas'", W - 2 * pad, 2).map((t, i) => T(pad, 70 + i * 19, t, 15, { c: 'ink-2' })));
    S.push(`<g transform="translate(${pad} ${y0})">${draw.svg}</g>`);
    /* key */
    let x = pad, y = ky + 20;
    const colw = (W - 2 * pad - 470) / 3, head = (t, xx) => S.push(T(xx, ky, t, 13, { w: 640 }));
    head('Shape and colour: what kind of claim', x);
    Object.entries(A.ROLE).forEach(([k, v], i) => { S.push(A.glyph(k, 'none', x + 11, y + i * 37, 8, col), T(x + 31, y + i * 37 + 1, v.name, 12.2, { w: 600 })); A.wrap(v.say, "400 9.6px 'Inter Atlas'", colw - 50, 2).forEach((t, k) => S.push(T(x + 31, y + i * 37 + 13 + k * 11.3, t, 9.6, { c: 'ink-2' }))); });
    x += colw;
    head('Ring: who checked it', x);
    Object.entries(A.EVID).forEach(([k, v], i) => { S.push(A.glyph('derived', k, x + 13, y + i * 34, 7.6, col), T(x + 37, y + i * 34 + 1, v.name, 12.2, { w: 600 })); A.wrap(v.say, "400 10.2px 'Inter Atlas'", colw - 66, 1).forEach((t) => S.push(T(x + 37, y + i * 34 + 14, t, 10.2, { c: 'ink-2' }))); });
    S.push(...A.wrap('There are no adopted laws here. A premise is supplied, never forced. Rounds are collection metadata; no plate draws time as part of the theory.', "400 10.8px 'Inter Atlas'", colw - 30, 4).map((t, i) => T(x, y + 112 + i * 14, t, 10.8, { c: 'ink-2' })));
    x += colw;
    if (o.edges !== false) {
      head('Lines: how claims relate', x);
      Object.entries(A.EDGE).forEach(([k, v], i) => { const yy = y + i * 31; S.push(`<path d="M${f(x)} ${f(yy)}h${k === 'rests' ? 36 : 40}" stroke="${col('ink-2')}" stroke-width="1.7" stroke-dasharray="${v.dash}" stroke-linecap="${k === 'agrees' || k === 'analogy' ? 'round' : 'butt'}" fill="none"/>`, A.edgeEnd(k, x + 42, yy, 1, 0, 4.8, col('ink-2')), T(x + 54, yy + 1, v.name, 12.2, { w: 600 })); A.wrap(v.say, "400 10.2px 'Inter Atlas'", colw - 76, 1).forEach((t) => S.push(T(x + 54, yy + 14, t, 10.2, { c: 'ink-2' }))); });
    }
    /* title block */
    const bx = W - pad - 440, by = ky - 14, bh = 216, M = D.meta, rows = [['Drawing', o.title], ['Source', o.source], ['Checksum', o.sum], ['Counts', o.counts], ['Built from', `deep pass v${M.deep_pass_version}, commit ${M.deep_pass_commit.slice(0, 12)}`], ['Made by', 'tools/build.py, agent-written']];
    S.push(`<rect x="${f(bx)}" y="${f(by)}" width="440" height="${bh}" fill="none" stroke="${col('ink')}" stroke-width="1.2"/><path d="M${f(bx + 84)} ${f(by)}v${bh}" stroke="${col('ink')}" stroke-width="0.7"/>`);
    rows.forEach(([a, b], i) => { const yy = by + (i * bh) / rows.length; if (i) S.push(`<path d="M${f(bx)} ${f(yy)}h440" stroke="${col('ink')}" stroke-width="0.7"/>`); S.push(T(bx + 9, yy + 22, a, 10.5, { c: 'ink-2' }), ...A.wrap(b, `${i ? 400 : 640} ${i === 2 ? 8 : 11.2}px 'Inter Atlas'`, 340, 2).map((t, k, l) => T(bx + 93, yy + (l.length > 1 ? 15 : 22) + k * 12.5, t, i === 2 ? 8 : 11.2, { w: i ? 400 : 640, m: i === 2 }))); });
    const H = ky + 20 + 6 * 37 + 14, mmw = o.mm || 841;
    return { svg: `<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 ${f(W)} ${f(H)}" width="${mmw}mm" height="${f((mmw * H) / W)}mm" font-family="'Inter Atlas', Inter, system-ui, 'Segoe UI', sans-serif"><title>${esc(o.title)}</title><desc>${esc(o.sub)}</desc><rect width="100%" height="100%" fill="#fff"/>${plain(S.join('\n'))}</svg>`, mm: [mmw, f((mmw * H) / W)] };
  };
  const PLATES = {
    claims: () => {
      const C = D.claims, src = D.meta.sources.find((s) => s.file.endsWith('dag.json'));
      return A.sheet(A.claimPlate(C, D.claimsLayout.print, { print: true, col }), { title: 'What rests on what', sub: 'The claim graph of the joint primitive-closure audit. Each claim sits above what it rests on. Supplied premises are the floor. Countermodels carry the verdict: under the existing primitives none of the four obligations is forced.', source: src.file, sum: 'sha256 ' + src.sha256, counts: `${C.nodes.length} claims, ${C.edges.length} relations, ${C.releases.length} releases`, mm: 841 });
    }
  };
  const q = new URLSearchParams(location.search);
  window.atlasReady = document.fonts.load("600 12px 'Inter Atlas'").then(() => document.fonts.load("12px 'Mono Atlas'")).then(() => document.fonts.ready).then(() => { const r = PLATES[q.get('p') || 'claims'](); document.getElementById('plate').innerHTML = r.svg; window.atlasPlate = () => r; return true; });
})();
