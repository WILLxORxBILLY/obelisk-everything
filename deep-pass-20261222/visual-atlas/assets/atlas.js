/* Obelisk visual atlas: shared runtime. Agent-written, plain JavaScript, no network. Loaded by every page with a script tag, so it works
   from file://. All text from the data goes in with textContent, never as markup. */
(function () {
  'use strict';
  const A = (window.Atlas = window.Atlas || {});
  const D = (window.ATLAS = window.ATLAS || {});

  /* ------------------------------------------------------------------ vocabulary: one place for every encoding */
  const X = D.encodings || { ties: { kinds: {}, period: 12 }, colour: { roles: {} }, views: {}, hex: {} };
  A.ROLE = {
    derived: { name: 'Derived under its premises', short: 'derived', say: 'Proved or computed in the source\u2019s own setting. It stands on the premises named there, so it is drawn standing on a dashed line. Nothing here is derived from the primitives alone.' },
    supplied: { name: 'Supplied', short: 'supplied', say: 'A premise that someone states. Nothing forces it, and nobody adopted it. So it is drawn hollow and dashed.' },
    countermodel: { name: 'Countermodel', short: 'countermodel', say: 'Two cases agree on everything asked about and differ in the fact. So the fact is not forced. Drawn as two halves with the same outline: in one the fact holds, in the other it does not.' },
    open: { name: 'Open', short: 'open', say: 'Not settled. Drawn as a ring that does not close.' },
    price: { name: 'Price', short: 'price', say: 'An exact cost, inside a supplied model. It holds only in that model. Drawn as a stack of coins.' },
    control: { name: 'Control', short: 'control', say: 'A case that should show nothing, and shows nothing. Drawn as the sign for the empty set.' }
  };
  A.EVID = {
    full: { name: 'Rechecked here', say: 'A whole ring: the deep pass, an AI agent, ran its own check of the claim. The panel names the tool and its log.' },
    part: { name: 'Rechecked here in part', say: 'Half a ring: the deep pass, an AI agent, checked some cases or some steps. The panel says which.' },
    none: { name: 'Reported', say: 'No ring: read in the source and quoted word for word. Not rechecked.' }
  };
  /* relations: the share of the line that is drawn says how tight the tie is, in quarters of one period (tools/encodings.json) */
  const tie = (k) => X.ties.kinds[k] || { quarters: 4, why: '' }, dash = (k) => { const q = tie(k).quarters, p = X.ties.period; return q === 4 ? '' : q === 0 ? `0.1 ${p - 0.1}` : `${(q * p) / 4} ${p - (q * p) / 4}`; };
  A.EDGE = {
    rests: { name: 'rests on', from: 'is used by', to: 'rests on', dash: dash('rests'), say: 'The claim at the arrow uses the other one as a premise or a step.' },
    refines: { name: 'refines', from: 'refines', to: 'is refined by', dash: dash('refines'), say: 'Says more than the other claim: its sharper form.' },
    restricts: { name: 'restricts', from: 'restricts', to: 'is restricted by', dash: dash('restricts'), say: 'Narrows where the other claim applies.' },
    agrees: { name: 'agrees with', from: 'agrees with', to: 'is agreed with by', dash: dash('agrees'), say: 'Points the same way. It is not a step of a proof, and it is not always independent.' },
    analogy: { name: 'analogy', from: 'is an analogy for', to: 'has an analogy in', dash: dash('analogy'), say: 'A likeness only.' }
  };
  A.DIRECTED = (k) => tie(k).directed !== false;
  A.OBL = {
    O1: { name: 'Progress', ask: 'Does a next act happen?' },
    O2: { name: 'Source identity', ask: 'Is it the same source?' },
    O3: { name: 'Signed reference', ask: 'Can the relative sign be read?' },
    O4: { name: 'Measure', ask: 'How much of each?' },
    all: { name: 'All four', ask: 'Do they join?' }
  };
  A.PAGES = [
    { id: 'home', href: 'index.html', title: 'Atlas' },
    { id: 'results', href: 'results.html', title: 'Results' },
    { id: 'papers', href: 'papers.html', title: 'Papers' },
    { id: 'worlds', href: 'worlds.html', title: 'Worlds' },
    { id: 'claims', href: 'claims.html', title: 'Claims' },
    { id: 'ledger', href: 'ledger.html', title: 'Premises' },
    { id: 'twins', href: 'twins.html', title: 'Twins' },
    { id: 'shares', href: 'shares.html', title: 'Shares' },
    { id: 'join', href: 'join.html', title: 'Join' },
    { id: 'lanes', href: 'lanes.html', title: 'Lanes' },
    { id: 'islands', href: 'islands.html', title: 'Quotes' },
    { id: 'corrections', href: 'corrections.html', title: 'Corrections' },
    { id: 'algebra', href: 'algebra.html', title: 'Algebra' }
  ];

  /* the views, for the home page. One without href is planned and shown as such */
  A.VIEWS = (C, M) => [
    { id: 'worlds', href: 'worlds.html', big: true, title: 'Every world with up to six things', text: 'Two hundred and two small worlds, each a few things and which of them are other. Nothing happens in them until you act. Let them run: each one fills a part of the same cube of meanings, and nearly all end in one of five families. Every number is exact, and counted twice.', count: 'All 202 worlds, five families, exact numbers', alt: 'A cube of four by four by four places. Six dark balls are the meanings of the start, and light balls of many sizes are meanings that came by acts.' },
    { id: 'twins', href: 'twins.html', big: true, title: 'Twin worlds', text: 'For each obligation, two models that keep the same rules. They show the same face, equal down to the pixel. Turn them: the face comes off, and the fact that it does not show comes into view. Then add an observation or a rule, and see what it takes to tell them apart.', count: 'Four pairs of worlds, computed exactly', alt: 'Two boxes with the same words on their faces. The faces are taken off. Inside the left box two strands run straight. Inside the right box they wind round each other.' },
    { id: 'claims', href: 'claims.html', title: 'What rests on what', text: 'The claim graph as a building. Supplied premises are the floor, drawn hollow. Results stand on them. Countermodels carry the verdict across all four obligations. Withdraw a premise and see which claims lose it.', count: `${C.nodes.length} claims, ${C.edges.length} relations, 3D and plate linked`, alt: 'The claim graph in 3D: sheets one behind the other, one for each batch, crossed by a solid beam for the verdict, and by an open beam above it' },
    { id: 'join', href: 'join.html', title: 'Which supplies were tried together', text: 'Each obligation must be supplied. Do the least supplies join into one contract? That is open. Every trial on record is one strand between the obligations it joins: whole if the supplies fit, broken if they do not. The middle is empty, because no trial joins all four.', count: 'Forty trials, each with its record', alt: 'A tetrahedron with the four obligations at its corners. Bundles of whole and broken strands run between the corners. A thin empty ring marks its middle.' },
    { id: 'ledger', href: 'ledger.html', big: true, title: 'What each result costs, and who supplied it', text: 'The register says what things and comparisons are, and it gives no law of acts. So each result about what happens stands on premises that someone put in. Here each result lies on its own tower: one hollow cage for each premise. Refuse one, and see what falls. Only three lie on the ground, and none of these says that anything happens.', count: 'Eighteen results, every premise in the words of the ledger', alt: 'Eighteen towers of hollow amber cages on one long grey plate, from no cage at the left to ten at the right. On each tower lies the sign of one result, with its name.' },
    { id: 'shares', href: 'shares.html', title: 'What the order does to the shares', text: 'After each complete round the shares are closer and closer to equal in the long run. Inside a round they can walk anywhere. One act at a time they go wherever you ask. Every order is supplied. Ask for shares of your own, and see them come out.', count: 'Five orders in exact whole numbers; 1,000 simulated runs', alt: 'Three tetrahedra. In the first, blue balls from many starts gather at one point. In the second, red lines run from one point to fifteen amber targets. In the third, a red line fills the whole solid.' },
    { id: 'lanes', href: 'lanes.html', title: 'Whose work lay in whose past', text: 'A lane is one line of work by AI sessions. The table shows which lanes lay in the past of each, counted from who names whose commit, with no clock. Choose a commit and see everything that lay in its past. Choose two and see what they share. Agreement that is not independent cannot look independent here.', count: 'Every pinned commit, 3D and table linked', alt: 'Upright threads side by side, one for each lane. A grey post under a thread shows how far the past of one chosen commit reaches in that lane. Some lanes have no post.' },
    { id: 'algebra', href: 'algebra.html', big: true, title: 'The algebra as solid objects', text: 'The double cover, the sixteen ways two contacts can meet, the quarter turns, the half twist, the odd ring, all 15,625 sign charts on four marks, the real lap of the handoff, and the cube of contacts that share no mark. Work them by hand, print them, or open them in CAD. Grey has no sign, white is +1, black is \u22121. Each object stands on a dashed frame, because its premises are supplied.', count: 'Eight objects, exact, as GLB, STEP and STL', alt: 'Eight grey, white and black objects on a table, each on a dashed amber frame: sixteen small graphs, a cage of rings and squares, a cloud of white blocks in a tetrahedron, a cube inside a cube, eight globes, two tetrahedra, two strips and a ring' },
    { id: 'islands', href: 'islands.html', title: 'Which quotes are alike', text: `All ${A.fmt(M.record_count)} quotes of all readers as one landscape. A column is as high as the quote is like the quote that it is most like. Raise the level: what stays hangs together in groups that share most of their words. Open a group, and see which lane had read which before it wrote.`, count: 'One column for each quote, exact at every level', alt: 'A round landscape of some thousand hexagonal columns. Groups of high columns stand like islands in pale ground, each with a few words above it.' },
    { id: 'corrections', href: 'corrections.html', title: 'What was corrected', text: 'Every document of the deep pass through all its editions, as a block of glass. Each plate inside it is a change of words. Open one, and the old text stands beside the new one, with the finding of the audit that asked for it.', alt: 'A tall block of glass made of thin sheets. Each sheet is one edition of a document, each brick one passage. Dark plates stand between the sheets where the words changed.' },
    { id: 'papers', href: 'papers.html', big: true, title: 'Three papers, and what was proved since', text: 'Three manuscripts of December, each claim with two verdicts: does it hold, and was it known? The solid holds every state of three single modes of free fermions. Slide the level, and see where nothing is shared by all three. Cut it open to see the new theorem. Or cut an insulator in three, and see what its Chern number costs.', count: '24 claims with their sources, six exhibits in numbers', alt: 'A grey tetrahedron with a large window in each face. Inside it a rounded core stands alone. Black edges, and a black ball in the centre, mark the states where the amount is zero. Beside it a square with a white tower in its middle and a low black wall along its edge, and a figure of 24 lines between eight black balls' }
  ];

  /* who carries the verdict for each obligation: countermodels with a solid line into Q, and later claims that agree */
  A.carriers = function (claims) {
    const by = new Map(claims.nodes.map((n) => [n.id, n])), out = {};
    for (const o of ['O1', 'O2', 'O3', 'O4']) out[o] = { rests: [], agrees: [] };
    for (const e of claims.edges) if (e.target === 'Q' && out[by.get(e.source).obligation]) (out[by.get(e.source).obligation][e.kind === 'rests' ? 'rests' : 'agrees']).push(e.source);
    return out;
  };
  /* the answer to one question, counted from the claims that carry it. Its ring is the ring of the weakest carrier: an answer is checked only as far as all that carry it are */
  A.answer = function (claims, o) {
    const by = new Map(claims.nodes.map((n) => [n.id, n])), L = A.carriers(claims)[o].rests.map((i) => by.get(i)), ORDER = ['none', 'part', 'full'], m = L.length, k = L.filter((n) => n.recheck !== 'none').length;
    return { ring: ORDER[Math.min(...L.map((n) => Math.max(0, ORDER.indexOf(n.recheck))))], of: m, checked: k, line: `${m} countermodel${m === 1 ? '' : 's'}`, say: k === m ? 'rechecked here' : k ? `${k} of ${m} rechecked here` : 'reported, none rechecked here' };
  };
  /* ------------------------------------------------------------------ small DOM helpers */
  /* words for a tone that turns round with the mode: what is black on paper is white on a dark ground. In a text such a word stands in braces, as in {black}. A page shows the word of its mode, print the one for paper */
  const TONE = /\{(black|dark|pale)\}/i, TURN = { black: 'white', dark: 'bright', pale: 'dim' }, word = (w, dark) => { const t = dark ? TURN[w.toLowerCase()] : w.toLowerCase(); return w[0] === w[0].toUpperCase() ? t[0].toUpperCase() + t.slice(1) : t; };
  A.toned = (s, dark) => String(s).replace(/\{(black|dark|pale)\}/gi, (m, w) => word(w, dark == null ? A.theme() === 'dark' : dark));
  A.toneNodes = (s) => s.split(/(\{(?:black|dark|pale)\})/i).filter(Boolean).flatMap((t) => { const m = TONE.exec(t); return m ? [true, false].map((lt) => { const e = document.createElement('span'); e.className = lt ? 'lt' : 'dk'; e.textContent = word(m[1], !lt); return e; }) : [document.createTextNode(t)]; });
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
    for (const k of kids.flat(9)) if (k != null && k !== false) e.append(...(k.nodeType ? [k] : TONE.test(String(k)) ? A.toneNodes(String(k)) : [document.createTextNode(String(k))]));
    return e;
  });
  /* source text with its marks: every letter stays in the page, the marks are pale, and what they mean is shown. So a quote can be read, and compared letter by letter */
  A.marked = (t) => { const mk = (s) => h('span', { class: 'mk' }, s); return String(t).split(/(\*\*[^*\n]+\*\*|(?<![\w*])\*[^*\s][^*\n]*\*(?![\w*])|`[^`\n]+`)/).filter(Boolean).map((p) => (/^\*\*[^*]+\*\*$/.test(p) ? [mk('**'), h('b', {}, p.slice(2, -2)), mk('**')] : /^\*[^*]+\*$/.test(p) ? [mk('*'), h('i', {}, p.slice(1, -1)), mk('*')] : /^`[^`]+`$/.test(p) ? [mk('`'), h('code', {}, p.slice(1, -1)), mk('`')] : document.createTextNode(p))); };
  /* source text without its code marks, for running text */
  A.plain = (t) => String(t).replace(/`/g, '');
  A.$ = (s, r) => (r || document).querySelector(s);
  A.reduced = () => matchMedia('(prefers-reduced-motion: reduce)').matches;
  A.css = (name, el) => getComputedStyle(el || document.documentElement).getPropertyValue(name).trim();
  A.fmt = (n) => Number(n).toLocaleString('en-US');
  A.esc = (s) => A.toned(s, false).replace(/[&<>"]/g, (c) => ({ '&': '&amp;', '<': '&lt;', '>': '&gt;', '"': '&quot;' }[c]));
  /* every weight of the page fonts is there. For print each weight is a file of its own, and a line that is measured too early gets a wrong width */
  A.fontsReady = () => Promise.all([...[400, 500, 600, 640, 680].map((w) => document.fonts.load(`${w} 12px 'Inter Atlas'`)), ...[400, 600].map((w) => document.fonts.load(`${w} 12px 'Mono Atlas'`))]);
  /* how wide a line of text is, in the page font */
  let pen = null;
  A.textWidth = (t, font) => { pen = pen || document.createElement('canvas').getContext('2d'); pen.font = font; return pen.measureText(t).width; };
  /* for print: a label with an outline becomes a label on a small rectangle. Outlined letters go into a PDF as Type 3, which journals do not take */
  A.onPaper = (svg) => svg.replace(/<text ([^>]*paint-order="stroke"[^>]*)>([^<]*)<\/text>/g, (_, at, t) => {
    const g = (n, d) => { const m = new RegExp(`(?:^|\\s)${n}="([^"]*)"`).exec(at); return m ? m[1] : d; }, size = +g('font-size', 11), w = A.textWidth(t.replace(/&lt;/g, '<').replace(/&gt;/g, '>').replace(/&amp;/g, '&'), `${g('font-weight', 400)} ${size}px 'Inter Atlas'`), x = +g('x', 0) - { start: 0, middle: w / 2, end: w }[g('text-anchor', 'start')], turn = g('transform', '');
    return `<rect x="${(x - 1.5).toFixed(2)}" y="${(+g('y', 0) - size * 0.79).toFixed(2)}" width="${(w + 3).toFixed(2)}" height="${(size * 1.04).toFixed(2)}" rx="2" fill="${g('stroke', '#fff')}"${turn ? ` transform="${turn}"` : ''}/><text ${at.replace(/\s*(?:stroke|stroke-width|stroke-linejoin|paint-order)="[^"]*"/g, '')}>${t}</text>`;
  });

  /* ------------------------------------------------------------------ glyphs: shape carries the role, the ring carries the recheck */
  const V = (c) => 'var(--' + c + ')';
  /* a break line, as in engineering drawings: here something goes on that is not drawn. It stands at the foot of a claim under which the graph draws nothing that it rests on */
  A.breakLine = (x, y, k, f = (v) => +v.toFixed(2)) => `M${f(x - 12 * k)} ${f(y)}h${f(7 * k)}l${f(2.4 * k)} ${f(-4.4 * k)}l${f(5.2 * k)} ${f(8.8 * k)}l${f(2.4 * k)} ${f(-4.4 * k)}h${f(7 * k)}`;
  /* a ball with a cut: shown for a list of cases that were computed, and not proved for all */
  A.cut = (x, y, r, col) => `<path class="cut" d="M${+(x - r * 1.12).toFixed(2)} ${+y.toFixed(2)}h${+(r * 2.24).toFixed(2)}" stroke="${(col || V)('surface')}" stroke-width="${+(r * 0.36).toFixed(2)}"/>`;
  A.glyph = function (role, ev, x, y, r, col) {
    // returns SVG markup centred at x, y. col(name) turns a token into a colour (CSS variable on screen, hex on print plates)
    col = col || V;
    const c = col(role), f = (n) => +n.toFixed(2);
    let s = '';
    if (role === 'derived') s = `<circle cx="${f(x)}" cy="${f(y)}" r="${f(r * 0.94)}" fill="${c}"/><path d="M${f(x - r * 1.05)} ${f(y + r * 1.42)}h${f(r * 2.1)}" stroke="${col('supplied')}" stroke-width="${f(r * 0.22)}" stroke-dasharray="${f(r * 0.36)} ${f(r * 0.22)}" fill="none"/>`;
    else if (role === 'supplied') s = `<rect x="${f(x - r * 0.86)}" y="${f(y - r * 0.86)}" width="${f(r * 1.72)}" height="${f(r * 1.72)}" rx="${f(r * 0.16)}" fill="none" stroke="${c}" stroke-width="${f(r * 0.26)}" stroke-dasharray="${f(r * 0.46)} ${f(r * 0.28)}"/>`;
    else if (role === 'countermodel') { const q = r * 0.98, w = r * 0.2, k = q - w / 2; s = `<path d="M${f(x - r * 0.15)} ${f(y - q)}a${f(q)} ${f(q)} 0 0 0 0 ${f(q * 2)}z" fill="${c}"/><path d="M${f(x + r * 0.15 + w / 2)} ${f(y - k)}a${f(k)} ${f(k)} 0 0 1 0 ${f(k * 2)}z" fill="none" stroke="${c}" stroke-width="${f(w)}" stroke-linejoin="round"/>`; }
    else if (role === 'open') {
      const a0 = -0.15, a1 = a0 + 5.1, q = r * 0.78;
      s = `<path d="M${f(x + q * Math.cos(a0))} ${f(y + q * Math.sin(a0))}A${f(q)} ${f(q)} 0 1 1 ${f(x + q * Math.cos(a1))} ${f(y + q * Math.sin(a1))}" fill="none" stroke="${c}" stroke-width="${f(r * 0.36)}" stroke-linecap="round"/>`;
    } else if (role === 'price') for (const k of [-1, 0, 1]) s += `<rect x="${f(x - r * 0.96)}" y="${f(y + k * r * 0.68 - r * 0.26)}" width="${f(r * 1.92)}" height="${f(r * 0.52)}" rx="${f(r * 0.2)}" fill="${c}"/>`;
    else s = `<circle cx="${f(x)}" cy="${f(y)}" r="${f(r * 0.72)}" fill="none" stroke="${c}" stroke-width="${f(r * 0.26)}"/><path d="M${f(x - r * 0.86)} ${f(y + r * 0.96)}L${f(x + r * 0.86)} ${f(y - r * 0.96)}" stroke="${c}" stroke-width="${f(r * 0.26)}" stroke-linecap="round"/>`;
    const R = r * 1.5, w = f(r * 0.17);
    if (ev === 'full') s += `<circle cx="${f(x)}" cy="${f(y)}" r="${f(R)}" fill="none" stroke="${col('ink')}" stroke-width="${w}"/>`;
    else if (ev === 'part') s += `<path d="M${f(x)} ${f(y - R)}A${f(R)} ${f(R)} 0 0 1 ${f(x)} ${f(y + R)}" fill="none" stroke="${col('ink')}" stroke-width="${w}"/>`;
    return s;
  };
  A.glyphSVG = (role, ev, size) => `<svg width="${size || 18}" height="${size || 18}" viewBox="-12 -12 24 24" aria-hidden="true">${A.glyph(role, ev, 0, 0, 7.2)}</svg>`;
  A.edgeEnd = function (kind, x, y, dx, dy, s, col, bg) {
    // the mark of an edge that arrives at x, y moving in direction dx, dy. Directed kinds have it at the target only, the others at both ends
    const f = (n) => +n.toFixed(2), nx = -dy, ny = dx, c = col;
    const P = (a, b) => `${f(x - dx * a + nx * b)} ${f(y - dy * a + ny * b)}`;
    if (kind === 'rests') return `<path d="M${P(0, 0)}L${P(s * 1.75, s * 0.74)}L${P(s * 1.75, -s * 0.74)}z" fill="${c}"/>`;
    if (kind === 'refines') return `<path d="M${P(s * 0.25, 0)}L${P(s * 1.75, s * 0.74)}L${P(s * 1.75, -s * 0.74)}z" fill="${bg || 'var(--surface)'}" stroke="${c}" stroke-width="${f(s * 0.3)}" stroke-linejoin="round"/>`;
    if (kind === 'restricts') return `<path d="M${P(s * 0.25, s)}L${P(s * 0.25, -s)}" stroke="${c}" stroke-width="${f(s * 0.5)}" fill="none"/>`;
    if (kind === 'agrees') return `<circle cx="${f(x - dx * s * 0.7)}" cy="${f(y - dy * s * 0.7)}" r="${f(s * 0.62)}" fill="${c}"/>`;
    return `<circle cx="${f(x - dx * s * 0.72)}" cy="${f(y - dy * s * 0.72)}" r="${f(s * 0.54)}" fill="${bg || 'var(--surface)'}" stroke="${c}" stroke-width="${f(s * 0.3)}"/>`;
  };
  A.edgeBack = (kind, s) => ({ rests: s * 1.5, refines: s * 1.75, restricts: s * 0.3, agrees: s * 0.7, analogy: s * 1.26 }[kind]); // how far short of the end the line itself stops
  A.edgeSVG = (kind) => { const c = 'var(--ink-2)', s = 4.6, a = A.DIRECTED(kind) ? 1 : 2 + A.edgeBack(kind, s), b = 62 - A.edgeBack(kind, s); return `<svg width="64" height="14" viewBox="0 0 64 14" aria-hidden="true"><path d="M${a} 7H${b}" stroke="${c}" stroke-width="${kind === 'analogy' ? 2.2 : 1.7}" stroke-dasharray="${A.EDGE[kind].dash}" stroke-linecap="${kind === 'analogy' ? 'round' : 'butt'}" fill="none"/>${A.edgeEnd(kind, 62, 7, 1, 0, s, c)}${A.DIRECTED(kind) ? '' : A.edgeEnd(kind, 2, 7, -1, 0, s, c)}</svg>`; };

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
  /* a line of the audit's own Markdown: italics, bold, and each DOI as a link */
  A.inline = (s) => s.split(/(\*\*[^*]+\*\*|\*[^*]+\*|doi 10\.\S+?(?=[);,]*(?:\s|$)))/).filter(Boolean).map((t) => (t.startsWith('**') ? h('b', {}, t.slice(2, -2)) : t.startsWith('*') && t.length > 2 ? h('i', {}, t.slice(1, -1)) : t.startsWith('doi 10.') ? h('a', { href: 'https://doi.org/' + t.slice(4), target: '_blank', rel: 'noopener' }, t) : t.replace(/\$/g, '')));
  /* what is published elsewhere, from section 8 of the joint audit. Shown with every claim that cites a record of that row */
  A.novelty = (ids) => { const rows = ((D.claims && D.claims.novelty) || []).filter((r) => r.cites.some((i) => ids.includes(i))); return rows.length ? A.section('Nearest published work', rows.map((r) => h('div', { class: 'edit' }, h('p', { class: 'note' }, A.inline(r.same)), h('details', { class: 'rec' }, h('summary', {}, 'What was compared, and with which works'), h('dl', {}, h('dt', {}, 'Lane result'), h('dd', {}, A.inline(r.result)), h('dt', {}, 'Published'), h('dd', {}, A.inline(r.nearest)))), h('p', { class: 'src mono', style: 'font-size:11px;color:var(--ink-2)' }, r.at))), h('p', { class: 'note' }, 'This comparison is a reading by the joint audit. Nobody has reviewed it.')) : null; };
  /* where else the atlas shows this record. The place where the reader is now is left out */
  A.seen = function (r) {
    const me = location.pathname.split('/').pop() || 'index.html', now = decodeURIComponent(location.hash), l = (r.seen || []).filter(([u]) => { const [p, h1] = u.split('#'); return !(p === me && (!h1 || now.endsWith(h1))); }), quote = /^[RM]/.test(r.id) && me !== 'islands.html' ? [[`islands.html#${r.id}`, 'Quotes', 'which quotes are like it']] : [], all = [...l, ...quote], MAX = 5;
    if (!all.length) return null;
    const link = ([u, v, t]) => h('li', {}, h('a', { href: u }, h('b', {}, v), ' ', t)), ul = h('ul', { class: 'seen', 'aria-label': `Where else ${r.id} is shown` }, all.slice(0, MAX).map(link));
    if (all.length > MAX) { const b = h('li', {}, h('button', { class: 'disclose', onclick: () => b.replaceWith(...all.slice(MAX).map(link)) }, `${all.length - MAX} more places`)); ul.append(b); }
    return ul;
  };
  A.recordCard = function (r, opt) {
    opt = opt || {};
    const s = r.src, where = [];
    if (s.url) where.push(h('a', { href: s.url, target: '_blank', rel: 'noopener', title: 'Open this line on GitHub (needs a connection and access)' }, r.source));
    else where.push(r.source);
    const row = (k, v) => (v ? [h('dt', {}, k), h('dd', {}, v)] : []);
    return h('article', { class: 'rec', 'data-rec': r.id },
      h('div', { class: 'top' }, h('b', {}, r.id), h('span', {}, A.roundName(r.round)), h('span', {}, r.lane), r.role ? h('span', {}, 'role: ' + r.role) : ''),
      h('blockquote', {}, A.marked(r.claim)),
      A.texIn(r.claim).length ? A.formula(A.texIn(r.claim), 'the formulas in this quote, typeset') : null,
      h('div', { class: 'src' }, where), A.seen(r),
      h('details', opt.open ? { open: true } : {}, h('summary', {}, 'Proof status, premises and the reader\u2019s view'),
        h('dl', {}, row('Status, as the source gives it', r.status), row('Rests on', r.rests_on), row('The reader\u2019s own view, not the source', r.assessment), row('Bears on', r.link), row('Kind of record', r.kind + (r.obligations && r.obligations.length ? ', ' + r.obligations.join(', ') : '')), row('Record kept at', r.at))));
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
  /* what later editions of the claim graph changed about one claim: exact old and new text, and the audit findings that name it */
  A.edition = (v) => { const e = D.claims.history.editions.find((x) => x.version === v); return `Edition v${v}${e && e.audits.length ? ', after audit ' + e.audits.join(' and ') : ''}`; };
  A.changes = function (id, heading) {
    const FIELD = { label: 'Wording', status: 'Role', obligation: 'Obligation', evidence: 'Evidence', sources: 'Sources', checked_here: 'Tool' }, H = D.claims.history, short = (i) => { const n = D.claims.nodes.find((x) => x.id === i); return '\u201c' + (n ? n.short : i) + '\u201d'; }, audits = (v) => { const e = H.editions.find((x) => x.version === v); return e && e.audits.length ? ', after audit ' + e.audits.join(' and ') : ''; };
    const own = H.nodes[id] || [], vs = [...new Set(own.map((c) => c.version))].reverse(), rel = Object.entries(H.edges).filter(([k]) => k.split('>').includes(id)).flatMap(([k, l]) => l.map((c) => ({ ...c, a: k.split('>')[0], b: k.split('>')[1] })));
    if (!vs.length && !rel.length) return null;
    return A.section(heading || 'What later editions changed', vs.map((v) => {
      const l = own.filter((c) => c.version === v), why = [...new Set(l.flatMap((c) => c.why))].map((i) => H.findings[i]);
      return h('div', { class: 'edit' }, h('h4', {}, A.edition(v)), l.map((c) => [h('div', { class: 'f' }, FIELD[c.field] || c.field), c.field === 'status' ? A.diff(A.ROLE[c.old] ? A.ROLE[c.old].name : c.old, A.ROLE[c.new] ? A.ROLE[c.new].name : c.new) : A.diff(c.old, c.new)]), why.length ? h('details', { class: 'f' }, h('summary', { style: 'cursor:pointer' }, `Audit findings that name this claim: ${why.map((w) => w.id).join(', ')}`), why.map(A.findingCard)) : null);
    }), rel.length ? h('div', { class: 'edit' }, h('h4', {}, 'Relations'), rel.map((c) => h('p', { class: 'note', style: 'margin-top:5px' }, c.field === 'removed' ? `v${c.version} removed: ${short(c.b)} ${c.old === 'rests' ? 'rests on' : A.EDGE[c.old].name} ${short(c.a)}${audits(c.version)}.` : `v${c.version} redrew ${short(c.a)} and ${short(c.b)}: from \u201c${A.EDGE[c.old].name}\u201d to \u201c${A.EDGE[c.new].name}\u201d.`))) : null);
  };
  /* a list of claims, each a link into the claim graph, with its role glyph and its ring */
  A.claimLinks = (ids) => h('ul', { class: 'links' }, ids.map((i) => { const n = D.claims.nodes.find((x) => x.id === i); return h('li', {}, h('a', { href: 'claims.html#n=' + encodeURIComponent(i) }, h('span', { html: A.glyphSVG(n.status, n.recheck, 21) }), h('span', {}, n.short, h('span', { class: 'rel' }, n.label), h('span', { class: 'rel' }, A.ROLE[n.status].name + '. ' + A.EVID[n.recheck].name + '.')))); }));
  /* the files of one solid object. No 'download' on the first one, so that an iPhone shows it at once when the page comes from a server */
  A.cad = (id, mesh) => {
    const m = D.models && D.models[id], size = (b) => (b > 1e6 ? (b / 1e6).toFixed(1) + ' MB' : Math.round(b / 1e3) + ' kB');
    return m ? h('div', { class: 'dl' }, [['usdz', 'USDZ', 'for a Mac or an iPhone'], ['glb', 'GLB', 'for other viewers'], ['step', 'STEP', 'exact solids, for CAD'], ['stl', 'STL', mesh || 'mesh, for print']].map(([e, t, w]) => h('a', { href: `models/${id}.${e}`, ...(e === 'usdz' ? {} : { download: `obelisk-${id}.${e}` }) }, h('b', { style: 'font-weight:600' }, t), h('span', {}, `${w}, ${size(m[e].bytes)}`)))) : null;
  };
  A.CAD_NOTE = 'USDZ: press the space bar on a Mac, or open the file on an iPhone and choose AR. Then the object stands on your table in its real size.';
  A.section = (t, ...kids) => { const k = kids.flat(9).filter(Boolean); return k.length ? h('section', {}, h('h3', {}, t), ...k) : null; };

  /* ------------------------------------------------------------------ key: how to read this */
  /* the logic plane: where each role stands, and so which colour it has */
  A.planeSVG = function (w) {
    const at = X.colour.roles, S = 62, cx = 172, cy = 118, p = (r) => [cx + at[r].at[0] * S * 1.5, cy - at[r].at[1] * S], ax = X.colour.axes, L = 'font-size="11" fill="var(--ink-2)"';
    const name = { derived: 'derived', supplied: 'supplied', countermodel: 'countermodel', open: 'open', price: 'price', control: 'control' };
    let s = `<path d="M${cx - S * 1.5 - 26} ${cy}H${cx + S * 1.5 + 26}M${cx} ${cy + S + 30}V${cy - S - 30}" stroke="var(--line-2)" stroke-width="1" fill="none"/>`;
    s += `<path d="M${p('derived').join(' ')}L${p('price').join(' ')}L${p('countermodel').join(' ')}" stroke="var(--ink-3)" stroke-width="1" stroke-dasharray="2 3" fill="none"/>`;
    for (const r of Object.keys(at)) { const [x, y] = p(r), up = r === 'countermodel' || r === 'price'; s += `<circle cx="${x}" cy="${y}" r="15" fill="var(--surface)"/>` + A.glyph(r, 'none', x, y, 9.5) + `<text x="${x + (r === 'control' ? 16 : 0)}" y="${y + (up ? -17 : 28)}" font-size="12" font-weight="600" text-anchor="${r === 'control' ? 'start' : 'middle'}" fill="var(--ink)">${name[r]}</text>`; }
    s += `<text x="${cx + S * 1.5 + 30}" y="${cy - 5}" ${L}>comes out</text><text x="${cx + S * 1.5 + 30}" y="${cy + 9}" ${L}>of a proof</text><text x="${cx - S * 1.5 - 30}" y="${cy + 4}" text-anchor="end" ${L}>put in</text><text x="${cx + 8}" y="${cy - S - 26}" ${L}></text><text x="${cx}" y="${cy - S - 36}" text-anchor="middle" ${L}>shown not to be forced</text><text x="${cx}" y="${cy + S + 42}" text-anchor="middle" ${L}>not settled</text>`;
    return `<svg width="${w || 360}" viewBox="0 0 360 226" role="img" aria-label="The colour map. Derived and supplied are opposite, countermodel and open are opposite, price is the sum of derived and countermodel, control is the zero in the middle.">${s}</svg>`;
  };
  /* the special words of a text, each with its meaning and the place that the meaning comes from */
  A.wordsIn = (t) => X.words.filter((w) => w.find && new RegExp(w.find, /\d|\\d/.test(w.find) ? '' : 'i').test(t));
  A.wordList = (l) => h('dl', { class: 'words' }, l.map((w) => [h('dt', {}, w.word), h('dd', {}, w.say, ' ', h('span', { class: 'from' }, w.from))]));
  A.keyBlocks = {
    terms: () => h('div', {}, h('h3', {}, 'Special words in the claims'), h('p', { class: 'note' }, 'The claims are quoted as they stand. The panel of each claim explains the words that it uses. This is the whole list of them.'), A.wordList(X.words.filter((w) => !w.first))),
    first: () => h('div', { class: 'first' }, h('h3', {}, 'Words that the pages use'), A.wordList(X.words.filter((w) => w.first))),
    colour: () => h('div', {}, h('h3', {}, 'Colour is a map, not a decoration'), h('div', { html: A.planeSVG(), style: 'margin:2px 0 6px' }), h('p', { class: 'note' }, X.colour.say + ' Opposite roles get opposite colours. A price is a proved cost of something that is not forced, so its colour is the sum of the two. A control shows nothing, so it has no colour.'), h('p', { class: 'note', style: 'margin-top:6px' }, X.colour.lightness + ' ' + X.colour.neutral)),
    roles: () => h('div', {}, h('h3', {}, 'Shape and colour: what kind of claim'), h('ul', {}, Object.entries(A.ROLE).map(([k, v]) => h('li', {}, h('span', { html: A.glyphSVG(k, 'none', 24) }), h('span', {}, h('b', {}, v.name), h('small', {}, v.say)))))),
    evidence: () => h('div', {}, h('h3', {}, 'Ring: how much was rechecked here'), h('ul', {}, Object.entries(A.EVID).map(([k, v]) => h('li', {}, h('span', { html: A.glyphSVG('derived', k, 26) }), h('span', {}, h('b', {}, v.name), h('small', {}, v.say)))))),
    edges: () => h('div', {}, h('h3', {}, 'Lines: how tightly two claims are tied'), h('p', { class: 'note', style: 'margin-bottom:8px' }, X.ties.say), h('ul', { class: 'wide' }, Object.entries(A.EDGE).map(([k, v]) => h('li', {}, h('span', { html: A.edgeSVG(k) }), h('span', {}, h('b', {}, v.name), h('small', {}, v.say + ' ' + (tie(k).why || ''))))))),
    contract: (view) => h('div', {}, h('h3', {}, 'Every mark of this view, and the fact it stands for'), h('table', { class: 't' }, h('thead', {}, h('tr', {}, ['What you see', 'What it says', 'How it maps'].map((t) => h('th', { scope: 'col' }, t)))), h('tbody', {}, (X.views[view] || []).map((r) => h('tr', {}, h('td', {}, h('b', { style: 'font-weight:600' }, r.look)), h('td', {}, r.fact), h('td', {}, r.map)))))),
    rounds: () => h('div', {}, h('h3', {}, 'Sheets: batches'), h('p', { class: 'note' }, 'Each sheet is a batch that the deep pass read together: ' + ((D.meta && D.meta.rounds) || []).map((r) => r.title.toLowerCase()).join(', ') + '. This is collection metadata. There is no clock in Obelisk, and no view draws time as part of the theory.')),
    changes: () => h('div', {}, h('h3', {}, 'Triangle: changed since it was first written'), h('ul', {}, h('li', {}, h('span', { html: '<svg width="24" height="22" viewBox="-12 -12 24 22" aria-hidden="true"><path d="M0 -8.6L8.4 5.8H-8.4z" fill="var(--surface)" stroke="var(--ink-2)" stroke-width="1.3" stroke-linejoin="round"/><text y="3.9" font-size="8.8" font-weight="640" text-anchor="middle" fill="var(--ink-2)">2</text></svg>' }), h('span', {}, h('b', {}, 'The delta sign, for change'), h('small', {}, 'The number says how many later editions changed this claim. Its panel shows the old text beside the new, and the audit findings that name it.'))))),
    words: () => h('div', {}, h('h3', {}, 'Words that matter'), h('p', { class: 'note' }, 'There are no adopted laws here. A premise is supplied, never forced. A result is derived only under the premises it names. \u201cReported\u201d means read and quoted, not rechecked.'))
  };
  /* the print sheets of a view: each one as a PDF, and as an SVG where there is one */
  A.sheets = (view) => D.meta.sheets.filter((s) => s[0] === view).map(([v, n, svg], i, l) => { const what = /^figure/.test(n) ? n.replace('figure-', 'Figure ') : v === 'results' || v === 'gaussian' ? 'The whole text' : l.length > 1 ? 'Sheet ' + (i + 1) : '', a = (e) => h('a', { href: `plates/${n}.${e}`, 'aria-label': `${what || 'Print sheet'}, ${v}, ${e.toUpperCase()}` }, e.toUpperCase()); return h('span', { class: 'sheet' }, what, a('pdf'), svg ? ' ' : '', svg ? a('svg') : ''); });
  A.openKey = function (parts, extra) {
    let d = A.$('#atlas-key');
    if (d) d.remove();
    d = h('dialog', { class: 'find', id: 'atlas-key', 'aria-label': 'How to read this', style: 'width:min(760px,94vw);max-height:84vh;margin-top:6vh' },
      h('div', { class: 'row' }, h('h2', { style: 'flex:1;font-size:17px' }, 'How to read this'), h('button', { class: 'btn ghost', onclick: () => d.close(), 'aria-label': 'Close' }, '\u2715')),
      h('div', { class: 'key', style: 'padding:16px 20px 26px;overflow:auto;max-height:calc(84vh - 58px)' }, extra || '', A.sheets(A.page).length ? h('p', { class: 'note sheets' }, 'To print: ', A.sheets(A.page)) : '', parts.map((p) => { const [k, v] = p.split(':'); return A.keyBlocks[k](v); }), A.keyBlocks.first()));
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

  /* ------------------------------------------------------------------ the reading path: twelve steps, one view each. ?tour=3 shows step 3 */
  A.tourHref = (k) => { const s = D.meta.tour[k - 1]; return `${s.page}?tour=${k}${s.at ? '#' + s.at : ''}`; };
  /* the numbers in a step are counted here, from the data that the page has loaded */
  A.tourText = (s) => s.text.replace(/\{(\w+)\}/g, (m, k) => { const C = D.corrections || {}, n = { claims: D.claims && D.claims.nodes.length, trials: D.join && D.join.cases.length, inside: D.join && D.join.sets.filter((x) => x.of.length === 1).reduce((a, x) => a + x.cases.length, 0), across: D.join && D.join.sets.filter((x) => x.of.length > 1).reduce((a, x) => a + x.cases.length, 0), results: D.ledger && D.ledger.results.length, alone: D.ledger && D.ledger.results.filter((r) => !r.needs.length).length, lanes: D.lanes && D.lanes.lanes.length, audits: C.audits && C.audits.length, findings: C.findings && C.findings.length, faults: C.findings && C.findings.filter((f) => f.grade !== 'confirmed').length }[k]; return n ? n.toLocaleString('en') : m; });
  A.tour = function (k) {
    const T = (D.meta && D.meta.tour) || [], s = T[k - 1], old = A.$('.tour');
    if (old) old.remove();
    if (!s) { document.documentElement.style.setProperty('--tour', '0px'); return null; }
    const go = (i, word, cls) => h('a', { class: 'btn ' + cls, href: A.tourHref(i), 'aria-label': `${word}: step ${i}, ${T[i - 1].title}` }, word), leave = () => { A.tour(0); const u = new URLSearchParams(location.search); u.delete('tour'); try { history.replaceState(null, '', location.pathname + (String(u) ? '?' + u : '') + location.hash); } catch (e) { /* file pages may refuse */ } dispatchEvent(new Event('resize')); };
    const e = h('nav', { class: 'tour', 'aria-label': `Reading path, step ${k} of ${T.length}` }, h('div', { class: 'no', 'aria-hidden': 'true' }, `${k}`, h('small', {}, `of ${T.length}`)), h('div', { class: 'tx' }, h('b', {}, s.title + (/[?!]$/.test(s.title) ? ' ' : '. ')), A.tourText(s)), h('div', { class: 'go' }, k > 1 ? go(k - 1, 'Back', 'ghost') : null, k < T.length ? go(k + 1, 'Next', 'next') : h('a', { class: 'btn next', href: 'index.html' }, 'To the start'), h('button', { class: 'btn ghost', onclick: leave, 'aria-label': 'Leave the reading path' }, '\u2715')));
    A.$('header.bar').after(e);
    const fit = () => { if (e.isConnected) document.documentElement.style.setProperty('--tour', e.offsetHeight + 'px'); };
    fit(); addEventListener('resize', fit); document.fonts.ready.then(fit);
    return e;
  };

  /* ------------------------------------------------------------------ top bar */
  const LOGO = '<svg width="20" height="20" viewBox="0 0 20 20" aria-hidden="true"><path d="M10 1.2 12.6 4.6 13.9 16.2H6.1L7.4 4.6z" fill="none" stroke="currentColor" stroke-width="1.5" stroke-linejoin="round"/><path d="M3.4 18.6h13.2" stroke="currentColor" stroke-width="1.5" stroke-dasharray="2.6 1.7"/></svg>';
  A.bar = function (page, opt) {
    opt = opt || {}; A.page = page;
    const th = h('button', { class: 'btn ghost', title: 'Light or dark', 'aria-label': 'Switch between light and dark', onclick: () => A.setTheme(A.theme() === 'dark' ? 'light' : 'dark') }, h('span', { html: '<svg width="16" height="16" viewBox="0 0 16 16" aria-hidden="true"><circle cx="8" cy="8" r="6.2" fill="none" stroke="currentColor" stroke-width="1.5"/><path d="M8 1.8a6.2 6.2 0 0 1 0 12.4z" fill="currentColor"/></svg>' }));
    const b = h('header', { class: 'bar' }, h('a', { class: 'brand', href: 'index.html' }, h('span', { html: LOGO, style: 'display:flex' }), h('span', {}, 'Obelisk visual atlas')),
      h('nav', { 'aria-label': 'Views' }, A.PAGES.map((p) => h('a', { href: p.href, 'aria-current': p.id === page ? 'page' : null }, p.title))),
      opt.search ? h('button', { class: 'btn', onclick: () => A.openSearch(), 'aria-label': 'Search' }, h('span', { class: 'sign', html: '<svg width="16" height="16" viewBox="0 0 16 16" aria-hidden="true"><circle cx="6.8" cy="6.8" r="4.8" fill="none" stroke="currentColor" stroke-width="1.6"/><path d="M10.4 10.4l4 4" stroke="currentColor" stroke-width="1.6" stroke-linecap="round"/></svg>' }), h('span', { class: 'long' }, 'Search'), h('kbd', {}, '/')) : '',
      opt.key ? h('button', { class: 'btn', onclick: opt.key, 'aria-label': 'How to read this' }, h('span', { class: 'long' }, 'How to read this'), h('kbd', {}, '?')) : '', th);
    document.body.prepend(h('a', { class: 'skip', href: '#main' }, 'Skip to the view'), b);
    const step = +new URLSearchParams(location.search).get('tour'); if (step) A.tour(step);
    const nav = b.querySelector('nav'), here = nav.querySelector('[aria-current]'), show = () => { if (here) nav.scrollLeft = here.offsetLeft - nav.offsetLeft - (nav.clientWidth - here.offsetWidth) / 2; }; requestAnimationFrame(show); addEventListener('load', show);
    addEventListener('keydown', (e) => {
      if (e.target.closest && e.target.closest('input,select,textarea,dialog')) return;
      if (e.key === '/' && opt.search) { e.preventDefault(); A.openSearch(); }
      else if (e.key === '?' && opt.key) { e.preventDefault(); opt.key(); }
    });
    return b;
  };
  A.builtFrom = () => (D.meta ? 'Built from deep pass v' + D.meta.deep_pass_version + ', commit ' + D.meta.deep_pass_commit.slice(0, 9) : '');
})();
