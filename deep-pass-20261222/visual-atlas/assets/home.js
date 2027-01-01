/* Atlas home: the verdict, the four obligations, the views, the key, and what it was all built from. Agent-written. */
(function () {
  'use strict';
  const A = window.Atlas, D = window.ATLAS, C = D.claims, M = D.meta, K = D.checks || {}, h = A.h, main = A.$('#main');
  A.bar('home', {});
  const car = A.carriers ? A.carriers(C) : null, by = new Map(C.nodes.map((n) => [n.id, n]));
  const carry = (o) => C.edges.filter((e) => e.target === 'Q' && e.kind === 'rests' && by.get(e.source).obligation === o).map((e) => by.get(e.source));
  const EV = { O1: ['full', 'Rechecked here in Lean'], O2: ['none', 'Written proofs, reported'], O3: ['part', 'Rechecked here in part, with own exact code'], O4: ['none', 'Written proofs, reported'] };
  const pct = C.nodes.filter((n) => n.recheck !== 'none').length;
  main.append(
    h('section', { class: 'hero' },
      h('h1', {}, 'What the primitives force, and what they leave open'),
      h('p', {}, 'The joint audit asks whether the existing primitives force four things: a next act, a known source, a readable relative sign, and a measure. ', h('b', {}, 'They force none of them.'), ' Each has a published countermodel. It is open whether minimal supplies for the four join into one contract. This atlas draws that record. Every mark opens the exact words it stands on.')),
    h('section', { 'aria-label': 'The four obligations' },
      h('div', { class: 'four' }, C.status.map((s) => h('div', { class: 'ob4' }, h('div', { class: 'k' }, h('span', { html: A.glyphSVG('countermodel', EV[s.id][0], 26) }), `${s.id} ${A.OBL[s.id].name}`), h('div', { class: 'a' }, A.OBL[s.id].ask), h('div', { class: 's' }, h('b', {}, 'Not forced. '), carry(s.id).map((n) => n.short).join('. ') + '.'), h('div', { class: 'c' }, EV[s.id][1] + '.')))),
      h('div', { class: 'joinbar' }, h('i', {}), h('i', {}), h('span', { html: A.glyphSVG('open', 'none', 26), style: 'display:flex' }), h('span', {}, 'Open: do minimal supplies for the four join into one contract? ', h('a', { href: 'claims.html#n=Q-join' }, 'See what bears on it')))),
    h('h2', { class: 'sec' }, 'The views'),
    h('p', { class: 'lead' }, 'Each view is built by a script from the repository data, checked against the source counts, and works offline.'),
    h('div', { class: 'cards' }, A.VIEWS(C, M).map((v) => v.href ? h('a', { class: 'card' + (v.big ? ' big' : ''), href: v.href }, h('div', { class: 'im' }, h('img', { class: 'lt', src: `stills/${v.id}-light.webp`, alt: v.alt, loading: 'lazy' }), h('img', { class: 'dk', src: `stills/${v.id}-dark.webp`, alt: '', loading: 'lazy' })), h('div', { class: 'tx' }, h('h3', {}, v.title), h('p', {}, v.text), h('div', { class: 'n' }, v.count))) : h('div', { class: 'card todo' }, h('div', { class: 'tx' }, h('h3', {}, v.title), h('p', {}, v.text), h('div', { class: 'n' }, 'Planned, not built yet'))))),
    h('h2', { class: 'sec', id: 'key' }, 'How to read this'),
    h('p', { class: 'lead' }, 'One visual language for every view. Shape repeats colour, so nothing depends on colour alone. The role colours pass a colour-blind check for every pair, in light and in dark.'),
    h('div', { class: 'key keygrid' }, A.keyBlocks.roles(), h('div', { class: 'key' }, A.keyBlocks.evidence(), A.keyBlocks.changes(), A.keyBlocks.rounds()), h('div', { class: 'key' }, A.keyBlocks.edges(), A.keyBlocks.words())),
    h('h2', { class: 'sec' }, 'What it is built from'),
    h('p', { class: 'lead' }, `Deep pass version ${M.deep_pass_version}, commit `, h('code', {}, M.deep_pass_commit.slice(0, 12)), `. ${A.fmt(M.record_count)} reader records from ${M.readers.length} reader files. ${C.nodes.length} claims, ${pct} of them rechecked here in full or in part; the rest are reported, which means read and quoted.`, K.summary ? ' ' + K.summary : ''),
    h('table', { class: 't src-t' }, h('caption', {}, 'Reading rounds. These are collection metadata: when a batch was read, not time in the theory.'), h('thead', {}, h('tr', {}, ['Round', 'What arrived when', 'Readers', 'Records', 'Pinned branches', 'Where it is described'].map((t) => h('th', { scope: 'col' }, t)))),
      h('tbody', {}, M.rounds.map((r) => h('tr', {}, h('td', {}, r.title), h('td', {}, r.when), h('td', {}, r.readers.length ? r.readers[0] + ' to ' + r.readers[r.readers.length - 1] : ''), h('td', { class: 'num' }, A.fmt(M.readers.filter((x) => r.readers.includes(x.reader)).reduce((s, x) => s + x.records, 0))), h('td', { class: 'num' }, r.pins), h('td', { class: 'mono', style: 'font-size:11px' }, r.source))), h('tr', {}, h('td', {}, 'Main session'), h('td', {}, 'Quotes taken by script'), h('td', {}, 'M'), h('td', { class: 'num' }, A.fmt((M.readers.find((x) => x.reader === 'M') || { records: 0 }).records)), h('td', { class: 'num' }, ''), h('td', {}, '')))),
    h('details', { style: 'margin-top:22px' }, h('summary', { style: 'cursor:pointer;font-weight:560' }, 'Source files and their checksums'), h('table', { class: 't src-t' }, h('thead', {}, h('tr', {}, h('th', { scope: 'col' }, 'File'), h('th', { scope: 'col' }, 'SHA-256'))), h('tbody', {}, M.sources.map((s) => h('tr', {}, h('td', { class: 'mono', style: 'font-size:11.5px' }, s.file), h('td', { class: 'mono', style: 'font-size:11.5px' }, s.sha256)))))));
  window.atlasCounts = () => ({ obligations: main.querySelectorAll('.ob4').length, rounds: M.rounds.length, records: M.record_count, views: main.querySelectorAll('a.card').length, images: [...main.querySelectorAll('.card img')].filter((i) => i.complete && i.naturalWidth > 0).length });
  window.atlasReady = document.fonts.ready.then(() => Promise.all([...document.images].map((i) => { i.loading = 'eager'; return i.complete ? 1 : new Promise((r) => { i.onload = i.onerror = r; }); }))).then(() => true);
})();
