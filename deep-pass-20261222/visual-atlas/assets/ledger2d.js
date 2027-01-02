/* The ledger, shared by the page and the print plate: where each tower stands, and the flat drawings. Agent-written. Data: data/ledger.js */
(function () {
  'use strict';
  const A = window.Atlas, X = window.ATLAS.ledger, f = (v) => (+v).toFixed(2);
  const KIND = { reading: 'Interpretations of the register', session: 'Supplied by sessions', unnumbered: 'Named without a number' }, by = new Map(X.premises.map((p) => [p.id, p]));
  A.ledgerKind = { reading: 'An interpretation of the register', session: 'Supplied by a session', unnumbered: 'Supplied, and named without a number' };
  A.ledgerPremise = (id) => by.get(id); A.ledgerResult = (id) => X.results.find((r) => r.id === id);
  /* the premises that some result needs, in the order of the ledger, in their three groups */
  A.ledgerGroups = Object.keys(KIND).map((k) => ({ kind: k, name: KIND[k], list: X.premises.filter((p) => p.kind === k && p.state === 'used') }));
  A.ledgerUsed = A.ledgerGroups.flatMap((g) => g.list.map((p) => p.id));
  /* the towers: one place for each result, fewest premises first. Readings below, then a gap, then what was supplied. Units: one cage is 19 high */
  const PITCH = 36, CAGE = 19, GAP = 7, n = X.results.length;
  A.ledgerPitch = PITCH; A.ledgerCage = CAGE;
  A.ledgerTower = (j) => { const r = X.results[j]; let y = 0, was = ''; const list = r.needs.map((id) => { const k = by.get(id).kind === 'reading' ? 'reading' : 'more'; if (was === 'reading' && k === 'more') y += GAP; was = k; const o = { id, y: y + CAGE / 2 }; y += CAGE; return o; }); return { x: (j - (n - 1) / 2) * PITCH, list, top: y }; };
  /* the role of a result. The dashes under a ball are amber if something was supplied, and grey if only the register is under it */
  A.ledgerRole = (r) => (r.role === 'derived' && !r.needs.length ? 'Derived from the register' : A.ROLE[r.role].name);
  A.ledgerGlyph = (r, x, y, s, col) => A.glyph(r.role, 'none', x, y, s, (c) => (col || ((t) => `var(--${t})`))(c === 'supplied' && r.role === 'derived' && !r.needs.length ? 'ink-3' : c)) + (r.range[0] === 'list' ? A.cut(x, y, s, col || ((t) => `var(--${t})`)) : '');
  A.ledgerCarries = (id) => X.results.filter((r) => r.needs.includes(id)).length;
  A.ledgerStands = (r, grant) => r.needs.every((i) => grant.has(i));

  const T = (x, y, t, s, o) => { o = o || {}; return `<text x="${f(x)}" y="${f(y)}" font-size="${s}"${o.w ? ` font-weight="${o.w}"` : ''}${o.a ? ` text-anchor="${o.a}"` : ''}${o.r ? ` transform="rotate(${o.r} ${f(x)} ${f(y)})"` : ''} fill="${o.c}">${String(t).replace(/&/g, '&amp;').replace(/</g, '&lt;')}</text>`; };
  /* a cage seen from the front: four corners of a frame that is not closed */
  const cage = (x, y, w, h, c, s) => { const a = Math.min(w, h) * 0.3, p = []; for (const [u, v] of [[0, 0], [1, 0], [0, 1], [1, 1]]) { const X0 = x + u * w, Y0 = y + v * h, dx = u ? -a : a, dy = v ? -a : a; p.push(`M${f(X0 + dx)} ${f(Y0)}H${f(X0)}V${f(Y0 + dy)}`); } return `<path d="${p.join('')}" fill="none" stroke="${c}" stroke-width="${s}"/>`; };
  A.ledgerCageSVG = cage;
  /* the towers from the front, for the plate. k: size of one unit across, kv: upwards */
  A.ledgerFront = function (x0, y0, k, col, kv) {
    const S = [], W = (n * PITCH + 24) * k, sw = W / X.stones.length, at = (j) => x0 + W / 2 + A.ledgerTower(j).x * k;
    X.results.forEach((r, j) => {
      const t = A.ledgerTower(j), x = at(j), w = 27 * k, c = CAGE * kv;
      t.list.forEach((o) => { const y = y0 - o.y * kv - c / 2 + 1; S.push(`<g data-cage="${r.id}/${o.id}">${cage(x - w / 2, y, w, c - 2, col('supplied'), 1.9)}${T(x, y + c / 2 + 3.4, o.id, 11.5, { a: 'middle', w: 600, c: col('ink') })}</g>`); });
      const y = y0 - t.top * kv;
      S.push(`<g data-result="${r.id}"><rect x="${f(x - w / 2)}" y="${f(y - 7)}" width="${f(w)}" height="6" rx="1.5" fill="${col('surface')}" stroke="${col('ink-3')}"/>${A.ledgerGlyph(r, x, y - 19, 8.2, col)}${T(x + 4, y - 36, r.name, 13, { r: -90, w: 560, c: col('ink') })}</g>`);
    });
    X.stones.forEach((s, i) => { const x = x0 + i * sw + 2, open = s.state === 'open', dash = s.state === 'proposed' ? ' stroke-dasharray="4 3"' : ''; S.push(`<g data-stone="${s.id}"><path d="${open ? `M${f(x + sw * 0.62)} ${f(y0 + 3)}H${f(x + sw - 4)}V${f(y0 + 36)}H${f(x)}V${f(y0 + 3)}H${f(x + sw * 0.34)}` : `M${f(x)} ${f(y0 + 3)}h${f(sw - 4)}v33h${f(4 - sw)}z`}" fill="${s.state === 'given' ? col('line') : 'none'}" stroke="${open ? col('open') : col('ink-3')}" stroke-width="${open ? 2 : 1}"${dash}/>${T(x + sw / 2 - 2, y0 + 17, s.id, 11.5, { a: 'middle', w: 640, c: col('ink') })}${T(x + sw / 2 - 2, y0 + 30, s.name, 10, { a: 'middle', c: col('ink-2') })}</g>`); });
    return S.join('');
  };
  /* the same as a grid, for the plate: one row for each premise, one column for each result, in the same order as the towers. At the end of a row: how many results need the premise */
  A.ledgerSum = 30;
  A.ledgerGrid = function (x0, y0, w, rowH, left, col) {
    const S = [], cw = (w - left - A.ledgerSum) / n; let y = y0;
    for (const g of A.ledgerGroups) {
      S.push(T(x0, y + 11, g.name, 11, { w: 640, c: col('ink-2') })); y += 18;
      for (const p of g.list) {
        S.push(`<path d="M${f(x0)} ${f(y + rowH)}H${f(x0 + w)}" stroke="${col('line')}" stroke-width="0.8"/>`, T(x0, y + rowH - 5, p.id, 11.5, { w: 640, c: col('ink') }), T(x0 + 34, y + rowH - 5, p.name, 11.5, { c: col('ink') }), `<g data-carries="${p.id}/${A.ledgerCarries(p.id)}">${T(x0 + w - 4, y + rowH - 5, A.ledgerCarries(p.id), 11.5, { a: 'end', w: 600, c: col('ink') })}</g>`);
        X.results.forEach((r, j) => { if (r.needs.includes(p.id)) S.push(`<g data-cell="${r.id}/${p.id}">${cage(x0 + left + cw * (j + 0.5) - 5.5, y + rowH / 2 - 5.5, 11, 11, col('supplied'), 1.8)}</g>`); });
        y += rowH;
      }
      y += 7;
    }
    return { svg: S.join(''), end: y };
  };
})();
