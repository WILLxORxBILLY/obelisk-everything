/* Papers: three manuscripts of 19 December, checked by the deep pass, and one new theorem. Agent-written. Data: data/papers.js. The amount GM2 is computed
   here from its formula. Every verdict opens the words that it rests on. */
(function () {
  'use strict';
  const A = window.Atlas, D = window.ATLAS, X = D.papers, h = A.h, K = window.Kit, T = K.THREE, V = (x, y, z) => new T.Vector3(x, y, z), UP = V(0, 1, 0), css = (n) => A.css('--' + n);
  const q = new URLSearchParams(location.search), still = q.get('still') === '1', PARTS = A.PAPER_PARTS, R = 62;
  const S = { id: 'all', h: 0.05, party: -1, p: null, name: '', L: 1, rule: 'ask', state: 2, turn: 0.35, view: 'angle', u: [0, 5 / 12, 20 / 21], first: 4 / 9, rest: 0.2 };
  A.bar('papers', { key: () => A.openKey(['contract:papers', 'roles', 'evidence', 'words'], h('p', { class: 'note' }, 'GM2 is the Rényi-2 genuine multi-entropy. It measures what three parties share beyond what their pairs share. Visibility is how much of a state is left after noise: 1 is no noise, 0 is only noise.')) });
  A.$('#sub').textContent = `Three manuscripts of 19 December answer questions from published papers. The deep pass of 1 January checked them against the sources and with its own exact code. Much was known before. One new theorem came out, and this atlas extends it. ${A.builtFrom()}.`;
  const glyph = (k, s) => h('span', { html: A.glyphSVG(X.holds[k].role, X.holds[k].recheck, s || 18), 'aria-hidden': 'true' }), svg = (d, label, w) => h('div', { class: 'fig', html: `<svg viewBox="0 0 ${Math.round(d.w)} ${Math.round(d.h)}" role="img" aria-label="${A.esc(label)}" style="max-width:${w || d.w}px">${d.svg}</svg>` }), num = (v, n) => v.toFixed(n == null ? 4 : n);

  /* ---------------------------------------------------------------- stage */
  const stage = new K.Stage(A.$('#stage'), { label: 'The chosen exhibit in 3D. The panel beside it holds the same facts as text and charts. Arrow keys turn, shift and arrow keys move, plus and minus zoom, zero shows all.', shadowSize: 2048 });
  const TONES = ['ink', 'ink-3', 'line-2', 'surface', 'derived'], mat = K.solids.dimmable(stage, { table: TONES.map(() => [[0.5, 0.5, 0.5], 0, 0.5]) }), lab = new K.Labels(stage, D.msdf, 60), ball = (r, n) => K.solids.part(new T.SphereGeometry(r, n || 24, Math.round((n || 24) * 0.7)), 0), rod = (r) => K.solids.part(new T.CylinderGeometry(r, r, 1, 10, 1, true), 0);
  const floor = new T.Mesh(new T.PlaneGeometry(1, 1).rotateX(-Math.PI / 2), new T.ShadowMaterial({ opacity: 0.2 }));
  floor.receiveShadow = true; floor.scale.set(3000, 1, 3000); stage.scene.add(floor); stage.radius = 700;
  const toY = (d) => new T.Quaternion().setFromUnitVectors(UP, d.clone().normalize()), along = (c, i, a, b, w) => { const d = b.clone().sub(a), l = Math.max(1e-5, d.length()), k = w || 1; c.put(i, (a.x + b.x) / 2, (a.y + b.y) / 2, (a.z + b.z) / 2, V(k, l, k), l > 1e-4 ? toY(d) : undefined); };
  const crowd = (g, n, shadow) => { const c = new K.solids.Crowd(stage, g, mat, Math.max(1, n)); c.mesh.castShadow = shadow !== false; c.mesh.receiveShadow = false; return c; };
  const word = (text, v, o) => { const t = lab.add({ text, at: [v.x, v.y, v.z], size: 12.5, align: 'center', color: css((o && o.token) || 'ink-2'), token: 'ink-2', ...o }); return t; };

  /* ---------------------------------------------------------------- the tetrahedron. Across: party A. Up: party C. Depth: party B */
  const at3 = (a, b, c) => V(a * R, c * R, b * R), CORNER = [[1, 1, 1], [1, -1, -1], [-1, 1, -1], [-1, -1, 1]].map((v) => at3(...v));
  const GM = (a, b, c) => 0.5 * (Math.log((1 + a * a) * (1 + b * b) * (1 + c * c)) - Math.log(1 + a ** 4 + b ** 4 + c ** 4 + 4 * a * b * c)), SLOPE = (a, b, c) => { const d = 1 + a ** 4 + b ** 4 + c ** 4 + 4 * a * b * c, g = (x, y, z) => x / (1 + x * x) - (2 * x ** 3 + 2 * y * z) / d; return [g(a, b, c), g(b, a, c), g(c, a, b)]; };
  /* the tetrahedron cut into N * N * N equal small ones (each unit cube of N >= x >= y >= z >= 0 holds up to six), with the value at every corner */
  const Grid = (() => {
    const N = 42, id = new Map(), P = [], W = [], tets = [], caps = [[], [], [], []], key = (x, y, z) => x * 4096 + y * 64 + z, get = (x, y, z) => { const k = key(x, y, z); if (!id.has(k)) { const p = [N - x, x - y, y - z, z].map((v) => v / N), g = A.gmPlace(p); id.set(k, W.length); P.push(...g); W.push(GM(...g)); } return id.get(k); }, ok = (v) => v[0] <= N && v[0] >= v[1] && v[1] >= v[2] && v[2] >= 0;
    const perms = [[0, 1, 2], [0, 2, 1], [1, 0, 2], [1, 2, 0], [2, 0, 1], [2, 1, 0]];
    for (let x = 0; x <= N; x++) for (let y = 0; y <= x; y++) for (let z = 0; z <= y; z++) for (const o of perms) {
      const v = [[x, y, z]]; for (const k of o) { const w = v[v.length - 1].slice(); w[k]++; v.push(w); }
      if (!v.every(ok)) continue;
      const t = v.map((w) => get(...w)); tets.push(...t);
      for (let f = 0; f < 4; f++) { const s = [0, 1, 2, 3].filter((k) => k !== f); [[0, (w) => w[0] === N], [1, (w) => w[0] === w[1]], [2, (w) => w[1] === w[2]], [3, (w) => w[2] === 0]].forEach(([e, on]) => { if (s.every((k) => on(v[k]))) caps[e].push(...s.map((k) => t[k])); }); }
    }
    return { N, P: Float64Array.from(P), W: Float64Array.from(W), tets: Uint32Array.from(tets), caps: caps.map((c) => Uint32Array.from(c)) };
  })();
  /* the solid of all states with at most the amount lev: its skin inside the tetrahedron, and its parts of the four faces. Returns the number of pieces too */
  function solid(lev) {
    const { P, W, tets, caps } = Grid, pos = [], nor = [], idx = [], seen = new Map(), M = W.length, low = (i) => W[i] <= lev;
    const cut = (i, j) => { const k = i < j ? i * M + j : j * M + i; let n = seen.get(k); if (n == null) { const t = (lev - W[i]) / (W[j] - W[i]), v = [0, 1, 2].map((d) => P[3 * i + d] + t * (P[3 * j + d] - P[3 * i + d])), g = SLOPE(...v), l = Math.hypot(...g) || 1; n = pos.length / 3; pos.push(v[0] * R, v[2] * R, v[1] * R); nor.push(g[0] / l, g[2] / l, g[1] / l); seen.set(k, n); } return n; };
    const tri = (a, b, c) => { const p = (i) => [pos[3 * i], pos[3 * i + 1], pos[3 * i + 2]], [u, v, w] = [p(a), p(b), p(c)], e = [0, 1, 2].map((d) => v[d] - u[d]), g = [0, 1, 2].map((d) => w[d] - u[d]), n = [e[1] * g[2] - e[2] * g[1], e[2] * g[0] - e[0] * g[2], e[0] * g[1] - e[1] * g[0]], s = n[0] * nor[3 * a] + n[1] * nor[3 * a + 1] + n[2] * nor[3 * a + 2]; idx.push(a, ...(s >= 0 ? [b, c] : [c, b])); };
    const up = new Int32Array(M).map((_, i) => i), root = (i) => { while (up[i] !== i) i = up[i] = up[up[i]]; return i; };
    for (let t = 0; t < tets.length; t += 4) {
      const v = [tets[t], tets[t + 1], tets[t + 2], tets[t + 3]], a = v.filter(low), b = v.filter((i) => !low(i));
      for (let i = 1; i < a.length; i++) up[root(a[i])] = root(a[0]);
      if (a.length === 1) tri(...b.map((j) => cut(a[0], j))); else if (b.length === 1) tri(...a.map((i) => cut(i, b[0]))); else if (a.length === 2) { const c = [cut(a[0], b[0]), cut(a[0], b[1]), cut(a[1], b[1]), cut(a[1], b[0])]; tri(c[0], c[1], c[2]); tri(c[0], c[2], c[3]); }
    }
    caps.forEach((c, e) => {
      const o = CORNER[e].clone().normalize().negate(), put = (v) => { pos.push(v[0] * R, v[2] * R, v[1] * R); nor.push(o.x, o.y, o.z); return pos.length / 3 - 1; }, at = (i) => [P[3 * i], P[3 * i + 1], P[3 * i + 2]], mix = (i, j) => { const t = (lev - W[i]) / (W[j] - W[i]), a = at(i), b = at(j); return a.map((x, d) => x + t * (b[d] - x)); };
      for (let t = 0; t < c.length; t += 3) { const v = [c[t], c[t + 1], c[t + 2]], poly = []; for (let i = 0; i < 3; i++) { const a = v[i], b = v[(i + 1) % 3]; if (low(a)) poly.push(at(a)); if (low(a) !== low(b)) poly.push(mix(a, b)); } if (poly.length < 3) continue; const n = poly.map(put); for (let i = 2; i < n.length; i++) tri(n[0], n[i - 1], n[i]); }
    });
    const pieces = new Set(); for (let i = 0; i < M; i++) if (low(i)) pieces.add(root(i));
    return { pos, nor, idx, pieces: pieces.size, skin: seen.size };
  }
  const gauss = { frame: crowd(rod(1.05), 12), dots: crowd(ball(2.5), 5), rings: crowd(K.solids.part(new T.TorusGeometry(3.4, 0.62, 12, 40), 0), 4), cross: crowd(rod(0.42), 30), edge: crowd(rod(0.7), 4, false), lines: crowd(rod(0.24), 2600, false), here: crowd(ball(3.2), 1), labels: [], body: new T.Mesh(new T.BufferGeometry(), new T.MeshStandardMaterial({ roughness: 0.55, metalness: 0, side: T.DoubleSide })), sheet: new T.Mesh(new T.BufferGeometry(), new T.MeshStandardMaterial({ roughness: 0.8, metalness: 0, side: T.DoubleSide, transparent: true, opacity: 0.55, depthWrite: false, polygonOffset: true, polygonOffsetFactor: 2, polygonOffsetUnits: 4 })), cap: new T.Mesh(new T.BufferGeometry(), new T.MeshStandardMaterial({ roughness: 0.7, metalness: 0, side: T.DoubleSide })), halves: [], knife: new T.Plane(V(1, 0, 0), 0) };
  const AXIS = [V(1, 0, 0), V(0, 0, 1), V(0, 1, 0)];
  {
    const g = gauss; let e = 0; g.body.castShadow = true; g.body.receiveShadow = true; g.body.frustumCulled = g.sheet.frustumCulled = g.cap.frustumCulled = false; stage.scene.add(g.body, g.sheet, g.cap); stage.renderer.localClippingEnabled = true; g.body.material.clipShadows = true;
    for (let a = 0; a < 4; a++) { g.dots.put(a, CORNER[a].x, CORNER[a].y, CORNER[a].z, 1); for (let b = 0; b < a; b++) { const mid = CORNER[a].clone().add(CORNER[b]).multiplyScalar(0.5); for (const c of [a, b]) { g.halves.push([CORNER[c], mid]); along(g.frame, e++, CORNER[c], mid); } } const m = CORNER[a].clone().multiplyScalar(-1 / 3); g.rings.put(a, m.x, m.y, m.z, 1, new T.Quaternion().setFromUnitVectors(V(0, 0, 1), m.clone().normalize())); g.rings.paint(a, 0); }
    g.dots.put(4, 0, 0, 0, 1.15); for (let i = 0; i < 5; i++) g.dots.paint(i, 0); for (let i = 0; i < 12; i++) g.frame.paint(i, 0); for (let i = 0; i < 4; i++) g.edge.paint(i, 4); for (let i = 0; i < 2600; i++) g.lines.paint(i, 0);
    [...X.gauss.passes.corner, ...X.gauss.passes.edge].forEach((p, i) => { const v = at3(...A.gmPlace(p)); [V(1, 0, 0), V(0, 1, 0), V(0, 0, 1)].forEach((d, k) => { along(g.cross, 3 * i + k, v.clone().addScaledVector(d, -2.9), v.clone().addScaledVector(d, 2.9)); g.cross.paint(3 * i + k, 0); }); });
    ['all empty', 'B and C filled', 'A and C filled', 'A and B filled'].forEach((t, i) => g.labels.push(word(t, CORNER[i].clone().multiplyScalar(1.05).add(V(0, CORNER[i].y > 0 ? 6 : -4, 0)), { pill: true })));
    g.tag = word('', V(0, 0, 0), { token: 'ink', size: 13, pill: true }); g.labels.push(g.tag);
  }
  let made = null;
  function body() {
    made = solid(S.h);
    const g = gauss.body.geometry; g.setAttribute('position', new T.Float32BufferAttribute(made.pos, 3)); g.setAttribute('normal', new T.Float32BufferAttribute(made.nor, 3)); g.setIndex(made.idx); g.computeBoundingSphere();
    cut(); stage.invalidate();
  }
  /* the cut through the solid: the states of the square with at most the chosen amount. The half towards the reader is taken away */
  function cut() {
    const on = S.party >= 0 && S.id === 'gauss'; gauss.cap.visible = on; gauss.body.material.clippingPlanes = on ? [gauss.knife] : []; gauss.body.material.needsUpdate = true; away();
    if (!on) return;
    const k = S.party, G = A.squareGrid(64, (b, c) => [b, c]), put = ([b, c]) => { const v = [b, c]; v.splice(k, 0, 0); return at3(...v).toArray(); }, pos = [], low = (i) => G.v[i] <= S.h;
    for (const t of G.t) { const poly = []; for (let i = 0; i < 3; i++) { const a = t[i], b = t[(i + 1) % 3]; if (low(a)) poly.push(G.p[a]); if (low(a) !== low(b)) { const u = (S.h - G.v[a]) / (G.v[b] - G.v[a]); poly.push(G.p[a].map((x, d) => x + u * (G.p[b][d] - x))); } } for (let i = 2; i < poly.length; i++) pos.push(...put(poly[0]), ...put(poly[i - 1]), ...put(poly[i])); }
    const g = gauss.cap.geometry, n = AXIS[k]; g.setAttribute('position', new T.Float32BufferAttribute(pos, 3)); g.setAttribute('normal', new T.Float32BufferAttribute(pos.map((_, i) => n.getComponent(i % 3)), 3));
  }
  /* in the half that is taken away the edges stay as thin lines, and the marks go */
  function away() {
    const on = S.party >= 0, out = (v) => on && v.dot(gauss.knife.normal) < -0.5;
    gauss.halves.forEach(([a, b], i) => along(gauss.frame, i, a, b, out(a) ? 0.3 : 1));
    [...X.gauss.passes.corner, ...X.gauss.passes.edge].forEach((p, i) => { for (let k = 0; k < 3; k++) gauss.cross.fade(3 * i + k, out(at3(...A.gmPlace(p))) ? 0 : 1); });
    CORNER.forEach((c, i) => gauss.rings.fade(i, out(c.clone().negate()) ? 0 : 1));
  }
  stage.ticks.push(() => { if (S.party >= 0 && S.id === 'gauss') { const n = AXIS[S.party], s = stage.rig.fwd.dot(n) >= 0 ? 1 : -1; if (gauss.knife.normal.dot(n) !== s) { gauss.knife.normal.copy(n).multiplyScalar(s); away(); stage.invalidate(); } } return false; });
  /* a square: all states in which one party is maximally mixed, with the contour lines of the amount */
  function square() {
    const k = S.party, on = k >= 0, put = (b, c) => { const v = [b, c]; v.splice(k, 0, 0); return at3(...v); }, P = on ? [[0, 1], [1, 0], [0, -1], [-1, 0]].map((v) => put(...v)) : [];
    gauss.edge.show(on && S.id === 'gauss'); gauss.lines.show(on && S.id === 'gauss'); gauss.sheet.visible = on && S.id === 'gauss';
    cut();
    if (!on) return;
    P.forEach((p, i) => along(gauss.edge, i, p, P[(i + 1) % 4]));
    gauss.sheet.geometry.setAttribute('position', new T.Float32BufferAttribute([0, 1, 2, 0, 2, 3].flatMap((i) => P[i].toArray()), 3)); gauss.sheet.geometry.computeVertexNormals();
    const G = A.squareGrid(44, (b, c) => [b, c]); let n = 0;
    for (const lev of [...A.GM_STEPS, A.GM_PASS[1]]) for (const c of A.contours(G, lev)) { const l = c.closed ? [...c.pts, c.pts[0]] : c.pts; for (let i = 1; i < l.length && n < 2600; i++) along(gauss.lines, n++, put(...l[i - 1]), put(...l[i]), lev === A.GM_PASS[1] ? 2 : 1); }
    gauss.used = n; for (let i = 0; i < 2600; i++) gauss.lines.fade(i, i < n ? 1 : 0);
  }
  const NAMED = { pair: { t: 'A pair', p: [0.5, 0.5, 0, 0], say: 'B and C are perfectly paired, and A is empty. Nothing is shared by all three.' }, ring: { t: 'The ring', p: [0.25, 0.25, 0.25, 0.25], say: 'Each two parties share one pair of Majorana halves. So all is shared by pairs, and the amount is zero. Read as three qubits, this state is a GHZ state in another basis.' }, w: { t: 'The W state', p: [0, 1 / 3, 1 / 3, 1 / 3], say: 'One hole, spread evenly over the three parties. No state of three single modes has more.' }, low: { t: 'The pass', p: X.gauss.passes.corner[0], say: 'Every way from the ring to an edge reaches at least this height. The lowest ways lead over such a point.' }, high: { t: 'The other saddle', p: X.gauss.passes.edge[0], say: 'On the straight way from the ring to the middle of an edge this is the highest point. Two directions lead down from it, and one leads up.' } };
  function choose(p, name) { S.p = p; S.name = name || ''; const v = p ? at3(...A.gmPlace(p)) : V(0, 0, 0); gauss.here.put(0, v.x, v.y, v.z, 1); gauss.here.paint(0, 1); gauss.here.fade(0, p ? 1 : 0); gauss.tag.set ? gauss.tag.set(name || 'this state') : (gauss.tag.text = name || 'this state'); gauss.tag.at.set(v.x, v.y + 8, v.z); gauss.tag.alpha = p && S.id === 'gauss' ? 1 : 0; lab.touch(); stage.invalidate(); said(); }

  /* ---------------------------------------------------------------- the 24 states as the middles of 24 edges */
  const C = X.cell, cell = { rods: crowd(rod(0.5), 24), big: crowd(ball(6, 32), 8), hollow: crowd(K.solids.part(new T.TorusGeometry(6, 0.34, 10, 48), 0), 24), small: crowd(ball(2.3), 24), pick: null, labels: [] }, put4 = (v) => { const p = A.cellPlace(v, S.turn); return V(p[0] * R, p[1] * R, p[2] * R); };
  cell.pick = new K.Picker(stage); cell.pick.add(cell.small.mesh, C.states.map((_, i) => ({ i })), 2.4);
  for (let i = 0; i < 24; i++) { cell.hollow.paint(i, 1); }
  cell.tag = word('this state', V(0, 0, 0), { token: 'ink', size: 13, pill: true }); cell.ends = [0, 1].map(() => word('', V(0, 0, 0), { token: 'ink', size: 12.5, pill: true })); cell.labels.push(cell.tag, ...cell.ends);
  function place() {
    const H = C.hidden.map(put4), w = A.cellWeights(S.state, S.L, S.rule), e = C.edges[S.state];
    C.edges.forEach(([a, b], i) => { along(cell.rods, i, H[a], H[b], i === S.state ? 2.1 : 1); cell.rods.paint(i, i === S.state ? 0 : 1); });
    H.forEach((p, k) => { const r = Math.cbrt(8 * Math.abs(w[k])), neg = w[k] < -1e-9; cell.big.put(k, p.x, p.y, p.z, Math.max(1e-3, neg ? 1e-3 : r)); cell.big.paint(k, 0); cell.big.fade(k, neg || r < 0.02 ? 0 : 1); [V(0, 0, 1), V(1, 0, 0), V(0, 1, 0)].forEach((n, j) => { const i = 3 * k + j; cell.hollow.put(i, p.x, p.y, p.z, Math.max(1e-3, neg ? r : 1e-3), new T.Quaternion().setFromUnitVectors(V(0, 0, 1), n)); cell.hollow.fade(i, neg ? 1 : 0); }); });
    A.cellStates.forEach((v, i) => { const p = put4(v).multiplyScalar(S.L); cell.small.put(i, p.x, p.y, p.z, i === S.state ? 1.5 : 1); cell.small.paint(i, i === S.state ? 1 : 3); });
    const t = put4(A.cellStates[S.state]).multiplyScalar(S.L); cell.tag.at.set(t.x, t.y + 8, t.z);
    lab.touch(); stage.invalidate();
  }

  /* ---------------------------------------------------------------- views */
  const VIEW = { gauss: { angle: { yaw: 0.42, pitch: 0.26, persp: 0.5 }, front: { yaw: 0, pitch: 0, persp: 0 }, top: { yaw: 0, pitch: Math.PI / 2, persp: 0 } }, cell: { angle: { yaw: -0.55, pitch: 0.32, persp: 0.6 }, front: { yaw: 0, pitch: 0, persp: 0 }, top: { yaw: 0, pitch: Math.PI / 2, persp: 0 } } };
  const box = () => (S.id === 'cell' ? new T.Box3(V(-R * 1.08, -R * 1.08, -R * 1.08), V(R * 1.08, R * 1.08, R * 1.08)) : new T.Box3(V(-R * 1.06, -R * 1.2, -R), V(R * 1.06, R * 1.2, R))), home = () => stage.rig.frame(box(), { yaw: stage.rig.goal.yaw, pitch: stage.rig.goal.pitch, persp: stage.rig.goal.persp }, 1.08);
  const press = (sel, fn) => document.querySelectorAll(sel + ' button').forEach((b) => b.setAttribute('aria-pressed', String(fn(b))));
  function look(v, now) { const o = (VIEW[S.id] || {})[v]; if (!o) return; S.view = v; Object.assign(stage.rig.goal, o); stage.rig.go({ ...home(), ...o }, now); press('#cam', (b) => b.dataset.v === v); }
  /* turn so that the cut faces the reader */
  const FACE = [{ yaw: 1.02, pitch: 0.24 }, { yaw: 0.34, pitch: 0.22 }, { yaw: 0.5, pitch: 0.66 }];
  function face(now) { if (S.party < 0) return look('angle', now); const o = { ...FACE[S.party], persp: 0.5 }; S.view = ''; press('#cam', () => false); Object.assign(stage.rig.goal, o); stage.rig.go({ ...home(), ...o }, now); }
  function select(id, now) {
    S.id = id;
    const g = id === 'gauss', c = id === 'cell', solidView = g || c;
    for (const k of ['frame', 'dots', 'rings', 'cross', 'here']) gauss[k].show(g);
    gauss.body.visible = g; gauss.cap.visible = g && S.party >= 0; gauss.labels.forEach((t) => { t.alpha = g ? 1 : 0; }); gauss.tag.alpha = g && S.p ? 1 : 0;
    for (const k of ['rods', 'big', 'hollow', 'small']) cell[k].show(c);
    cell.labels.forEach((t) => { t.alpha = 0; }); cell.tag.alpha = c ? 1 : 0;
    floor.position.y = g ? -R * 1.34 : -R * 1.3; floor.visible = solidView;
    A.$('#stage').hidden = !solidView; A.$('#flat').hidden = solidView; A.$('.work').classList.toggle('split', solidView && !still); A.$('#cam').hidden = !solidView; A.$('#console').hidden = !solidView || still;
    if (g) { body(); square(); } else { gauss.sheet.visible = false; gauss.edge.show(false); gauss.lines.show(false); }
    if (c) place();
    press('#ex', (b) => b.dataset.id === id);
    A.$('#hint').textContent = g ? 'Drag to turn, scroll to zoom. Click the solid to read a state' : 'Drag to turn, scroll to zoom. Click a small ball to choose a state';
    fill();
    if (solidView) { setTimeout(() => stage.resize(), 30); stage.resize(); if (g && S.party >= 0) face(now); else look('angle', now); }
    theme();
    if (!still) { try { history.replaceState(null, '', location.pathname + location.search + (id === 'all' ? '' : '#' + id)); } catch (e) { /* file pages may refuse */ } }
    A.say({ all: 'Three papers and their claims.', gauss: 'The tetrahedron of all states of three single modes.', cell: 'The 24 states and eight hidden states.', bell: 'Two Bell tables.' }[id]);
  }

  /* ---------------------------------------------------------------- the panel beside the solid */
  const con = A.$('#console'), flat = A.$('#flat');
  const range = (id, label, lo, hi, step, v, on, out) => { const o = h('output', { for: id }, out(v)), i = h('input', { type: 'range', id, min: lo, max: hi, step, value: v, 'aria-valuetext': out(v), oninput: (e) => { const x = +e.target.value; o.textContent = out(x); e.target.setAttribute('aria-valuetext', out(x)); on(x); } }); return h('div', { class: 'rng' }, h('label', { for: id }, label), i, o); };
  const fact = (k, head, ...rest) => h('div', { class: 'who' }, glyph(k), h('span', {}, h('b', { style: 'font-weight:620;color:var(--ink)' }, head + ' '), ...rest)), note = (t, ...a) => h('p', { class: 'note' }, t, ...a), seg = (id, label, opts, cur, on) => h('div', { class: 'seg', id, role: 'group', 'aria-label': label }, opts.map(([k, t]) => h('button', { 'data-k': k, 'aria-pressed': String(k === cur), onclick: () => { press('#' + id, (b) => b.dataset.k === k); on(k); } }, t)));
  const pieces = () => (S.h < 1e-4 ? 'Only the six edges and the centre are left: the states that are built from pairs.' : S.h < A.GM_PASS[0] ? 'Two pieces: a frame around the edges, and a core around the ring. No way leads from one to the other.' : S.h < A.GM_PASS[1] ? 'One piece: four bridges join the core to the corners.' : S.h < A.GM_TOP - 1e-4 ? 'One piece, with a window in each face. Around the windows lie the states with more.' : 'The whole tetrahedron: no state has more.');
  let fan = null, ways = null, state = null;
  function said() {
    if (S.id !== 'gauss' || !state) return;
    const el = A.$('#pc'); if (el) el.textContent = pieces();
    if (ways) ways.innerHTML = `<svg viewBox="0 0 460 232" role="img" aria-label="The amount along three straight ways from the centre. The text names the heights.">${A.gmWays({ w: 460, h: 232, col: css, level: S.h, size: 11.5 })}</svg>`;
    if (fan) { const d = A.gmFan(460, 300, css, { size: 11.5, page: 1, now: S.p ? [A.gmSum(S.p), A.gm(S.p).v] : null }); fan.innerHTML = `<svg viewBox="0 0 460 300" role="img" aria-label="${d.n} states between two straight lines through zero">${d.svg}</svg>`; }
    if (!S.p) { state.replaceChildren(note('Choose a named state, or click the solid.')); return; }
    const m = A.gm(S.p), nm = Object.values(NAMED).find((n) => n.t === S.name), lbl = ['all empty', 'B, C filled', 'A, C filled', 'A, B filled'];
    state.replaceChildren(h('div', { class: 'four' }, S.p.map((v, i) => [h('span', {}, lbl[i]), h('i', { style: `width:${(v * 100).toFixed(1)}%` }), h('b', {}, num(v, 3))])), h('p', { style: 'margin:7px 0 0' }, h('b', { style: 'font-weight:620' }, `${S.name || 'This state'}: amount ${num(m.v)}. `), nm ? nm.say : `Purities of A, B and C: ${m.E.map((e) => num(e, 3)).join(', ')}.`));
  }
  const cellSay = () => { const w = A.cellWeights(S.state, S.L, S.rule), lowest = Math.min(...w), fr = (v) => num(v, 3); return S.rule === 'both' ? (lowest < -1e-9 ? `Two hidden states would need the weight ${fr(lowest)}. A weight cannot be below zero, so this model fails. And no other model works either: the bound holds for every model.` : `The weights are ${fr((1 + 2 * S.L) / 8)} on the two ends of the line, 0.125 on four others, and ${fr((1 - 2 * S.L) / 8)} on the two opposite ends. The model gives all 288 probabilities exactly.`) : S.L > 0.9995 ? 'Each state is one half of one end of its line and one half of the other end. The model gives all 288 probabilities exactly. But two mixtures that look the same can get different weights.' : `Each end of the line has the weight ${fr(S.L / 2 + (1 - S.L) / 8)}, and the noise is spread evenly over all eight.`; };
  function fill() {
    const id = S.id; ways = state = fan = null;
    if (id === 'gauss') {
      ways = h('div', { class: 'fig' }); state = h('div', {});
      /* the proof for a party with one mode: three eigenvalues and their weights, by sliders */
      const chain = h('div', { class: 'fig', id: 'chain' }), sum = h('p', { class: 'note', id: 'cn' }), put = () => {
        const d = A.gmMeans(480, css, 11, [[S.u[0], S.first], [S.u[1], (1 - S.first) * S.rest], [S.u[2], (1 - S.first) * (1 - S.rest)]].map(([u, p]) => ({ u, p }))), c = d.chain, b = A.gmScale(480, c, css), zero = d.amount < 5e-5, full = d.amount > A.GM_TOP - 5e-5;
        scale.innerHTML = `<svg viewBox="0 0 480 ${b.h}" role="img" aria-label="${b.label}">${b.svg}</svg>`;
        chain.innerHTML = `<svg viewBox="0 0 480 ${d.h.toFixed(1)}" role="img" aria-label="Three panels: grey points on half a circle, on a line and on a small circle, each with its centre of mass. The number q is ${c.q.toFixed(3)}. It is at most ${c.second.toFixed(3)} and at most ${c.third.toFixed(3)}">${d.svg}</svg>`;
        sum.textContent = zero ? 'All three parts of the bar are zero, and so is GM2. This happens in two cases only. All points lie in one place: then A shares nothing with B. Or all lie at the two ends: then A shares nothing with C.' : `GM2 is the length of the whole bar: ${num(d.amount)}.${full ? ' This is the largest value for a party with one mode, one half of log(125/81).' : ''}`;
      }, scale = h('div', { class: 'fig', id: 'scale' }), jump = (u, first, rest) => { S.u = u.slice(); S.first = first; S.rest = rest; [...u.map((v, i) => ['u' + i, v]), ['w0', first], ['w1', rest]].forEach(([id, v]) => { const e = A.$('#' + id); e.value = v; e.dispatchEvent(new Event('input')); }); S.u = u.slice(); put(); };
      con.replaceChildren(
        h('div', {}, fact('proved', 'Three single modes: settled.', 'Each state is one point of this solid, up to changes inside one party. The amount GM2 that all three share beyond their pairs is never negative. It is zero exactly on the six edges and in the centre, and largest in the middle of each face. ', h('a', { href: 'gaussian.html#theorem-5' }, 'Statement and proof')),
          range('lev', 'Show the states with at most', 0, 0.217, 0.0005, S.h, (v) => { S.h = v; body(); said(); }, (v) => num(v)), h('p', { class: 'note', id: 'pc' }, '')),
        h('div', {}, h('h3', {}, 'Named states'), h('div', { class: 'opt', id: 'named' }, Object.entries(NAMED).map(([k, n]) => h('button', { class: 'btn', 'data-k': k, onclick: () => choose(n.p, n.t) }, n.t))), state),
        h('div', {}, h('h3', {}, 'Two lines hold every state'), fan = h('div', { class: 'fig', id: 'fan' }), note('Across: the sum of the squares of three products of correlations, each of them through one party. Up: the amount GM2. Grey: states of three single modes on a grid. Ring: the chosen state. States with more modes lie between the same two lines. Squares: the critical ring of Majorana modes, cut into three equal parts. Its limit for many modes is known from field theory, one eighth of log 2, or 0.0866. Dashed: the largest quotient that was found.')),
        h('div', {}, h('h3', {}, 'The amount on three straight ways from the centre'), ways, note('Across: the distance from the centre, as in the solid. Dotted: the level of the slider.')),
        h('div', {}, h('h3', {}, 'One party maximally mixed'), seg('mix', 'The party that is maximally mixed', [['-1', 'None'], ['0', 'A'], ['1', 'B'], ['2', 'C']], String(S.party), (k) => { S.party = +k; square(); face(); }), note('That party is empty as often as it is filled. These states are a square through the centre. The solid is cut open along it. Its lines join states with equal amounts, in steps of 0.02; the thick one is at the height of the other saddles.')),
        h('div', {}, h('h3', {}, 'With any number of modes'), fact('proved', 'Never negative, if one party is maximally mixed.', 'Proved by the deep pass on 1 January. ', h('a', { href: 'gaussian.html#proposition-4' }, 'A short proof')), fact('here', 'Never negative at all, for free fermions.', 'And zero exactly for states that are built from pairs. This was open in the deep pass. This atlas proved it on 2 January. The deep pass has not rechecked it, and no human expert has read it. ', h('a', { href: 'gaussian.html#theorem-2' }, 'Statement and proof')), fact('here', 'And at most one half of log(125/81) for each mode of the smallest party.', 'Copies of the state in the middle of a face reach this value, and nothing else does. Proved in this atlas on 2 January, with the same limits. ', h('a', { href: 'gaussian.html#theorem-3' }, 'Statement and proof')), fact('here', 'And at least one sixteenth of the squares of what does not come from pairs.', 'Three products of correlations are zero for states that are built from pairs. The sum of their squares, divided by 16, is the best lower bound of this kind. ', h('a', { href: 'gaussian.html#theorem-2' }, 'Statement and proof')), fact('here', 'And at most three quarters of the same sum.', 'So up to a factor of 12 the amount is that sum: three products of correlations, each of them through one party. And if the amount is small, then the state is close to one that is built from pairs, and how close does not depend on the size. ', h('a', { href: 'gaussian.html#theorem-8' }, 'Statement and proof')), fact('open', 'Open: more exact upper bounds, and other contractions.', '', h('a', { href: 'gaussian.html#s-what-is-open' }, 'The open questions'))),
        h('div', {}, h('h3', {}, 'The proof, for a party with one mode'), note('Party A has one mode, and the number of particles is fixed. Each grey point is one eigenvalue of the correlation matrix of A and B. Its area is its weight in A. Black: the centre of mass. The number q is at most each of the two quotients: (length of the black line)² divided by the mean of the squares. And the two means of squares have a product of at least 1. So the amount is a sum of three parts, and none is negative. Move the points and see.'), chain, sum, scale, h('div', { class: 'opt', id: 'ends' }, [['The largest value', [1 / 3, -1, -1], 0.5, 1], ['Zero, all in one place', [0.4, 0.4, 0.4], 0.44, 0.2], ['Zero, all at the two ends', [1, -1, 1], 0.44, 0.2]].map(([t, ...v]) => h('button', { class: 'btn', onclick: () => jump(...v) }, t))),
          h('div', { class: 'even' }, [0, 1, 2].map((i) => range('u' + i, ['First', 'Second', 'Third'][i] + ' eigenvalue', -1, 1, 0.01, S.u[i], (v) => { S.u[i] = v; put(); }, (v) => num(v, 2))), range('w0', 'Weight of the first', 0, 1, 0.01, S.first, (v) => { S.first = v; put(); }, (v) => num(v, 2)), range('w1', 'Share of the second in the rest', 0, 1, 0.01, S.rest, (v) => { S.rest = v; put(); }, (v) => num(v, 2)))));
      said(); put();
    } else if (id === 'cell') {
      const say = h('p', { id: 'cs' }, cellSay()), ld = h('div', { class: 'fig' }), rungs = () => { const d = A.ladder({ w: 430, col: css, now: S.L }); ld.innerHTML = `<svg viewBox="0 0 430 ${d.h}" role="img" aria-label="Four fragments and the largest visibility up to which hidden states can explain them: 1, three quarters, two thirds, one half">${d.svg}</svg>`; }, upd = () => { place(); say.textContent = cellSay(); rungs(); };
      con.replaceChildren(
        h('div', {}, fact('proved', 'Eight hidden states are enough.', 'The black balls are the corners of a 16-cell, a solid in four dimensions. Each of its 24 edges has one of the 24 states in its middle. Fewer than eight cannot do it at the threshold.')),
        h('div', {}, h('h3', {}, 'What must the hidden states respect?'), seg('rule', 'The rules for hidden states', [['ask', 'The rule for questions'], ['both', 'Both rules']], S.rule, (k) => { S.rule = k; if (k === 'both' && S.L > 0.5) { S.L = 0.5; A.$('#vis').value = 0.5; A.$('#vis').dispatchEvent(new Event('input')); } upd(); }), note('Rule for questions: questions that look the same get the same answers. Rule for states: mixtures that look the same get the same weights.'),
          range('vis', 'Visibility', 0, 1, 0.01, S.L, (v) => { S.L = v; upd(); }, (v) => num(v, 2)), h('div', { class: 'who', style: 'color:var(--ink);grid-template-columns:1fr' }, say)),
        h('div', {}, h('h3', {}, 'Up to which visibility do both rules work?'), ld, note('The last value, one half, was published before the paper. The value 3/4 is new outside, as far as checked. The dark line is the visibility above.')),
        h('div', {}, range('fourth', 'Turn in the fourth dimension', -1.57, 1.57, 0.01, S.turn, (v) => { S.turn = v; place(); }, (v) => `${Math.round((v * 180) / Math.PI)}°`), note('The solid lives in four dimensions. This is its shadow in three. A shadow keeps the middle of a line in the middle.')));
      rungs();
    } else if (id === 'bell') {
      const t = (law) => { const d = A.bellTable(law, 420, css, 12); return h('div', {}, h('h3', {}, A.BELL_LAWS[law] + (law === 'conjugate' ? ': the definition in the paper' : ': what the sources, the script and the Lean file use')), svg(d, `${A.BELL_LAWS[law]}: ${d.seen} of 16 outcomes occur`), h('p', {}, law === 'same' ? `${d.seen} of the 16 outcomes occur. Two independent quadratic rules exclude the other ${16 - d.seen}. One of them has the constant 1: it says that the outcome II never comes.` : `All ${d.seen} outcomes occur. So no rule holds at all, and the rule that the paper gives for this state is false for its own definition.`)); };
      flat.replaceChildren(h('div', { class: 'page' }, h('h2', {}, 'One state, two definitions'), h('p', { class: 'lead2' }, 'Two copies of the state (1, 2, 2, 3i) on two qubits are measured in the Bell basis. There are 16 outcomes, one for each pair of Pauli matrices. The area of a square is the probability of the outcome. A cross says that a quadratic rule excludes the outcome.'), h('div', { class: 'two2' }, t('same'), t('conjugate')), claims('bell')));
    } else {
      const d = A.gmFace(250, css, 11), c = A.cellFlat(250, css, {}), b = A.bellTable('same', 236, css, 10.5), cards = { gauss: svg(d, 'Contour lines of the amount for one particle that is in A, in B or in C'), cell: svg(c, 'The 24 states in the middles of the 24 edges between eight hidden states'), bell: svg(b, 'The outcomes of a Bell measurement on two equal copies') };
      flat.replaceChildren(h('div', { class: 'page' }, h('div', { class: 'cards3' }, ['gauss', 'cell', 'bell'].map((k) => h('button', { class: 'card', 'data-go': k, onclick: () => select(k) }, h('b', {}, X.papers[k].name), h('span', { class: 'note' }, `${X.papers[k].no}, ${X.papers[k].date}. Register ${X.papers[k].ids}`), cards[k], h('span', {}, X.papers[k].asks), h('span', { style: 'font-weight:560' }, X.papers[k].says)))),
        h('h2', {}, 'What holds, and what was known'), h('p', { class: 'lead2' }, 'Two separate questions for each claim. Does it hold? The deep pass checked that with its own code and proofs. Was it known? It looked in the primary sources. “New” says only that nobody was found who has it. The verdicts are agent-written. No human expert has reviewed them.'), claims(), h('p', { class: 'note' }, 'The full texts: ', h('a', { href: '../candidates-20270101/REGISTER-UPDATE.md' }, 'register update'), ', ', h('a', { href: '../candidates-20270101/CROSS-FAMILY.md' }, 'the new result'), ', and the three dossiers in the same folder. The proofs: ', h('a', { href: 'gaussian.html' }, 'Sharp bounds for the R\u00e9nyi-2 genuine multi-entropy of fermionic Gaussian states'), '.')));
    }
  }
  /* the table of claims: does it hold, was it known, and the words that each verdict rests on */
  function claims(only) {
    const row = (c) => h('tr', { 'data-claim': c.paper, 'data-holds': c.holds, 'data-known': c.known }, h('td', { class: 'g' }, glyph(c.holds, 20)), h('td', {}, h('div', {}, c.claim, c.extra ? h('span', { class: 'note' }, c.paper === 'gauss' ? '  (new result, not in the paper)' : '  (found by the checker)') : null), h('details', {}, h('summary', {}, 'The words behind this'), c.quotes.map(([f, l, t]) => h('blockquote', {}, `“${A.plain(t)}”`, h('a', { class: 'src', href: '../candidates-20270101/' + f }, `candidates-20270101/${f}:${l}`))), h('p', { class: 'note' }, 'Checked in ', h('a', { href: '../candidates-20270101/' + c.log }, c.log), c.ours ? [' and in ', h('a', { href: 'gaussian.html#' + c.ours }, 'the note of this atlas')] : null, '.'))), h('td', {}, X.holds[c.holds].name, c.was ? h('div', { class: 'note', 'data-was': c.was[0] }, `Until version ${c.was[1]} of the deep pass: ${X.holds[c.was[0]].name.toLowerCase()}.`) : null), h('td', {}, h('span', { class: 'km', html: `<svg width="48" height="12" viewBox="-5 -6 48 12" aria-hidden="true">${A.knownMark(c.known, 0, 0, css)}</svg>` }), X.known[c.known].name, h('div', { class: 'note' }, c.by + '.')));
    const ids = only ? [only] : ['gauss', 'cell', 'bell'];
    return h('table', { class: 't claims' }, h('thead', {}, h('tr', {}, h('th', {}, h('span', { class: 'vh' }, 'Role')), h('th', { scope: 'col' }, 'Claim'), h('th', { scope: 'col' }, 'Does it hold?'), h('th', { scope: 'col' }, 'Was it known?'))), ids.map((p) => h('tbody', {}, h('tr', { class: 'grp' }, h('th', { colspan: 4, scope: 'rowgroup' }, `${X.papers[p].name}. ${X.papers[p].no}`)), X.claims.filter((c) => c.paper === p).map(row))));
  }

  /* ---------------------------------------------------------------- pointing and controls */
  const ray = (x, y) => { const n = [(x / stage.w) * 2 - 1, 1 - (y / stage.h) * 2], a = V(n[0], n[1], -1).unproject(stage.rig.cam), b = V(n[0], n[1], 1).unproject(stage.rig.cam), r = new T.Raycaster(a, b.sub(a).normalize()); return r; };
  stage.onclick = (x, y) => {
    if (S.id === 'cell') { const t = cell.pick.at(x, y); if (t) { S.state = t.i; place(); const e = A.$('#cs'); if (e) e.textContent = cellSay(); } return; }
    const hit = ray(x, y).intersectObject(gauss.body)[0];
    if (hit) { const p = A.gmState(hit.point.x / R, hit.point.z / R, hit.point.y / R).map((v) => Math.max(0, v)), s = p.reduce((a, b) => a + b, 0); choose(p.map((v) => v / s)); } else choose(null);
  };
  stage.canvas.addEventListener('pointermove', (e) => { if (S.id !== 'cell' || stage.rig.dragging) return; const b = stage.canvas.getBoundingClientRect(); stage.canvas.style.cursor = cell.pick.at(e.clientX - b.left, e.clientY - b.top) ? 'pointer' : ''; });
  stage.rig.home = home; stage.onresize = () => { stage.rig.go(home(), true); };
  const turn0 = stage.rig.turn.bind(stage.rig); stage.rig.turn = (a, b) => { turn0(a, b); S.view = ''; press('#cam', () => false); };
  A.$('#ex').append(...[['all', 'All three'], ['gauss', 'Three parties'], ['cell', '24-cell'], ['bell', 'Bell tables']].map(([k, t]) => h('button', { 'data-id': k, onclick: () => select(k) }, t)));
  A.$('#cam').addEventListener('click', (e) => { const b = e.target.closest('button'); if (b) look(b.dataset.v); });
  addEventListener('keydown', (e) => { if (e.target.closest && e.target.closest('input,select,dialog')) return; const i = +e.key; if (i >= 1 && i <= 4) select(PARTS[i - 1]); const v = { a: 'angle', f: 'front', t: 'top' }[e.key]; if (v) look(v); });
  addEventListener('atlas-layout', () => { setTimeout(() => stage.resize(), 30); setTimeout(() => stage.resize(), 240); });
  function theme() {
    const dark = A.theme() === 'dark', P = mat.userData.u.tC.value;
    stage.theme(dark, dark ? '#131313' : '#f4f4f4');
    TONES.forEach((t, i) => P[i].set(t === 'surface' ? (dark ? '#8f8f8f' : '#d9d9d9') : css(t)));
    gauss.body.material.color.set(dark ? '#7d7d7d' : '#9c9c9c'); gauss.body.material.emissive.set(dark ? '#1d1d1d' : '#000000'); gauss.cap.material.color.set(dark ? '#8f8f8f' : '#c4c4c4'); gauss.sheet.material.color.set(dark ? '#2e2e2e' : '#ffffff');
    floor.material.opacity = dark ? 0.42 : 0.17;
    for (const t of lab.items) t.color.set(css(t.token === 'ink' ? 'ink' : 'ink-2'));
    stage.aim(V(-0.45, 1.3, 0.75), 190, V(0, 0, 0)); lab.touch(); stage.invalidate();
  }
  addEventListener('atlas-theme', () => { theme(); fill(); });
  /* the picture for the home page: both solids, side by side */
  function pair() {
    const move = (o, x) => Object.values(o).forEach((c) => { for (const m of c && c.mesh ? [c.mesh, c.ghost] : c && c.isMesh ? [c] : []) if (m) m.position.x = x; }), d = 108;
    S.L = 1; S.rule = 'both'; select('gauss', true); move(gauss, -d); move(cell, d); for (const k of ['rods', 'big', 'hollow', 'small']) cell[k].show(true);
    S.L = 0.5; place(); lab.items.forEach((t) => { t.alpha = 0; }); gauss.here.show(false); floor.position.y = -R * 1.34;
    const o = { yaw: 0.16, pitch: 0.2, persp: 0.6 }, b = new T.Box3(V(-d - R, -R * 1.22, -R), V(d + R, R * 1.16, R));
    stage.onresize = null; stage.resize(); stage.rig.go(stage.rig.frame(b, o, 1.02), true); stage.aim(V(-0.35, 1.3, 0.75), 260, V(0, 0, 0));
  }
  if (still) A.$('#hint').hidden = true;
  const first = (/^#([a-z]+)/.exec(location.hash) || [])[1];
  if (q.get('level')) S.h = +q.get('level');
  if (still) pair(); else select(PARTS.includes(first) ? first : 'all', true);
  if (!still) choose(null); else gauss.tag.alpha = 0;
  window.atlasCounts = () => ({ claims: document.querySelectorAll('[data-claim]').length, quotes: document.querySelectorAll('table.claims blockquote').length, cards: document.querySelectorAll('[data-go]').length });
  window.atlasView = { S, select, look, choose, solid, place, body, square, gauss, cell, stage, lab, GM, SLOPE, Grid, NAMED, home, fill, T3: () => ({ stage }) };
  window.atlasReady = document.fonts.ready.then(() => true);
})();
