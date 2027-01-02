/* Shares. Agent-written. Data: data/shares.js, exact integers from tools/shares.py. Four shares are a place in a tetrahedron. Each run is a line of
   places, one after the other as things are made. What decides the order of the acts is supplied in every case. There is no clock: a run is
   followed by the number of things. */
(function () {
  'use strict';
  const A = window.Atlas, D = window.ATLAS, X = D.shares, NOTE = X.notes, CASES = A.SHARE_CASES, SETS = A.SHARE_SETS, h = A.h, K = window.Kit, T = K.THREE, V = (x, y, z) => new T.Vector3(x, y, z), UP = V(0, 1, 0);
  const q = new URLSearchParams(location.search), still = q.get('still') === '1', by = new Map(D.claims.nodes.map((n) => [n.id, n]));
  const S = { id: 'all', set: 'all', run: -1, at: Infinity, view: 'angle', control: false, chart: 'shares', own: [4, 3, 2, 1], ask: false }, GAP = 182, TONES = ['grey', 'derived', 'countermodel', 'price', 'supplied', 'join'], PALE = 0.15;
  const role = (id) => (NOTE[id].claim ? by.get(NOTE[id].claim).status : NOTE[id].role), dxOf = (id) => (still ? { rounds: -190, single: 0, levels: 190 }[id] : (CASES.indexOf(id) - 2) * GAP);
  A.bar('shares', { key: () => A.openKey(['contract:shares', 'roles', 'evidence', 'words'], h('p', { class: 'note' }, 'Two questions are put to every thing: is it other to A, is it other to B? The four shares of the answers add up to one. So they are one point in a tetrahedron. Each corner means that all things give that answer. The closer to a corner, the more things give it.')) });
  A.$('#sub').textContent = `Every act makes a new thing, so each meaning has a share of all things. Does something fix the shares? That is O4. The order of the acts moves them, and every order is supplied. ${A.builtFrom()}.`;

  /* ---------------------------------------------------------------- stage */
  const host = A.$('#stage'), stage = new K.Stage(host, { label: 'Tetrahedra with lines inside, one for each order of acts. The charts, the text and the table below hold the same facts. Arrow keys turn, shift and arrow keys move, plus and minus zoom, zero shows all.', shadowSize: 2048 });
  const mat = K.solids.dimmable(stage, { table: TONES.map(() => [[0.5, 0.5, 0.5], 0, 0.5]) }), lab = new K.Labels(stage, D.msdf, 120), tone = (r) => TONES.indexOf(r === 'simulated' ? 'grey' : r), toY = (d) => new T.Quaternion().setFromUnitVectors(UP, d.clone().normalize());
  const floor = new T.Mesh(new T.PlaneGeometry(1, 1).rotateX(-Math.PI / 2), new T.ShadowMaterial({ opacity: 0.2 }));
  floor.receiveShadow = true; floor.position.y = -47; floor.scale.set(4000, 1, 4000);
  stage.scene.add(floor);
  stage.radius = 1100;
  const spin = { now: 0, goal: 0 }, at3 = (p) => V(...A.sharePlace(p)), EQ = at3(A.EQUAL), CORNER = [0, 1, 2, 3].map((a) => at3([0, 1, 2, 3].map((b) => +(a === b))));
  const along = (c, i, a, b, w) => { const d = b.clone().sub(a), l = d.length(), k = w || 1; if (l < 1e-5) c.put(i, a.x, a.y, a.z, V(k, 1e-5, k)); else c.put(i, (a.x + b.x) / 2, (a.y + b.y) / 2, (a.z + b.z) / 2, V(k, l, k), toY(d)); };
  /* what is pale casts no shadow: a shadow under a line says that the line is there */
  const depth = new T.MeshDepthMaterial({ depthPacking: T.RGBADepthPacking });
  depth.onBeforeCompile = (s) => { s.vertexShader = 'attribute float dim;varying float vDim;\n' + s.vertexShader.replace('#include <begin_vertex>', '#include <begin_vertex>\nvDim=dim;'); s.fragmentShader = 'varying float vDim;\n' + s.fragmentShader.replace('void main() {', 'void main() {\nif(vDim<=.6)discard;'); };
  const ball = (r, n) => K.solids.part(new T.SphereGeometry(r, n || 20, Math.round((n || 20) * 0.7)), 0), rod = (r) => K.solids.part(new T.CylinderGeometry(r, r, 1, 8, 1, true), 0);

  /* one tetrahedron with the runs of one case. It turns about its own upright axis, so none hides another */
  function build(key) {
    const [id, set] = key.split('/'), runs = A.shareRuns(id, set), group = new T.Group(), pick = new K.Picker(stage), labels = [], steps = !!runs[0].steps, r0 = steps ? 0.2 : id === 'levels' ? 0.62 : 0.72;
    group.position.x = dxOf(id); stage.scene.add(group);
    const crowd = (g, n) => { const c = new K.solids.Crowd(stage, g, mat, Math.max(1, n)); c.mesh.castShadow = true; c.mesh.receiveShadow = false; c.mesh.customDepthMaterial = depth; group.add(c.mesh); if (c.ghost) group.add(c.ghost); return c; };
    const frame = crowd(rod(0.5), 6), dots = crowd(ball(1.5), 4), ring = crowd(K.solids.part(new T.TorusGeometry(5.6, 0.34, 10, 48), 0), 3);
    let e = 0;
    for (let a = 0; a < 4; a++) { dots.put(a, CORNER[a].x, CORNER[a].y, CORNER[a].z, 1); for (let b = 0; b < a; b++) along(frame, e++, CORNER[a], CORNER[b]); }
    [V(0, 0, 1), V(1, 0, 0), V(0, 1, 0)].forEach((n, i) => ring.put(i, EQ.x, EQ.y, EQ.z, 1, new T.Quaternion().setFromUnitVectors(V(0, 0, 1), n)));
    const list = id === 'single' ? [...runs, { ...A.shareAsk(S.own), own: true }] : runs, seg = [], pts = [];
    list.forEach((r, k) => r.path.forEach((p, j) => { pts.push({ k, j, p, v: at3(p) }); if (j) seg.push({ k, j, a: at3(r.path[j - 1]), b: at3(p), d0: r.path[j - 1][4], d1: p[4], w: (r.part && !r.stops) || r.thin ? 0.42 : 1 }); }));
    const rods = crowd(rod(r0), seg.length + list.length), joints = crowd(ball(steps ? 1.25 : r0, steps ? 10 : 8), pts.length), beads = crowd(ball(still ? 2.6 : 2.3, 22), list.length);
    seg.forEach((s, i) => { along(rods, i, s.a, s.b, s.w); rods.paint(i, tone(steps ? 'join' : list[s.k].role)); });
    /* the ends of the rounds on a walk: there the result for complete rounds holds */
    const ends = id === 'levels' ? A.roundEnds(list) : [], stops = ends.length ? crowd(ball(still ? 2.4 : 2), ends.length) : null;
    ends.forEach((p, i) => { const v = at3(p); stops.put(i, v.x, v.y, v.z, 1); stops.paint(i, tone(A.ROUND_ROLE)); });
    list.forEach((r, k) => { rods.put(seg.length + k, 0, 0, 0, 1e-4); rods.paint(seg.length + k, tone(r.role)); beads.paint(k, tone(r.role)); });
    pts.forEach((p, i) => { joints.put(i, p.v.x, p.v.y, p.v.z, list[p.k].steps && !steps ? 1.7 : (list[p.k].part && !list[p.k].stops) || list[p.k].thin ? 0.42 : 1); joints.paint(i, tone(list[p.k].role)); });
    /* 1,000 simulated runs: one grey ball for each, at the last counted moment before the number of things that the slider says */
    const cloud = id === 'lot' ? crowd(ball(still ? 1 : 0.85, 6), X.lots.runs.length) : null;
    if (cloud) { cloud.mesh.castShadow = false; X.lots.runs.forEach((_, i) => cloud.paint(i, tone('grey'))); }
    let marks = null;
    if (id === 'single') { marks = crowd(K.solids.GLYPH.supplied(), list.length); list.forEach((r, k) => { const v = at3(r.target); marks.put(k, v.x, v.y, v.z, 4.4); marks.paint(k, tone('supplied')); }); }
    pick.add(rods.mesh, [...seg.map((s) => ({ k: s.k, j: s.j })), ...list.map(() => null)], steps ? 1 : 1.6);
    pick.add(joints.mesh, pts.map((p) => ({ k: p.k, j: p.j, dot: true })), steps ? 1.5 : 2.2);
    pick.add(beads.mesh, list.map((_, k) => ({ k, bead: true })), 1.2);
    if (marks) pick.add(marks.mesh, list.map((_, k) => ({ k, mark: true })), 1);
    /* words: the corners, the point of equal shares, and in the overview the name of the order */
    const word = (text, v, o) => { const t = lab.add({ text, at: [0, 0, 0], size: 12.5, align: 'center', color: A.css('--' + (o.token || 'ink-2')), token: 'ink-2', ...o }); t.own = v; labels.push(t); return t; };
    const names = ['neither', 'only B', 'only A', 'both'].map((t, a) => { const w = word(t, CORNER[a].clone().multiplyScalar(1.05).add(V(0, a ? -5 : 4, 0)), {}); w.corner = a > 0; w.back = a === 3; return w; });
    const equal = word('equal', EQ.clone().add(V(0, -12, 0)), { token: 'ink', size: 12.5, pill: true }), cap = word(null, V(0, 128, 0), { lines: [NOTE[id].nav + ':', NOTE[id].short], token: 'ink', size: 15, pill: false });
    return { key, id, set, runs: list, group, pick, seg, pts, rods, joints, beads, stops, marks, cloud, mark: -1, frame, dots, ring, labels, names, equal, cap, steps, cut: list.map(() => -1),
      show(on) { this.on = on; for (const c of [rods, joints, beads, stops, marks, cloud, frame, dots, ring]) if (c) c.show(on); for (const t of labels) t.alpha = on ? 1 : 0; lab.touch(); },
      /* draw each run up to the chosen number of things, and the rest pale */
      update(at, focus) {
        const on = (k) => { const r = list[k]; if (r.own && !S.ask) return 0; if (r.control && !S.control) return focus === k ? 1 : 0; if (S.control && (id === 'rounds' || id === 'rule')) return r.control ? 1 : PALE * 0.5; return focus < 0 || focus === k ? 1 : PALE * 0.55; };
        const state = list.map((r) => A.shareAt(r, at)), here = state.map((p) => at3(p));
        if (cloud) { const m = A.lotMark(Math.min(at, 99)); if (m !== this.mark) { this.mark = m; X.lots.runs.forEach((_, i) => { const v = at3(A.lotShares(i, m)); cloud.put(i, v.x, v.y, v.z, 1); }); } X.lots.runs.forEach((_, i) => cloud.fade(i, focus < 0 ? 1 : PALE)); }
        seg.forEach((s, i) => {
          const a = on(s.k);
          if (this.cut[s.k] === i) { along(rods, i, s.a, s.b, s.w); this.cut[s.k] = -1; }
          if (!a) { rods.fade(i, 0); return; }
          if (s.d1 <= at || a < 1) rods.fade(i, s.d1 <= at ? a : a * 0.5); else if (s.d0 >= at || steps) rods.fade(i, PALE); else { along(rods, i, s.a, here[s.k], s.w); rods.fade(i, 1); this.cut[s.k] = i; }
        });
        list.forEach((r, k) => { const i = seg.length + k, c = this.cut[k], a = on(k); if (c >= 0) along(rods, i, here[k], seg[c].b, seg[c].w); rods.fade(i, c >= 0 && a ? PALE : 0); const P = r.path, inside = !r.part || (at > P[0][4] && at <= P[P.length - 1][4]) || (at >= P[P.length - 1][4] && k === list.length - 1); beads.put(k, here[k].x, here[k].y, here[k].z, 1); beads.fade(k, inside ? a : 0); if (marks) marks.fade(k, a < 1 ? 0 : 1); });
        ends.forEach((p, i) => stops.fade(i, p[4] > at + 1e-9 ? PALE : focus < 0 || focus === i ? 1 : PALE));
        pts.forEach((p, i) => { const a = on(p.k); joints.fade(i, !a ? 0 : p.p[4] <= at + 1e-9 ? a : a < 1 ? a * 0.5 : PALE); });
        stage.invalidate();
      },
      /* put another run in the place of one that is there: used for a target of your own */
      swap(k, r) { list[k] = r; seg.forEach((s, i) => { if (s.k === k) { s.a = at3(r.path[s.j - 1]); s.b = at3(r.path[s.j]); s.d0 = r.path[s.j - 1][4]; s.d1 = r.path[s.j][4]; along(rods, i, s.a, s.b); } }); pts.forEach((p, i) => { if (p.k === k) { p.p = r.path[p.j]; p.v = at3(p.p); joints.put(i, p.v.x, p.v.y, p.v.z, 1); } }); const v = at3(r.target); marks.put(k, v.x, v.y, v.z, 4.4); } };
  }

  /* ---------------------------------------------------------------- state */
  const made = {}, get = (key) => made[key] || (made[key] = build(key)), drawer = A.drawer(A.$('#drawer'), () => A.$('#info').setAttribute('aria-pressed', 'false')), con = A.$('#console'), num = A.$('#num'), out = A.$('#out');
  const keyOf = (id) => (id === 'levels' ? 'levels/' + S.set : id), shown = () => (S.id === 'all' ? (still ? ['rounds', 'single', 'levels'] : CASES) : [S.id]).map((i) => get(keyOf(i))), cur = () => get(keyOf(S.id));
  const VIEW = { angle: { spin: -0.42, pitch: 0.2, persp: 0.45 }, front: { spin: 0, pitch: 0, persp: 0 }, top: { spin: 0, pitch: Math.PI / 2, persp: 0 } };
  const box = () => { const ids = shown().map((c) => dxOf(c.id)), top = S.id === 'all' ? 136 : 112; return new T.Box3(V(Math.min(...ids) - 94, -46, -97), V(Math.max(...ids) + 94, top, 97)); };
  const home = () => stage.rig.frame(box(), { yaw: 0, pitch: stage.rig.goal.pitch, persp: stage.rig.goal.persp }, S.id === 'all' ? 1.02 : Math.max(1.04, 1 / (1 - 78 / Math.max(300, stage.w)))); // room for the names at the corners
  function turn(a) {
    spin.now = a;
    const c = Math.cos(a), s = Math.sin(a);
    for (const m of Object.values(made)) { m.group.rotation.y = a; for (const t of m.labels) { const v = t.own; t.at.set(m.group.position.x + v.x * c + v.z * s, v.y, -v.x * s + v.z * c); if (t.corner) { const e = (v.x * c + v.z * s) / 90; /* side by side there is little room at the right: the name stands above its corner */ t.off = S.id !== 'all' ? [e * 24, 0] : t.back ? [e * 24 - 24, 3] : e > 0 ? [e * 24 - 9, 10] : [e * 24, 0]; } } }
    lab.touch();
  }
  /* straight from above the corner ‘neither’ lies over the point of equal shares, and a slanting shadow would only confuse */
  let high = null;
  stage.ticks.push(() => { const up = stage.rig.cur.pitch > 1.1; if (up !== high) { high = up; floor.visible = !up; for (const m of Object.values(made)) { m.equal.off = up ? [46, 0] : [0, 0]; if (m.on && S.id !== 'all') m.names[0].alpha = up ? 0 : 1; } lab.touch(); } return false; });
  stage.ticks.push((dt) => { const d = spin.goal - spin.now; if (Math.abs(d) < 0.0015) { if (spin.now !== spin.goal) turn(spin.goal); return false; } turn(stage.reduced ? spin.goal : spin.now + d * (1 - Math.exp(-dt * 7))); return true; });
  const press = (sel, f) => document.querySelectorAll(sel + ' button').forEach((b) => b.setAttribute('aria-pressed', String(f(b))));
  stage.rig.turn = (dy, dp) => { const g = stage.rig.goal; spin.goal -= dy; g.pitch = Math.max(-1.2, Math.min(Math.PI / 2, g.pitch + dp)); g.persp = 0.45; S.view = ''; press('#cam', () => false); stage.invalidate(); };
  function look(v, now) { S.view = v; const o = VIEW[v]; if (o) { const r = o.spin - spin.goal; spin.goal += Math.atan2(Math.sin(r), Math.cos(r)); stage.rig.goal.pitch = o.pitch; stage.rig.goal.persp = o.persp; if (now) turn(spin.goal); } press('#cam', (b) => b.dataset.v === v); stage.rig.go(home(), now); }

  function select(id, now) {
    S.id = id; S.run = -1; S.at = Infinity; S.control = false; S.chart = id === 'rule' ? 'look' : 'shares'; S.ask = false;
    const on = shown();
    for (const m of Object.values(made)) m.show(on.includes(m));
    high = null;
    for (const m of on) { m.cap.alpha = id === 'all' ? 1 : 0; m.equal.alpha = id === 'all' ? 0 : 1; m.names.forEach((t) => { t.alpha = id !== 'all' || m === on[0] ? 1 : 0; }); }
    A.$('.work').classList.toggle('split', id !== 'all');
    num.value = 1000;
    turn(spin.now);
    redraw();
    fill();
    look(S.view || 'angle', now);
    press('#ex', (b) => b.dataset.id === id);
    A.$('#scrub').hidden = id === 'all' || still;
    A.$('#hint').textContent = id === 'all' ? 'Each corner: all things give one answer. Is it other to A? Is it other to B? Drag to turn' : 'Drag to turn, shift-drag to move, scroll to zoom. Click a line to follow it alone';
    if (drawer.isOpen) panel();
    if (!A.$('#twin').hidden) table();
    if (!still) { try { history.replaceState(null, '', location.pathname + location.search + (id === 'all' ? '' : '#' + keyOf(id))); } catch (e) { /* file pages may refuse */ } }
    setTimeout(() => stage.resize(), 30);
    A.say(id === 'all' ? 'Five pictures, side by side.' : `${NOTE[id].title}. ${NOTE[id].lead}`);
  }
  const redraw = () => { for (const m of shown()) m.update(S.at, S.run); };
  function useSet(s) { S.set = s; const a = S.at; select('levels'); if (a !== Infinity) scrub(num.value); }
  function follow(k) { S.run = S.run === k ? -1 : k; redraw(); chart(); said(); A.say(S.run < 0 ? 'All runs.' : cur().runs[k].name); }

  /* the slider: the number of things, by its digits. Equal steps of the slider double the digits equally often, as in the charts */
  const LX = (d) => Math.log2(Math.max(0.6, d)), visible = () => cur().runs.filter((r) => !r.own || S.ask);
  function scrub(v) { num.value = v; const [a, b] = A.shareSpan(visible()); S.at = +v >= 1000 ? Infinity : 2 ** (LX(a) + ((LX(b) - LX(a)) * v) / 1000); redraw(); chart(); said(); }
  function said() {
    const r = S.run >= 0 ? cur().runs[S.run] : S.id === 'levels' ? cur().runs.find((t) => S.at <= t.path[t.path.length - 1][4]) || cur().runs[cur().runs.length - 1] : null, all = S.at === Infinity;
    out.textContent = all ? 'all that were computed' : `about ${A.things(S.at)}${r && r.part ? ', round ' + r.level : ''}`;
    num.setAttribute('aria-valuetext', out.textContent);
  }
  num.addEventListener('input', () => scrub(num.value));

  /* ---------------------------------------------------------------- the console */
  const css = (n) => A.css('--' + n), glyph = (r, s) => h('span', { html: r === 'simulated' ? `<svg width="${s || 18}" height="${s || 18}" viewBox="0 0 18 18"><circle cx="9" cy="9" r="4" fill="var(--ink-3)"/></svg>` : A.glyphSVG(r, 'none', s || 18), 'aria-hidden': 'true' });
  let box2 = null;
  const lotSays = () => { const v = A.lotLevels[A.lotLevels.length - 1][0].map((x) => (100 * x).toFixed(1)); return `After ${A.fmt(X.lots.acts[X.lots.acts.length - 1])} acts the middle half of the ${A.fmt(X.lots.runs.length)} runs has between ${v[1]}% and ${v[3]}% that are other to neither, and the middle nine tenths between ${v[0]}% and ${v[4]}%. Equal is ${(100 * A.EQUAL[0]).toFixed(0)}%.`; };
  /* the scale is double-logarithmic, and the text says so */
  const axes = () => (S.chart === 'look' ? 'Across: the round. Up: the largest group, as a part of all things. Filled: exact. Outlined: at least this large.' : 'Across: the number of things. Equal steps double the number of its digits. Up: the share of all things that give this answer.' + ({ rounds: ' Each dot is a completed round, and the grey lines only join them.', rule: ' Thick line: by shapes. Thin line: by a line.', lot: ' {Dark} band: the middle half of the runs. {Pale} band: the middle nine tenths. Line between: the middle run. Thin lines: three runs.' }[S.id] || ''));
  function chart() {
    if (!box2 || S.id === 'all') return;
    const w = Math.max(400, box2.clientWidth || 640), look2 = S.chart === 'look', wide = w > 900, H = wide ? 196 : look2 ? 330 : 372, runs = cur().runs.filter((r) => (!r.own || S.ask) && (!r.control || S.control)), f = S.run >= 0 ? runs.indexOf(cur().runs[S.run]) : S.ask ? runs.length - 1 : S.control ? runs.findIndex((r) => r.control) : -1;
    const svg = look2 ? A.lookChart({ w, h: H, col: css, size: 11.5, cols: wide ? 6 : 3 }) : A.shareCharts(runs, { w, h: H, col: css, at: S.at === Infinity ? null : S.at, focus: f, size: 11.5, cols: wide ? 4 : 2, gap: 24, bands: S.id === 'lot' });
    box2.innerHTML = `<svg viewBox="0 0 ${w} ${H}" role="img" aria-label="${A.esc(look2 ? NOTE.rule.look.text : 'The share of each of the four answers against the number of things. The table holds the numbers.')}">${svg}</svg>`;
  }
  function fill() {
    const id = S.id;
    con.className = 'console' + (id === 'all' ? ' all' : '');
    if (id === 'all') { box2 = null; con.replaceChildren(...CASES.map((c) => h('button', { class: 'card', onclick: () => select(c) }, h('b', {}, glyph(role(c)), NOTE[c].nav, h('small', { style: 'font-weight:400;color:var(--ink-2);font-size:12px' }, A.shareN(c))), h('span', {}, NOTE[c].title + '.'), h('span', { class: 'by' }, glyph('supplied', 16), h('span', {}, NOTE[c].order))))); return; }
    const n = NOTE[id], opt = h('div', { class: 'opt' }), drop = () => h('button', { class: 'btn', id: 'drop', 'aria-pressed': 'false', onclick: () => { S.control = !S.control; S.run = -1; if (id === 'rule') { S.chart = S.control ? 'shares' : S.chart; press('#which', (b) => b.dataset.k === S.chart); A.$('#lk').hidden = S.chart !== 'look'; A.$('#ax').replaceChildren(h('span', {}, axes())); } A.$('#drop').setAttribute('aria-pressed', String(S.control)); A.$('#ct').hidden = !S.control; redraw(); chart(); A.say(S.control ? n.control.text : 'All runs.'); } }, n.control.name);
    box2 = h('div', { class: 'chart' });
    if (id === 'levels') opt.append(h('span', {}, 'The set to walk through'), h('div', { class: 'seg', id: 'sets', role: 'group', 'aria-label': 'Set of limits' }, SETS.map((s) => h('button', { 'data-s': s, 'aria-pressed': String(s === S.set), onclick: () => useSet(s) }, n.sets[s].name))));
    if (id === 'rule') opt.append(h('div', { class: 'seg', id: 'which', role: 'group', 'aria-label': 'Chart' }, [['shares', 'The shares'], ['look', n.look.title]].map(([k, t]) => h('button', { 'data-k': k, 'aria-pressed': String(S.chart === k), onclick: () => { S.chart = k; press('#which', (b) => b.dataset.k === k); A.$('#lk').hidden = k !== 'look'; A.$('#ax').replaceChildren(h('span', {}, axes())); chart(); } }, t))));
    if (n.control) opt.append(drop());
    if (id === 'single') {
      const ask = h('div', { class: 'ask', hidden: true, id: 'ask' }, A.ANSWERS.map((t, a) => h('label', {}, t, h('input', { type: 'range', min: 0, max: 10, step: 1, value: S.own[a], 'data-a': a, oninput: (e) => { const o = S.own.slice(); o[a] = +e.target.value; if (!o.some(Boolean)) { e.target.value = 1; o[a] = 1; } S.own = o; own(); } }))));
      opt.append(h('button', { class: 'btn', id: 'mine', 'aria-pressed': 'false', onclick: () => { S.ask = !S.ask; S.run = S.ask ? X.single.length : -1; A.$('#mine').setAttribute('aria-pressed', String(S.ask)); A.$('#ask').hidden = !S.ask; A.$('#got').hidden = !S.ask; own(); } }, 'Ask for shares of your own'), ask);
    }
    con.replaceChildren(
      h('div', {}, h('h3', {}, 'What decides the order? It is supplied.'), h('div', { class: 'who' }, glyph('supplied', 18), h('span', {}, n.order)), h('h3', {}, `What comes out: ${A.shareN(id)}`), h('div', { class: 'who', style: 'color:var(--ink)' }, glyph(role(id), 18), h('span', {}, h('b', { style: 'font-weight:620' }, n.title + '. '), n.lead)),
        id === 'levels' ? h('p', { class: 'note', id: 'st' }, n.sets[S.set].text) : null, n.control ? h('p', { class: 'note', id: 'ct', hidden: true }, n.control.text + (id === 'rule' ? ` In the last round drawn it is ${(100 * X.otherwise.low[X.otherwise.low.length - 2]).toFixed(1)}% of even.` : '')) : null, id === 'lot' ? h('p', { class: 'note', id: 'lt' }, lotSays()) : null, id === 'rule' ? h('p', { class: 'note', id: 'lk' }, n.look.text) : null, id === 'single' ? h('p', { class: 'note', id: 'got', hidden: true }) : null),
      h('div', {}, opt, box2, h('p', { class: 'note', id: 'ax', style: 'margin:2px 0 0' }, axes())));
    chart();
    said();
  }
  function own() {
    const m = cur(), k = X.single.length, r = { ...A.shareAsk(S.own), own: true };
    m.swap(k, r);
    redraw(); chart(); said();
    const e = r.path[r.path.length - 1];
    A.$('#got').textContent = `You ask for ${r.target.map((v, a) => `${A.pct(v)} ${A.ANSWERS[a]}`).join(', ')}. After ${A.things(e[4])} things the shares are ${[0, 1, 2, 3].map((a) => A.pct(e[a])).join(', ')}. At each stage more pairs wait for a request than it uses.`;
  }

  /* ---------------------------------------------------------------- panel and table */
  function panel() {
    const id = S.id, O = D.twins && D.twins.pairs.O4.sharp;
    if (id === 'all') {
      drawer.open([h('div', { class: 'chips' }, h('span', { class: 'chip q' }, 'O4 Measure')), h('h2', { style: 'margin-top:8px' }, 'What the order of acts does')], [
        h('p', { class: 'lead2' }, 'A thing meets a thing that is other to it, and a new thing is there. Both makers stay. So the things grow in number, and so does the number of pairs that wait. The comparison says which pairs can act. It does not say which pair acts next.'),
        A.section('The five pictures', h('ul', { class: 'links' }, CASES.map((c) => h('li', {}, h('button', { class: 'disclose', onclick: () => select(c) }, glyph(role(c), 16), ' ', NOTE[c].title))))),
        A.section('The start', h('p', { class: 'note' }, 'Five things: two pairs that are other, and a fifth that is other to one of each pair. Their sums give 15 meanings. The framework lane uses the same start in its steps 294 to 314. The first picture has 63 more starts.')),
        O ? A.section('In the words of the audit', h('p', { class: 'full' }, A.inline(O.text)), h('p', { class: 'src mono', style: 'font-size:11px;color:var(--ink-2)' }, O.at)) : null,
        A.section('The two worlds of O4', h('a', { href: 'twins.html#O4' }, 'See them side by side')),
        A.section('Free in this drawing: it carries no fact', h('ul', { class: 'free' }, NOTE.free.map((t) => h('li', {}, t))))]);
    } else {
      const n = NOTE[id], r = role(id), L = cur().runs;
      drawer.open([h('div', { class: 'chips' }, h('span', { class: 'chip' }, glyph(r, 16), (A.ROLE[r] || { name: 'Simulated: it has no evidence role' }).name), h('span', { class: 'chip q' }, 'O4 Measure')), h('h2', { style: 'margin-top:8px' }, n.title)], [
        h('p', { class: 'lead2' }, n.lead),
        n.result ? h('p', {}, h('a', { href: 'results.html#' + n.result }, 'The exact statement, with its proof')) : null,
        A.section('Supplied: what decides the order', h('p', { class: 'full' }, n.order)),
        A.section('On these terms', h('ul', { class: 'free', style: 'color:var(--ink)' }, n.conditions.map((t) => h('li', {}, t)))),
        n.control ? A.section(n.control.name, h('p', { class: 'note' }, n.control.text)) : null,
        A.section('Follow one run', h('select', { 'aria-label': 'Follow one run', onchange: (e) => { S.run = -1; follow(+e.target.value); } }, h('option', { value: -1 }, 'all runs'), L.map((t, k) => (t.own ? null : h('option', { value: k, selected: S.run === k }, t.name))))),
        n.claim ? A.section('The claim it shows', A.claimLinks([n.claim, ...n.premises])) : A.section('The claim it shows', h('p', { class: 'note' }, r === 'simulated' ? 'None. A simulation proves nothing. That all meanings end equally frequent is argued on paper in the framework lane, with its algebra in Lean; the first record below says so.' : 'It has no place of its own in the claim graph. The record below carries it, as a countermodel.')),
        n.claim ? A.changes(n.claim, 'Changed later') : null,
        A.section('Computed again for this picture', h('p', { class: 'note' }, n.recomputed + ' This checks the picture. It does not raise the evidence role of any claim.')),
        A.section('Free in this drawing: it carries no fact', h('ul', { class: 'free' }, NOTE.free.map((t) => h('li', {}, t)))),
        A.section('Records: the exact words', n.cites.map((i) => (D.claims.records[i] ? A.recordCard(D.claims.records[i]) : null)))]);
    }
    A.$('#info').setAttribute('aria-pressed', 'true');
  }
  function table() {
    const t = A.$('#twin'), ids = S.id === 'all' ? CASES : [S.id], row = (id, r) => { const a = r.path[0], z = r.path[r.path.length - 1]; return h('tr', { 'data-run': id }, h('td', {}, NOTE[id].nav), h('td', {}, r.name), h('td', {}, A.things(a[4])), ...[0, 1, 2, 3].map((k) => h('td', { class: 'n' }, A.pct(a[k]))), h('td', {}, A.things(z[4])), ...[0, 1, 2, 3].map((k) => h('td', { class: 'n' }, A.pct(z[k])))); };
    t.replaceChildren(h('table', { class: 't' }, h('caption', {}, 'Every run: the number of things and the four shares at its first and at its last state. Equal shares are 20.0%, 26.7%, 26.7% and 26.7%.'), h('thead', {}, h('tr', {}, ['Order', 'Run', 'Things at first', ...A.ANSWERS, 'Things at last', ...A.ANSWERS].map((x) => h('th', { scope: 'col' }, x)))), h('tbody', {}, ids.flatMap((id) => (id === 'levels' ? SETS.flatMap((s) => A.shareRuns(id, s).map((r) => ({ ...r, name: NOTE.levels.sets[s].name + ', ' + r.name }))) : A.shareRuns(id)).map((r) => row(id, r))))));
  }

  /* ---------------------------------------------------------------- pointing and controls */
  const pickAt = (x, y) => { for (const m of shown()) { const t = m.pick.at(x, y); if (t && m.runs[t.k] && !(m.runs[t.k].own && !S.ask) && !(m.runs[t.k].control && !S.control)) return { m, ...t }; } return null; };
  const tip = ({ m, k, j, bead, mark }) => { const r = m.runs[k], p = mark ? [...r.target, null] : bead ? A.shareAt(r, S.at) : r.path[j], n = r.steps && !bead ? `after ${j} round${j === 1 ? '' : 's'}` : ''; return { h: mark ? 'Target: ' + r.name : r.name.charAt(0).toUpperCase() + r.name.slice(1), m: [mark ? 'supplied' : [n, `${p[4] < 5.3 ? '' : 'about '}${A.things(p[4])} things`].filter(Boolean).join(', '), A.ANSWERS.map((t, a) => `${t} ${A.pct(p[a])}`).join('; ')].join('. ') }; };
  let busy = false;
  stage.canvas.addEventListener('pointermove', (e) => { if (stage.rig.dragging) { A.tip.hide(); return; } if (busy) return; busy = true; requestAnimationFrame(() => { busy = false; const b = stage.canvas.getBoundingClientRect(), t = pickAt(e.clientX - b.left, e.clientY - b.top); stage.canvas.style.cursor = t ? 'pointer' : ''; if (t) A.tip.show(e.clientX, e.clientY, tip(t)); else A.tip.hide(); }); });
  stage.canvas.addEventListener('pointerleave', () => A.tip.hide());
  stage.onclick = (x, y) => { const t = pickAt(x, y); if (S.id === 'all') { const a = t ? t.m.id : nearest(x); if (a) select(a); } else if (t) follow(t.k); else if (S.run >= 0) follow(S.run); };
  const nearest = (x) => { let b = null, d = 1e9; for (const m of shown()) { const e = Math.abs(stage.project(V(m.group.position.x, 0, 0))[0] - x); if (e < d) { d = e; b = m.id; } } return d < stage.w / 9 ? b : null; };
  stage.rig.home = home;
  stage.onresize = () => { stage.rig.go(home(), true); chart(); };
  A.$('#ex').append(h('button', { 'data-id': 'all', onclick: () => select('all') }, 'Side by side'), ...CASES.map((i) => h('button', { 'data-id': i, onclick: () => select(i) }, NOTE[i].nav)));
  A.$('#cam').addEventListener('click', (e) => { const b = e.target.closest('button'); if (b) look(b.dataset.v); });
  A.$('#info').addEventListener('click', () => (drawer.isOpen ? drawer.close() : panel()));
  A.$('#table').addEventListener('click', (e) => { const t = A.$('#twin'); t.hidden = !t.hidden; e.target.setAttribute('aria-pressed', String(!t.hidden)); if (!t.hidden) table(); });
  addEventListener('keydown', (e) => { if (e.target.closest && e.target.closest('input,select,dialog')) return; const i = +e.key; if (i >= 1 && i <= 5) select(CASES[i - 1]); if (e.key === 's') select('all'); const v = { a: 'angle', f: 'front', t: 'top' }[e.key]; if (v) look(v); });
  addEventListener('atlas-layout', () => { setTimeout(() => stage.resize(), 30); setTimeout(() => stage.resize(), 240); });
  addEventListener('resize', () => setTimeout(chart, 60));
  function theme() {
    const dark = A.theme() === 'dark', C = mat.userData.u.tC.value;
    stage.theme(dark, dark ? '#131313' : '#f4f4f4');
    TONES.forEach((t, i) => C[i].set(t === 'grey' ? css('ink-3') : t === 'join' ? css('line-2') : css(t)));
    floor.material.opacity = dark ? 0.4 : 0.16;
    for (const t of lab.items) t.color.set(css(t.token === 'ink' ? 'ink' : 'ink-2'));
    stage.aim(V(-0.35, 1.3, 0.8), S.id === 'all' ? 620 : 240, V(S.id === 'all' ? 0 : dxOf(S.id), 0, 0));
    lab.touch(); fill(); stage.invalidate();
  }
  addEventListener('atlas-theme', theme);
  if (still) { A.$('#hint').hidden = true; con.style.display = 'none'; }
  const [, hid, hset] = /^#([a-z]+)(?:\/([a-z]+))?/.exec(location.hash) || [], first = CASES.includes(hid) ? hid : q.get('o') || (innerWidth < 760 && !still ? CASES[0] : 'all');          // five solids side by side are too small on a phone
  if (SETS.includes(hset || q.get('set'))) S.set = hset || q.get('set');
  select(first, true);
  theme();
  if (CASES.includes(hid) && innerWidth > 1180 && !still) panel();                                   // who follows a link to an order wants its words and its records
  window.atlasCounts = () => ({ cases: CASES.length, runs: Object.fromEntries(Object.entries(made).map(([k, m]) => [k, m.runs.filter((r) => !r.own).length])), points: Object.fromEntries(Object.entries(made).map(([k, m]) => [k, m.pts.filter((p) => !m.runs[p.k].own).length])), stats: stage.stats() });
  window.atlasReady = Promise.all([document.fonts.ready, lab.ready]).then(() => true);
  window.atlasView = { S, select, look, turn: (a) => { spin.goal = a; turn(a); }, scrub, useSet, follow, made, get, stage, lab, spin, cur, own, T3: () => ({ stage }) };
})();
