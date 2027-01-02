/* Corrections: the shared parts of the page and of the plate. Every document as lines of passages through its editions, the findings of all audits as dots, and the
   difference of two texts word by word. Agent-written. Data: data/corrections.js, from git. The order of the editions is a fact of git. It is no clock. */
(function () {
  'use strict';
  const A = window.Atlas, X = window.ATLAS.corrections, f = (v) => +v.toFixed(2);
  const TAG = /(?<![\w-])([A-Z]{1,3}\d{0,2}[a-z]?-\d{2,3})(?![\w-])/g, F = new Map(X.findings.map((q, i) => [q.id, Object.assign(q, { i })]));
  const count = (t) => t.trim().split(/\s+/).length, tags = (t) => new Set((t.match(TAG) || []).filter((i) => F.has(i)));
  /* does a passage change in its numbers only, such as \u201c121 versions\u201d to \u201c122 versions\u201d? */
  const plainly = (t) => t.replace(/\d+(?:[.,]\d+)*/g, '#'), digits = (a, b) => plainly(a) === plainly(b);
  /* a document: its lines with their versions. A version holds its first and last edition, its words, and the findings that it names and that the words before it did not name */
  const last1 = (n) => n.replace(/^.*\//, '').replace(/\.md$/, ''), times = (n) => X.docs.filter((d) => last1(d.name) === last1(n)).length, short = (n) => (times(n) > 1 ? n.replace(/\.md$/, '') : last1(n));
  const docs = X.docs.map((d, di) => {
    const last = d.editions.length - 1; let head = '', deep = '';
    const lines = d.lines.map(([a, b, v], k) => {
      const V = v.map(([e, p], i) => ({ from: e, to: i + 1 < v.length ? v[i + 1][0] - 1 : b, text: X.words[p], n: count(X.words[p]), names: [] }));
      V.forEach((q, i) => { const old = i ? tags(V[i - 1].text) : new Set(); q.names = [...tags(q.text)].filter((t) => !old.has(t)); q.num = i > 0 && !q.names.length && digits(V[i - 1].text, q.text); });
      const t = V[V.length - 1].text, m = /^(#{1,4})\s+(.*)/.exec(t); if (m) { if (m[1].length < 3) head = m[2]; deep = m[2]; }
      return { k, doc: di, a, b, v: V, out: b < last, head: m ? m[1].length : 0, part: m && m[1].length < 3 ? m[2] : head, sub: deep };
    });
    const joints = lines.reduce((s, l) => s + l.v.length - 1, 0), named = lines.reduce((s, l) => s + l.v.slice(1).filter((q) => q.names.length).length, 0);
    const nums = lines.reduce((s, l) => s + l.v.filter((q) => q.num).length, 0);
    return { nums, i: di, name: d.name, short: short(d.name), editions: d.editions.map((c) => ({ commit: X.commits[c][0], title: X.commits[c][1] })), last, lines, joints, named, out: lines.filter((l) => l.out).length, moved: lines.filter((l) => l.v.length > 1).length };
  });
  A.corr = { X, docs, F, tags, count, byName: new Map(docs.map((d) => [d.short, d])) };
  /* markdown without its marks, for short lines of text */
  const bare = (A.corr.bare = (t) => A.plain(t).replace(/^#{1,4}\s+|^\s*(?:[-*]|\d+\.)\s+/, '').replace(/\*\*|`/g, '').replace(/\]\([^)\s]*\)/g, ']').replace(/\s+/g, ' ').trim());
  /* what was withdrawn: the items of the section "Withdrawn" of STATE.md, as they stand now */
  A.corr.withdrawn = () => { const d = A.corr.byName.get('STATE'); return d ? d.lines.filter((l) => !l.out && !l.head && l.part === 'Withdrawn' && /^\s*-/.test(l.v[l.v.length - 1].text)) : []; };

  /* two texts word by word: [kind, words] with -1 for words that went, 1 for words that came, 0 for words that stayed. From a longest common part. One or two words that
     stayed between two changes are shown as part of the change, because a mix of single words cannot be read. So 0 and -1 together are always the old text, 0 and 1 the new one */
  A.corr.diff = function (a, b) {
    const P = a.split(/(\s+)/).filter(Boolean), Q = b.split(/(\s+)/).filter(Boolean); let s = 0, e = 0;
    while (s < P.length && s < Q.length && P[s] === Q[s]) s++;
    while (e < P.length - s && e < Q.length - s && P[P.length - 1 - e] === Q[Q.length - 1 - e]) e++;
    const p = P.slice(s, P.length - e), q = Q.slice(s, Q.length - e), W = q.length + 1, L = new Uint16Array((p.length + 1) * W), out = [], put = (k, w) => { const t = out[out.length - 1]; if (t && t[0] === k) t[1] += w; else out.push([k, w]); };
    for (let i = p.length - 1; i >= 0; i--) for (let j = q.length - 1; j >= 0; j--) L[i * W + j] = p[i] === q[j] ? L[(i + 1) * W + j + 1] + 1 : Math.max(L[(i + 1) * W + j], L[i * W + j + 1]);
    if (s) put(0, P.slice(0, s).join(''));
    let i = 0, j = 0; while (i < p.length || j < q.length) { if (i < p.length && j < q.length && p[i] === q[j]) { put(0, p[i]); i++; j++; } else if (i < p.length && (j >= q.length || L[(i + 1) * W + j] >= L[i * W + j + 1])) put(-1, p[i++]); else put(1, q[j++]); }
    if (e) put(0, P.slice(P.length - e).join(''));
    const done = []; let went = '', came = ''; const flush = () => { if (went) done.push([-1, went]); if (came) done.push([1, came]); went = came = ''; };
    out.forEach(([k, t], n) => { if (k < 0) went += t; else if (k > 0) came += t; else if (n && n < out.length - 1 && (t.match(/\S+/g) || []).length < 3) { went += t; came += t; } else { flush(); done.push([0, t]); } });
    flush(); return done;
  };

  /* every finding of every audit as one dot. One column for each audit, in the order in which the audits were committed. Tone: how serious. Full or ring: does a text of the deep pass name it? */
  /* what the texts say about a finding: a change of words names it, or a text names it without a change of words, or no text does */
  const mended = new Set(docs.flatMap((d) => d.lines.flatMap((l) => l.v.slice(1).flatMap((q) => q.names))));
  A.corr.fate = (q) => (mended.has(q.id) ? 'changed' : q.cites.length ? 'named' : 'unknown');
  const GRADES = ['high', 'medium', 'low', 'confirmed'], SAY = { high: 'high', medium: 'medium', low: 'low', confirmed: 'checked and right' };
  A.corr.GRADES = GRADES; A.corr.SAY = SAY;
  A.corr.tone = (g, col) => ({ high: col('ink'), medium: col('ink-2'), low: col('line-2'), confirmed: col('line-2') }[g]);
  A.corr.dot = (q, x, y, r, col, on) => {
    const c = A.corr.tone(q.grade, col), a = `data-id="${q.id}" data-grade="${q.grade}" data-named="${q.cites.length ? 1 : 0}"`;
    if (q.grade === 'confirmed') return (q.cites.length ? `<path ${a} d="M${f(x - r * 0.85)} ${f(y)}H${f(x + r * 0.85)}" stroke="${col('ink-3')}" stroke-width="${f(r * 0.72)}"/>` : `<rect ${a} x="${f(x - r * 0.85)}" y="${f(y - r * 0.36)}" width="${f(r * 1.7)}" height="${f(r * 0.72)}" fill="none" stroke="${col('ink-3')}" stroke-width="${f(r * 0.24)}"/>`) + (on ? `<circle cx="${f(x)}" cy="${f(y)}" r="${f(r + 2.2)}" fill="none" stroke="${col('ink')}" stroke-width="1.3"/>` : '');
    const w = r * 0.46; return `<circle ${a} cx="${f(x)}" cy="${f(y)}" r="${f(q.cites.length ? r : r - w / 2)}" ${q.cites.length ? `fill="${c}"` : `fill="none" stroke="${c}" stroke-width="${f(w)}"`}/>` + (on ? `<circle cx="${f(x)}" cy="${f(y)}" r="${f(r + 2.2)}" fill="none" stroke="${col('ink')}" stroke-width="1.3"/>` : '');
  };
  A.corr.dots = function (w, col, o) {
    o = o || {}; const by = X.audits.map((a) => X.findings.filter((q) => q.audit === a)), n = by.length, step = w / n, r = o.r || Math.min(step * 0.36, 4), dy = o.dy || r * 2.35, most = Math.max(...by.map((b) => b.length)), h = most * dy + 22, S = [], at = [];
    by.forEach((b, i) => { const x = (i + 0.5) * step; b.forEach((q, j) => { const y = h - 20 - (j + 0.5) * dy; S.push(A.corr.dot(q, x, y, r, col, o.sel === q.id)); at.push([x, y, q.id]); });
      S.push(`<text x="${f(x)}" y="${f(h - 8)}" font-size="${o.fs || 7.6}" text-anchor="middle" fill="${col('ink-2')}"${o.fs ? '' : ` transform="rotate(-90 ${f(x)} ${f(h - 8)}) translate(-3 2.6)"`}>${X.audits[i]}</text>`); });
    return { svg: S.join(''), w, h, at, r, step };
  };

  /* one document as strokes: a row for each passage in the order of the text, from left to right its editions. The thickness of a stroke is fixed; a tick is a change of words */
  A.corr.rows = function (d, w, dy, col, o) {
    o = o || {}; const l = o.left || 0, W = w - l, x = (e) => l + (e / (d.last + 1)) * W, S = [], t = Math.min(dy * 0.56, 4.4); let y = 0; const marks = [];
    for (const q of d.lines) {
      if (q.head && q.head < 3 && y) y += dy * 1.1;
      const c = y + dy / 2; if (q.head && q.head < 3) marks.push([q, c]);
      q.v.forEach((v, i) => { const lastV = i === q.v.length - 1, kind = !lastV ? 'old' : q.out ? 'out' : 'now'; S.push(`<rect data-kind="${kind}" x="${f(x(v.from) + (i ? 1.1 : 0))}" y="${f(c - t / 2)}" width="${f(Math.max(0.5, x(v.to + 1) - x(v.from) - (i ? 1.1 : 0) - (lastV ? 0 : 1.1)))}" height="${f(t)}" fill="${{ now: col('line-2'), old: col('ink-3'), out: col('ink-2') }[kind]}"/>`);
        if (i) S.push(`<path data-joint="${v.names.length ? 'named' : v.num ? 'num' : 'other'}" d="M${f(x(v.from))} ${f(c - dy * (v.num ? 0.24 : 0.47))}V${f(c + dy * (v.num ? 0.24 : 0.47))}" stroke="${v.names.length ? col('ink') : col('ink-3')}" stroke-width="${v.names.length ? 2 : 1.1}"/>`); });
      if (q.out) S.push(`<path d="M${f(x(q.b + 1) - 0.9)} ${f(c - dy * 0.36)}V${f(c + dy * 0.36)}" stroke="${col('ink-2')}" stroke-width="1.8"/>`);
      y += dy;
    }
    return { svg: S.join(''), w, h: y, x, marks };
  };
})();
