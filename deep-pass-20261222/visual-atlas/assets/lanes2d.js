/* Who read whom: the sentences, and the reading table as a drawing. Used by the lanes page, by the claims page and by the print plate.
   Agent-written. Data: data/lanes.js (tools/build_lanes.py). The marks: tools/encodings.json, view 'lanes'. */
(function () {
  'use strict';
  const A = window.Atlas, D = window.ATLAS, X = D.lanes;
  if (!X) return;
  const h = A.h, L = X.lanes, N = L.length, pairs = new Map(X.pairs.map((p) => [p[0] + ',' + p[1], p])), via = new Map(X.via.map((v) => [v[0] + ',' + v[1], v[2]]));
  const R = (A.reading = { L, N, pairs, via });
  /* the past of a pinned commit is an exact set: one bit for each of the commits, kept as text */
  const bytes = (p) => p._b || Object.defineProperty(p, '_b', { value: Uint8Array.from(atob(p.past), (c) => c.charCodeAt(0)) })._b;
  const MASK = L.map(() => new Uint8Array(Math.ceil(X.of.length / 8)));
  X.of.forEach((l, i) => { MASK[l][i >> 3] |= 1 << (i & 7); });
  const ONES = Uint8Array.from({ length: 256 }, (v, i) => { let n = 0; for (; i; i &= i - 1) n++; return n; });
  const count = (f) => MASK.map((m) => m.reduce((s, b, k) => s + (b ? ONES[b & f(k)] : 0), 0));
  R.has = (p, o) => !!((bytes(p)[o.bit >> 3] >> (o.bit & 7)) & 1);
  /* for two pinned commits, how many commits of each lane lie in both pasts, and in the first only */
  R.both = (p, o) => { const a = bytes(p), b = bytes(o); return count((k) => a[k] & b[k]); };
  R.onlyFirst = (p, o) => { const a = bytes(p), b = bytes(o); return count((k) => a[k] & ~b[k]); };
  const plural = (n, w) => `${A.fmt(n)} ${w}${n === 1 ? '' : 's'}`;
  R.name = (i) => L[i].id;
  R.last = (i) => L[i].pins[L[i].pins.length - 1];
  R.pin = (i, round) => (round && round !== 'last' ? L[i].pins.filter((p) => p.round === round).pop() || null : R.last(i));
  R.roundName = (r) => (r === 'audit' ? 'the edition this atlas shows' : A.roundName(r).toLowerCase());
  R.others = (p, i) => p.known.filter((k, j) => k && j !== i).length;
  /* one cell in words: what reader i, at pin p, had of lane j */
  R.cell = function (i, j, p) {
    const k = p.known[j], n = L[j].n, t = p.tight[j], a = L[i].id, b = L[j].id, of = `at least ${A.fmt(k)} of its ${plural(n, 'commit')}`;
    if (i === j) return { k, n, t, say: `${a} itself.` };
    if (t === 4) return { k, n, t, say: `${a} starts from ${b} or merged it, and had ${of} before it wrote.` };
    if (t === 3) return { k, n, t, say: `${a} names ${b} in its own text, and had ${of} in its past.` };
    if (k) return { k, n, t, say: `${a} had ${b} only through other lanes: ${of}.${t === 2 ? ' It also keeps a bare list with the head of that lane.' : ''}` };
    if (t === 2) return { k, n, t, say: `${a} only lists the head of ${b}. Nothing shows that it read it.` };
    return { k, n, t, say: `Nothing on record: ${a} neither names ${b} nor had it through others.` };
  };
  /* are two pinned commits independent? Each holds a count for every lane; one lies in the past of the other when its own count is reached */
  R.compare = function (i, p, j, q) {
    const a = L[i].id, b = L[j].id, both = R.both(p, q), share = both.map((c, k) => (c && k !== i && k !== j ? k : -1)).filter((k) => k >= 0), sum = both.reduce((s, c) => s + c, 0);
    const o = { share, sum, pq: p.known[j], qp: q.known[i], both, only: [R.onlyFirst(p, q), R.onlyFirst(q, p)].map((l) => l.reduce((s, c) => s + c, 0)) };
    if (i === j) return { ...o, verdict: 'same', say: `Both are ${a}. A lane that agrees with itself adds nothing.` };
    if (R.has(p, q)) return { ...o, verdict: 'had', who: 0, say: `Not independent. ${a} had this very commit of ${b} in its past when it wrote.` };
    if (R.has(q, p)) return { ...o, verdict: 'had', who: 1, say: `Not independent. ${b} had this very commit of ${a} in its past when it wrote.` };
    if (o.pq || o.qp) return { ...o, verdict: 'earlier', say: `Not independent. ${[o.pq ? `${a} had ${A.fmt(o.pq)} ${o.pq === 1 ? 'commit' : 'commits'} of ${b}` : '', o.qp ? `${b} had ${A.fmt(o.qp)} ${o.qp === 1 ? 'commit' : 'commits'} of ${a}` : ''].filter(Boolean).join(', and ')}.` };
    if (sum) return { ...o, verdict: 'shared', say: `Neither had the other. But both had the same ${plural(share.length, 'lane')}, so they are not independent.` };
    return { ...o, verdict: 'none', say: 'Independent, as far as this record shows: nothing that one had is in the past of the other.' };
  };
  const gh = (c, path, line) => `https://github.com/WILLxORxBILLY/obelisk-everything/blob/${c}/${encodeURI(path)}${line ? (/\.(md|html)$/.test(path) ? '?plain=1' : '') + '#L' + line : ''}`;
  const HOW = { starts: 'starts from', merges: 'merges', names: 'names', file: 'names a file that was made in', lists: 'lists' };
  /* one row of evidence: reader commit, read commit, how, file, line, and the line itself when it was kept */
  R.evidence = (r) => h('div', { class: 'ev' }, h('div', { class: 'mono' }, r[0], h('span', { class: 'how' }, ' ' + HOW[r[2]] + ' '), r[1]), r[3] ? h('a', { class: 'mono src', href: gh(r[0], r[3], r[4]), target: '_blank', rel: 'noopener', title: 'Open this line on GitHub (needs a connection and access)' }, `${r[0]}:${r[3]}:${r[4]}`) : h('div', { class: 'mono src' }, 'In the history of the branch itself'), typeof r[5] === 'string' && r[5] ? h('blockquote', {}, r[5]) : null);
  R.chain = (ch) => h('div', { class: 'chain' }, ch.map((s) => h('div', { class: 'step' }, h('b', {}, L[s[5]].id), ' ' + HOW[s[2]] + ' ', h('b', {}, L[s[6]].id), R.evidence(s.slice(0, 5)))));
  /* an 'agrees' relation of the claim graph: what the record says about its two sides */
  const SAY = { had: 'Not independent: one side had the other', same: 'Not independent: one lane, agreeing with itself', earlier: 'Not independent: one side had earlier work of the other', shared: 'Not independent: both had the same lanes', none: 'Independent, as far as this record shows', unknown: 'Not known: no commit is given for one side' };
  R.agree = (k) => X.agree.find((a) => a.edge === k);
  R.verdict = (v) => SAY[v];
  R.test = function (t) {
    const a = `${L[t.la].id} (${t.a})`, b = `${L[t.lb].id} (${t.b})`, [x, y] = t.who === 'b' ? [b, a] : [a, b];
    return h('div', { class: 'edit' }, h('p', { class: 'note', style: 'color:var(--ink)' }, t.say === 'same' ? `${a} and ${b} are one lane.` : t.say === 'had' ? `${x} had ${y} in its past when it wrote.` : t.say === 'earlier' ? `${x} had ${t.n} commit${t.n === 1 ? '' : 's'} of the lane of ${y}, but not this one.` : t.say === 'shared' ? `Neither had the other. Both had the same ${plural(t.share, 'lane')}.` : 'Nothing is shared.'),
      t.chain && t.chain.length ? h('details', { class: 'f' }, h('summary', { style: 'cursor:pointer' }, t.chain.length === 1 ? 'The place where it does so' : `The chain, ${t.chain.length} hand-overs`), R.chain(t.chain)) : null);
  };

  /* ---------------------------------------------------------------- the reading table */
  /* o: cell (size), round, col (token to colour), font (size of the names). Returns the drawing and the geometry that the page needs for pointing */
  A.readingTable = function (o) {
    o = { cell: 17, round: 'last', font: 10.6, col: (c) => `var(--${c})`, ...o };
    const c = o.cell, x0 = o.left || 176, y0 = o.top || 158, W = x0 + N * c + 14, H = y0 + N * c + 14, f = (n) => +n.toFixed(2), col = o.col, S = [], ink = { 4: 0.94, 3: 0.56, 2: 0.22, 1: 0.22 };
    const counts = { fills: 0, lists: 0, rows: 0 };
    for (let i = 0; i <= N; i++) S.push(`<path d="M${x0} ${f(y0 + i * c)}h${N * c}M${f(x0 + i * c)} ${y0}v${N * c}" stroke="${col('line')}" stroke-width=".6" fill="none"/>`);
    S.push(`<path d="M${x0} ${y0}l${N * c} ${N * c}" stroke="${col('ink-3')}" stroke-width=".9" fill="none"/>`);
    L.forEach((l, i) => {
      const p = R.pin(i, o.round), y = y0 + i * c, off = p ? '' : ' opacity=".34"';
      S.push(`<text class="rl" data-i="${i}" x="${x0 - 33}" y="${f(y + c * 0.5 + o.font * 0.35)}" text-anchor="end" font-size="${o.font}" fill="${col('ink')}"${off}>${A.esc(l.id)}</text>`);
      if (p) S.push(`<text x="${x0 - 7}" y="${f(y + c * 0.5 + o.font * 0.35)}" text-anchor="end" font-size="${f(o.font * 0.88)}" fill="${col('ink-2')}">${p.rank}</text>`);
      S.push(`<text class="cl" data-j="${i}" transform="translate(${f(x0 + i * c + c * 0.5 + o.font * 0.35)} ${y0 - 8}) rotate(-90)" font-size="${o.font}" fill="${col('ink')}">${A.esc(l.id)}</text>`);
      if (!p) return;
      counts.rows++;
      const row = [];
      for (let j = 0; j < N; j++) {
        if (i === j) continue;
        const k = p.known[j], t = p.tight[j], x = x0 + j * c, v = (k / L[j].n) * (c - 2.4);
        if (k) { row.push(`<rect data-c="${i},${j}" x="${f(x + 1.2)}" y="${f(y + c - 1.2 - v)}" width="${f(c - 2.4)}" height="${f(Math.max(v, 0.5))}" fill-opacity="${ink[t]}"/>`); counts.fills++; }
        if (t === 2) { row.push(`<path data-l="${i},${j}" d="M${f(x + 1.2)} ${f(y + c - 0.9)}h${f(c - 2.4)}" stroke="${col('ink')}" stroke-width="1.5"/>`); counts.lists++; }
      }
      S.push(`<g fill="${col('ink')}">${row.join('')}</g>`);
    });
    const t = (x, y, s, rot) => `<text ${rot ? `transform="translate(${x} ${y}) rotate(-90)"` : `x="${x}" y="${y}"`} font-size="${f(o.font * 1.04)}" font-weight="640" fill="${col('ink')}">${s}</text>`;
    S.push(t(8, y0 - 26, 'Lane'), `<text x="8" y="${y0 - 11}" font-size="${f(o.font * 0.92)}" fill="${col('ink-2')}">and its rank</text>`, t(x0 - 9, y0 - 8, 'Lane in its past', true));
    return { w: W, h: H, svg: S.join(''), x0, y0, c, counts };
  };

  /* ---------------------------------------------------------------- the threads, unrolled: across the lanes, up the rank */
  A.threadsDrawing = function (i, p, o) {
    o = { w: 700, h: 360, font: 8.4, col: (c) => `var(--${c})`, ...o };
    const col = o.col, f = (n) => +n.toFixed(2), x0 = 34, y1 = o.h - 8, top = 74, X_ = (j) => x0 + 12 + (j * (o.w - x0 - 24)) / (N - 1), Y = (r) => y1 - (r * (y1 - top)) / X.top, S = [], n = { threads: 0, beads: 0, past: 0 };
    for (let r = 0; r <= X.top; r += 20) S.push(`<path d="M${x0} ${f(Y(r))}H${o.w}" stroke="${col('line-2')}" stroke-width=".6"/><text x="${x0 - 5}" y="${f(Y(r) + 3)}" text-anchor="end" font-size="${o.font}" fill="${col('ink-2')}">${r}</text>`);
    for (let j = 0; j < N - 1; j++) if (p.cut[j] >= 0 && p.cut[j + 1] >= 0) S.push(`<path d="M${f(X_(j))} ${f(Y(p.cut[j]))}L${f(X_(j + 1))} ${f(Y(p.cut[j + 1]))}V${f(Y(0))}H${f(X_(j))}z" fill="${col('ink')}" fill-opacity=".1"/><path d="M${f(X_(j))} ${f(Y(p.cut[j]))}L${f(X_(j + 1))} ${f(Y(p.cut[j + 1]))}" stroke="${col('ink')}" stroke-width="1"/>`);
    for (const [u, y, x, t] of p.ties) { const len = Math.hypot(X_(i) - X_(u), Y(x) - Y(y)); S.push(`<path d="M${f(X_(u))} ${f(Y(y))}L${f(X_(i))} ${f(Y(x))}" stroke="${col('ink-2')}" stroke-width=".7"${t === 4 || len < 6 ? '' : ' stroke-dasharray="4.5 1.5"'} fill="none"/>`); }
    L.forEach((l, j) => {
      const x = f(X_(j)), on = p.cut[j] >= 0;
      S.push(`<path data-t="${j}" d="M${x} ${f(Y(l.foot) + 0.6)}V${f(Y(l.head) - 0.6)}" stroke="${col('ink-3')}" stroke-width="1"/>`); n.threads++;
      if (on) { S.push(`<path d="M${x} ${f(Y(l.foot) + 0.6)}V${f(Y(p.cut[j]) - 0.6)}" stroke="${col('ink')}" stroke-width="2.4"/>`); n.past++; }
      for (const b of l.pins) { S.push(`<circle cx="${x}" cy="${f(Y(b.rank))}" r="2" fill="${col(R.has(p, b) ? 'ink' : 'ink-3')}"/>`); n.beads++; }
      S.push(`<text transform="translate(${f(X_(j) + o.font * 0.34)} ${f(Y(l.head) - 6)}) rotate(-90)" font-size="${o.font}" fill="${col(on || j === i ? 'ink' : 'ink-3')}"${j === i ? ' font-weight="680"' : ''}>${A.esc(l.id)}</text>`);
    });
    S.push(`<circle cx="${f(X_(i))}" cy="${f(Y(p.rank))}" r="4.6" fill="none" stroke="${col('ink')}" stroke-width="1.3"/>`);
    return { svg: S.join(''), w: o.w, h: o.h, counts: n };
  };
})();
