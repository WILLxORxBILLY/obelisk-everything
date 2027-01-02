/* The ledger. Agent-written. Data: data/ledger.js, read from PREMISE-LEDGER.md and STATE.md. The register is the ground. Each result stands on a tower:
   one hollow cage for each premise that was supplied for it. Refuse a premise, and every result that needs it falls. */
(function () {
  'use strict';
  const A = window.Atlas, D = window.ATLAS, X = D.ledger, h = A.h, K = window.Kit, T = K.THREE, V = (x, y, z) => new T.Vector3(x, y, z), q = new URLSearchParams(location.search), still = q.get('still') === '1';
  const R = X.results, USED = A.ledgerUsed, TONES = ['supplied', 'derived', 'countermodel', 'open', 'ink', 'hair', 'stone', 'plate'], tone = (t) => TONES.indexOf(t), css = (n) => A.css('--' + n), many = (n, w) => `${n || 'no'} ${w}${n === 1 ? '' : 's'}`, plain = (t) => A.plain(t.replace(/\*\*/g, ''));
  const S = { grant: new Set(USED), sel: null, view: 'angle' }, stands = (r) => A.ledgerStands(r, S.grant), cost = (r) => r.needs.length;
  const free = R.filter((r) => !cost(r)).length, top = Math.max(...R.map(cost));
  A.bar('ledger', { key: () => A.openKey(['contract:ledger', 'roles', 'words'], h('p', { class: 'note' }, 'The stones at the bottom are what the register gives. A hollow cage is a premise that was supplied: an interpretation, or something that a session added. The higher a result stands, the more was supplied for it.')) });
  A.$('#sub').textContent = `The deep pass keeps a ledger of every premise that it uses. ${free} of its ${R.length} main results stand on the register alone. The others stand on ${Math.min(...R.filter(cost).map(cost))} to ${top} premises that were supplied. Grant or refuse each one, and see what stands. ${A.builtFrom()}.`;

  /* ---------------------------------------------------------------- stage */
  const host = A.$('#stage'), stage = new K.Stage(host, { label: `${R.length} towers of hollow cages on one plate over ${X.stones.length} stones. Each tower carries one result. The grid beside it holds the same facts. Arrow keys turn, shift and arrow keys move, plus and minus zoom, zero shows all.`, shadowSize: 2048 });
  const mat = K.solids.dimmable(stage, { table: TONES.map(() => [[0.5, 0.5, 0.5], 0, 0.5]) }), lab = new K.Labels(stage, D.msdf, 200), pick = new K.Picker(stage), P = A.ledgerPitch, C = A.ledgerCage, W = 27, DEEP = 27;
  const floor = new T.Mesh(new T.PlaneGeometry(1, 1).rotateX(-Math.PI / 2), new T.ShadowMaterial({ opacity: 0.18 }));
  floor.receiveShadow = true; floor.position.y = -30; floor.scale.set(6000, 1, 6000); stage.scene.add(floor); stage.radius = 900;
  const depth = new T.MeshDepthMaterial({ depthPacking: T.RGBADepthPacking });
  depth.onBeforeCompile = (s) => { s.vertexShader = 'attribute float dim;varying float vDim;\n' + s.vertexShader.replace('#include <begin_vertex>', '#include <begin_vertex>\nvDim=dim;'); s.fragmentShader = 'varying float vDim;\n' + s.fragmentShader.replace('void main() {', 'void main() {\nif(vDim<=.6)discard;'); };
  const crowd = (g, n, sh) => { const c = new K.solids.Crowd(stage, g, mat, Math.max(1, n)); c.mesh.castShadow = sh !== false; c.mesh.customDepthMaterial = depth; return c; }, box = (w, hh, d, x, y, z) => K.solids.part(new T.BoxGeometry(w, hh, d).translate(x || 0, y || 0, z || 0), 0);
  /* a cage: the corners of a box and nothing between them, so it is visibly not a solid thing. The corners at the back are thin, so that the front can be read */
  const cageGeo = () => { const a = W / 2, b = (C - 2.2) / 2, g = []; for (const x of [-1, 1]) for (const y of [-1, 1]) for (const z of [-1, 1]) { const t = z > 0 ? 1.5 : 0.7, l = z > 0 ? 7 : 3.4, m = z > 0 ? 4.8 : 2.4; g.push(box(l, t, t, x * (a - l / 2), y * (b - t / 2), z * (a - t / 2)), box(t, m, t, x * (a - t / 2), y * (b - m / 2), z * (a - t / 2)), box(t, t, l, x * (a - t / 2), y * (b - t / 2), z * (a - l / 2))); } return K.solids.join(g); };
  const need = R.flatMap((r, j) => A.ledgerTower(j).list.map((o) => ({ j, id: o.id, x: A.ledgerTower(j).x, y: o.y }))), TOP = R.map((r, j) => A.ledgerTower(j));
  const cages = crowd(cageGeo(), need.length), pad = new T.MeshBasicMaterial({ colorWrite: false, depthWrite: false }), area = (g, n) => new K.solids.Crowd(stage, g, pad, n), hits = area(box(W, C - 1, DEEP), need.length), plinth = crowd(K.solids.roundedBox(W + 1, 4, DEEP + 1, 1.2), R.length), glyphs = {};
  need.forEach((o, k) => { cages.put(k, o.x, o.y, 0, 1); cages.paint(k, tone('supplied')); hits.put(k, o.x, o.y, 0, 1); });
  R.forEach((r, j) => { plinth.put(j, TOP[j].x, TOP[j].top + 2.2, 0, 1); plinth.paint(j, tone('stone')); });
  /* the glyph of the role. Under a ball lie dashes: amber if something was supplied, grey if only the register is under it */
  const GR = 9.6, kindOf = (r) => r.role + (r.role === 'derived' && !cost(r) ? '/free' : ''), roles = [...new Set(R.map(kindOf))];
  for (const ro of roles) { const list = R.map((r, j) => j).filter((j) => kindOf(R[j]) === ro), m = K.solids.dimmable(stage, { roughness: 0.42 }), c = new K.solids.Crowd(stage, K.solids.GLYPH[ro.split('/')[0]](), m, list.length); c.mesh.castShadow = true; c.mesh.customDepthMaterial = depth; list.forEach((j, k) => c.put(k, TOP[j].x, TOP[j].top + 5 + GR * 1.56, 0, GR)); glyphs[ro] = { c, m, list }; }
  /* a ball with a cut: computed on a list of cases, and not proved for all. The cut has the colour of the ground, and no light falls on it */
  const CUT = R.map((r, j) => j).filter((j) => R[j].range[0] === 'list'), cutMat = new T.MeshBasicMaterial(), cuts = new T.InstancedMesh(new T.CylinderGeometry(GR * 1.02, GR * 1.02, GR * 0.34, 40), cutMat, CUT.length);
  CUT.forEach((j, k) => cuts.setMatrixAt(k, new T.Matrix4().makeTranslation(TOP[j].x, TOP[j].top + 5 + GR * 1.56, 0))); cuts.frustumCulled = false; stage.scene.add(cuts);
  /* the ground: one stone for each row of the register's table, and one plate over all of them, for each tower stands on the whole register. One place is left open there, and one is only proposed */
  const WIDE = R.length * P + 22, SW = WIDE / X.stones.length, solid = X.stones.map((s, i) => i).filter((i) => X.stones[i].state === 'given'), sx = (i) => -WIDE / 2 + SW * (i + 0.5), stones = crowd(K.solids.roundedBox(SW - 2.4, 21, 62, 1.6), solid.length);
  const LOW = -17.4, plate = crowd(K.solids.roundedBox(WIDE, 5, 66, 1), 1); plate.put(0, 0, -2.6, 0, 1); plate.paint(0, tone('plate'));
  solid.forEach((i, k) => { stones.put(k, sx(i), LOW, 0, 1); stones.paint(k, tone('stone')); });
  stones.mesh.receiveShadow = plinth.mesh.receiveShadow = plate.mesh.receiveShadow = true;
  const frames = X.stones.map((s, i) => i).filter((i) => X.stones[i].state !== 'given').map((i) => { const g = [], o = X.stones[i].state === 'open', w = SW - 2.4; for (const z of [-31, 31]) g.push(K.solids.outline(w, 21, 2, 1.3, o ? { gap: 20 } : { on: 4, off: 3 }).translate(0, 0, z)); for (const x of [-1, 1]) for (const y of [-1, 1]) for (let z = -31; z < 30; z += o ? 62 : 7) g.push(box(1.3, 1.3, o ? 62 : 4, (x * (w - 1.3)) / 2, (y * 19.7) / 2, o ? 0 : z + 2)); const c = crowd(K.solids.join(g), 1), b = area(box(w, 21, 62), 1); c.put(0, sx(i), LOW, 0, 1); c.paint(0, tone(o ? 'open' : 'hair')); b.put(0, sx(i), LOW, 0, 1); pick.add(b.mesh, [{ s: i }]); return { i, c }; });
  pick.add(hits.mesh, need.map((o) => ({ p: o.id, j: o.j })), 1); pick.add(plinth.mesh, R.map((_, j) => ({ r: j })), 1); pick.add(stones.mesh, solid.map((i) => ({ s: i })), 1);
  for (const ro of roles) pick.add(glyphs[ro].c.mesh, glyphs[ro].list.map((j) => ({ r: j })), 1.25);
  /* crosses: thick and black over a premise that is refused, thin and grey over a result that falls with it */
  const ex = (l, w) => K.solids.join([K.solids.part(new T.BoxGeometry(l, w, 0.7).rotateZ(0.6), 0), K.solids.part(new T.BoxGeometry(l, w, 0.7).rotateZ(-0.6), 0)]), bold = crowd(ex(W * 1.02, 2.1), need.length, false), thin = crowd(ex(GR * 2.9, 1.1), R.length, false);
  const word = (text, at, o) => lab.add({ text, at, color: css('ink'), token: 'ink', ...o });
  const signs = need.map((o) => word(o.id, [o.x, o.y, W / 2 + 0.8], { size: 8.4, min: 9.5, world: true, align: 'center' })), titles = R.map((r, j) => word(r.name, [TOP[j].x, TOP[j].top + 9 + GR * 2.9, 0], { size: 8.6, min: 12, max: 15, world: true, right: [0, 1, 0], up: [-1, 0, 0] })), base = X.stones.map((s, i) => word(s.id, [sx(i), -13.6, 31.9], { size: 8, min: 9.5, world: true, align: 'center' })), under = X.stones.map((s, i) => word(s.name, [sx(i), -22.6, 31.9], { size: 5.6, world: true, align: 'center', token: 'ink-2' }));

  /* ---------------------------------------------------------------- state */
  const main = A.$('.main'), drawer = A.drawer(A.$('#drawer'), () => { A.$('#info').setAttribute('aria-pressed', 'false'); main.classList.remove('open'); if (S.sel) { S.sel = null; refresh(); } }), con = A.$('#ledger'), press = (sel, f) => document.querySelectorAll(sel + ' button').forEach((b) => b.setAttribute('aria-pressed', String(f(b))));
  const open = (head, body) => { drawer.open(head, body); main.classList.add('open'); setTimeout(() => stage.resize(), 20); };
  const lit = (j) => !S.sel || (S.sel.r != null ? S.sel.r === j : S.sel.p ? R[j].needs.includes(S.sel.p) : true);
  let nBold = 0, nThin = 0;
  function refresh() {
    const ok = R.map(stands), a = R.map((r, j) => (!lit(j) ? 0.16 : ok[j] ? 1 : 0.34)); nBold = nThin = 0;
    need.forEach((o, k) => { const no = !S.grant.has(o.id); cages.fade(k, no ? Math.min(a[o.j], 0.34) : a[o.j]); signs[k].alpha = a[o.j] < 0.2 ? 0.14 : no || a[o.j] < 1 ? 0.55 : 1; if (no && lit(o.j)) { bold.put(nBold, o.x, o.y, W / 2 + 1.4, 1); bold.paint(nBold, tone('ink')); bold.fade(nBold++, 1); } });
    for (let k = nBold; k < need.length; k++) bold.put(k, 0, -9999, 0, 1e-4);
    R.forEach((r, j) => { plinth.fade(j, a[j]); titles[j].alpha = a[j] < 0.2 ? 0.2 : a[j] < 1 ? 0.5 : 1; if (!ok[j] && lit(j)) { thin.put(nThin, TOP[j].x, TOP[j].top + 5 + GR * 1.5, GR * 1.2, 1); thin.paint(nThin, tone('hair')); thin.fade(nThin++, 1); } });
    for (let k = nThin; k < R.length; k++) thin.put(k, 0, -9999, 0, 1e-4);
    for (const ro of roles) glyphs[ro].list.forEach((j, k) => glyphs[ro].c.fade(k, a[j]));
    lab.touch(); grid(); stage.invalidate();
    if (!still) { const g = USED.filter((i) => !S.grant.has(i)), s = S.sel, t = [s && s.r != null ? 'r=' + R[s.r].id : s && s.p ? 'p=' + s.p : '', g.length ? (g.length === USED.length ? 'g=none' : 'no=' + g.join('.')) : ''].filter(Boolean).join('&'); try { history.replaceState(null, '', location.pathname + location.search + (t ? '#' + t : '')); } catch (x) { /* file pages may refuse */ } }
  }
  const grantOnly = (l) => { S.grant = new Set(l); refresh(); say(); }, flip = (id) => { if (S.grant.has(id)) S.grant.delete(id); else S.grant.add(id); refresh(); say(); };
  const say = () => A.say(`${R.filter(stands).length} of ${R.length} results stand.`), READ = X.premises.filter((p) => p.kind === 'reading').map((p) => p.id);

  /* ---------------------------------------------------------------- the grid, with a box to grant or refuse each premise */
  const CELL = (on) => `<svg width="13" height="13" viewBox="0 0 13 13" aria-hidden="true">${A.ledgerCageSVG(1, 1, 11, 11, on ? 'var(--supplied)' : 'var(--ink-3)', 2)}${on ? '' : '<path d="M2.5 2.5l8 8M10.5 2.5l-8 8" stroke="var(--ink)" stroke-width="1.6"/>'}</svg>`;
  function grid() {
    const was = document.activeElement && con.contains(document.activeElement) ? document.activeElement.dataset.k : null, n = R.filter(stands).length, all = S.grant.size === USED.length, none = !S.grant.size, read = S.grant.size === READ.length && READ.every((i) => S.grant.has(i)), y = con.scrollTop;
    con.replaceChildren(
      h('p', { class: 'say' }, h('b', {}, `${n} of ${R.length} results stand. `), all ? 'Everything that sessions supplied is granted here. Refuse one premise, and see what falls.' : none ? 'Nothing is granted. What stands rests on the register and on standard mathematics alone.' : `${many(USED.length - S.grant.size, 'premise')} refused. A result that falls has lost this proof. Another proof may need less.`),
      h('div', { class: 'row' }, 'Grant ', h('button', { class: 'btn', 'data-k': 'all', 'aria-pressed': String(all), onclick: () => grantOnly(USED) }, 'everything'), h('button', { class: 'btn', 'data-k': 'read', 'aria-pressed': String(read), onclick: () => grantOnly(READ) }, 'the three readings'), h('button', { class: 'btn', 'data-k': 'none', 'aria-pressed': String(none), onclick: () => grantOnly([]) }, 'nothing')),
      h('table', { class: 'lg' }, h('colgroup', {}, h('col', { class: 'n' }), R.map(() => h('col', {})), h('col', { class: 's' })),
        h('thead', {}, h('tr', {}, h('th', { scope: 'col' }, ''), R.map((r, j) => h('th', { scope: 'col' }, h('button', { class: stands(r) ? '' : 'down', 'data-k': 'r' + j, 'aria-pressed': String(!!S.sel && S.sel.r === j), onclick: () => choose({ r: j }) }, r.name))), h('th', { scope: 'col', class: 's' }, h('span', {}, 'Results that need it')))),
        A.ledgerGroups.map((g) => h('tbody', {}, h('tr', { class: 'g' }, h('th', { colspan: R.length + 2, scope: 'colgroup' }, g.name)), g.list.map((p) => { const on = S.grant.has(p.id); return h('tr', { class: (on ? '' : 'off ') + (S.sel && S.sel.p === p.id ? 'sel' : ''), 'data-p': p.id }, h('th', { scope: 'row' }, h('label', {}, h('input', { type: 'checkbox', 'data-k': 'c' + p.id, checked: on, 'aria-label': `Grant ${p.id}: ${p.name}`, onchange: () => flip(p.id) }), h('i', {}, p.id), h('button', { 'data-k': 'p' + p.id, title: p.name, onclick: (e) => { e.preventDefault(); choose({ p: p.id }); } }, p.name))),
          R.map((r, j) => h('td', { class: S.sel && S.sel.r === j ? 'col' : '', html: r.needs.includes(p.id) ? CELL(on) : '' })), h('td', { class: 's' }, String(A.ledgerCarries(p.id)))); }))),
        h('tfoot', {}, h('tr', {}, h('th', { scope: 'row' }, 'Premises supplied'), R.map((r) => h('td', {}, String(cost(r))))))));
    con.scrollTop = y;
    if (was) { const e = con.querySelector(`[data-k="${was}"]`); if (e) e.focus(); }
  }

  /* ---------------------------------------------------------------- panels */
  const src = (t) => h('p', { class: 'src mono', style: 'font-size:11px;color:var(--ink-2);overflow-wrap:anywhere' }, t), quote = (w, at) => [h('p', { class: 'note' }, '\u201c' + plain(w) + '\u201d'), src(at)];
  const needBtn = (id, note) => { const p = A.ledgerPremise(id); return h('li', {}, h('button', { onclick: () => choose({ p: id }) }, h('b', {}, id), h('span', { class: S.grant.has(id) ? '' : 'off' }, p.name, h('span', {}, note || A.ledgerKind[p.kind])))); }, resBtn = (j) => h('li', {}, h('button', { onclick: () => choose({ r: j }) }, h('b', {}, String(cost(R[j]))), h('span', { class: stands(R[j]) ? '' : 'off' }, R[j].name, h('span', {}, many(cost(R[j]), 'premise') + ' in all'))));
  function result(j) {
    const r = R[j], lost = r.needs.filter((i) => !S.grant.has(i));
    open([h('div', { class: 'chips' }, h('span', { class: 'chip' }, h('span', { html: `<svg width="16" height="16" viewBox="-12 -12 24 24">${A.ledgerGlyph(r, 0, 0, 7.2)}</svg>`, 'aria-hidden': 'true' }), A.ledgerRole(r)), h('span', { class: 'chip q' }, cost(r) ? many(cost(r), 'premise') + ' supplied' : 'Nothing supplied')), h('h2', { style: 'margin-top:8px' }, r.name)], [
      h('p', { class: 'full' }, r.say),
      lost.length ? h('p', { class: 'note' }, h('b', { style: 'color:var(--ink)' }, 'It does not stand now. '), `You refused ${lost.join(', ')}.`) : null,
      r.world.length ? h('p', { class: 'note' }, h('a', { href: 'worlds.html#' + r.world[0] }, 'See it in a small world'), `. ${r.world[1]}.`) : null,
      cost(r) ? A.section('What was supplied for it', h('ul', { class: 'needs' }, r.needs.map((i) => needBtn(i, r.half[i])))) : A.section('What was supplied for it', h('p', { class: 'note' }, 'Nothing. It stands on the register, and on standard mathematics.')),
      A.section('How far it is shown', h('p', { class: 'note', id: 'range' }, h('b', { style: 'color:var(--ink);font-weight:600' }, r.range[0] === 'list' ? 'For a list of cases. ' : 'For all cases. '), r.range[1], r.id === 'equal' ? [' ', h('a', { href: 'results.html#theorem-5' }, 'Theorem 5')] : null)),
      A.section('In the words of the deep pass', r.quotes.map((c) => quote(c.words, c.at))),
      A.section('Checked by the deep pass', h('p', { class: 'note' }, 'By its own programs, which another agent wrote. This atlas did not run them again. ', r.second ? h('b', { style: 'color:var(--ink);font-weight:600' }, r.second, ' (tools/worlds.py) ') : '', 'The last line of each log:', r.check.some(([, l]) => /\bforce/i.test(l)) ? [' ', h('b', { style: 'color:var(--ink);font-weight:600' }, '\u201cForced\u201d in a log means: forced once the premises above are granted.')] : ''), r.check.map(([c, l]) => [h('p', { class: 'note' }, l), src(`deep-pass-20261222/tools/${c}.log`)])),
      A.section('What it does not say', h('p', { class: 'note' }, 'That its premises are true, or that the register asks for them. It says what follows if they are granted.'))]);
  }
  function premise(id) {
    const p = A.ledgerPremise(id), l = R.map((r, j) => j).filter((j) => R[j].needs.includes(id)), on = S.grant.has(id);
    open([h('div', { class: 'chips' }, h('span', { class: 'chip' }, h('span', { html: A.glyphSVG('supplied', 'none', 16), 'aria-hidden': 'true' }), 'Supplied'), h('span', { class: 'chip q' }, A.ledgerKind[p.kind]), p.state === 'withdrawn' ? h('span', { class: 'chip q' }, 'Withdrawn') : null), h('h2', { style: 'margin-top:8px' }, `${/^(W|I|P\d|S\d+)$/.test(id) ? id + ': ' : ''}${p.name}`)], [
      h('p', { class: 'full' }, plain(p.text)),
      p.state === 'used' ? h('p', { style: 'margin-top:10px' }, h('button', { class: 'btn', onclick: () => { flip(id); premise(id); } }, on ? 'Refuse it' : 'Grant it')) : null,
      l.length ? A.section(`Results that need it: ${l.length} of ${R.length}`, h('ul', { class: 'needs' }, l.map(resBtn))) : h('p', { class: 'note' }, p.state === 'withdrawn' ? 'It was withdrawn. No result stands on it.' : 'None of the results here stands on it.'),
      p.status ? A.section(p.kind === 'reading' ? 'Why it is an interpretation and not forced' : 'Its status, in the words of the ledger', quote(p.status, p.at)) : A.section('In the words of the deep pass', quote(p.words, p.at)),
      p.used ? A.section('Where the ledger says that it is used', h('p', { class: 'note' }, plain(p.used))) : null,
      p.history ? A.section('What Billy once typed about it', h('p', { class: 'note' }, plain(p.history)), h('p', { class: 'note' }, 'The ledger keeps these words as history only. Nothing rests on them.')) : null]);
  }
  function stone(i) {
    const s = X.stones[i], say_ = { given: 'The register gives it, with assumptions of its own. Here it is the ground, and it is not counted.', open: 'The register leaves this place open. It says where a law of acts and a choice would belong, and gives neither.', proposed: 'The register only proposes it. No result here counts on it.' }[s.state];
    open([h('div', { class: 'chips' }, h('span', { class: 'chip' }, s.state === 'open' ? h('span', { html: A.glyphSVG('open', 'none', 16), 'aria-hidden': 'true' }) : null, { given: 'From the register', open: 'Open in the register', proposed: 'Only proposed' }[s.state])), h('h2', { style: 'margin-top:8px' }, `${s.id}: ${s.name}`)], [h('p', { class: 'full' }, say_), A.section('In the words of the ledger', h('p', { class: 'note' }, '\u201c' + plain(s.text) + '\u201d'), h('p', { class: 'note' }, 'Where: ' + plain(s.where)), src(s.at))]);
  }
  function choose(t) { S.sel = t; if (!t) { if (drawer.isOpen) drawer.close(); } else if (t.r != null) result(t.r); else if (t.p) premise(t.p); else stone(t.s); A.$('#info').setAttribute('aria-pressed', 'false'); refresh(); if (t) A.say(t.r != null ? `${R[t.r].name}. ${many(cost(R[t.r]), 'premise')} supplied.` : t.p ? A.ledgerPremise(t.p).name : X.stones[t.s].name); }
  function panel() {
    if (S.sel) { S.sel = null; refresh(); }
    const idle = X.premises.filter((p) => p.state !== 'used'), say1 = X.sayings;
    open([h('div', { class: 'chips' }, h('span', { class: 'chip' }, h('span', { html: A.glyphSVG('supplied', 'none', 16), 'aria-hidden': 'true' }), 'Supplied')), h('h2', { style: 'margin-top:8px' }, 'What was put in, and by whom')], [
      h('p', { class: 'lead2' }, 'The register says what things and comparisons are. It gives no law of acts and no rule of choice. To ask what happens, someone must add them. Some of what was added is an interpretation of the register. The deep pass calls it a reading. The rest was supplied by sessions, which are AI agents.'),
      h('p', { class: 'lead2' }, 'The ledger names each such premise, and says that none of them is forced and none is adopted. So a result about a process says: if these are granted, then this follows.'),
      A.section('In the words of the deep pass', quote(say1.only.words, say1.only.at), quote(say1.free.words, say1.free.at)),
      A.section('What the picture does not say', h('ul', { class: 'free', style: 'color:var(--ink)' }, X.limits.map((t) => h('li', {}, t)))),
      A.section('How the results were chosen', h('p', { class: 'note' }, 'They are the rows of the chain in STATE.md, and the results that the ledger names with what each rests on. An agent cut them into one statement each, and gave them short names. Every premise of a result stands in a sentence of the deep pass, and the panel quotes it.'), h('p', { class: 'note' }, 'Named there and not drawn:'), h('ul', { class: 'free' }, X.left.map((l) => h('li', {}, l.say, h('span', { class: 'mono', style: 'display:block;font-size:11px' }, l.at))))),
      A.section(`In the ledger, and under none of these results: ${idle.length}`, h('ul', { class: 'needs' }, idle.map((p) => needBtn(p.id, p.state === 'withdrawn' ? 'Withdrawn' : 'Not needed by any of them')))),
      A.section('Free in this drawing: it carries no fact', h('ul', { class: 'free' }, ['The width and the depth of a tower', 'The order of the premises inside each of the two parts of a tower: it is the order of the ledger', 'The order of towers of the same height'].map((t) => h('li', {}, t))))]);
    A.$('#info').setAttribute('aria-pressed', 'true');
  }
  function table() {
    A.$('#twin').replaceChildren(h('table', { class: 't' }, h('caption', {}, `The ${R.length} results with the premises that were supplied for each. The names of the premises stand below.`), h('thead', {}, h('tr', {}, ['Result', 'Premises supplied', 'How many', 'Role', 'What it says', 'Checked by'].map((t) => h('th', { scope: 'col' }, t)))), h('tbody', {}, R.map((r) => h('tr', {}, h('td', {}, r.name), h('td', {}, r.needs.join(', ') || 'none'), h('td', { class: 'num' }, String(cost(r))), h('td', {}, A.ledgerRole(r)), h('td', {}, r.say), h('td', { class: 'mono' }, r.check.map((c) => c[0]).join(', ')))))),
      h('table', { class: 't', style: 'margin-top:26px' }, h('caption', {}, `All ${X.premises.length} premises of the ledger.`), h('thead', {}, h('tr', {}, ['Sign', 'Name', 'In the words of the ledger', 'Who supplied it', 'Results that need it'].map((t) => h('th', { scope: 'col' }, t)))), h('tbody', {}, X.premises.map((p) => h('tr', {}, h('td', {}, p.id), h('td', {}, p.name), h('td', {}, plain(p.text)), h('td', {}, A.ledgerKind[p.kind]), h('td', { class: 'num' }, String(R.filter((r) => r.needs.includes(p.id)).length)))))));
  }

  /* ---------------------------------------------------------------- pointing, views and keys */
  const tip = (t) => (t.p ? { h: `${t.p}: ${A.ledgerPremise(t.p).name}`, m: `${A.ledgerKind[A.ledgerPremise(t.p).kind]}. Under: ${R[t.j].name}`, c: 'Click for its words' } : t.r != null ? { h: R[t.r].name, m: cost(R[t.r]) ? `${many(cost(R[t.r]), 'premise')} supplied` : 'Nothing supplied', c: stands(R[t.r]) ? 'Click for its record' : 'It does not stand with what you grant' } : { h: `${X.stones[t.s].id}: ${X.stones[t.s].name}`, m: plain(X.stones[t.s].text), c: '' });
  /* room for the names: on a small screen the letters stay as large as they must be, so they need more of it. First: how many pixels can one unit have, by the width, and by the height of each tower with its name? */
  const WIDTH = R.map((r) => A.textWidth(r.name, "600 10px 'Inter Atlas'") / 10), BOX = new T.Box3(V(-WIDE / 2 - 6, -32, -34), V(WIDE / 2 + 6, 0, 34)), room = () => { const high = stage.h - stage.foot; let unit = stage.w / (WIDE + 90); TOP.forEach((t, j) => { const a = t.top + 46 + GR * 2.9, k = high / (a + 8.6 * WIDTH[j]); unit = Math.min(unit, 0.88 * (8.6 * k >= 12.4 ? k : Math.max(0.1, (high - 12.4 * WIDTH[j]) / a))); }); const size = Math.max(8.6, 12.4 / unit); BOX.max.y = Math.max(...TOP.map((t, j) => t.top + 14 + GR * 2.9 + WIDTH[j] * size)); return BOX; }, VIEW = { angle: { yaw: -0.3, pitch: 0.17, persp: 0.75 }, front: { yaw: 0, pitch: 0, persp: 0 } }, home = () => stage.rig.frame(room(), VIEW[S.view] || VIEW.angle, 1);
  let busy = false;
  stage.canvas.addEventListener('pointermove', (ev) => { if (stage.rig.dragging) { A.tip.hide(); return; } if (busy) return; busy = true; requestAnimationFrame(() => { busy = false; const b = stage.canvas.getBoundingClientRect(), t = pick.at(ev.clientX - b.left, ev.clientY - b.top); stage.canvas.style.cursor = t ? 'pointer' : ''; if (t) A.tip.show(ev.clientX, ev.clientY, tip(t)); else A.tip.hide(); }); });
  stage.canvas.addEventListener('pointerleave', () => A.tip.hide());
  stage.onclick = (x, y) => { const t = pick.at(x, y); choose(!t ? null : t.p ? { p: t.p } : t.r != null ? { r: t.r } : { s: t.s }); };
  const look = (v, now) => { S.view = v; press('#cam', (b) => b.dataset.v === v); stage.rig.go(home(), now); };
  stage.rig.home = home; stage.onresize = () => stage.rig.go(home(), true);
  A.$('#cam').addEventListener('click', (ev) => { const b = ev.target.closest('button'); if (b) look(b.dataset.v); });
  A.$('#info').addEventListener('click', () => (drawer.isOpen && !S.sel ? drawer.close() : panel()));
  A.$('#table').addEventListener('click', (ev) => { const t = A.$('#twin'); t.hidden = !t.hidden; ev.target.setAttribute('aria-pressed', String(!t.hidden)); if (!t.hidden) table(); });
  addEventListener('keydown', (ev) => { if (ev.target.closest && ev.target.closest('input[type=text],input[type=search],select,dialog')) return; if (ev.key === 'Escape' && drawer.isOpen) drawer.close(); const v = { a: 'angle', f: 'front' }[ev.key]; if (v) look(v); const g = { 1: USED, 2: READ, 3: [] }[ev.key]; if (g) grantOnly(g); });
  addEventListener('atlas-layout', () => { setTimeout(() => stage.resize(), 30); setTimeout(() => stage.resize(), 240); });
  function theme() {
    const dark = A.theme() === 'dark';
    stage.theme(dark, dark ? '#131313' : '#f4f4f4');
    TONES.forEach((t, i) => mat.userData.u.tC.value[i].set(t === 'stone' ? (dark ? '#4a4a4a' : '#dedede') : t === 'plate' ? (dark ? '#5c5c5c' : '#f0f0f0') : css({ hair: 'ink-3' }[t] || t)));
    for (const ro of roles) { const [a, b] = ro.split('/'); glyphs[ro].m.userData.u.c0.value.set(css(a)); glyphs[ro].m.userData.u.c1.value.set(css(a !== 'derived' ? a : b ? 'ink-3' : 'supplied')); }
    cutMat.color.set(dark ? '#131313' : '#f4f4f4');
    floor.material.opacity = dark ? 0.4 : 0.15;
    for (const t of lab.items) t.color.set(css(t.token));
    stage.aim(V(-0.5, 1.5, 1.1), 470, V(0, 60, 0));
    lab.touch(); refresh();
  }
  addEventListener('atlas-theme', theme);
  if (still) { A.$('#hint').hidden = true; con.style.display = 'none'; }
  const [, rid] = /r=([\w-]+)/.exec(location.hash) || [], [, pid] = /p=(\w+)/.exec(location.hash) || [], [, no] = /no=([\w.]+)/.exec(location.hash) || [];
  if (/g=none/.test(location.hash)) S.grant.clear(); else if (/g=readings/.test(location.hash)) S.grant = new Set(READ); else if (no) no.split('.').forEach((i) => S.grant.delete(i));
  look('angle', true); theme();
  if (rid && R.some((r) => r.id === rid)) choose({ r: R.findIndex((r) => r.id === rid) }); else if (pid && A.ledgerPremise(pid)) choose({ p: pid });
  const size = (c) => { const m = new T.Matrix4(); return c.goal.reduce((n, a, i) => { c.mesh.getMatrixAt(i, m); return n + (m.getMaxScaleOnAxis() > 0.02 && a > 0 ? 1 : 0); }, 0); };
  window.atlasCounts = () => ({ cuts: cuts.count, cages: size(cages), results: R.length, plinths: size(plinth), stones: size(stones) + frames.length, glyphs: roles.reduce((n, ro) => n + size(glyphs[ro].c), 0), cells: con.querySelectorAll('.lg td svg').length, boxes: con.querySelectorAll('.lg input').length, refused: nBold, fallen: nThin, standing: R.filter(stands).length, stats: stage.stats() });
  /* marks that can be pointed at, and the name that should appear (used by the page probe) */
  const spots = () => { const c = stage.canvas.getBoundingClientRect(), at = (x, y, z) => { const p = stage.project(V(x, y, z)); return { x: c.left + p[0], y: c.top + p[1] }; }; return [...R.map((r, j) => ({ ...at(TOP[j].x, TOP[j].top + 5 + GR * 1.56, GR * 0.4), want: r.name })), ...[0, 7, 31, need.length - 1].map((k) => ({ ...at(need[k].x - 5, need[k].y + 4, W / 2), want: `${need[k].id}: ${A.ledgerPremise(need[k].id).name}` })), ...X.stones.map((s, i) => ({ ...at(sx(i) - SW * 0.3, LOW - 3, 31), want: `${s.id}: ${s.name}` }))]; };
  /* how far below the top edge the name of each result ends, in pixels (used by the page probe) */
  const ends = () => R.map((r, j) => { const y = TOP[j].top + 9 + GR * 2.9, a = stage.project(V(TOP[j].x, y, 0)), b = stage.project(V(TOP[j].x, y + 10, 0)); return a[1] - WIDTH[j] * Math.min(15, Math.max(12, (8.6 * Math.hypot(b[0] - a[0], b[1] - a[1])) / 10)); });
  window.atlasReady = Promise.all([document.fonts.ready, lab.ready]).then(() => true);
  window.atlasView = { S, choose, flip, grantOnly, look, panel, spots, ends, stage, lab, need, TOP, USED, READ, stands, refresh, cages, bold, thin, T3: () => ({ stage }) };
})();
