/* Islands: every quote of every reader as one column. Its height says how like it is to the quote that it is most like. A level cuts the landscape into groups.
   Agent-written. Data: data/islands.js and data/records.js. Likeness counts words, not meaning, and the page says so. */
(function () {
  'use strict';
  const A = window.Atlas, D = window.ATLAS, X = D.islands, R = D.records, h = A.h, K = window.Kit, T = K.THREE, V = (x, y, z) => new T.Vector3(x, y, z), css = (n) => A.css('--' + n), I = A.isle;
  const q = new URLSearchParams(location.search), still = q.get('still') === '1', U = 2, UP = 48, LANE = R.map((r) => r.lane), BY = new Map(R.map((r, i) => [r.id, i]));
  const COPIES = A.isleCopies(0.85);
  const S = { t: q.get('t') ? +q.get('t') : 0.35, sel: -1, who: 'all', view: 'angle', groups: [], of: new Map(), more: 12 };
  A.bar('islands', { search: true, key: () => A.openKey(['contract:islands', 'roles', 'words'], h('p', { class: 'note' }, 'Likeness of two quotes: the cosine of their word counts. A word counts more if it stands in few quotes. 1 says: the same words. 0 says: no word in common. The most common English words do not count, and words that stand in one quote only. Likeness is about words. Two quotes can say the same in other words, and then they stand far apart here.')) });
  A.$('#sub').textContent = `All ${I.N.toLocaleString('en')} quotes that AI readers of the deep pass recorded. Each is one column, as high as it is like the quote that it is most like. Raise the level, and only quotes stay that share most of their weighty words. They can still say opposite things. The colour is a label that one AI reader gave, and nobody checked it. ${A.builtFrom()}.`;

  /* ---------------------------------------------------------------- stage */
  const stage = new K.Stage(A.$('#stage'), { label: 'A landscape of hexagonal columns, one for each quote. The panel beside it holds the same facts as text. Arrow keys turn, shift and arrow keys move, plus and minus zoom, zero shows all.', shadowSize: 2048 });
  const TONES = ['none', ...X.roles, 'ground', 'pale', 'ink', 'many'], tone = (n) => TONES.indexOf(n), mat = K.solids.dimmable(stage, { table: TONES.map(() => [[0.5, 0.5, 0.5], 0, 0.72]) }), lab = new K.Labels(stage, D.msdf, 40); lab.mat.depthTest = false; lab.mesh.renderOrder = 20;
  const prism = new T.CylinderGeometry(U / Math.sqrt(3) * 0.9, U / Math.sqrt(3) * 0.9, 1, 6, 1).translate(0, 0.5, 0).toNonIndexed(); prism.computeVertexNormals();
  const land = new K.solids.Crowd(stage, K.solids.part(prism, 0), mat, I.cells.length); land.mesh.castShadow = land.mesh.receiveShadow = true;
  I.cells.forEach((c) => land.put(c.k, c.x * U, 0, c.y * U, V(1, Math.max(0.05, c.h * UP), 1)));
  const span = I.size * U, sheet = new T.Mesh(new T.CircleGeometry(span + 5, 120).rotateX(-Math.PI / 2), new T.MeshBasicMaterial({ transparent: true, opacity: 0.88, depthWrite: false })); sheet.renderOrder = 4; const wall = new T.Mesh(new T.CylinderGeometry(span + 5, span + 5, 1, 120, 1, true).translate(0, -0.5, 0), sheet.material); wall.renderOrder = 4; stage.scene.add(sheet, wall); stage.radius = 900;
  const pin = new T.Mesh(new T.CylinderGeometry(0.22, 0.22, 1, 10).translate(0, 0.5, 0), new T.MeshBasicMaterial()); pin.visible = false; stage.scene.add(pin);
  const pick = new K.Picker(stage); pick.add(land.mesh, I.cells.map((c) => (c.i >= 0 ? { i: c.i } : null)), 1);

  /* ---------------------------------------------------------------- what is shown in colour, and what is pale */
  const roleOf = (i) => X.role[i], wanted = { all: () => true };
  for (const r of X.roles) wanted['role:' + r] = (i) => roleOf(i) >= 0 && X.roles[roleOf(i)] === r;
  for (const o of ['O1', 'O2', 'O3', 'O4']) wanted['ob:' + o] = (i) => (R[i].obligations || []).includes(o);
  for (const l of new Set(LANE)) wanted['lane:' + l] = (i) => LANE[i] === l;
  function paint() {
    const on = wanted[S.who] || wanted.all, g = S.sel >= 0 ? S.of.get(S.sel) : null, inside = g ? new Set(g.q) : null;
    for (const c of I.cells) land.fade(c.k, inside && c.h >= S.t && !inside.has(c.i) ? 0.24 : 1);
    for (const c of I.cells) land.paint(c.k, c.i < 0 ? tone('ground') : c.i === S.sel ? tone('ink') : !on(c.i) || (S.sel >= 0 && inside && !inside.has(c.i)) ? tone('pale') : roleOf(c.i) >= 0 ? 1 + roleOf(c.i) : roleOf(c.i) === -2 ? tone('many') : 0);
  }
  /* the names of the largest groups: the words that weigh most in them */
  const seen = { k: '' };
  function names() {
    lab.clear(); seen.k = '';
    const list = S.sel >= 0 ? [S.of.get(S.sel)].filter(Boolean) : S.groups.slice(0, still ? 16 : 34).filter((g) => g.q.length > 2), top = S.view === 'top';
    for (const g of list) { const c = g.q.map((i) => I.of[i]), hi = c.reduce((a, b) => (b.h > a.h ? b : a)), mx = c.reduce((s, b) => s + b.x, 0) / c.length, my = c.reduce((s, b) => s + b.y, 0) / c.length; lab.add({ text: A.isleWords(g.q, 3).join(' \u00b7 ') + (still ? '' : '  ' + g.q.length), at: [(top ? mx : hi.x) * U, (top ? 1.02 * UP : hi.h * UP) + (S.sel >= 0 ? 10 : 3), (top ? my : hi.y) * U], size: still ? 15 : 12.5, align: 'center', pill: true, color: css('ink') }); }
    if (S.sel >= 0) { const c = I.of[S.sel]; if (!S.of.get(S.sel)) lab.add({ text: R[S.sel].id, at: [c.x * U, c.h * UP + 9, c.y * U], size: 12.5, align: 'center', pill: true, color: css('ink') }); pin.visible = true; pin.position.set(c.x * U, c.h * UP, c.y * U); pin.scale.set(1, 7, 1); } else pin.visible = false;
    lab.touch();
  }
  /* no label covers another: the larger group keeps its name, and a name comes back when there is room */
  stage.ticks.push(() => {
    stage.camera.updateMatrixWorld(); const k = [...stage.camera.matrixWorld.elements, ...stage.camera.projectionMatrix.elements, stage.w, stage.h].map((v) => v.toFixed(3)).join();
    if (k === seen.k) return false; seen.k = k;
    const put = [];
    for (const t of lab.items) { const [x, y] = stage.project(t.at), w = (t.w * t.size) / 2 + 9, v = t.size * 0.72 + 3, hit = put.some((p) => Math.abs(p[0] - x) < p[2] + w && Math.abs(p[1] - y) < p[3] + v) || x - w < 2 || x + w > stage.w - 2 || y - v < 2 || y + v > stage.h - 2; if (!hit) put.push([x, y, w, v]); t.alpha = hit ? 0 : 1; }
    lab.touch(); return false;
  });
  function level(t) { S.t = Math.round(t * 1000) / 1000; S.groups = A.isleGroups(S.t); S.of = new Map(); S.groups.forEach((g) => g.q.forEach((i) => S.of.set(i, g))); sheet.position.y = wall.position.y = S.t * UP + 0.02; wall.scale.y = Math.max(0.01, S.t * UP); names(); if (S.sel >= 0) paint(); stage.invalidate(); }

  /* ---------------------------------------------------------------- views */
  const VIEW = { angle: { yaw: -0.5, pitch: 0.62, persp: 0.7 }, top: { yaw: 0, pitch: Math.PI / 2, persp: 0 } }, press = (sel, fn) => document.querySelectorAll(sel + ' button').forEach((b) => b.setAttribute('aria-pressed', String(fn(b))));
  const box = () => { const g = S.sel >= 0 ? S.of.get(S.sel) || { q: [S.sel] } : null; if (!g) { const s = span * (S.view === 'top' ? 1.02 : 0.83); return new T.Box3(V(-s, 0, -s), V(s, S.view === 'top' ? 2 : UP * 0.3, s)); } const b = new T.Box3(); g.q.forEach((i) => { const c = I.of[i]; b.expandByPoint(V(c.x * U, 0, c.y * U)); b.expandByPoint(V(c.x * U, c.h * UP, c.y * U)); }); return b.expandByScalar(13); };
  const home = () => stage.rig.frame(box(), { yaw: stage.rig.goal.yaw, pitch: stage.rig.goal.pitch, persp: stage.rig.goal.persp }, 1.04);
  function look(v, now) { S.view = v; Object.assign(stage.rig.goal, VIEW[v]); stage.rig.go({ ...home(), ...VIEW[v] }, now); press('#cam', (b) => b.dataset.v === v); names(); }

  /* ---------------------------------------------------------------- the panel */
  const con = A.$('#console'), num = (v, n) => v.toFixed(n == null ? 2 : n), note = (...a) => h('p', { class: 'note' }, ...a), many = (n, one, more) => `${n.toLocaleString('en')} ${n === 1 ? one : more || one + 's'}`;
  const glyph = (i, s) => h('span', { html: roleOf(i) >= 0 ? A.glyphSVG(X.roles[roleOf(i)], 'none', s || 18) : '<svg width="18" height="18" viewBox="-9 -9 18 18" aria-hidden="true"><path d="M0 -6L5.2 -3V3L0 6L-5.2 3V-3Z" fill="var(--ink-3)"/></svg>' });
  let charts = null;
  function counts() {
    const c = X.curve[Math.max(0, Math.min(X.curve.length - 1, Math.round(S.t * 100) - 12))], lanes = S.groups.filter((g) => A.isleWho(g.q).lanes > 1).length, held = S.groups.reduce((s, g) => s + g.q.length, 0);
    const e = A.$('#lc'); if (e) e.textContent = S.groups.length ? `At this level ${many(S.groups.length, 'group')} of two or more hold ${many(held, 'quote')}. The largest has ${S.groups[0].q.length}. ${lanes === 1 ? 'One group holds' : `${lanes} groups hold`} quotes from more than one lane.` : 'At this level no two quotes are alike enough.';
    if (charts) charts.replaceChildren(...[['groups', 'Groups of two or more'], ['quotes', 'Quotes that they hold']].map(([k, t]) => { const d = A.isleCurve(230, 128, css, S.t, k); return h('div', {}, h('h3', {}, t), h('div', { class: 'fig', html: `<svg viewBox="0 0 ${d.w} ${d.h}" role="img" aria-label="${t} at each level. At level ${num(S.t)}: ${k === 'groups' ? S.groups.length : held}">${d.svg}</svg>` })); }));
    return c;
  }
  /* the group as a list: every quote, in the order in which it can have been read */
  const tieText = (g) => { const n = A.isleWho(g.q); return A.isleWhoText(g.q) + (n.lanes === 1 && !n.outside ? ' So this is one voice.' : n.apart ? '' : ' So this is not a count of independent voices.'); };
  const words = (t) => t.split(/([A-Za-z\u03b1-\u03c9\u0391-\u03a9][A-Za-z\u03b1-\u03c9\u0391-\u03a9'\u2019_-]*|\d+)/), low = (w) => w.toLowerCase().replace(/^['\u2019_-]+|['\u2019_-]+$/g, '');
  const STOP = new Set('the a an of and or to in is are be it that this for with as by on at from not no one two its their they them which so if then than can has have was were will would only all any each every but when what there into same other more most some such does do did also may must our we us you i he she his her'.split(' '));
  const LINK = /\]\([^)\s]*\)|https?:\/\/\S+|\\[A-Za-z]+|\b(?=[0-9a-f]*\d)(?=[0-9a-f]*[a-f])[0-9a-f]{7,64}\b/g;
  function pairUp(i, j) { const set = (k) => new Set(words(R[k].claim.replace(LINK, ' ')).filter((_, n) => n % 2).map(low).filter((w) => w.length > 1 && !STOP.has(w))), both = new Set([...set(i)].filter((w) => set(j).has(w))), mark = (k, me) => h('div', {}, h('div', { class: 'id' }, `${R[k].id}, ${R[k].lane}`), h('blockquote', { class: me ? 'me' : '' }, words(R[k].claim).map((w, n) => (n % 2 && both.has(low(w)) ? h('mark', {}, w) : w)))); return h('div', { class: 'pair' }, mark(i, true), mark(j)); }
  /* a quote that is labelled as a result can name, in its own words, something that is put in */
  const PUT = /\b(supplied|hypothes[ie]s|hypothetical|assum(?:ed|es?|ing|ptions?)|premises?|granted|stipulated|postulated|axioms?|conditional(?:ly)?)\b/gi;
  const supplyIn = (t) => { const w = [...new Set((t.match(PUT) || []).map((x) => x.toLowerCase()))]; return w.length ? h('p', { class: 'note', id: 'put' }, h('span', { html: A.glyphSVG('supplied', 'none', 15), style: 'display:inline-block;vertical-align:-3px;margin-right:6px', 'aria-hidden': 'true' }), 'Its own words name something that is put in: ', w.map((x) => '\u201c' + x + '\u201d').join(', '), '.') : null; };
  function fill() {
    charts = null;
    if (S.sel >= 0) {
      const i = S.sel, n = I.near[i], g = S.of.get(i), r = R[i];
      con.replaceChildren(
        h('div', {}, h('div', { style: 'display:flex;gap:10px;align-items:center' }, glyph(i, 22), h('h2', { style: 'flex:1' }, r.id), h('button', { class: 'btn ghost', onclick: () => choose(-1), 'aria-label': 'Close the quote' }, '\u2715')), h('div', { id: 'label' }, note(roleOf(i) >= 0 ? `An AI reader gave it the role \u201c${A.ROLE[X.roles[roleOf(i)]].name.toLowerCase()}\u201d. That is a label. Neither the deep pass nor this atlas checked it.` : roleOf(i) === -2 ? 'The AI reader gave it more than one role, so it has no colour here: its column is strong grey.' : 'The AI reader gave it no role.'), supplyIn(r.claim), n && n.c >= 0.85 && roleOf(n.j) >= 0 && roleOf(i) >= 0 && roleOf(n.j) !== roleOf(i) ? note(`For nearly the same words in ${R[n.j].id} the label is \u201c${A.ROLE[X.roles[roleOf(n.j)]].name.toLowerCase()}\u201d.`) : null,
          X.claims[r.id] ? [h('h3', { style: 'margin-top:10px' }, X.claims[r.id].length === 1 ? 'The claim that it backs, with the role of the claim' : 'The claims that it backs, with the roles of the claims'), h('ul', { class: 'gl' }, X.claims[r.id].map(([id, short, role]) => h('li', { 'data-claim': id }, h('a', { href: 'claims.html#n=' + id, style: 'display:grid;grid-template-columns:22px 1fr;gap:8px;text-decoration:none' }, h('span', { html: A.glyphSVG(role, 'none', 18), 'aria-hidden': 'true' }), h('span', {}, short, h('small', { style: 'display:block' }, A.ROLE[role].name))))))] : null)),
        n ? h('div', {}, h('h3', {}, `The quote that it is most like. Likeness ${num(n.c)}`), pairUp(i, n.j), h('p', {}, A.ISLE_TIE[A.isleTie(i, n.j)] + (n.c >= 0.85 && A.isleTie(i, n.j) === 'shared' ? ' But the words are nearly the same. So very likely one was copied from the other, or both from a text that the record does not name.' : '')), h('div', { style: 'margin-top:8px' }, h('button', { class: 'btn', onclick: () => choose(n.j) }, `Go to ${R[n.j].id}`))) : note('It shares no word that counts with any other quote.'),
        g ? h('div', {}, h('h3', {}, `Its group at level ${num(S.t)}: ${g.q.length} quotes`), h('p', { style: 'margin:0 0 8px' }, tieText(g)), h('ul', { class: 'gl ql' }, g.q.slice().sort((a, b) => A.isleFirst(a) - A.isleFirst(b) || a - b).map((k) => h('li', {}, h('button', { class: k === i ? 'on' : '', 'data-q': R[k].id, onclick: () => choose(k) }, glyph(k), h('span', {}, h('b', {}, R[k].id), ` ${R[k].lane} `, h('small', {}, A.plain(R[k].claim).slice(0, 130) + (R[k].claim.length > 130 ? '\u2026' : ''))))))), note('In the order of reading: a text stands below every text that its lane can have had. That is a fact about the collection, not about the theory.')) : note('It is in no group at any level of the slider.'),
        h('div', {}, h('h3', {}, 'The record'), A.recordCard(r)));
    } else {
      charts = h('div', { class: 'two' });
      con.replaceChildren(
        h('div', {}, h('h2', {}, 'Raise the level'), h('div', { class: 'rng' }, h('label', { for: 'lev' }, 'Level of likeness'), h('input', { type: 'range', id: 'lev', min: 0.12, max: 1, step: 0.005, value: S.t, 'aria-valuetext': num(S.t), oninput: (e) => { level(+e.target.value); e.target.setAttribute('aria-valuetext', num(S.t)); A.$('#lo').textContent = num(S.t); counts(); list(); } }), h('output', { for: 'lev', id: 'lo' }, num(S.t))), h('p', { id: 'lc' }, ''), note('What stays above the sheet and hangs together is one group: each quote in it is at least that like another one in it. The {pale} ground between two columns is no quote. It is as high as the level at which the two sides join.')),
        charts, h('div', {}, h('h3', {}, 'The largest groups at this level'), h('ul', { class: 'gl', id: 'gl' })),
        h('div', { id: 'copies' }, h('h3', {}, 'The same words, and no record of reading'), note(`${many(COPIES.length, 'pair')} of quotes from two lanes agree in nearly all words (likeness 0.85 or more), and the record does not show that one lane had read the other. So the record of who read whom is not complete.`), h('ul', { class: 'gl ql' }, COPIES.map((p) => h('li', {}, h('button', { 'data-copy': num(p.c), onclick: () => choose(p.a) }, h('span', { class: 'n' }, ''), h('span', {}, h('b', {}, `${R[p.a].id}, ${R[p.b].id}`), ` ${LANE[p.a]}, ${LANE[p.b]} `, h('small', {}, A.plain(R[p.a].claim).slice(0, 110) + (R[p.a].claim.length > 110 ? '\u2026' : '')))))))),
        h('div', {}, h('h3', {}, 'What this does not say'), note('Likeness counts words, not meaning. And a statement that stands in many quotes is not therefore true, or better supported: the lanes read each other. Click a group to see who had read whom. A lane is a line of work by AI sessions. Some carry the name of a scientist: it is only the name of a session.')));
      counts(); list();
    }
  }
  function list() { const e = A.$('#gl'); if (!e) return; e.replaceChildren(...S.groups.slice(0, S.more).map((g) => h('li', {}, h('button', { 'data-g': g.q.length, onclick: () => choose(g.q.slice().sort((a, b) => I.of[b].h - I.of[a].h || a - b)[0]) }, h('span', { class: 'n' }, g.q.length), h('b', {}, A.isleWords(g.q, 5).join(', ')), h('small', {}, many(new Set(g.q.map((i) => LANE[i])).size, 'lane'))))), S.groups.length > S.more ? h('li', {}, h('button', { onclick: () => { S.more = 1e9; list(); } }, h('span', {}), h('b', {}, `Show all ${S.groups.length} groups`), '')) : ''); }
  function choose(i, now) {
    if (i >= 0 && I.of[i].h < S.t && I.of[i].h > 0.12) level(Math.floor(I.of[i].h * 200) / 200);
    S.sel = i; paint(); names(); fill(); con.scrollTop = 0;
    if (i >= 0 && S.view !== 'top') stage.rig.goal.pitch = Math.max(stage.rig.goal.pitch, 0.86);
    stage.rig.go({ ...home(), yaw: stage.rig.goal.yaw, pitch: stage.rig.goal.pitch }, now);
    if (!still) { try { history.replaceState(null, '', location.pathname + location.search + (i >= 0 ? '#' + R[i].id : '')); } catch (e) { /* file pages may refuse */ } }
    A.say(i >= 0 ? `${R[i].id}. ${R[i].claim.slice(0, 160)}` : 'All quotes.');
  }

  /* ---------------------------------------------------------------- pointing and controls */
  const who = A.$('#who'), count = (k) => R.reduce((s, _, i) => s + (wanted[k](i) ? 1 : 0), 0), opt = (k, t) => h('option', { value: k }, `${t} (${count(k).toLocaleString('en')})`);
  who.append(opt('all', 'all quotes'), h('optgroup', { label: 'One role' }, X.roles.filter((r) => count('role:' + r)).map((r) => opt('role:' + r, A.ROLE[r].name))), h('optgroup', { label: 'One question' }, ['O1', 'O2', 'O3', 'O4'].map((o) => opt('ob:' + o, `${o} ${A.OBL[o].name}`))), h('optgroup', { label: 'One lane' }, [...new Set(LANE)].sort((a, b) => count('lane:' + b) - count('lane:' + a) || a.localeCompare(b)).map((l) => opt('lane:' + l, l))));
  who.addEventListener('change', () => { S.who = who.value; paint(); A.say('In colour: ' + who.selectedOptions[0].textContent); });
  stage.onclick = (x, y) => { const t = pick.at(x, y); choose(t ? t.i : -1); };
  stage.canvas.addEventListener('pointermove', (e) => { if (stage.rig.dragging) return A.tip.hide(); const b = stage.canvas.getBoundingClientRect(), t = pick.at(e.clientX - b.left, e.clientY - b.top); stage.canvas.style.cursor = t ? 'pointer' : ''; if (!t) return A.tip.hide(); const r = R[t.i], n = I.near[t.i]; A.tip.show(e.clientX, e.clientY, { h: `${r.id}, ${r.lane}`, m: A.plain(r.claim).slice(0, 260) + (r.claim.length > 260 ? '\u2026' : ''), c: n ? `Likeness ${num(n.c)} to ${R[n.j].id}.` : 'Like no other quote.' }); });
  stage.canvas.addEventListener('pointerleave', () => A.tip.hide());
  stage.rig.home = home; stage.onresize = () => { stage.rig.go(home(), true); };
  const turn0 = stage.rig.turn.bind(stage.rig); stage.rig.turn = (a, b) => { turn0(a, b); if (S.view === 'top') { S.view = ''; names(); } press('#cam', () => false); };
  A.$('#cam').addEventListener('click', (e) => { const b = e.target.closest('button'); if (b) look(b.dataset.v); });
  addEventListener('keydown', (e) => { if (e.target.closest && e.target.closest('input,select,dialog')) return; const v = { a: 'angle', t: 'top' }[e.key]; if (v) look(v); if (e.key === 'Escape' && S.sel >= 0) choose(-1); });
  addEventListener('atlas-layout', () => { setTimeout(() => stage.resize(), 30); setTimeout(() => stage.resize(), 240); });
  A.finder(R.map((r, i) => ({ id: r.id, title: A.plain(r.claim).slice(0, 110), sub: `${r.lane}. ${r.study}`, text: r.claim, icon: '', go: () => choose(i) })), 'Search the quotes: a word, or a record such as R31-30');
  function theme() {
    const dark = A.theme() === 'dark', P = mat.userData.u.tC.value;
    stage.theme(dark, dark ? '#131313' : '#f4f4f4');
    TONES.forEach((t, i) => P[i].set({ none: dark ? '#8b8b8b' : '#8d8d8d', ground: dark ? '#2b2b2b' : '#e6e6e6', pale: dark ? '#3d3d3d' : '#cfcfcf', ink: dark ? '#f2f2f2' : '#161616', many: dark ? '#cfcfcf' : '#575757' }[t] || css(t)));
    sheet.material.color.set(dark ? '#131313' : '#f4f4f4'); pin.material.color.set(css('ink'));
    for (const t of lab.items) t.color.set(css('ink'));
    stage.aim(V(-0.55, 1.15, 0.6), 250, V(0, 0, 0)); lab.touch(); stage.invalidate();
  }
  addEventListener('atlas-theme', () => { theme(); names(); fill(); });
  if (still) { A.$('#hint').hidden = true; A.$('.work').classList.remove('split'); con.hidden = true; }
  level(S.t); theme(); paint();
  const first = BY.get(decodeURIComponent(location.hash.slice(1)));
  look('angle', true); if (first != null) choose(first, true); else fill();
  window.atlasCounts = () => ({ copies: document.querySelectorAll('[data-copy]').length, columns: I.cells.filter((c) => c.i >= 0).length, groups: S.groups.length, listed: document.querySelectorAll('#gl [data-g]').length, lanes: new Set(LANE).size });
  window.atlasView = { S, level, look, choose, paint, names, stage, lab, land, wanted, home, tieText, fill };
  window.atlasReady = document.fonts.ready.then(() => true);
})();
