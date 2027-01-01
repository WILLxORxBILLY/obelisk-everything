/* Obelisk visual atlas: shared runtime. Agent-written, plain JavaScript, no network. Loaded by every page with a script tag, so it works
   from file://. All text from the data goes in with textContent, never as markup. */
(function () {
  'use strict';
  const A = (window.Atlas = window.Atlas || {});
  const D = (window.ATLAS = window.ATLAS || {});

  /* ------------------------------------------------------------------ vocabulary: one place for every encoding */
  A.ROLE = {
    derived: { name: 'Derived under its premises', short: 'derived', say: 'Proved or computed in the source\u2019s own setting. It stands on the premises named there. Nothing here is derived from the primitives alone.' },
    supplied: { name: 'Supplied', short: 'supplied', say: 'A premise that someone states. Nothing forces it, and nobody adopted it. So it is drawn hollow and dashed.' },
    countermodel: { name: 'Countermodel', short: 'countermodel', say: 'Two cases agree on everything asked about and differ in the fact. So the fact is not forced. Drawn as two halves.' },
    price: { name: 'Price', short: 'price', say: 'An exact cost, inside a supplied model. It holds only in that model.' },
    open: { name: 'Open', short: 'open', say: 'Not settled. Drawn as a ring that does not close.' },
    control: { name: 'Control', short: 'control', say: 'A case that should show nothing, and shows nothing.' }
  };
  A.EVID = {
    full: { name: 'Rechecked here', say: 'This deep pass ran its own check of the claim. The panel names the tool and its log.' },
    part: { name: 'Rechecked here in part', say: 'Some cases or some steps were checked here. The panel says which.' },
    none: { name: 'Reported', say: 'Read in the source and quoted word for word. Not rechecked here.' }
  };
  A.EDGE = {
    rests: { name: 'rests on', from: 'is used by', to: 'rests on', dash: '', say: 'The claim at the arrow uses the other one as a premise or a step.' },
    restricts: { name: 'restricts', from: 'restricts', to: 'is restricted by', dash: '8 4', say: 'Narrows where the other claim holds.' },
    refines: { name: 'refines', from: 'refines', to: 'is refined by', dash: '5 3.5', say: 'Makes the other claim sharper.' },
    agrees: { name: 'agrees with', from: 'agrees with', to: 'is agreed with by', dash: '0.1 4.4', say: 'Points the same way. It is not a step of a proof, and it is not always independent.' },
    analogy: { name: 'analogy', from: 'is an analogy for', to: 'has an analogy in', dash: '10 4 0.1 4', say: 'A reading by likeness only.' }
  };
  A.OBL = {
    O1: { name: 'Progress', ask: 'Does a next act happen?' },
    O2: { name: 'Source identity', ask: 'Is it the same source?' },
    O3: { name: 'Signed reference', ask: 'Can the relative sign be read?' },
    O4: { name: 'Measure', ask: 'How much of each?' },
    all: { name: 'All four', ask: 'Do they join?' }
  };
  A.PAGES = [
    { id: 'home', href: 'index.html', title: 'Atlas' },
    { id: 'claims', href: 'claims.html', title: 'Claims' }
  ];

  /* the views, for the home page. One without href is planned and shown as such */
  A.VIEWS = (C, M) => [
    { id: 'claims', href: 'claims.html', big: true, title: 'What rests on what', text: 'The claim graph as a building. Supplied premises are the floor, drawn hollow. Results stand on them. Countermodels carry the verdict across all four obligations. Withdraw a premise and see which claims lose it.', count: `${C.nodes.length} claims, ${C.edges.length} relations, 3D and plate linked`, alt: 'The claim graph in 3D: three sheets, one per reading round, crossed by a solid verdict beam and an open beam above it' },
    { id: 'lanes', title: 'Who read whom', text: 'Which lane read which before it wrote, round by round, so that agreement that is not independent never looks independent.' },
    { id: 'twins', title: 'Twin worlds', text: 'For each obligation, two worlds with the same observations and a different fact, and the least known addition that tells them apart.' },
    { id: 'algebra', title: 'The algebra as solid objects', text: 'The double cover, the cross matrix, quaternion and dihedral groups and the odd ring, as models you can turn, print or open in CAD.' },
    { id: 'shares', title: 'Shares in the simplex', text: 'What a supplied order does to the measure: paths that even out, and orders that end anywhere.' },
    { id: 'records', title: 'Every record on one map', text: `All ${A.fmt(M.record_count)} quoted records, placed by meaning, with the quote one hover away.` }
  ];

  /* ------------------------------------------------------------------ small DOM helpers */
  const h = (A.h = function (tag, props, ...kids) {
    const e = document.createElement(tag);
    for (const [k, v] of Object.entries(props || {})) {
      if (v == null || v === false) continue;
      if (k === 'class') e.className = v;
      else if (k === 'html') e.innerHTML = v; // only for the atlas's own glyphs and pre-rendered formulas
      else if (k.startsWith('on')) e.addEventListener(k.slice(2), v);
      else if (k === 'style') e.style.cssText = v;
      else e.setAttribute(k, v === true ? '' : v);
    }
    for (const k of kids.flat(9)) if (k != null && k !== false) e.append(k.nodeType ? k : document.createTextNode(String(k)));
    return e;
  });
  A.$ = (s, r) => (r || document).querySelector(s);
  A.reduced = () => matchMedia('(prefers-reduced-motion: reduce)').matches;
  A.css = (name, el) => getComputedStyle(el || document.documentElement).getPropertyValue(name).trim();
  A.fmt = (n) => Number(n).toLocaleString('en-US');
  A.esc = (s) => String(s).replace(/[&<>"]/g, (c) => ({ '&': '&amp;', '<': '&lt;', '>': '&gt;', '"': '&quot;' }[c]));

  /* ------------------------------------------------------------------ glyphs: shape carries the role, the ring carries the recheck */
  const V = (c) => 'var(--' + c + ')';
  A.glyph = function (role, ev, x, y, r, col) {
    // returns SVG markup centred at x, y. col(name) turns a token into a colour (CSS variable on screen, hex on print plates)
    col = col || V;
    const c = col(role), f = (n) => +n.toFixed(2);
    let s = '';
    if (role === 'derived') s = `<circle cx="${f(x)}" cy="${f(y)}" r="${f(r * 0.94)}" fill="${c}"/><path d="M${f(x - r * 1.05)} ${f(y + r * 1.42)}h${f(r * 2.1)}" stroke="${col('supplied-line')}" stroke-width="${f(r * 0.2)}" stroke-dasharray="${f(r * 0.36)} ${f(r * 0.22)}" fill="none"/>`;
    else if (role === 'supplied') s = `<rect x="${f(x - r * 0.86)}" y="${f(y - r * 0.86)}" width="${f(r * 1.72)}" height="${f(r * 1.72)}" rx="${f(r * 0.16)}" fill="none" stroke="${col('supplied-line')}" stroke-width="${f(r * 0.24)}" stroke-dasharray="${f(r * 0.46)} ${f(r * 0.28)}"/>`;
    else if (role === 'countermodel') s = `<path d="M${f(x - r * 0.15)} ${f(y - r * 0.98)}a${f(r * 0.98)} ${f(r * 0.98)} 0 0 0 0 ${f(r * 1.96)}z" fill="${c}"/><path d="M${f(x + r * 0.15)} ${f(y - r * 0.98)}a${f(r * 0.98)} ${f(r * 0.98)} 0 0 1 0 ${f(r * 1.96)}z" fill="${c}" fill-opacity="0.45"/>`;
    else if (role === 'open') {
      const a0 = -0.15, a1 = a0 + 5.1, q = r * 0.78;
      s = `<path d="M${f(x + q * Math.cos(a0))} ${f(y + q * Math.sin(a0))}A${f(q)} ${f(q)} 0 1 1 ${f(x + q * Math.cos(a1))} ${f(y + q * Math.sin(a1))}" fill="none" stroke="${col('open-line')}" stroke-width="${f(r * 0.36)}" stroke-linecap="round"/>`;
    } else if (role === 'price') {
      let p = '';
      for (let i = 0; i < 6; i++) p += (i ? 'L' : 'M') + f(x + r * 1.04 * Math.cos((i * Math.PI) / 3)) + ' ' + f(y + r * 1.04 * Math.sin((i * Math.PI) / 3));
      s = `<path d="${p}z" fill="${c}"/>`;
    } else s = `<path d="M${f(x)} ${f(y - r)}L${f(x + r)} ${f(y)}L${f(x)} ${f(y + r)}L${f(x - r)} ${f(y)}z" fill="${col('control')}"/>`;
    const R = r * 1.5, w = f(r * 0.17);
    if (ev === 'full') s += `<circle cx="${f(x)}" cy="${f(y)}" r="${f(R)}" fill="none" stroke="${col('ink')}" stroke-width="${w}"/>`;
    else if (ev === 'part') s += `<path d="M${f(x)} ${f(y - R)}A${f(R)} ${f(R)} 0 0 1 ${f(x)} ${f(y + R)}" fill="none" stroke="${col('ink')}" stroke-width="${w}"/>`;
    return s;
  };
  A.glyphSVG = (role, ev, size) => `<svg width="${size || 18}" height="${size || 18}" viewBox="-12 -12 24 24" aria-hidden="true">${A.glyph(role, ev, 0, 0, 7.2)}</svg>`;
  A.edgeEnd = function (kind, x, y, dx, dy, s, col) {
    // the end mark of an edge that arrives at x, y moving in direction dx, dy
    const c = col, f = (n) => +n.toFixed(2), nx = -dy, ny = dx;
    const P = (a, b) => `${f(x - dx * a + nx * b)} ${f(y - dy * a + ny * b)}`;
    if (kind === 'rests') return `<path d="M${P(0, 0)}L${P(s * 1.75, s * 0.72)}L${P(s * 1.75, -s * 0.72)}z" fill="${c}"/>`;
    if (kind === 'restricts') return `<path d="M${P(s * 0.25, s)}L${P(s * 0.25, -s)}" stroke="${c}" stroke-width="${f(s * 0.5)}" fill="none"/>`;
    if (kind === 'refines') return `<circle cx="${f(x - dx * s * 0.8)}" cy="${f(y - dy * s * 0.8)}" r="${f(s * 0.66)}" fill="var(--surface)" stroke="${c}" stroke-width="${f(s * 0.36)}"/>`;
    if (kind === 'agrees') return `<circle cx="${f(x - dx * s * 0.7)}" cy="${f(y - dy * s * 0.7)}" r="${f(s * 0.62)}" fill="${c}"/>`;
    return `<path d="M${P(s * 1.4, s * 0.8)}L${P(0.2, 0)}L${P(s * 1.4, -s * 0.8)}" fill="none" stroke="${c}" stroke-width="${f(s * 0.36)}"/>`;
  };
  A.edgeSVG = (kind) => `<svg width="44" height="14" viewBox="0 0 44 14" aria-hidden="true"><path d="M1 7H${kind === 'rests' ? 36 : 40}" stroke="var(--ink-2)" stroke-width="1.7" stroke-dasharray="${A.EDGE[kind].dash}" stroke-linecap="${kind === 'agrees' || kind === 'analogy' ? 'round' : 'butt'}" fill="none"/>${A.edgeEnd(kind, 42, 7, 1, 0, 4.6, 'var(--ink-2)')}</svg>`;

  /* ------------------------------------------------------------------ theme */
  const store = { get: (k) => { try { return localStorage.getItem(k); } catch (e) { return null; } }, set: (k, v) => { try { localStorage.setItem(k, v); } catch (e) { /* file pages may refuse storage */ } } };
  A.theme = () => document.documentElement.dataset.theme || 'light';
  A.setTheme = function (t, quiet) {
    document.documentElement.dataset.theme = t;
    if (!quiet) store.set('atlas-theme', t);
    dispatchEvent(new CustomEvent('atlas-theme', { detail: t }));
  };
  const q = new URLSearchParams(location.search);
  A.setTheme(q.get('theme') || store.get('atlas-theme') || (matchMedia('(prefers-color-scheme: dark)').matches ? 'dark' : 'light'), true);

  /* ------------------------------------------------------------------ tooltip */
  let tip;
  A.tip = {
    show(x, y, t) {
      if (!tip) document.body.append((tip = h('div', { id: 'tip', role: 'status' })));
      tip.replaceChildren(h('div', { class: 'h' }, t.h), t.m ? h('div', { class: 'm' }, t.m) : '', t.c ? h('div', { class: 'c' }, t.c) : '');
      tip.classList.add('on');
      const r = tip.getBoundingClientRect(), pad = 14;
      tip.style.left = Math.max(6, Math.min(innerWidth - r.width - 6, x + pad)) + 'px';
      tip.style.top = (y + pad + r.height > innerHeight - 6 ? Math.max(6, y - r.height - pad) : y + pad) + 'px';
    },
    hide() { if (tip) tip.classList.remove('on'); }
  };
  let live;
  A.say = function (t) {
    if (!live) document.body.append((live = h('div', { class: 'vh', 'aria-live': 'polite' })));
    live.textContent = t;
  };

  /* ------------------------------------------------------------------ records */
  A.round = (id) => ((D.meta && D.meta.rounds) || []).find((r) => r.id === id);
  A.roundName = (id) => (A.round(id) || { title: id === 'main' ? 'Main session' : id }).title;
  A.record = (id) => (D.claims && D.claims.records[id]) || (A._rec || (A._rec = new Map((D.records || []).map((r) => [r.id, r])))).get(id);
  A.recordCard = function (r, opt) {
    opt = opt || {};
    const s = r.src, where = [];
    if (s.url) where.push(h('a', { href: s.url, target: '_blank', rel: 'noopener', title: 'Open this line on GitHub (needs a connection and access)' }, r.source));
    else where.push(r.source);
    const row = (k, v) => (v ? [h('dt', {}, k), h('dd', {}, v)] : []);
    return h('article', { class: 'rec', 'data-rec': r.id },
      h('div', { class: 'top' }, h('b', {}, r.id), h('span', {}, A.roundName(r.round)), h('span', {}, r.lane), r.role ? h('span', {}, 'role: ' + r.role) : ''),
      h('blockquote', {}, r.claim),
      A.texIn(r.claim).length ? A.formula(A.texIn(r.claim), 'the formulas in this quote, typeset') : null,
      h('div', { class: 'src' }, where),
      h('details', opt.open ? { open: true } : {}, h('summary', {}, 'Proof status, premises and the reader\u2019s view'),
        h('dl', {}, row('Status, as the source gives it', r.status), row('Rests on', r.rests_on), row('The reader\u2019s view (a reading, not the source)', r.assessment), row('Bears on', r.link), row('Kind of record', r.kind + (r.obligations && r.obligations.length ? ', ' + r.obligations.join(', ') : '')), row('Record kept at', r.at))));
  };
  A.findingCard = (f) => h('article', { class: 'rec' }, h('div', { class: 'top' }, h('b', {}, f.id), h('span', {}, 'audit finding'), h('span', {}, f.severity)), h('div', { class: 'note', style: 'margin:8px 0' }, f.problem), h('div', { class: 'src' }, f.at));
  /* formulas are one click away: plain words first, typeset mathematics on demand (KaTeX, local) */
  A.tex = function (tex, display) { const e = h('span', {}); try { window.katex.render(tex, e, { displayMode: !!display, fleqn: true, throwOnError: false, strict: 'ignore', trust: false }); } catch (x) { e.textContent = tex; } return e; };
  A.formula = function (tex, label) {
    if (!tex || !window.katex) return null;
    const list = Array.isArray(tex) ? tex : [tex], box = h('div', { class: 'formula', hidden: true });
    const word = label || (list.length > 1 ? 'the formulas' : 'the formula');
    const b = h('button', { class: 'disclose', 'aria-expanded': 'false', onclick: () => { if (!box.firstChild) box.append(...list.map((t) => h('div', { style: 'margin:3px 0' }, A.tex(t, !label)))); box.hidden = !box.hidden; b.setAttribute('aria-expanded', String(!box.hidden)); b.textContent = (box.hidden ? 'Show ' : 'Hide ') + word; } }, 'Show ' + word);
    return h('div', { style: 'margin-top:9px' }, b, box);
  };
  A.texIn = (s) => [...new Set([...String(s).matchAll(/\$\$?([^$]+?)\$\$?/g)].map((m) => m[1].trim()))];

  /* ------------------------------------------------------------------ drawer */
  A.drawer = function (el, onclose) {
    const title = h('div', { class: 'k' }), body = h('div', { class: 'body', tabindex: '-1' });
    const close = h('button', { class: 'btn ghost', 'aria-label': 'Close the panel', onclick: () => api.close() }, '\u2715');
    el.classList.add('drawer');
    el.setAttribute('aria-label', 'Record');
    el.append(h('div', { class: 'in' }, h('header', {}, title, close), body));
    const api = {
      el,
      open(head, parts) {
        title.replaceChildren(...[].concat(head).filter(Boolean));
        body.replaceChildren(...parts.flat(9).filter(Boolean));
        body.scrollTop = 0;
        el.classList.add('open');
        dispatchEvent(new Event('atlas-layout'));
      },
      close() { if (!el.classList.contains('open')) return; el.classList.remove('open'); dispatchEvent(new Event('atlas-layout')); if (onclose) onclose(); },
      get isOpen() { return el.classList.contains('open'); }
    };
    return api;
  };
  /* old and new wording as one line, word by word: what went is struck out, what came is underlined */
  A.diff = function (a, b) {
    const x = String(a == null ? '' : a).split(/(\s+)/), y = String(b == null ? '' : b).split(/(\s+)/), n = x.length, m = y.length, L = Array.from({ length: n + 1 }, () => new Uint16Array(m + 1));
    for (let i = n - 1; i >= 0; i--) for (let j = m - 1; j >= 0; j--) L[i][j] = x[i] === y[j] ? L[i + 1][j + 1] + 1 : Math.max(L[i + 1][j], L[i][j + 1]);
    const words = (l) => l.filter((w) => w.trim()).length;
    if (a == null || a === '' || L[0][0] / 2 < 0.45 * Math.max(words(x), words(y))) return h('div', {}, a ? h('p', { class: 'diff' }, 'Was: ', h('del', {}, a)) : null, h('p', { class: 'diff' }, a ? 'Now: ' : 'Added: ', h('ins', { style: 'text-decoration:none' }, b == null || b === '' ? 'nothing' : b)));
    const out = h('p', { class: 'diff' });
    let i = 0, j = 0, cur = null, buf = '';
    const put = (t, w) => { if (t !== cur) { flush(); cur = t; } buf += w; }, flush = () => { if (buf) out.append(cur === 'same' ? buf : h(cur, {}, buf)); buf = ''; };
    while (i < n || j < m) { if (i < n && j < m && x[i] === y[j]) { put('same', x[i]); i++; j++; } else if (i < n && (j >= m || L[i + 1][j] >= L[i][j + 1])) put('del', x[i++]); else put('ins', y[j++]); }
    flush();
    return out;
  };
  A.section = (t, ...kids) => { const k = kids.flat(9).filter(Boolean); return k.length ? h('section', {}, h('h3', {}, t), ...k) : null; };

  /* ------------------------------------------------------------------ key: how to read this */
  A.keyBlocks = {
    roles: () => h('div', {}, h('h3', {}, 'Shape and colour: what kind of claim'), h('ul', {}, Object.entries(A.ROLE).map(([k, v]) => h('li', {}, h('span', { html: A.glyphSVG(k, 'none', 24) }), h('span', {}, h('b', {}, v.name), h('small', {}, v.say)))))),
    evidence: () => h('div', {}, h('h3', {}, 'Ring: who checked it'), h('ul', {}, Object.entries(A.EVID).map(([k, v]) => h('li', {}, h('span', { html: A.glyphSVG('derived', k, 26) }), h('span', {}, h('b', {}, v.name), h('small', {}, v.say)))))),
    edges: () => h('div', {}, h('h3', {}, 'Lines: how claims relate'), h('ul', {}, Object.entries(A.EDGE).map(([k, v]) => h('li', {}, h('span', { html: A.edgeSVG(k) }), h('span', {}, h('b', {}, v.name), h('small', {}, v.say)))))),
    rounds: () => h('div', {}, h('h3', {}, 'Sheets: reading rounds'), h('p', { class: 'note' }, 'Each sheet is a batch that the deep pass read together: ' + ((D.meta && D.meta.rounds) || []).map((r) => r.title.toLowerCase()).join(', ') + '. This is collection metadata. There is no clock in Obelisk, and no view draws time as part of the theory.')),
    changes: () => h('div', {}, h('h3', {}, 'Triangle: changed since it was first written'), h('ul', {}, h('li', {}, h('span', { html: '<svg width="24" height="22" viewBox="-12 -12 24 22" aria-hidden="true"><path d="M0 -8.6L8.4 5.8H-8.4z" fill="var(--surface)" stroke="var(--ink-2)" stroke-width="1.3" stroke-linejoin="round"/><text y="3.9" font-size="8.8" font-weight="640" text-anchor="middle" fill="var(--ink-2)">2</text></svg>' }), h('span', {}, h('b', {}, 'Revision triangle'), h('small', {}, 'The number says how many later editions changed this claim. Its panel shows the old text beside the new, and the audit findings that name it.'))))),
    words: () => h('div', {}, h('h3', {}, 'Words that matter'), h('p', { class: 'note' }, 'There are no adopted laws here. A premise is supplied, never forced. A result is derived only under the premises it names. \u201cReported\u201d means read and quoted, not rechecked.'))
  };
  A.openKey = function (parts, extra) {
    let d = A.$('#atlas-key');
    if (d) d.remove();
    d = h('dialog', { class: 'find', id: 'atlas-key', 'aria-label': 'How to read this', style: 'width:min(760px,94vw);max-height:84vh;margin-top:6vh' },
      h('div', { class: 'row' }, h('h2', { style: 'flex:1;font-size:17px' }, 'How to read this'), h('button', { class: 'btn ghost', onclick: () => d.close(), 'aria-label': 'Close' }, '\u2715')),
      h('div', { class: 'key', style: 'padding:16px 20px 26px;overflow:auto;max-height:calc(84vh - 58px)' }, extra || '', parts.map((p) => A.keyBlocks[p]())));
    document.body.append(d);
    d.showModal();
  };

  /* ------------------------------------------------------------------ search */
  A.finder = function (items, placeholder) {
    const input = h('input', { type: 'search', placeholder: placeholder || 'Search', 'aria-label': 'Search', autocomplete: 'off', spellcheck: 'false' });
    const list = h('ol', { role: 'listbox' });
    const d = h('dialog', { class: 'find', 'aria-label': 'Search' }, h('div', { class: 'row' }, input, h('kbd', {}, 'Esc')), list);
    document.body.append(d);
    const norm = (s) => s.toLowerCase().normalize('NFKD').replace(/[\u0300-\u036f]/g, '');
    const idx = items.map((t) => ({ t, a: norm(t.id + ' ' + t.title), b: norm((t.sub || '') + ' ' + (t.text || '')) }));
    let hits = [], sel = 0;
    const draw = () => {
      const w = norm(input.value).split(/\s+/).filter(Boolean);
      hits = [];
      for (const e of idx) {
        let s = e.t.boost || 0, ok = true;
        for (const x of w) {
          const i = e.a.indexOf(x), j = i < 0 ? e.b.indexOf(x) : -1;
          if (i < 0 && j < 0) { ok = false; break; }
          s += i === 0 ? 9 : i > 0 ? (/\W/.test(e.a[i - 1]) ? 6 : 3) : 1;
        }
        if (ok) hits.push([s, e.t]);
      }
      hits.sort((a, b) => b[0] - a[0]);
      hits = hits.slice(0, 60).map((x) => x[1]);
      sel = 0;
      list.replaceChildren(...hits.map((t, i) => h('li', { role: 'option', 'aria-selected': String(i === 0), onclick: () => pick(i) }, h('span', { html: t.icon || '' }), h('span', {}, t.title, t.sub ? h('small', {}, t.sub) : ''), h('span', { class: 'id' }, t.id))));
      if (!hits.length) list.append(h('div', { class: 'none' }, 'Nothing matches. Try a record id such as R18-01, or a plain word such as \u201csource\u201d.'));
    };
    const pick = (i) => { const t = hits[i]; d.close(); if (t) t.go(); };
    const mark = (i) => { const k = list.children; if (!hits.length) return; k[sel].setAttribute('aria-selected', 'false'); sel = (i + hits.length) % hits.length; k[sel].setAttribute('aria-selected', 'true'); k[sel].scrollIntoView({ block: 'nearest' }); };
    input.addEventListener('input', draw);
    d.addEventListener('keydown', (e) => { if (e.key === 'ArrowDown') { mark(sel + 1); e.preventDefault(); } else if (e.key === 'ArrowUp') { mark(sel - 1); e.preventDefault(); } else if (e.key === 'Enter') { pick(sel); e.preventDefault(); } });
    d.addEventListener('click', (e) => { if (e.target === d) d.close(); });
    A.openSearch = () => { input.value = ''; draw(); d.showModal(); input.focus(); };
    return d;
  };

  /* ------------------------------------------------------------------ top bar */
  const LOGO = '<svg width="20" height="20" viewBox="0 0 20 20" aria-hidden="true"><path d="M10 1.2 12.6 4.6 13.9 16.2H6.1L7.4 4.6z" fill="none" stroke="currentColor" stroke-width="1.5" stroke-linejoin="round"/><path d="M3.4 18.6h13.2" stroke="currentColor" stroke-width="1.5" stroke-dasharray="2.6 1.7"/></svg>';
  A.bar = function (page, opt) {
    opt = opt || {};
    const th = h('button', { class: 'btn ghost', title: 'Light or dark', 'aria-label': 'Switch between light and dark', onclick: () => A.setTheme(A.theme() === 'dark' ? 'light' : 'dark') }, h('span', { html: '<svg width="16" height="16" viewBox="0 0 16 16" aria-hidden="true"><circle cx="8" cy="8" r="6.2" fill="none" stroke="currentColor" stroke-width="1.5"/><path d="M8 1.8a6.2 6.2 0 0 1 0 12.4z" fill="currentColor"/></svg>' }));
    const b = h('header', { class: 'bar' }, h('a', { class: 'brand', href: 'index.html' }, h('span', { html: LOGO, style: 'display:flex' }), h('span', {}, 'Obelisk visual atlas')),
      h('nav', { 'aria-label': 'Views' }, A.PAGES.map((p) => h('a', { href: p.href, 'aria-current': p.id === page ? 'page' : null }, p.title))),
      opt.search ? h('button', { class: 'btn', onclick: () => A.openSearch() }, 'Search', h('kbd', {}, '/')) : '',
      opt.key ? h('button', { class: 'btn', onclick: opt.key }, 'How to read this', h('kbd', {}, '?')) : '', th);
    document.body.prepend(h('a', { class: 'skip', href: '#main' }, 'Skip to the view'), b);
    addEventListener('keydown', (e) => {
      if (e.target.closest && e.target.closest('input,select,textarea,dialog')) return;
      if (e.key === '/' && opt.search) { e.preventDefault(); A.openSearch(); }
      else if (e.key === '?' && opt.key) { e.preventDefault(); opt.key(); }
    });
    return b;
  };
  A.builtFrom = () => (D.meta ? 'Built from deep pass v' + D.meta.deep_pass_version + ', commit ' + D.meta.deep_pass_commit.slice(0, 9) : '');
})();
