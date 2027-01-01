/* The twin worlds. Agent-written. Data: data/twins.js, computed exactly by tools/twins.py. For each obligation two boxes stand side by side.
   The face of a box is what can be read there, computed from the world behind it. The two faces are equal. Turn the boxes, and the fact that
   the face does not show comes into view. An addition is supplied: a reading makes the faces differ, a rule leaves only one of the worlds. */
(function () {
  'use strict';
  const A = window.Atlas, D = window.ATLAS, X = D.twins, NOTE = X.notes, IDS = Object.keys(X.pairs), h = A.h, K = window.Kit, T = K.THREE, [W, H, DEEP] = X.box;
  const q = new URLSearchParams(location.search), still = q.get('still') === '1', TONES = Object.keys(X.materials), tone = (m) => TONES.indexOf(m), V = (x, y, z) => new T.Vector3(x, y, z), UP = V(0, 1, 0);
  const SIDE = [-1, 1].map((s) => s * (W / 2 + 42)), S = { id: null, add: -1, view: q.get('view') || 'turned' }, spin = { now: 0, goal: 0 }, by = new Map(D.claims.nodes.map((n) => [n.id, n]));
  A.bar('twins', { key: () => A.openKey(['contract:twins', 'roles', 'evidence', 'words'], h('p', { class: 'note' }, 'A countermodel is a pair: two worlds that agree on everything asked about and differ in one fact. So the fact does not follow from what was asked. Here each pair is drawn as two boxes. The face is what can be read. The inside is the fact. What is free in a drawing is listed in its panel.')) });
  A.$('#sub').textContent = `For each of the four obligations, two worlds that the existing primitives both allow. The face of each box is computed from the world behind it, and the two faces come out equal. Turn the boxes to see the fact that the face does not show. ${A.builtFrom()}.`;

  /* ---------------------------------------------------------------- stage */
  const host = A.$('#stage'), stage = new K.Stage(host, { label: 'Two boxes, one for each world. The text and the table below hold the same facts. Arrow keys turn, shift and arrow keys move, plus and minus zoom, zero shows all.', shadowSize: 2048 });
  const mat = K.solids.dimmable(stage, { table: TONES.map((m) => X.materials[m]) }), lab = new K.Labels(stage, D.msdf, 420), toY = (d) => new T.Quaternion().setFromUnitVectors(UP, d.clone().normalize());
  const floor = new T.Mesh(new T.PlaneGeometry(1, 1).rotateX(-Math.PI / 2), new T.ShadowMaterial({ opacity: 0.25 }));
  floor.receiveShadow = true; floor.position.y = -H / 2 - 21; floor.scale.set(3000, 1, 3000);
  stage.scene.add(floor);
  stage.radius = 900;
  const FACE = '#141414', along = (c, i, a, b) => { const d = b.clone().sub(a), l = d.length() || 1e-6; c.put(i, (a.x + b.x) / 2, (a.y + b.y) / 2, (a.z + b.z) / 2, V(1, l, 1), toY(d)); };
  const SHAPE = {
    ball: (r) => new T.SphereGeometry(r, r > 2.5 ? 30 : 14, r > 2.5 ? 20 : 10), rod: (r) => new T.CylinderGeometry(r, r, 1, r < 0.8 ? 10 : 18), slab: () => new T.BoxGeometry(1, 1, 1),
    coin: (r, d) => new T.CylinderGeometry(r, r, d[6], 48), arc: (r, d) => new T.TorusGeometry(d[9], r, 14, 48)
  };
  const PUT = {
    ball: (c, i, d) => c.put(i, d[0], d[1], d[2], 1), rod: (c, i, d) => along(c, i, V(d[0], d[1], d[2]), V(d[3], d[4], d[5])), slab: (c, i, d) => c.put(i, d[0], d[1], d[2], V(d[3], d[4], d[5])),
    coin: (c, i, d) => c.put(i, d[0], d[1], d[2], 1, toY(V(d[3], d[4], d[5]))), arc: (c, i, d) => c.put(i, d[0], d[1], d[2], 1)
  };
  const edges = () => { const o = []; for (const a of [-1, 1]) for (const b of [-1, 1]) { o.push([V((-W / 2), (a * H) / 2, b > 0 ? 0 : -DEEP), V(W / 2, (a * H) / 2, b > 0 ? 0 : -DEEP)], [V((a * W) / 2, -H / 2, b > 0 ? 0 : -DEEP), V((a * W) / 2, H / 2, b > 0 ? 0 : -DEEP)], [V((a * W) / 2, (b * H) / 2, 0), V((a * W) / 2, (b * H) / 2, -DEEP)]); } return o; };
  const COLS = A.TWIN_COLS, HEADS = A.TWIN_HEADS;

  function build(id) {
    const P = X.pairs[id], worlds = P.worlds.map((w, k) => {
      /* each box turns about its own upright axis, so neither ever hides the other */
      const dx = SIDE[k], sets = [], pick = new K.Picker(stage), texts = [], group = new T.Group(), inner = new T.Group();
      group.position.set(dx, 0, -DEEP / 2); inner.position.z = DEEP / 2; group.add(inner); stage.scene.add(group);
      const crowd = (kind, r, n, d) => { const c = new K.solids.Crowd(stage, K.solids.part(SHAPE[kind](r, d), 0), mat, n); c.mesh.castShadow = true; c.mesh.receiveShadow = true; inner.add(c.mesh); if (c.ghost) inner.add(c.ghost); sets.push({ c, n }); return c; };
      for (const g of w.groups) { const c = crowd(g.kind, g.r, g.data.length, g.data[0]); g.data.forEach((d, i) => { PUT[g.kind](c, i, d); c.paint(i, tone(g.mat)); }); pick.add(c.mesh, g.data.map((d, i) => ({ k, name: g.name, tag: g.tags[i] })), g.kind === 'rod' ? 1.8 : 1.15); }
      const inside = sets.reduce((s, v) => s + v.n, 0), e = edges(), frame = crowd('rod', 0.6, e.length, null);
      frame.mesh.receiveShadow = false; /* faces and frames take no shadow, so two equal faces are equal down to the pixel */
      e.forEach(([a, b], i) => { along(frame, i, a, b); frame.paint(i, tone('countermodel')); });
      const paper = new T.MeshStandardMaterial({ color: new T.Color(0.6, 0.6, 0.6), roughness: 0.75, metalness: 0, transparent: true }), plate = new T.Mesh(new T.BoxGeometry(W, H, 1.6), paper);
      plate.position.set(0, 0, 0.8); plate.castShadow = true; inner.add(plate);
      /* the face: text of the record, the same function for both boxes */
      const put = (text, x, y, size, align, o) => { const t = lab.add({ text, at: [dx + x, y, 1.75], size, world: true, align, color: FACE, ...o }); t.fixed = true; t.own = [x, y, 1.75]; texts.push(t); return t; };
      put(P.face.title, -54, 38, 7.4, 'left');
      const head = HEADS[id], top = head ? 14.5 : 23.5, step = Math.min(11, (top + 32) / (P.face.rows.length - 1 || 1));
      if (head) head.forEach((t, i) => t && put(t, COLS[id][i][0], 25, 5, COLS[id][i][1]));
      P.face.rows.forEach((r, i) => r.forEach((t, j) => t && put(t, COLS[id][j][0], top - i * step, 5.9, COLS[id][j][1])));
      put(P.face.foot, -54, -41.5, 5, 'left');
      const cap = lab.add({ text: NOTE[id].worlds[k][0], at: [dx, H / 2 + 27, -DEEP / 2], size: 9.4, world: true, align: 'center', color: A.css('--ink'), token: 'ink' });
      /* the addition: a dashed frame under the face, because it is supplied */
      const amber = new T.MeshStandardMaterial({ color: new T.Color(...X.materials.supplied[0]), roughness: 0.55 }), sup = new T.Mesh(K.solids.outline(W, 14, 2, 1.3, { on: 3.4, off: 2.2 }), amber);
      sup.position.set(0, -H / 2 - 11, 1); sup.visible = false; inner.add(sup);
      const more = NOTE[id].adds.map((a) => { const t = lab.add({ text: a.kind === 'reading' ? a.reads[k] : 'rule: ' + a.name.charAt(0).toLowerCase() + a.name.slice(1), at: [dx, -H / 2 - 11, 1.8], size: a.kind === 'reading' ? 5.2 : 4.9, world: true, align: 'center', color: A.css('--ink'), token: 'ink', alpha: 0 }); t.own = [0, -H / 2 - 11, 1.8]; return t; });
      return { dx, group, sets, pick, texts, cap, plate, paper, sup, more, inside, gone: false, dim(a) { for (const s of sets) for (let i = 0; i < s.n; i++) s.c.fade(i, a); paper.opacity = a < 1 ? 0.16 : 1; plate.castShadow = a >= 1; for (const t of [...texts, cap]) t.alpha = a < 1 ? 0.34 : 1; }, show(on) { for (const s of sets) s.c.show(on); plate.visible = on; sup.visible = on && S.add >= 0; for (const t of [...texts, cap, ...more]) t.alpha = on ? t.alpha || (more.includes(t) ? 0 : 1) : 0; } };
    });
    return { id, worlds };
  }

  /* ---------------------------------------------------------------- state */
  const made = {}, drawer = A.drawer(A.$('#drawer'), () => A.$('#info').setAttribute('aria-pressed', 'false')), con = A.$('#console');
  let cur = null;
  const VIEW = { face: { spin: 0, pitch: 0, persp: 0 }, turned: { spin: -1, pitch: 0.24, persp: 0.25 }, behind: { spin: -Math.PI + 0.5, pitch: 0.3, persp: 0.25 } };
  const box = () => { const a = spin.goal, x = Math.abs((W / 2) * Math.cos(a)) + Math.abs((DEEP / 2) * Math.sin(a)), z = Math.abs((W / 2) * Math.sin(a)) + Math.abs((DEEP / 2) * Math.cos(a)); return new T.Box3(V(SIDE[0] - x - 3, -H / 2 - (S.add >= 0 ? 21 : 6), -DEEP / 2 - z), V(SIDE[1] + x + 3, H / 2 + 33, -DEEP / 2 + z)); };
  const home = () => stage.rig.frame(box(), { yaw: 0, pitch: stage.rig.goal.pitch, persp: stage.rig.goal.persp }, 1.03);
  /* turn both boxes by the same angle; what is written on a face turns with it */
  function turn(a) {
    spin.now = a;
    const c = Math.cos(a), s = Math.sin(a);
    for (const w of cur.worlds) { w.group.rotation.y = a; for (const t of [...w.texts, ...w.more]) { const [x, y, z] = t.own, u = z + DEEP / 2; t.at.set(w.dx + x * c + u * s, y, -DEEP / 2 - x * s + u * c); t.right = [c, 0, -s]; } }
    lab.touch();
  }
  stage.ticks.push((dt) => { if (!cur) return false; const d = spin.goal - spin.now; if (Math.abs(d) < 0.0015) { if (spin.now !== spin.goal) turn(spin.goal); return false; } turn(stage.reduced ? spin.goal : spin.now + d * (1 - Math.exp(-dt * 7))); return true; });
  stage.rig.turn = (dy, dp) => { const g = stage.rig.goal; spin.goal -= dy; g.pitch = Math.max(-0.3, Math.min(1.35, g.pitch + dp)); g.persp = 0.25; S.view = ''; document.querySelectorAll('#cam button').forEach((b) => b.setAttribute('aria-pressed', 'false')); stage.invalidate(); };
  function look(v, now) { S.view = v; const o = VIEW[v]; if (o) { const r = o.spin - spin.goal; spin.goal += Math.atan2(Math.sin(r), Math.cos(r)); stage.rig.goal.pitch = o.pitch; stage.rig.goal.persp = o.persp; if (now) turn(spin.goal); } document.querySelectorAll('#cam button').forEach((b) => b.setAttribute('aria-pressed', String(b.dataset.v === v))); stage.rig.go(home(), now); }
  function show() {
    const n = NOTE[S.id], a = n.adds[S.add];
    cur.worlds.forEach((w, k) => { w.gone = !!a && a.kind === 'rule' && a.leaves !== k; w.dim(w.gone ? 0.13 : 1); w.sup.visible = !!a; w.more.forEach((t, i) => { t.alpha = i === S.add ? (w.gone ? 0.4 : 1) : 0; }); });
    lab.touch();
    fill();
  }
  function select(id, now) {
    if (cur) cur.worlds.forEach((w) => w.show(false));
    S.id = id; S.add = -1;
    cur = made[id] || (made[id] = build(id));
    cur.worlds.forEach((w) => w.show(true));
    turn(spin.now);
    show();
    look(S.view, now);
    document.querySelectorAll('#ex button').forEach((b) => b.setAttribute('aria-pressed', String(b.dataset.id === id)));
    if (drawer.isOpen) panel();
    if (!A.$('#twin').hidden) table();
    if (!still) { try { history.replaceState(null, '', location.pathname + location.search + '#' + id); } catch (e) { /* file pages may refuse */ } }
    A.say(`${A.OBL[id].name}. ${NOTE[id].title}. ${NOTE[id].lead}`);
  }
  function choose(i) { S.add = S.add === i ? -1 : i; show(); stage.rig.go(home()); const a = NOTE[S.id].adds[S.add]; A.say(a ? `${a.name}. ${effect(a)}` : 'No addition.'); }
  const effect = (a) => (a.kind === 'reading' ? 'A reading. The two faces now differ.' : `A rule. It leaves only the world \u201c${NOTE[S.id].worlds[a.leaves][0]}\u201d.`);

  /* ---------------------------------------------------------------- the console: what both show, what differs, what tells them apart */
  const HALF = [`<svg width="22" height="22" viewBox="-12 -12 24 24" aria-hidden="true"><path d="M3.4 -8.6a8.6 8.6 0 0 0 0 17.2z" fill="var(--countermodel)"/></svg>`, `<svg width="22" height="22" viewBox="-12 -12 24 24" aria-hidden="true"><path d="M-3.4 -7.9a7.9 7.9 0 0 1 0 15.8z" fill="none" stroke="var(--countermodel)" stroke-width="1.5" stroke-linejoin="round"/></svg>`];
  const role = (a) => (a.node ? by.get(a.node).status : a.role);
  function fill() {
    const id = S.id, n = NOTE[id], f = X.pairs[id].face;
    con.replaceChildren(
      h('div', {}, h('h3', {}, 'The face: the same in both'), h('table', { class: 'face' }, h('caption', { class: 'vh' }, f.title), HEADS[id] ? h('thead', {}, h('tr', {}, HEADS[id].map((t) => h('td', { style: 'color:var(--ink-3)' }, t)))) : null, h('tbody', {}, f.rows.map((r) => h('tr', {}, r.map((t) => h('td', {}, t)))))), h('p', { class: 'note', style: 'margin-top:5px' }, f.foot + '.')),
      h('div', {}, h('h3', {}, `The fact: ${n.ask}`), n.worlds.map(([a, b], k) => h('div', { class: 'wd' + (cur.worlds[k].gone ? ' out' : '') }, h('span', { html: HALF[k] }), h('span', {}, h('b', {}, a + '. '), b, cur.worlds[k].gone ? ' Left out by the rule.' : ''))), h('p', { class: 'note' }, n.lead)),
      h('div', {}, h('h3', {}, 'What would tell them apart. Each is supplied. Nothing forces it.'), h('div', { class: 'ad' }, n.adds.map((a, i) => [
        h('button', { 'aria-pressed': String(S.add === i), onclick: () => choose(i) }, h('span', { html: A.glyphSVG(role(a), a.node ? by.get(a.node).recheck : 'none', 21) }), h('span', {}, a.name), h('small', {}, a.kind)),
        S.add === i ? h('div', { class: 'tx' }, h('b', {}, effect(a) + ' '), a.text, ' ', h('b', {}, 'The least? '), a.least, ' ', a.cites.map((c) => h('button', { class: 'disclose', style: 'display:inline;border:0;background:none;padding:0 4px 0 0;box-shadow:none', onclick: () => record(c) }, c))) : null]))));
  }
  const record = (c) => { const r = D.claims.records[c]; if (r) drawer.open([h('h2', {}, 'Record ' + c)], [A.recordCard(r, { open: true }), A.section('Back', h('button', { class: 'btn', onclick: panel }, 'What it shows'))]); };

  /* ---------------------------------------------------------------- panel and table */
  function panel() {
    const id = S.id, n = NOTE[id], p = X.pairs[id];
    drawer.open([h('div', { class: 'chips' }, h('span', { class: 'chip' }, h('span', { html: A.glyphSVG('countermodel', 'none', 16) }), 'Countermodel'), h('span', { class: 'chip q' }, `${id} ${A.OBL[id].name}`)), h('h2', { style: 'margin-top:8px' }, n.title)], [
      h('p', { class: 'lead2' }, n.lead),
      A.section('On these terms', h('ul', { class: 'free', style: 'color:var(--ink)' }, n.conditions.map((t) => h('li', {}, t)))),
      A.section('How sharp, in the words of the audit', h('p', { class: 'full' }, A.inline(p.sharp.text)), h('p', { class: 'src mono', style: 'font-size:11px;color:var(--ink-2)' }, p.sharp.at)),
      A.section('Claims it shows', A.claimLinks(n.claims)),
      id === 'O4' ? A.section('More orders', h('a', { href: 'shares.html' }, 'See what five orders do to the shares')) : null,
      A.section('Additions in the graph', A.claimLinks([...new Set(n.adds.map((a) => a.node).filter(Boolean))])),
      A.section('Free in this drawing: it carries no fact', h('ul', { class: 'free' }, n.free.map((t) => h('li', {}, t)))),
      ...n.claims.map((i) => A.changes(i, `Changed later: \u201c${by.get(i).short}\u201d`)),
      A.section('Computed again for this picture', h('p', { class: 'note' }, n.recomputed + ' This checks the picture. It does not raise the evidence role of any claim.')),
      A.section('Records: the exact words', [...n.cites, ...n.adds.flatMap((a) => a.cites)].filter((c, i, l) => l.indexOf(c) === i).map((i) => (D.claims.records[i] ? A.recordCard(D.claims.records[i]) : null)))]);
    A.$('#info').setAttribute('aria-pressed', 'true');
  }
  function table() {
    const t = A.$('#twin');
    t.replaceChildren(h('table', { class: 't' }, h('caption', {}, 'The four pairs of worlds as text. Each pair has one face and two facts.'), h('thead', {}, h('tr', {}, ['Obligation', 'The face, equal in both worlds', 'First world', 'Second world', 'Additions that tell them apart (supplied)'].map((x) => h('th', { scope: 'col' }, x)))),
      h('tbody', {}, IDS.map((id) => { const n = NOTE[id], f = X.pairs[id].face; return h('tr', { 'data-row': id }, h('td', {}, h('button', { onclick: () => { A.$('#table').click(); select(id); } }, `${id} ${A.OBL[id].name}`), h('div', {}, n.ask)), h('td', {}, h('b', {}, f.title + ': '), f.rows.map((r) => r.filter(Boolean).join(' ')).join('; ') + '. ' + f.foot + '.'), ...n.worlds.map(([a, b]) => h('td', {}, h('b', {}, a + '. '), b)), h('td', {}, n.adds.map((a) => h('p', { style: 'margin:0 0 6px' }, h('b', { style: 'font-weight:600' }, `${a.name} (${a.kind}). `), a.text, ' The least? ', a.least)))); }))));
  }

  /* ---------------------------------------------------------------- pointing and controls */
  const TIP = (t) => ({ h: t.name.charAt(0).toUpperCase() + t.name.slice(1), m: [NOTE[S.id].worlds[t.k][0], Array.isArray(t.tag) ? '' : t.tag].filter(Boolean).join(': ') });
  const pickAt = (x, y) => { for (const w of cur.worlds) { if (w.gone) continue; const t = w.pick.at(x, y); if (t) return t; } return null; };
  let busy = false;
  stage.canvas.addEventListener('pointermove', (e) => { if (stage.rig.dragging) { A.tip.hide(); return; } if (busy) return; busy = true; requestAnimationFrame(() => { busy = false; const b = stage.canvas.getBoundingClientRect(), t = pickAt(e.clientX - b.left, e.clientY - b.top); if (t) A.tip.show(e.clientX, e.clientY, TIP(t)); else A.tip.hide(); }); });
  stage.canvas.addEventListener('pointerleave', () => A.tip.hide());
  stage.rig.home = home;
  stage.onresize = () => { if (cur) stage.rig.go(home(), true); };
  A.$('#ex').append(...IDS.map((i) => h('button', { 'data-id': i, onclick: () => select(i) }, `${i} ${A.OBL[i].name}`)));
  A.$('#cam').addEventListener('click', (e) => { const b = e.target.closest('button'); if (b) look(b.dataset.v); });
  A.$('#info').addEventListener('click', () => (drawer.isOpen ? drawer.close() : panel()));
  A.$('#table').addEventListener('click', (e) => { const t = A.$('#twin'); t.hidden = !t.hidden; e.target.setAttribute('aria-pressed', String(!t.hidden)); if (!t.hidden) table(); });
  addEventListener('keydown', (e) => { if (e.target.closest && e.target.closest('input,dialog')) return; const i = +e.key; if (i >= 1 && i <= 4) select(IDS[i - 1]); const v = { f: 'face', t: 'turned', b: 'behind' }[e.key]; if (v) look(v); });
  addEventListener('atlas-layout', () => { setTimeout(() => stage.resize(), 30); setTimeout(() => stage.resize(), 240); });
  function theme() { const dark = A.theme() === 'dark'; stage.theme(false, dark ? '#565656' : '#d2d2d2'); floor.material.opacity = dark ? 0.42 : 0.26; for (const t of lab.items) if (!t.fixed) t.color.set(A.css('--ink')); stage.aim(V(-0.35, 1.2, 0.95), 260, V(0, 0, -DEEP / 2)); lab.touch(); }
  addEventListener('atlas-theme', theme);
  theme();
  if (still) { A.$('#hint').hidden = true; con.style.display = 'none'; }
  const first = (/#(O[1-4])/.exec(location.hash) || [])[1] || q.get('o') || 'O2';
  select(first, true);
  theme();
  if (!still && innerWidth > 1250) panel();
  window.atlasCounts = () => ({ pairs: IDS.length, inside: Object.fromEntries(Object.entries(made).map(([k, v]) => [k, v.worlds.map((w) => w.inside)])), stats: stage.stats() });
  window.atlasReady = Promise.all([document.fonts.ready, lab.ready]).then(() => true);
  window.atlasView = { S, select, choose, look, turn: (a) => { spin.goal = a; turn(a); }, made, stage, lab, spin, SIDE, box: [W, H, DEEP], cur: () => cur, T3: () => ({ stage }) };
})();
