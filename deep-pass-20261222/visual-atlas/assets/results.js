/* The two papers, RESULTS.md and GAUSSIAN.md, each set as an article with the status of each statement beside it. Agent-written. Data: data/results.js and
   data/gaussian.js. The page says which one it holds: <body data-doc="...">. */
(function () {
  'use strict';
  const A = window.Atlas, D = window.ATLAS, DOC = document.body.dataset.doc || 'results', X = D[DOC], h = A.h, by = new Map(D.claims.nodes.map((n) => [n.id, n])), body = A.$('#body'), toc = A.$('#toc');
  A.bar('results', { key: () => A.openKey(['contract:results', 'roles', 'evidence', 'words'], h('p', { class: 'note' }, 'Each statement has a number. Beside it stand five facts: whether the proof is complete here, which part Lean has checked, what the test covered, whether a human expert has reviewed it, and which claim of the graph it states.')) });

  /* ---------------------------------------------------------------- text with formulas, links, works and records */
  const MORE = { results: { title: 'The four questions', md: 'RESULTS.md', bib: 'references.bib', tests: 'tools/results.py', page: 'results.html' }, gaussian: { title: 'Fermionic Gaussian states', md: 'GAUSSIAN.md', bib: 'references-gaussian.bib', tests: 'tools/gaussian.py', page: 'gaussian.html' } }, ME = MORE[DOC];
  toc.append(h('div', { class: 'two' }, Object.entries(MORE).map(([k, m]) => h('a', { href: k === DOC ? '#top' : m.page, 'aria-current': k === DOC ? 'page' : null }, m.title))));
  const names = (r) => (r.show || r.author).replace(/[{}\\]/g, '').split(' and ').map((n) => n.split(',')[0].trim()), short = (k) => { const r = X.refs[k], n = names(r); return `${n.length > 2 ? n[0] + ' et al.' : n.join(' and ')} ${r.year}`; };
  const TOKEN = /(\$[^$]+\$|\*\*[^*]+\*\*|\*[^*\s][^*]*\*|`[^`]+`|\[[^\]]+\]\([^)]+\)|\[[A-Z]{2,4}\d{2}(?:, [A-Z]{2,4}\d{2})*\]|\b(?:R\d+-\d+|M-\d+)\b)/;
  const inline = (s) => glue(s.split(TOKEN).filter(Boolean).map((t) => {
    if (/^\$[^$]+\$$/.test(t)) return A.tex(t.slice(1, -1));
    if (/^\*\*/.test(t)) return h('b', {}, inline(t.slice(2, -2)));
    if (/^\*[^*\s]/.test(t)) return h('i', {}, inline(t.slice(1, -1)));
    if (/^`/.test(t)) return h('code', {}, t.slice(1, -1));
    let m = /^\[([^\]]+)\]\(([^)]+)\)$/.exec(t);
    if (m) return h('a', { href: m[2] }, m[1]);
    if (/^\[[A-Z]/.test(t)) return ['(', t.slice(1, -1).split(', ').map((k, i) => [i ? '; ' : '', h('a', { class: 'cite', title: cite(k).text, href: '#ref-' + k }, short(k))]), ')'];
    if (/^(R\d+-\d+|M-\d+)$/.test(t)) return h('button', { class: 'rid', onclick: () => record(t), title: 'Open the record: the exact words and their place' }, t);
    return t;
  }));
  /* a formula and the full stop or comma after it stay on one line */
  const glue = (l) => { for (let i = 1; i < l.length; i++) { const a = l[i - 1], m = typeof l[i] === 'string' && /^[.,;:)?]+/.exec(l[i]); if (m && a && a.nodeType && a.querySelector && a.querySelector('.katex')) { l[i - 1] = h('span', { style: 'white-space:nowrap' }, a, m[0]); l[i] = l[i].slice(m[0].length); } } return l; };
  /* paragraphs: display formulas stand alone, and a line that begins with an italic heading starts a new paragraph */
  const paras = (s, first) => { const out = []; let lead = first; for (const p of s.split(/\n\n|\n(?=\*[A-Z0-9]|\([a-e]\)|Together )/)) { const k = p.split(/\$\$([\s\S]+?)\$\$/); k.forEach((t, i) => { if (i % 2) out.push(A.tex(t.trim(), true)); else if (t.trim()) { out.push(h('p', {}, lead, inline(t.trim().replace(/\n/g, ' ')))); lead = null; } }); } if (lead) out.unshift(h('p', {}, lead)); return out; };
  const cite = (k) => { const r = X.refs[k], who = (r.show || r.author).replace(/[{}\\]/g, '').split(' and ').join('; '), at = [r.journal || r.booktitle || r.publisher || r.howpublished, r.volume ? ' ' + r.volume : '', r.pages ? `: ${r.pages.replace('-', '\u2013')}` : ''].join(''); return { who, title: r.showtitle || r.title, at, text: `${who} (${r.year}). ${r.showtitle || r.title}. ${at}.` }; };
  const dlg = h('dialog', { class: 'card0', 'aria-label': 'Record' });
  document.body.append(dlg);
  dlg.addEventListener('click', (e) => { if (e.target === dlg) dlg.close(); });
  function record(id) { const r = D.claims.records[id]; if (!r) return; dlg.replaceChildren(A.recordCard(r, { open: true }), h('p', { style: 'margin:12px 0 0' }, h('button', { class: 'btn', onclick: () => dlg.close() }, 'Close'))); dlg.showModal(); }

  /* ---------------------------------------------------------------- a numbered statement */
  const cap = (t) => t.charAt(0).toUpperCase() + t.slice(1) + '.', LESSER = ['Added first', 'What it does not say', 'What a sign of a lift can do', 'The signs of the lifts', 'Testable rules do not help', 'To look back to the start is not enough', 'Both premises are needed', 'In the words of the source', 'Known before', 'In the collection', 'Enough to decide it', 'Would be refuted by', 'Picture', 'Source', 'Supplied', 'Examples', 'Remark', 'Reported, not proved here', 'Note', 'Passes', 'In the form of the source', 'What is known about (4) beyond this', 'The three parties are alike', 'Other critical points', 'Two warnings', 'A consequence', 'What the proof shows beyond this', 'A shorter way to the sign', 'How we looked'];
  function statement(b) {
    const main = h('div', { class: 'mn' }, h('h3', {}, `${b.kind} ${b.n} `, h('span', { style: 'font-weight:500' }, `(${b.name})`))), proof = b.parts.some(([l]) => l === 'Proof'), claim = X.claim[b.id] && by.get(X.claim[b.id]);
    for (const [l, t] of b.parts) {
      const fig = /^Figure (\d)$/.exec(l);
      if (fig) { const box = h('div'), put = () => { const d = A.gmFigures[fig[1]]((c) => `var(--${c})`); box.innerHTML = `<svg viewBox="0 0 ${d.w} ${d.h.toFixed(1)}" role="img" aria-label="${A.esc(d.label)}">${A.onPaper(d.svg)}</svg>`; }; put(); A.fontsReady().then(put); main.append(h('figure', { 'data-figure': fig[1] }, box, h('figcaption', {}, paras(t, h('span', { class: 'lb' }, l + '. '))))); continue; }
      const lb = l ? h('span', { class: 'lb' }, l + '. ') : null, P = paras(t, lb);
      if (l === 'Proof') P[P.length - 1].append(h('span', { class: 'end', 'aria-label': 'end of proof', title: 'End of the proof' }, '\u25a1'));
      main.append(h('div', { class: l === 'Proof' ? 'pr' : LESSER.includes(l) ? 'lesser' : 'st' }, P));
    }
    const side = b.kind === 'Definition' ? (X.tested[b.id] ? [h('div', {}, h('b', {}, 'Tested'), cap(X.tested[b.id]))] : []) : [
      h('div', {}, h('b', {}, 'Proof'), proof ? 'Complete on this page. Agent-written.' : 'None here.'),
      h('div', { class: 'ln' }, h('b', {}, 'Checked in Lean'), X.lean[b.id] ? [X.lean[b.id].names.map((n, i) => [i ? ', ' : '', h('code', {}, n)]), ' in ', X.lean[b.id].files.map((f, i) => [i ? ', ' : '', h('a', { href: `lean/Obelisk/${f}.lean` }, f + '.lean')]), '. ' + X.lean[b.id].not_] : 'No.'),
      h('div', {}, h('b', {}, 'Tested'), X.tested[b.id] ? cap(X.tested[b.id]) : 'No test.'),
      h('div', {}, h('b', {}, 'Review by a human expert'), 'None yet.'),
      b.id === 'theorem-5' && X === D.results ? h('div', { class: 'ln' }, h('b', {}, 'On other pages'), D.meta.equal.say.split(' For every such start')[0] + ' ', h('a', { href: 'ledger.html#r=equal' }, `It stands on ${D.meta.equal.needs.length} supplied premises`), '.') : null,
      claim ? h('div', {}, h('b', {}, 'Claim in the graph'), h('div', { class: 'cl' }, h('span', { html: A.glyphSVG(claim.status, claim.recheck, 19) }), h('a', { href: 'claims.html#n=' + encodeURIComponent(claim.id) }, claim.short))) : null];
    return h('section', { class: 'stat ' + b.kind, id: b.id, 'data-statement': b.id, 'data-proof': String(proof) }, main, h('div', { class: 'side' }, side));
  }

  /* ---------------------------------------------------------------- the article */
  for (const s of X.doc) {
    const top = s.id === 'top', id = top ? 'top' : 's-' + s.id;
    body.append(h(top ? 'h1' : 'h2', { id, style: 'scroll-margin-top:76px' }, s.title));
    if (!top) toc.append(h('a', { class: 's', href: '#' + id }, s.title));
    for (const b of s.blocks) {
      if (b.kind) { body.append(statement(b)); toc.append(h('a', { href: '#' + b.id }, `${b.kind} ${b.n}`, h('span', { class: 'vh' }, ', ' + b.name))); }
      else if (b.table) body.append(h('table', {}, h('thead', {}, h('tr', {}, b.table[0].map((c) => h('th', { scope: 'col' }, inline(c))))), h('tbody', {}, b.table.slice(1).map((r) => h('tr', {}, r.map((c) => h('td', {}, inline(c))))))));
      else if (b.list) body.append(h('ul', {}, b.list.map((t) => h('li', {}, inline(t)))));
      else body.append(...paras(b.text));
    }
    if (top) body.append(h('div', { class: 'get' }, h('a', { class: 'btn', href: `plates/${DOC}.pdf` }, 'This page as a PDF'), h('a', { class: 'btn', href: ME.md }, 'The source text'), h('a', { class: 'btn', href: ME.bib }, 'References (BibTeX)'), h('a', { class: 'btn', href: ME.tests }, 'The tests'), h('a', { class: 'btn', href: 'lean/README.md' }, 'The Lean proofs'), h('a', { class: 'btn', href: 'REVIEW.md' }, 'The review log')));
  }
  body.append(h('h2', { id: 's-references', style: 'scroll-margin-top:76px' }, 'References'), h('ol', { class: 'ref' }, Object.keys(X.refs).sort((a, b) => cite(a).who.localeCompare(cite(b).who)).map((k) => { const c = cite(k), r = X.refs[k]; return h('li', { id: 'ref-' + k, 'data-ref': k, style: 'scroll-margin-top:76px' }, `${c.who} (${r.year}). `, h('i', {}, c.title), `. ${c.at}. `, r.doi ? h('a', { href: 'https://doi.org/' + r.doi, target: '_blank', rel: 'noopener' }, 'doi ' + r.doi) : ''); })), h('p', { class: 'note' }, A.builtFrom() + '. Each work was looked up in OpenAlex.'));
  toc.append(h('a', { class: 's', href: '#s-references' }, 'References'));

  const links = [...toc.querySelectorAll(':scope > a')], seen = new Set(), mark = () => { const on = [...document.querySelectorAll('[data-statement], .body h2')].filter((e) => e.getBoundingClientRect().top < 120).pop(); links.forEach((a) => a.setAttribute('aria-current', String(!!on && a.getAttribute('href') === '#' + on.id))); };
  addEventListener('scroll', () => { if (!seen.size) { seen.add(1); requestAnimationFrame(() => { seen.clear(); mark(); }); } }, { passive: true });
  mark();
  const words = () => { const w = document.createTreeWalker(document.body, NodeFilter.SHOW_TEXT), out = []; while (w.nextNode()) if (!w.currentNode.parentElement.closest('.katex, script, style')) out.push(w.currentNode.data); return out.join('\n'); }; /* all text outside the set formulas */
  window.atlasCounts = () => ({ statements: [...document.querySelectorAll('[data-statement]')].map((e) => e.dataset.statement), proofs: document.querySelectorAll('[data-proof="true"]').length, lean: document.querySelectorAll('.ln code').length, refs: document.querySelectorAll('[data-ref]').length, bad: document.querySelectorAll('.katex-error').length, figures: [...document.querySelectorAll('figure[data-figure] svg')].filter((e) => e.querySelectorAll('*').length > 9 && e.getBoundingClientRect().width > 200).length, wide: [...document.querySelectorAll('.katex-display')].filter((e) => e.scrollWidth > e.clientWidth + 1).map((e) => (e.closest('[data-statement]') || { id: 'text' }).id), math: document.querySelectorAll('.katex').length, raw: (words().match(/\$|\*\*|\]\(/g) || []).length });
  window.atlasReady = document.fonts.ready.then(() => { if (location.hash) { const e = document.getElementById(location.hash.slice(1)); if (e) e.scrollIntoView(); } return true; });
})();
