/* Papers: three manuscripts of 19 December, checked by the deep pass, and one new theorem. Agent-written. Data: data/papers.js. The amount GM2 is computed
   here from its formula. Every verdict opens the words that it rests on. */
(function () {
  'use strict';
  const A = window.Atlas, D = window.ATLAS, X = D.papers, h = A.h, K = window.Kit, T = K.THREE, V = (x, y, z) => new T.Vector3(x, y, z), UP = V(0, 1, 0), css = (n) => A.css('--' + n);
  const q = new URLSearchParams(location.search), still = q.get('still') === '1', PARTS = A.PAPER_PARTS, R = 62;
  const S = { id: 'all', h: 0.05, party: -1, p: null, name: '', L: 1, rule: 'ask', state: 2, turn: 0.35, view: 'angle', s: 1, at: 0.25, q: [0.4, 0.3, 0.2, 0.1], what: 'f', cut: 'star', m: '1', pin: -1 };
  A.bar('papers', { key: () => A.openKey(['contract:papers', 'roles', 'evidence', 'words'], h('p', { class: 'note' }, 'GM2 is the Rényi-2 genuine multi-entropy. It measures what three parties share beyond what their pairs share. Visibility is how much of a state is left after noise: 1 is no noise, 0 is only noise.')) });
  A.$('#sub').textContent = `Three manuscripts of 19 December answer questions from published papers. The deep pass of 1 January checked them against the sources and with its own exact code. Much was known before. One new theorem came out, and this atlas extends it: to all states of free fermions, to any number of parties, and to insulators in the plane. ${A.builtFrom()}.`;
  /* 'sketch': many cases were computed, and the proof is a sketch. So its ball has a cut, as on the page Premises */
  const glyph = (k, s) => h('span', { html: k === 'sketch' ? `<svg width="${s || 18}" height="${s || 18}" viewBox="-12 -12 24 24">${A.glyph(X.holds[k].role, X.holds[k].recheck, 0, 0, 7.2)}${A.cut(0, 0, 7.2)}</svg>` : A.glyphSVG(X.holds[k].role, X.holds[k].recheck, s || 18), 'aria-hidden': 'true' }), svg = (d, label, w) => h('div', { class: 'fig', html: `<svg viewBox="0 0 ${Math.round(d.w)} ${Math.round(d.h)}" role="img" aria-label="${A.esc(label)}" style="max-width:${w || d.w}px">${d.svg}</svg>` }), num = (v, n) => v.toFixed(n == null ? 4 : n);

  /* ---------------------------------------------------------------- stage */
  const stage = new K.Stage(A.$('#stage'), { label: 'The chosen exhibit in 3D. The panel beside it holds the same facts as text and charts. Arrow keys turn, shift and arrow keys move, plus and minus zoom, zero shows all.', shadowSize: 2048 });
  const TONES = ['ink', 'ink-3', 'line-2', 'surface', 'derived', 'coal', 'tile'], mat = K.solids.dimmable(stage, { table: TONES.map(() => [[0.5, 0.5, 0.5], 0, 0.5]) }), lab = new K.Labels(stage, D.msdf, 60), ball = (r, n) => K.solids.part(new T.SphereGeometry(r, n || 24, Math.round((n || 24) * 0.7)), 0), rod = (r) => K.solids.part(new T.CylinderGeometry(r, r, 1, 10, 1, true), 0);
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
  function solid(lev, W, slope) {
    W = W || Grid.W; slope = slope || SLOPE; const { P, tets, caps } = Grid, pos = [], nor = [], idx = [], seen = new Map(), M = W.length, low = (i) => W[i] <= lev;
    const cut = (i, j) => { const k = i < j ? i * M + j : j * M + i; let n = seen.get(k); if (n == null) { const t = (lev - W[i]) / (W[j] - W[i]), v = [0, 1, 2].map((d) => P[3 * i + d] + t * (P[3 * j + d] - P[3 * i + d])), g = slope(...v), l = Math.hypot(...g) || 1; n = pos.length / 3; pos.push(v[0] * R, v[2] * R, v[1] * R); nor.push(g[0] / l, g[2] / l, g[1] / l); seen.set(k, n); } return n; };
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
  /* one particle, four parties: minus the value at the corners of the small tetrahedra, and minus its slope */
  const Less = Float64Array.from({ length: Grid.W.length }, (_, i) => -A.share(A.gmState(Grid.P[3 * i], Grid.P[3 * i + 1], Grid.P[3 * i + 2]).map((v) => Math.max(0, v)))), SIGN4 = [[1, 1, 1], [1, -1, -1], [-1, 1, -1], [-1, -1, 1]],
    LESS = (a, b, c) => { const p = A.gmState(a, b, c), q = p.reduce((t, v) => t + v * v, 0), d = p.map((v) => (2 * v - 1) / (v * v + (1 - v) * (1 - v)) - (2 * v) / q); return [0, 1, 2].map((k) => -d.reduce((t, v, i) => t + (v * SIGN4[i][k]) / 4, 0)); };
  const gauss = { frame: crowd(rod(1.05), 12), dots: crowd(ball(2.5), 5), rings: crowd(K.solids.part(new T.TorusGeometry(3.4, 0.62, 12, 40), 0), 4), cross: crowd(rod(0.42), 30), edge: crowd(rod(0.7), 4, false), lines: crowd(rod(0.24), 2600, false), here: crowd(ball(3.2), 1), labels: [], body: new T.Mesh(new T.BufferGeometry(), new T.MeshStandardMaterial({ roughness: 0.55, metalness: 0, side: T.DoubleSide })), sheet: new T.Mesh(new T.BufferGeometry(), new T.MeshStandardMaterial({ roughness: 0.8, metalness: 0, side: T.DoubleSide, transparent: true, opacity: 0.55, depthWrite: false, polygonOffset: true, polygonOffsetFactor: 2, polygonOffsetUnits: 4 })), cap: new T.Mesh(new T.BufferGeometry(), new T.MeshStandardMaterial({ roughness: 0.7, metalness: 0, side: T.DoubleSide })), halves: [], knife: new T.Plane(V(1, 0, 0), 0) };
  const AXIS = [V(1, 0, 0), V(0, 0, 1), V(0, 1, 0)];
  {
    const g = gauss; let e = 0; g.body.castShadow = true; g.body.receiveShadow = true; g.body.frustumCulled = g.sheet.frustumCulled = g.cap.frustumCulled = false; stage.scene.add(g.body, g.sheet, g.cap); stage.renderer.localClippingEnabled = true; g.body.material.clipShadows = true;
    for (let a = 0; a < 4; a++) { g.dots.put(a, CORNER[a].x, CORNER[a].y, CORNER[a].z, 1); for (let b = 0; b < a; b++) { const mid = CORNER[a].clone().add(CORNER[b]).multiplyScalar(0.5); for (const c of [a, b]) { g.halves.push([CORNER[c], mid]); along(g.frame, e++, CORNER[c], mid); } } const m = CORNER[a].clone().multiplyScalar(-1 / 3); g.rings.put(a, m.x, m.y, m.z, 1, new T.Quaternion().setFromUnitVectors(V(0, 0, 1), m.clone().normalize())); g.rings.paint(a, 0); }
    g.dots.put(4, 0, 0, 0, 1.15); for (let i = 0; i < 5; i++) g.dots.paint(i, 0); for (let i = 0; i < 12; i++) g.frame.paint(i, 0); for (let i = 0; i < 4; i++) g.edge.paint(i, 4); for (let i = 0; i < 2600; i++) g.lines.paint(i, 0);
    [...X.gauss.passes.corner, ...X.gauss.passes.edge].forEach((p, i) => { const v = at3(...A.gmPlace(p)); [V(1, 0, 0), V(0, 1, 0), V(0, 0, 1)].forEach((d, k) => { along(g.cross, 3 * i + k, v.clone().addScaledVector(d, -2.9), v.clone().addScaledVector(d, 2.9)); g.cross.paint(3 * i + k, 0); }); });
    ['all empty', 'B and C filled', 'A and C filled', 'A and B filled'].forEach((t, i) => g.labels.push(word(t, CORNER[i].clone().multiplyScalar(1.05).add(V(0, CORNER[i].y > 0 ? 6 : -4, 0)), { pill: true })));
    g.tag = word('this state', V(0, 0, 0), { token: 'ink', size: 13, pill: true }); g.labels.push(g.tag);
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
  function choose(p, name) { S.p = p; S.name = name || ''; const v = p ? at3(...A.gmPlace(p)) : V(0, 0, 0); gauss.here.put(0, v.x, v.y, v.z, 1); gauss.here.paint(0, 1); gauss.here.fade(0, p ? 1 : 0); gauss.tag.at.set(v.x, v.y + 8, v.z); gauss.tag.alpha = p && S.id === 'gauss' ? 1 : 0; lab.touch(); stage.invalidate(); said(); }

  /* ---------------------------------------------------------------- a ball and an ellipsoid in one box. Across: party A. Depth: party B. Up: party C */
  const put3 = (v) => V(v[0] * R, v[2] * R, v[1] * R), SEC = 72, RING = 96, box = { frame: crowd(rod(0.55), 12), dots: crowd(ball(2.4), 6), rings: crowd(K.solids.part(new T.TorusGeometry(2.5, 0.42, 10, 36), 0), 6), steps: crowd(rod(0.62), 12), lines: crowd(rod(0.24), 3 * SEC, false), circles: crowd(rod(0.3), 3 * RING, false), labels: [],
    solid: new T.Mesh(new T.SphereGeometry(R, 128, 80), new T.MeshStandardMaterial({ roughness: 0.5, metalness: 0 })), glass: new T.Mesh(new T.SphereGeometry(R, 96, 64), new T.MeshStandardMaterial({ roughness: 0.25, metalness: 0, transparent: true, opacity: 0.13, depthWrite: false })) };
  {
    const b = box, at = (i, a, j, c) => { const v = [0, 0, 0]; v[i] = a; if (j != null) v[j] = c; return v; }; let e = 0, n = 0;
    b.solid.matrixAutoUpdate = false; b.solid.castShadow = b.solid.receiveShadow = true; b.glass.renderOrder = 2; stage.scene.add(b.solid, b.glass);
    for (let i = 0; i < 3; i++) {
      const [j, k] = [0, 1, 2].filter((x) => x !== i);
      for (const x of [-1, 1]) for (const y of [-1, 1]) { const u = [0, 0, 0], v = [0, 0, 0]; u[i] = -1; v[i] = 1; u[j] = v[j] = x; u[k] = v[k] = y; along(b.frame, e, put3(u), put3(v)); b.frame.paint(e++, 1); }
      for (const x of [-1, 1]) { const m = put3(at(i, x)); b.rings.put(2 * i + (x + 1) / 2, m.x, m.y, m.z, 1, new T.Quaternion().setFromUnitVectors(V(0, 0, 1), m.clone().normalize())); b.rings.paint(2 * i + (x + 1) / 2, 0); }
      for (let q = 0; q < RING; q++) { const pt = (w) => { const v = [0, 0, 0], g = (w / RING) * 2 * Math.PI; v[j] = Math.cos(g); v[k] = Math.sin(g); return put3(v); }; along(b.circles, n, pt(q), pt(q + 1)); b.circles.paint(n++, 1); }
      b.labels.push(word(`party ${'ABC'[i]}`, put3(i === 0 ? [0, 1, -1] : i === 1 ? [-1, 0, -1] : [1, 1, 0]).multiplyScalar(1.12), { token: 'ink', size: 13, pill: true }));
    }
    for (let i = 0; i < 6; i++) b.dots.paint(i, 0); for (let i = 0; i < 12; i++) b.steps.paint(i, 0); for (let i = 0; i < 3 * SEC; i++) b.lines.paint(i, 0);
  }
  const four = { body: new T.Mesh(new T.BufferGeometry(), new T.MeshStandardMaterial({ roughness: 0.55, metalness: 0, side: T.DoubleSide })), top: crowd(ball(3), 1), labels: ['A', 'B', 'C', 'D'].map((t, i) => word(`in ${t}`, CORNER[i].clone().multiplyScalar(1.05).add(V(0, CORNER[i].y > 0 ? 6 : -4, 0)), { token: 'ink', pill: true })) };
  four.body.castShadow = four.body.receiveShadow = true; four.body.frustumCulled = false; stage.scene.add(four.body); four.top.put(0, 0, 0, 0, 1); four.top.paint(0, 0);
  /* the solid of all states with at least the chosen value */
  function placeFour() { const m = solid(-S.at, Less, LESS), g = four.body.geometry; four.made = m; g.setAttribute('position', new T.Float32BufferAttribute(m.pos, 3)); g.setAttribute('normal', new T.Float32BufferAttribute(m.nor, 3)); g.setIndex(m.idx); g.computeBoundingSphere(); stage.invalidate(); }
  const showFour = (on) => { four.body.visible = on; four.top.show(on); four.labels.forEach((t) => { t.alpha = on ? 1 : 0; }); };
  const showBox = (on) => { for (const k of ['frame', 'dots', 'rings', 'steps', 'lines', 'circles']) box[k].show(on); box.solid.visible = box.glass.visible = on; box.labels.forEach((t) => { t.alpha = on ? 1 : 0; }); }, state1 = () => S.p || NAMED.w.p, arc1 = () => S.s;
  /* the ellipsoid is the unit ball under the root of C: a symmetric matrix with this square. Where it is flat, a hair of thickness is left, so that the light stays defined */
  function placeBox() {
    const M = A.gmCloud(state1(), arc1()), E = A.eig3(M.C), root = E.l.map((v) => Math.max(2e-3, Math.sqrt(v))), L = [0, 1, 2].map((i) => [0, 1, 2].map((j) => [0, 1, 2].reduce((t, k) => t + E.V[i][k] * root[k] * E.V[j][k], 0))), o = [0, 2, 1];
    box.now = M; box.solid.matrix.set(...o.flatMap((i) => [...o.map((j) => L[i][j]), 0]), 0, 0, 0, 1); box.solid.matrixWorldNeedsUpdate = true;
    for (let i = 0; i < 3; i++) for (const x of [-1, 1]) { const [j, k] = [0, 1, 2].filter((z) => z !== i), n = 2 * i + (x + 1) / 2, m0 = [0, 0, 0], m1 = [0, 0, 0], t = M.C[i].map((v) => v * x); m0[i] = m1[i] = x; m1[j] = t[j]; const z = put3(t); box.dots.put(n, z.x, z.y, z.z, 1); along(box.steps, 2 * n, put3(m0), put3(m1)); along(box.steps, 2 * n + 1, put3(m1), put3(t)); }
    let n = 0; for (const [i, j] of [[0, 1], [1, 2], [2, 0]]) { const at = (q) => { const g = (q / SEC) * 2 * Math.PI; return put3([0, 1, 2].map((c) => 1.002 * (root[i] * Math.cos(g) * E.V[c][i] + root[j] * Math.sin(g) * E.V[c][j]))); }; for (let q = 0; q < SEC; q++) along(box.lines, n++, at(q), at(q + 1)); }
    lab.touch(); stage.invalidate();
  }

  /* ---------------------------------------------------------------- the 24 states as the middles of 24 edges */
  const C = X.cell, cell = { rods: crowd(rod(0.5), 24), big: crowd(ball(6, 32), 8), hollow: crowd(K.solids.part(new T.TorusGeometry(6, 0.42, 10, 56), 0), 8), none: [], small: crowd(ball(2.3), 24), pick: null, labels: [] }, put4 = (v) => { const p = A.cellPlace(v, S.turn); return V(p[0] * R, p[1] * R, p[2] * R); };
  cell.pick = new K.Picker(stage); cell.pick.add(cell.small.mesh, C.states.map((_, i) => ({ i })), 2.4);
  for (let i = 0; i < 8; i++) cell.hollow.paint(i, 1);
  /* where a weight would have to be below zero there can be no ball: one ring stands there, and it always faces the viewer */
  const rings = () => { const q = stage.camera.quaternion.clone(); for (let k = 0; k < 8; k++) { const o = cell.none[k]; cell.hollow.put(k, o ? o[0].x : 0, o ? o[0].y : 0, o ? o[0].z : 0, o ? Math.max(1e-3, o[1]) : 1e-3, q); cell.hollow.fade(k, o ? 1 : 0); } };
  let faced = ''; stage.ticks.push(() => { const k = stage.camera.quaternion.toArray().map((v) => v.toFixed(4)).join(); if (k !== faced) { faced = k; if (cell.none.some(Boolean)) rings(); } return false; });
  cell.tag = word('this state', V(0, 0, 0), { token: 'ink', size: 13, pill: true }); cell.labels.push(cell.tag);
  function place() {
    const H = C.hidden.map(put4), w = A.cellWeights(S.state, S.L, S.rule), e = C.edges[S.state];
    C.edges.forEach(([a, b], i) => { along(cell.rods, i, H[a], H[b], i === S.state ? 2.1 : 1); cell.rods.paint(i, i === S.state ? 0 : 1); });
    H.forEach((p, k) => { const r = Math.cbrt(8 * Math.abs(w[k])), neg = w[k] < -1e-9; cell.big.put(k, p.x, p.y, p.z, Math.max(1e-3, neg ? 1e-3 : r)); cell.big.paint(k, 0); cell.big.fade(k, neg || r < 0.02 ? 0 : 1); cell.none[k] = neg ? [p, r] : null; });
    rings();
    A.cellStates.forEach((v, i) => { const p = put4(v).multiplyScalar(S.L); cell.small.put(i, p.x, p.y, p.z, i === S.state ? 1.5 : 1); cell.small.paint(i, i === S.state ? 1 : 3); });
    const t = put4(A.cellStates[S.state]).multiplyScalar(S.L); cell.tag.at.set(t.x, t.y + 8, t.z);
    lab.touch(); stage.invalidate();
  }

  /* ---------------------------------------------------------------- an insulator on a square, cut in three. Each place has one column. All columns are equally thick, so height and volume are shares. Party A lies at the back */
  const IN = D.insulator, NP = IN.side * IN.side, cw = (2.1 * R) / IN.side, HIGH = 290, slab = () => K.solids.part(new T.BoxGeometry(cw * 0.84, 1, cw * 0.84).translate(0, 0.5, 0), 0), ins = { light: crowd(slab(), NP), dark: crowd(slab(), NP), cuts: crowd(rod(0.55), 3, false), rim: crowd(rod(0.3), 4, false), pick: null, labels: [] };
  const spot = (i) => V((Math.floor(i / IN.side) - (IN.side - 1) / 2) * cw, 0, ((IN.side - 1) / 2 - (i % IN.side)) * cw);
  ins.pick = new K.Picker(stage); ins.pick.add(ins.light.mesh, Array.from({ length: NP }, (_, i) => ({ i })), 1); ins.pick.add(ins.dark.mesh, Array.from({ length: NP }, (_, i) => ({ i })), 1);
  for (let i = 0; i < NP; i++) { ins.light.paint(i, 3); ins.dark.paint(i, 5); } for (let i = 0; i < 3; i++) ins.cuts.paint(i, 0);
  { const e = (IN.side * cw) / 2, c = [V(-e, 0, -e), V(e, 0, -e), V(e, 0, e), V(-e, 0, e)]; for (let i = 0; i < 4; i++) { along(ins.rim, i, c[i], c[(i + 1) % 4]); ins.rim.paint(i, 1); } }
  ins.names = [0, 1, 2].map((i) => word(`party ${'ABC'[i]}`, V(0, 0, 0), { token: 'ink', size: 13, pill: true })); ins.tag = word('this place', V(0, 0, 0), { token: 'ink', size: 13, pill: true }); ins.labels = [...ins.names];
  /* the two parts of each column, as shares: of an orbital, of one eighth of log 2, or of one unit of the Chern number */
  const insShares = () => { const M = IN.maps[`${S.cut}|${S.m}`], none = M.sums.gm < 0.05, k = 1e-6, n = -1.5 * Math.PI; return S.what === 'f' ? { a: none ? null : M.f.map((v) => v * k), b: none ? null : M.g.map((v) => v * k) } : S.what === 'gm' ? { a: M.gm.map((v) => (v * k) / IN.unit), b: null } : { a: M.tri.map((v) => Math.max(0, v * k * n)), b: M.tri.map((v) => Math.max(0, -v * k * n)) }; };
  function placeIns() {
    const { a, b } = insShares(), thin = V(1e-3, 1e-3, 1e-3), e = (IN.side * cw) / 2, C = A.chernCut(S.cut); let top = -1, best = 0;
    for (let i = 0; i < NP; i++) { const p = spot(i), u = a ? a[i] * HIGH : 0, v = b ? b[i] * HIGH : 0; ins.light.put(i, p.x, 0, p.z, V(1, Math.max(0.12, u), 1)); ins.light.paint(i, u > 0.12 ? 3 : 6); ins.dark.put(i, p.x, u, p.z, v > 0.02 ? V(1, v, 1) : thin); if (u + v > best) { best = u + v; top = i; } }
    C.lines.forEach(([x, y], i) => along(ins.cuts, i, V(0, 0.4, 0), V(x * e, 0.4, -y * e)));
    C.parties.forEach(([x, y], i) => ins.names[i].at.set(x * e, 3, -y * e));
    const i = S.pin >= 0 ? S.pin : top, v = i < 0 ? 0 : (a ? a[i] : 0) + (b ? b[i] : 0); ins.drawn = { a, b, top, best: best / HIGH };
    insTag(i, v, a && b && b[i] > a[i]); lab.touch(); stage.invalidate();
  }
  function insTag(i, v, second) { const p = i < 0 ? V(0, 0, 0) : spot(i), on = S.id === 'chern' && i >= 0 && v > 0; ins.at = on ? { i, v } : null; ins.tag.at.set(p.x, v * HIGH + 7, p.z); ins.tag.alpha = on && S.pin >= 0 ? 1 : 0; const e = A.$('#place'); if (e) e.textContent = on ? `${S.pin >= 0 ? 'The place that you chose' : 'The highest column'}, in party ${'ABC'[+IN.cut[S.cut][i]]}: ${insSay(v, second)}.` : 'No column: nothing is forced here.'; }
  const insSay = (v, second) => (S.what === 'f' ? `${(100 * v).toFixed(v < 0.001 ? 3 : 1)} % of ${second ? 'the partner' : 'the orbital'}` : S.what === 'gm' ? `${num(v * IN.unit, 5)}, or ${(100 * v).toFixed(v < 0.001 ? 3 : 1)} % of one eighth of log 2` : `${second ? '\u2212' : '+'}${num(v)} of a unit`);

  /* ---------------------------------------------------------------- views */
  const VIEW = { chern: { angle: { yaw: -0.46, pitch: 0.5, persp: 0.5 }, front: { yaw: 0, pitch: 0.06, persp: 0.3 }, top: { yaw: 0, pitch: Math.PI / 2, persp: 0 } }, box: { angle: { yaw: -0.52, pitch: 0.27, persp: 0.45 }, front: { yaw: 0, pitch: 0, persp: 0 }, top: { yaw: 0, pitch: Math.PI / 2, persp: 0 } }, four: { angle: { yaw: 0.42, pitch: 0.26, persp: 0.5 }, front: { yaw: 0, pitch: 0, persp: 0 }, top: { yaw: 0, pitch: Math.PI / 2, persp: 0 } }, gauss: { angle: { yaw: 0.42, pitch: 0.26, persp: 0.5 }, front: { yaw: 0, pitch: 0, persp: 0 }, top: { yaw: 0, pitch: Math.PI / 2, persp: 0 } }, cell: { angle: { yaw: -0.55, pitch: 0.32, persp: 0.6 }, front: { yaw: 0, pitch: 0, persp: 0 }, top: { yaw: 0, pitch: Math.PI / 2, persp: 0 } } };
  const bounds = () => (S.id === 'chern' ? new T.Box3(V(-R * 1.1, -2, -R * 1.1), V(R * 1.1, R * 1.1, R * 1.1)) : S.id === 'box' ? new T.Box3(V(-R * 1.12, -R * 1.1, -R), V(R * 1.24, R * 1.08, R * 1.2)) : S.id !== 'gauss' ? new T.Box3(V(-R * 1.08, -R * 1.08, -R * 1.08), V(R * 1.08, R * 1.08, R * 1.08)) : new T.Box3(V(-R * 1.06, -R * 1.2, -R), V(R * 1.06, R * 1.2, R))), home = () => stage.rig.frame(bounds(), { yaw: stage.rig.goal.yaw, pitch: stage.rig.goal.pitch, persp: stage.rig.goal.persp }, 1.07 + 30 / Math.max(200, stage.h)); // the names have one size in pixels
  const press = (sel, fn) => document.querySelectorAll(sel + ' button').forEach((b) => b.setAttribute('aria-pressed', String(fn(b))));
  function look(v, now) { const o = (VIEW[S.id] || {})[v]; if (!o) return; S.view = v; Object.assign(stage.rig.goal, o); stage.rig.go({ ...home(), ...o }, now); press('#cam', (b) => b.dataset.v === v); }
  /* turn so that the cut faces the reader */
  const FACE = [{ yaw: 1.02, pitch: 0.24 }, { yaw: 0.34, pitch: 0.22 }, { yaw: 0.5, pitch: 0.66 }];
  function face(now) { if (S.party < 0) return look('angle', now); const o = { ...FACE[S.party], persp: 0.5 }; S.view = ''; press('#cam', () => false); Object.assign(stage.rig.goal, o); stage.rig.go({ ...home(), ...o }, now); }
  function select(id, now) {
    S.id = id; if (id === 'box' && !S.p) choose(NAMED.w.p.slice(), NAMED.w.t);
    const g = id === 'gauss', c = id === 'cell', b = id === 'box', f4 = id === 'four', n3 = id === 'chern', solidView = g || c || b || f4 || n3;
    for (const k of ['frame', 'dots', 'rings', 'cross', 'here']) gauss[k].show(g);
    gauss.body.visible = g; gauss.cap.visible = g && S.party >= 0; gauss.labels.forEach((t) => { t.alpha = g ? 1 : 0; }); gauss.tag.alpha = g && S.p ? 1 : 0;
    for (const k of ['rods', 'big', 'hollow', 'small']) cell[k].show(c);
    showBox(b); showFour(f4); lab.mat.depthTest = !f4; gauss.here.show(g || f4); gauss.frame.show(g || f4); gauss.dots.show(g || f4); gauss.dots.fade(4, f4 ? 0 : 1); if (f4) { placeFour(); for (let i = 0; i < 12; i++) along(gauss.frame, i, ...gauss.halves[i], 1); }
    cell.labels.forEach((t) => { t.alpha = 0; }); cell.tag.alpha = c ? 1 : 0;
    for (const k of ['light', 'dark', 'cuts', 'rim']) ins[k].show(n3); ins.labels.forEach((t) => { t.alpha = n3 ? 1 : 0; }); ins.tag.alpha = 0;
    floor.position.y = g ? -R * 1.34 : b ? -R * 1.16 : n3 ? -0.1 : -R * 1.3; floor.visible = solidView;
    A.$('#stage').hidden = !solidView; A.$('#flat').hidden = solidView; A.$('.work').classList.toggle('split', solidView && !still); A.$('#cam').hidden = !solidView; A.$('#console').hidden = !solidView || still;
    if (g) { body(); square(); } else { gauss.sheet.visible = false; gauss.edge.show(false); gauss.lines.show(false); }
    if (c) place(); if (b) placeBox(); if (n3) placeIns();
    press('#ex', (b) => b.dataset.id === id);
    A.$('#hint').textContent = n3 ? 'Drag to turn, scroll to zoom. Click a column to read its share' : g || f4 ? 'Drag to turn, scroll to zoom. Click the solid to read a state' : b ? 'Drag to turn, scroll to zoom. Front and From above show two parties at a time' : 'Drag to turn, scroll to zoom. Click a small ball to choose a state';
    fill();
    if (g) choose(S.p, S.name);
    if (solidView) { setTimeout(() => stage.resize(), 30); stage.resize(); if (g && S.party >= 0) face(now); else look('angle', now); }
    theme();
    if (!still) { try { history.replaceState(null, '', location.pathname + location.search + (id === 'all' ? '' : '#' + id)); } catch (e) { /* file pages may refuse */ } }
    A.say({ all: 'Three papers and their claims.', gauss: 'The tetrahedron of all states of three single modes.', box: 'A ball and an ellipsoid in one box.', four: 'One particle that four parties share.', chern: 'An insulator on a square, cut in three.', cell: 'The 24 states and eight hidden states.', bell: 'Two Bell tables.' }[id]);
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
  const cellSay = () => { const w = A.cellWeights(S.state, S.L, S.rule), lowest = Math.min(...w), fr = (v) => num(v, 3).replace('-', '\u2212'); return S.rule === 'both' ? (lowest < -1e-9 ? `Two hidden states would need the weight ${fr(lowest)}. A weight cannot be below zero, so this model fails. And no other model works either: the bound holds for every model.` : `The weights are ${fr((1 + 2 * S.L) / 8)} on the two ends of the line, 0.125 on four others, and ${fr((1 - 2 * S.L) / 8)} on the two opposite ends. The model gives all 288 probabilities exactly.`) : S.L > 0.9995 ? 'Each state is one half of one end of its line and one half of the other end. The model gives all 288 probabilities exactly. But two mixtures that look the same can get different weights.' : `Each end of the line has the weight ${fr(S.L / 2 + (1 - S.L) / 8)}, and the noise is spread evenly over all eight.`; };
  function fill() {
    const id = S.id; ways = state = fan = null;
    if (id === 'gauss') {
      ways = h('div', { class: 'fig' }); state = h('div', {});
      con.replaceChildren(
        h('div', {}, fact('proved', 'Three single modes: settled.', 'Each state is one point of this solid, up to changes inside one party. The amount GM2 that all three share beyond their pairs is never negative. It is zero exactly on the six edges and in the centre, and largest in the middle of each face. ', h('a', { href: 'gaussian.html#theorem-5' }, 'Statement and proof')), fact('here', 'Why never negative? One picture.', 'Each state has an ellipsoid in a box, and the amount compares its volume with that of a ball. ', h('button', { class: 'btn', id: 'tobox', onclick: () => select('box') }, 'Ball in a box')),
          range('lev', 'Show the states with at most', 0, 0.217, 0.0005, S.h, (v) => { S.h = v; body(); said(); }, (v) => num(v)), h('p', { class: 'note', id: 'pc' }, '')),
        h('div', {}, h('h3', {}, 'Named states'), h('div', { class: 'opt', id: 'named' }, Object.entries(NAMED).map(([k, n]) => h('button', { class: 'btn', 'data-k': k, onclick: () => choose(n.p, n.t) }, n.t))), state),
        h('div', {}, h('h3', {}, 'Two lines hold every state'), fan = h('div', { class: 'fig', id: 'fan' }), note('Across: the sum of the squares of three products of correlations, each of them through one party. Up: the amount GM2. Grey: states of three single modes on a grid. Ring: the chosen state. States with more modes lie between the same two lines. Squares: the critical ring of Majorana modes, cut into three equal parts. Its limit for many modes is known from field theory, one eighth of log 2, or 0.0866. Dashed: the largest quotient that was found.')),
        h('div', {}, h('h3', {}, 'The amount on three straight ways from the centre'), ways, note('Across: the distance from the centre, as in the solid. Dotted: the level of the slider.')),
        h('div', {}, h('h3', {}, 'One party maximally mixed'), seg('mix', 'The party that is maximally mixed', [['-1', 'None'], ['0', 'A'], ['1', 'B'], ['2', 'C']], String(S.party), (k) => { S.party = +k; square(); face(); }), note('That party is empty as often as it is filled. These states are a square through the centre. The solid is cut open along it. Its lines join states with equal amounts, in steps of 0.02; the thick one is at the height of the other saddles.')),
        h('div', {}, h('h3', {}, 'With any number of modes'), fact('proved', 'Never negative, if one party is maximally mixed.', 'Proved by the deep pass on 1 January. ', h('a', { href: 'gaussian.html#proposition-4' }, 'A short proof')), fact('here', 'In that case the sharp bound is settled too.', 'The amount is at least one quarter of Tr(P \u2212 P\u00b2), where P holds the squares of the correlations between that party and a second one. One quarter is the best number. The deep pass expected it and left it open on 2 January; the ball in the box led to a proof. ', h('a', { href: 'gaussian.html#proposition-4' }, 'Statement and proof')), fact('proved', 'Never negative at all, for free fermions.', 'And zero exactly for states that are built from pairs. This was open in the deep pass. This atlas proved it on 2 January, and an audit of the deep pass, which had read the proof, derived it again and found no error. No human expert has read it. ', h('a', { href: 'gaussian.html#theorem-2' }, 'Statement and proof')), fact('proved', 'And at most one half of log(125/81) for each mode of the smallest party.', 'Copies of the state in the middle of a face reach this value, and nothing else does. Proved in this atlas on 2 January, and confirmed by the same audit. ', h('a', { href: 'gaussian.html#theorem-3' }, 'Statement and proof')), fact('proved', 'And at least one sixteenth of the squares of what does not come from pairs.', 'Three products of correlations are zero for states that are built from pairs. The sum of their squares, divided by 16, is the best lower bound of this kind. The same audit, which had read this proof, derived it again and found no error. ', h('a', { href: 'gaussian.html#theorem-2' }, 'Statement and proof')), fact('here', 'And at most 0.2701 times the same sum.', 'So up to a factor of 4.4 the amount is a fixed part of that sum: three products of correlations, each of them through one party. And if the amount is small, then the state is close to one that is built from pairs, and how close does not depend on the size. ', h('a', { href: 'gaussian.html#theorem-8' }, 'Statement and proof')), fact('open', 'Open: more exact upper bounds, and other contractions.', '', h('a', { href: 'gaussian.html#s-what-is-open' }, 'The open questions'))));
      said();
    } else if (id === 'box') {
      const vol = h('div', { class: 'bigs' }), curve = h('div', { class: 'fig', id: 'curve' }), at = h('p', { class: 'note', id: 's-say' }), bars = h('div', {}), W = state1().slice(), lbl = ['all empty', 'B, C filled', 'A, C filled', 'A, B filled'];
      const upd = () => {
        placeBox(); const M = box.now, g = A.gmCloud(state1(), 1), flat3 = !Number.isFinite(M.v) || M.v > 12, d = A.gmCurve(440, 240, css, state1(), S.s, 11), p3 = (3 * state1().reduce((t, v) => t + v * v, 0) - 1) / 2;
        vol.replaceChildren(...[['Volume of the ellipsoid', flat3 ? 'zero' : `${(100 * M.part).toFixed(1)} % of the ball`], [S.s === 1 ? 'GM2, the log of ball / ellipsoid' : 'Log of ball / ellipsoid', flat3 ? 'infinite' : num(M.v)], ['Correlations: A with B, B with C, C with A', [M.AB, M.BC, M.CA].map((v) => num(Math.abs(v) < 5e-4 ? 0 : v, 2).replace('-', '\u2212')).join(', ')]].map(([k, v]) => h('div', {}, h('span', {}, k), h('b', {}, v))));
        curve.innerHTML = `<svg viewBox="0 0 440 240" role="img" aria-label="The logarithm of the volume of the ball divided by that of the ellipsoid, over the number s, from 0 to 1.5. At 1 it is ${num(g.v)}">${d.svg}</svg>`;
        at.textContent = S.s === 1 ? 'At s = 1 the picture shows GM2, a number from four copies of the state.' : S.s === 1.5 ? `At s = 1.5 the picture shows a number from three copies: p3, the third moment of the fermionic partial transpose. Here p3 = ${num(p3, 3).replace('-', '\u2212')}.` : S.s === 0 ? 'At s = 0 the correlations between the parties do not count. So the three numbers are independent, and the ellipsoid is the ball.' : 'Between the marks the picture shows no quantity that we know from elsewhere. But the same proof holds for each s.';
        bars.replaceChildren(h('div', { class: 'four' }, state1().map((v, i) => [h('span', {}, lbl[i]), h('i', { style: `width:${(v * 100).toFixed(1)}%` }), h('b', {}, num(v, 3))])), h('p', { class: 'note' }, S.name ? `${S.name}. ` + (Object.values(NAMED).find((n) => n.t === S.name) || { say: '' }).say : 'A state of your own.'));
      };
      const pick = (p, t) => { choose(p.slice(), t); p.forEach((v, i) => { W[i] = v; const e = A.$('#b' + i); if (e) { e.value = v; e.parentNode.querySelector('output').textContent = num(v, 2); } }); upd(); };
      const own = (i) => range('b' + i, lbl[i], 0, 1, 0.01, W[i], (v) => { W[i] = v; const t = W.reduce((a, b) => a + b, 0); if (t > 1e-6) { choose(W.map((x) => x / t), ''); upd(); } }, (v) => num(v, 2));
      con.replaceChildren(
        h('div', {}, fact('here', 'Why the amount is never negative.', 'Each state of three single modes has three ordinary random numbers, one for each party. Grey: the shape of their cloud, an ellipsoid. It touches all six sides of the box. If the state is built from pairs, the numbers are independent, and the ellipsoid is the ball. GM2 is the logarithm of the volume of the ball divided by that of the ellipsoid. No ellipsoid in a box is larger than the ball: that is Hadamard\u2019s inequality of 1893. ', h('a', { href: 'gaussian.html#theorem-5' }, 'Statement and proof')), vol, note('Ring: the middle of a side, where the ball touches it. Dot: where the ellipsoid touches it. The two steps from the ring to the dot are the correlations with the two other parties.')),
        h('div', {}, h('h3', {}, 'The state'), h('div', { class: 'opt', id: 'named' }, Object.entries(NAMED).map(([k, n]) => h('button', { class: 'btn', 'data-k': k, onclick: () => pick(n.p, n.t) }, n.t))), bars, h('details', {}, h('summary', {}, 'Mix your own'), h('div', { class: 'even' }, [0, 1, 2, 3].map(own)), note('Four weights. The page divides them by their sum.'))),
        h('div', {}, h('h3', {}, 'One proof for two quantities'), range('weight', 'The number s', 0, 1.5, 0.01, S.s, (v) => { S.s = v; upd(); }, (v) => num(v, 2)), h('div', { class: 'opt', style: 'margin-top:9px' }, [[1, 'Four copies: s = 1'], [1.5, 'Three copies: s = 1.5']].map(([v, t]) => h('button', { class: 'btn', onclick: () => { const e = A.$('#weight'); e.value = v; e.dispatchEvent(new Event('input')); } }, t))), at, curve, note('The number s says how strongly the correlations between the parties count: the three numbers have the covariance 1 \u2212 s\u00b7S\u00b2/2, where the matrix S holds these correlations. Across: s. Up: the logarithm of the volume of the ball divided by that of the ellipsoid. Ring: GM2. Dashed: a lower bound for each s.')),
        h('div', {}, h('h3', {}, 'With any number of modes'), fact('here', 'The same, in more dimensions.', 'Then there are three groups of random numbers. GM2 is one half of their total correlation. This is never negative, and it is zero exactly if the groups are independent. That is the case exactly for states that are built from pairs. ', h('a', { href: 'gaussian.html#theorem-1' }, 'The identity'), ', ', h('a', { href: 'gaussian.html#theorem-2' }, 'the bounds')), fact('here', 'Three copies are enough for a bound.', 'The square of p3 is at most the product of the traces of the third powers of the three reduced states. They are equal exactly for states that are built from pairs. And the gap between them gives an upper bound of GM2, which is good if the correlations between the parties are weak. ', h('a', { href: 'gaussian.html#theorem-9' }, 'Statement and proof')), fact('here', 'Not for spins.', 'The ordinary partial transpose of spins is another map. For it the inequality is false.')));
      upd();
    } else if (id === 'four') {
      const st = h('div', {}), many = h('div', { class: 'fig', id: 'many' }), size = h('p', { class: 'note', id: 'f4' }), lbl = ['in A', 'in B', 'in C', 'in D'];
      const upd = () => {
        const t = S.q.reduce((a, b) => a + b, 0) || 1, p = S.q.map((v) => v / t), v = A.share(p), some = p.filter((x) => x > 5e-4).length;
        st.replaceChildren(h('div', { class: 'four' }, p.map((x, i) => [h('span', {}, lbl[i]), h('i', { style: `width:${(x * 100).toFixed(1)}%` }), h('b', {}, num(x, 3))])), h('p', { style: 'margin:7px 0 0' }, h('b', { style: 'font-weight:620' }, `Value ${num(v)}. `), some < 3 ? 'At most two parties share the particle, so the state is built from pairs.' : `${some === 3 ? 'Three' : 'All four'} parties share the particle.`));
        const z = at3(...A.gmPlace(p)); gauss.here.put(0, z.x, z.y, z.z, 1); gauss.here.paint(0, 1); gauss.here.fade(0, 1); gauss.tag.at.set(z.x, z.y + 8, z.z); gauss.tag.alpha = 1; lab.touch(); stage.invalidate();
        size.textContent = S.at > A.GM_TOP ? 'Only states that all four share reach this value: the solid no longer touches the faces.' : S.at > 1e-3 ? 'The solid touches each face around its middle. On a face only three parties share the particle.' : 'The whole tetrahedron without its six edges.';
      }, pick = (q) => { S.q = q.slice(); q.forEach((v, i) => { const e = A.$('#q' + i); e.value = v; e.parentNode.querySelector('output').textContent = num(v, 2); }); upd(); };
      four.pick = pick;
      const d = A.shareBars(440, 220, css, 11); many.innerHTML = `<svg viewBox="0 0 440 220" role="img" aria-label="The value if the particle is spread evenly over 2 to 12 parties. It is zero for two and grows with their number">${d.svg}</svg>`;
      con.replaceChildren(
        h('div', {}, fact('here', 'The theorem holds for any number of parties.', 'The multi-entropy of q parties is at least one half of the sum of the entropies of the single parties. The two are equal exactly for states that are built from pairs. It needs 2 to the power q \u2212 1 copies of the state: four for three parties, eight for four. And it needs the signs that fermions get when copies are exchanged. Without them it is false from four parties on. With them one more thing holds, for every pure state of fixed parity: if two parties are merged, the multi-entropy never grows. ', h('a', { href: 'gaussian.html#theorem-10' }, 'Statement and proof')), note('Here: one particle that four parties share. A point of the tetrahedron says how likely it is found with each of them. On the six {dark} edges at most two share it, and the value is zero.'),
          range('at', 'Show the states with at least', 0, Math.floor(A.SHARE_TOP * 1000) / 1000, 0.001, S.at, (v) => { S.at = v; placeFour(); upd(); }, (v) => num(v, 3)), size),
        h('div', {}, h('h3', {}, 'One state'), h('div', { class: 'opt', id: 'named4' }, [['Two share it', [0.5, 0.5, 0, 0]], ['Three share it', [1 / 3, 1 / 3, 1 / 3, 0]], ['All four share it', [0.25, 0.25, 0.25, 0.25]], ['Mostly in A', [0.7, 0.1, 0.1, 0.1]]].map(([t, q]) => h('button', { class: 'btn', onclick: () => pick(q) }, t))), st, h('div', { class: 'even' }, [0, 1, 2, 3].map((i) => range('q' + i, lbl[i], 0, 1, 0.01, S.q[i], (v) => { S.q[i] = v; upd(); }, (v) => num(v, 2)))), note('Four weights. The page divides them by their sum.')),
        h('div', {}, h('h3', {}, 'Shared evenly by more and more parties'), many, note('Up: the multi-entropy minus one half of the sum of the entropies. Two parties: zero.')));
      upd();
    } else if (id === 'chern') {
      const big = h('div', { class: 'bigs' }), place3 = h('p', { class: 'note', id: 'place' }), what = h('p', { class: 'note', id: 'what-say' }), c1 = h('div', { class: 'fig', id: 'chern1' }), c2 = h('div', { class: 'fig', id: 'chern2' }), c3 = h('div', { class: 'fig', id: 'chern3' }), pays = h('p', { class: 'note', id: 'pays' }), third = (v) => num(v, 4);
      const upd = () => {
        const M = IN.maps[`${S.cut}|${S.m}`], Q = M.sums, nu = A.chernNumber(+S.m), sg = (v) => String(v).replace('-', '\u2212');
        what.textContent = S.what === 'f' ? (nu ? '{Pale}: the filled orbital at the meeting point. {Black}: its partner, which runs along the edge. The height of a column is the share of this place. The parties cannot sort the orbital out: each holds one third of it, and if they turn their thirds against each other by one third of a turn, it leaves the filled orbitals completely.' : 'No columns. With the Chern number 0 no such orbital is forced. The least singular value of the twist is far from 0.') : S.what === 'gm' ? 'The height is the contour of this place: its part of GM2. It is never below zero. It sits at the meeting point and, if there is an edge mode, where the cuts run into the edge.' : 'The trace of three products of correlations, spread over the places. {Pale}: plus. {Black}: minus. Around the meeting point it adds up to the Chern number, and the edge holds the opposite.';
        what.textContent = A.toned(what.textContent);
        big.replaceChildren(...[['Chern number', sg(nu)], ['Least singular value of the twist', M.least[0] < 1e-3 ? M.least[0].toFixed(5) : num(M.least[0], 3)], ['The next one', num(M.least[1], 3)], ...(nu ? [['Shares of A, B and C in the orbital', Q.f.map(third).join(', ')]] : []), ['GM2 near the centre', num(Q.mid, 4)], ['GM2 of the rest, mostly the edge', num(Q.gm - Q.mid, 4)], ['Proved for one meeting point', nu ? `at least ${num(IN.bound, 4)}` : 'at least 0']].map(([k, v]) => h('div', {}, h('span', {}, k), h('b', {}, v))));
        for (const [el, z] of [[c1, 0], [c2, 1]]) { const d = A.chernCurve(440, 236, css, { zoom: z, now: +S.m }); el.innerHTML = `<svg viewBox="0 0 440 236" role="img" aria-label="${z ? 'The same curve near its lowest point. At m = 1.55, 1.6, 1.65 and 1.7 it lies below the expected least value, by up to 0.26 percent' : 'GM2 at one meeting point for 59 numbers m from 0.05 to 3. It falls from 0.19 to 0.086, rises near m = 2 and then falls towards zero. Up to m = 2 it stays above the proved bound 0.0731'}">${d.svg}</svg>`; }
        const least = M.least[0], price = 2 * A.priceLow(least), d3 = A.priceChart(440, 260, css, {});
        c3.innerHTML = `<svg viewBox="0 0 440 260" role="img" aria-label="${d3.n} states of three single modes as dots. All lie above a curve that falls from 0.0731 at the singular value 0 to zero at one half">${d3.svg}</svg>`;
        pays.textContent = least < 0.5 ? `The square above: its least singular value is ${least < 1e-3 ? least.toFixed(5) : num(least, 3)}. For a fixed number of particles each one counts four times, so the whole square must have a GM2 of at least ${num(price, 3)}. It has ${num(Q.gm, 3)}.` : `The square above: its least singular value is ${num(least, 3)}. Above one half nothing must be paid. It has ${num(Q.gm, 4)}.`;
        placeIns();
      };
      con.replaceChildren(
        h('div', {}, fact('here', 'A Chern number costs entanglement of three parties.', 'Take an insulator of free fermions in the plane, and cut the plane into three parts that meet in one point. If the Chern number is \u03bd, then GM2 is at least one half of |\u03bd| times log(125/108), whatever the insulator and the angles are. ', h('a', { href: 'gaussian.html#theorem-13' }, 'Statement and proof'), '. Most of GM2 sits near the point. ', h('a', { href: 'gaussian.html#theorem-12' }, 'Statement and proof')),
          seg('ins-what', 'What the columns show', [['f', 'The shared orbital'], ['gm', 'Where GM2 sits'], ['tri', 'Where the Chern number sits']], S.what, (k) => { S.what = k; S.pin = -1; upd(); }), what, place3),
        h('div', {}, h('h3', {}, 'The cut'), seg('ins-cut', 'The cut', [['star', 'Three equal parts'], ['T', 'One half, two quarters']], S.cut, (k) => { S.cut = k; S.pin = -1; upd(); })),
        h('div', {}, h('h3', {}, 'The insulator'), seg('ins-m', 'The number m of the insulator', [['1', 'm = 1'], ['1.65', 'm = 1.65'], ['-1', 'm = \u22121'], ['2.5', 'm = 2.5']], S.m, (k) => { S.m = k; S.pin = -1; upd(); }), big, note('An open square with 28 places a side. Near the centre: within a quarter of the side.')),
        h('div', {}, h('h3', {}, 'One meeting point, for every insulator of this kind'), c1, note('A square without edges, cut into one half and two quarters. There are four equal meeting points; this is one quarter of GM2. Line: what is proved. Dashed: one eighth of log 2, the value for an ideal edge, which was expected to be the least one. Hollow points: the size of the square still matters.'), c2, note('Near m = 1.65 the value falls below the dashed line, as the published numbers do. Dotted: the least value that a search found, also away from this family of insulators.')),
        h('div', {}, h('h3', {}, 'What a small singular value costs'), c3, note('Each grey dot is a state of three single modes. {Dark} line below: the bound for every state of free fermions, whatever its size. So a state whose twist has a singular value below one half shares something among all three parties.'), pays),
        D.models && D.models.insulator ? h('div', {}, h('h3', {}, 'The shared orbital as a solid object'), ['light', 'dark'].map((t) => h('img', { class: t === 'light' ? 'lt' : 'dk', src: `stills/insulator-${t}.webp`, width: 1680, height: 945, alt: t === 'light' ? 'A grey plate with three thin lines from its centre. In the centre stand four tall columns with a few low ones around them. Small blocks run along the whole edge, with a tower where each line ends' : '', loading: 'lazy', style: 'width:100%;height:auto;border-radius:8px;margin:0 0 9px' })), A.cad('insulator'), note('For m = 1 and three equal parts, path traced from the CAD file. In the centre stands the orbital, and along the edge its partner. 1 percent of an orbital is 3.1 mm high. ' + A.CAD_NOTE)) : '');
      upd();
    } else if (id === 'cell') {
      const say = h('p', { id: 'cs' }, cellSay()), ld = h('div', { class: 'fig' }), rungs = () => { const d = A.ladder({ w: 430, col: css, now: S.L }); ld.innerHTML = `<svg viewBox="0 0 430 ${d.h}" role="img" aria-label="Four fragments and the largest visibility up to which hidden states can explain them: 1, three quarters, two thirds, one half">${d.svg}</svg>`; }, upd = () => { place(); say.textContent = cellSay(); rungs(); };
      con.replaceChildren(
        h('div', {}, fact('proved', 'Eight hidden states are enough.', 'The {black} balls are the corners of a 16-cell, a solid in four dimensions. Each of its 24 edges has one of the 24 states in its middle. Fewer than eight cannot do it at the threshold.')),
        h('div', {}, h('h3', {}, 'What must the hidden states respect?'), seg('rule', 'The rules for hidden states', [['ask', 'The rule for questions'], ['both', 'Both rules']], S.rule, (k) => { S.rule = k; if (k === 'both' && S.L > 0.5) { S.L = 0.5; A.$('#vis').value = 0.5; A.$('#vis').dispatchEvent(new Event('input')); } upd(); }), note('Rule for questions: questions that look the same get the same answers. Rule for states: mixtures that look the same get the same weights.'),
          range('vis', 'Visibility', 0, 1, 0.01, S.L, (v) => { S.L = v; upd(); }, (v) => num(v, 2)), h('div', { class: 'who', style: 'color:var(--ink);grid-template-columns:1fr' }, say)),
        h('div', {}, h('h3', {}, 'Up to which visibility do both rules work?'), ld, note('The last value, one half, was published before the paper. The value 3/4 is new outside, as far as checked. The {dark} line is the visibility above.')),
        h('div', {}, range('fourth', 'Turn in the fourth dimension', -1.57, 1.57, 0.01, S.turn, (v) => { S.turn = v; place(); }, (v) => `${Math.round((v * 180) / Math.PI)}°`), note('The solid lives in four dimensions. This is its shadow in three. A shadow keeps the middle of a line in the middle.')));
      rungs();
    } else if (id === 'bell') {
      const t = (law) => { const d = A.bellTable(law, 420, css, 12); return h('div', {}, h('h3', {}, A.BELL_LAWS[law] + (law === 'conjugate' ? ': the definition in the paper' : ': what the sources, the script and the Lean file use')), svg(d, `${A.BELL_LAWS[law]}: ${d.seen} of 16 outcomes occur`), h('p', {}, law === 'same' ? `${d.seen} of the 16 outcomes occur. Two independent quadratic rules exclude the other ${16 - d.seen}. One of them has the constant 1: it says that the outcome II never comes.` : `All ${d.seen} outcomes occur. So no rule holds at all, and the rule that the paper gives for this state is false for its own definition.`)); };
      flat.replaceChildren(h('div', { class: 'page' }, h('h2', {}, 'One state, two definitions'), h('p', { class: 'lead2' }, 'Two copies of the state (1, 2, 2, 3i) on two qubits are measured in the Bell basis. There are 16 outcomes, one for each pair of Pauli matrices. The area of a square is the probability of the outcome. A cross says that a quadratic rule excludes the outcome.'), h('div', { class: 'two2' }, t('same'), t('conjugate')), claims('bell')));
    } else {
      const d = A.gmFace(250, css, 11), c = A.cellFlat(250, css, {}), b = A.bellTable('same', 236, css, 10.5), cards = { gauss: svg(d, 'Contour lines of the amount for one particle that is in A, in B or in C'), cell: svg(c, 'The 24 states in the middles of the 24 edges between eight hidden states'), bell: svg(b, 'The outcomes of a Bell measurement on two equal copies') };
      flat.replaceChildren(h('div', { class: 'page' }, h('div', { class: 'cards3' }, ['gauss', 'cell', 'bell'].map((k) => h('button', { class: 'card', 'data-go': k, onclick: () => select(k) }, h('b', {}, X.papers[k].name), h('span', { class: 'note' }, `${X.papers[k].no}, ${X.papers[k].date}. Register ${X.papers[k].ids}`), cards[k], h('span', {}, X.papers[k].asks), h('span', { style: 'font-weight:560' }, X.papers[k].says)))),
        h('button', { class: 'card wide', 'data-box': 1, onclick: () => select('box') }, h('b', {}, 'One picture of the proof: a ball in a box'), h('span', { class: 'note' }, 'From this atlas, for the first paper. Agent-written; no human expert has reviewed it'), h('div', { class: 'fig', html: (() => { const w = 232, B = [[0.5, 0.5, 0, 0], [0.5, 0.25, 0.1875, 0.0625], [0, 1 / 3, 1 / 3, 1 / 3]].map((p) => A.gmBox(w, css, p, { size: 11 })); return `<svg viewBox="0 0 ${3 * w} ${B[0].h.toFixed(1)}" role="img" aria-label="Three boxes, each with an ellipsoid that touches all six sides. From left to right it gets thinner" style="max-width:${3 * w}px">${B.map((d, i) => `<g transform="translate(${i * w} 0)">${d.svg}</g>`).join('')}</svg>`; })() }), h('span', {}, 'GM2 compares two volumes: a ball, and an ellipsoid that touches all six sides of the same box. No ellipsoid in a box is larger than the ball: that is Hadamard\u2019s inequality of 1893. So GM2 is never negative.')),
        h('h2', {}, 'What holds, and what was known'), h('p', { class: 'lead2' }, 'Two separate questions for each claim. Does it hold? The deep pass checked that with its own code and proofs. Was it known? It looked in the primary sources. “New” says only that nobody was found who has it. The verdicts are agent-written. No human expert has reviewed them.'), claims(), h('p', { class: 'note' }, 'The full texts: ', h('a', { href: '../candidates-20270101/REGISTER-UPDATE.md' }, 'register update'), ', ', h('a', { href: '../candidates-20270101/CROSS-FAMILY.md' }, 'the new result'), ', and the three dossiers in the same folder. The proofs: ', h('a', { href: 'gaussian.html' }, 'Sharp bounds for the R\u00e9nyi-2 genuine multi-entropy of fermionic Gaussian states'), '.')));
    }
  }
  /* the table of claims: does it hold, was it known, and the words that each verdict rests on */
  function claims(only) {
    const row = (c) => h('tr', { 'data-claim': c.paper, 'data-holds': c.holds, 'data-known': c.known }, h('td', { class: 'g' }, glyph(c.holds, 20)), h('td', {}, h('div', {}, c.claim, c.extra ? h('span', { class: 'note' }, c.paper === 'gauss' ? '  (new result, not in the paper)' : '  (found by the checker)') : null), h('details', {}, h('summary', {}, 'The words behind this'), c.quotes.map(([f, l, t]) => h('blockquote', {}, `“${A.plain(t)}”`, h('a', { class: 'src', href: '../candidates-20270101/' + f }, `candidates-20270101/${f}:${l}`))), h('p', { class: 'note' }, 'Checked in ', h('a', { href: '../candidates-20270101/' + c.log }, c.log), c.ours ? [' and in ', h('a', { href: 'gaussian.html#' + c.ours }, 'the note of this atlas')] : null, '.'))), h('td', {}, X.holds[c.holds].name, c.was ? h('div', { class: 'note', 'data-was': c.was[0] }, `Until version ${c.was[1]} of the deep pass: ${X.holds[c.was[0]].name.toLowerCase()}.`) : null), h('td', {}, h('span', { class: 'km', html: `<svg width="48" height="12" viewBox="-5 -6 48 12" aria-hidden="true">${A.knownMark(c.known, 0, 0, css)}</svg>` }), X.known[c.known].name, h('div', { class: 'note' }, c.by + '.')));
    const ids = only ? [only] : ['gauss', 'cell', 'bell'];
    return h('table', { class: 't claims' }, h('thead', {}, h('tr', {}, h('th', {}, h('span', { class: 'vh' }, 'Role')), h('th', { scope: 'col' }, 'Claim'), h('th', { scope: 'col' }, 'Does it hold?'), h('th', { scope: 'col' }, 'Was that, or its failure, known?'))), ids.map((p) => h('tbody', {}, h('tr', { class: 'grp' }, h('th', { colspan: 4, scope: 'rowgroup' }, `${X.papers[p].name}. ${X.papers[p].no}`)), X.claims.filter((c) => c.paper === p).map(row))));
  }

  /* ---------------------------------------------------------------- pointing and controls */
  const ray = (x, y) => { const n = [(x / stage.w) * 2 - 1, 1 - (y / stage.h) * 2], a = V(n[0], n[1], -1).unproject(stage.rig.cam), b = V(n[0], n[1], 1).unproject(stage.rig.cam), r = new T.Raycaster(a, b.sub(a).normalize()); return r; };
  stage.onclick = (x, y) => {
    if (S.id === 'box') return;
    if (S.id === 'chern') { const t = ins.pick.at(x, y); S.pin = t ? t.i : -1; placeIns(); return; }
    if (S.id === 'cell') { const t = cell.pick.at(x, y); if (t) { S.state = t.i; place(); const e = A.$('#cs'); if (e) e.textContent = cellSay(); } return; }
    const f4 = S.id === 'four', hit = ray(x, y).intersectObject(f4 ? four.body : gauss.body)[0];
    if (hit) { const p = A.gmState(hit.point.x / R, hit.point.z / R, hit.point.y / R).map((v) => Math.max(0, v)), s = p.reduce((a, b) => a + b, 0), q = p.map((v) => v / s); if (f4) four.pick(q); else choose(q); } else if (!f4) choose(null);
  };
  stage.canvas.addEventListener('pointermove', (e) => { if (S.id !== 'cell' || stage.rig.dragging) return; const b = stage.canvas.getBoundingClientRect(); stage.canvas.style.cursor = cell.pick.at(e.clientX - b.left, e.clientY - b.top) ? 'pointer' : ''; });
  stage.rig.home = home; stage.onresize = () => { stage.rig.go(home(), true); };
  const turn0 = stage.rig.turn.bind(stage.rig); stage.rig.turn = (a, b) => { turn0(a, b); S.view = ''; press('#cam', () => false); };
  A.$('#ex').append(...[['all', 'All three'], ['gauss', 'Three parties'], ['box', 'Ball in a box'], ['four', 'Four parties'], ['chern', 'Insulator'], ['cell', '24-cell'], ['bell', 'Bell tables']].map(([k, t]) => h('button', { 'data-id': k, onclick: () => select(k) }, t)));
  A.$('#cam').addEventListener('click', (e) => { const b = e.target.closest('button'); if (b) look(b.dataset.v); });
  addEventListener('keydown', (e) => { if (e.target.closest && e.target.closest('input,select,dialog')) return; const i = +e.key; if (i >= 1 && i <= PARTS.length) select(PARTS[i - 1]); const v = { a: 'angle', f: 'front', t: 'top' }[e.key]; if (v) look(v); });
  addEventListener('atlas-layout', () => { setTimeout(() => stage.resize(), 30); setTimeout(() => stage.resize(), 240); });
  function theme() {
    const dark = A.theme() === 'dark', P = mat.userData.u.tC.value;
    stage.theme(dark, dark ? '#131313' : '#f4f4f4');
    TONES.forEach((t, i) => P[i].set(t === 'surface' ? (dark ? '#8f8f8f' : '#d9d9d9') : t === 'coal' ? (dark ? '#f2f2f2' : '#3d3d3d') : t === 'tile' ? (dark ? '#333333' : '#ffffff') : css(t))); // coal is ink with room for shadows, for the columns of the insulator
    gauss.body.material.color.set(dark ? '#7d7d7d' : '#9c9c9c'); gauss.body.material.emissive.set(dark ? '#1d1d1d' : '#000000'); gauss.cap.material.color.set(dark ? '#8f8f8f' : '#c4c4c4'); gauss.sheet.material.color.set(dark ? '#2e2e2e' : '#ffffff'); four.body.material.color.set(dark ? '#7d7d7d' : '#9c9c9c'); four.body.material.emissive.set(dark ? '#1d1d1d' : '#000000'); box.solid.material.color.set(dark ? '#8a8a8a' : '#a4a4a4'); box.solid.material.emissive.set(dark ? '#1a1a1a' : '#000000'); box.glass.material.color.set(dark ? '#bdbdbd' : '#6a6a6a');
    floor.material.opacity = dark ? 0.42 : 0.17;
    for (const t of lab.items) t.color.set(css(t.token === 'ink' ? 'ink' : 'ink-2'));
    stage.aim(V(-0.45, 1.3, 0.75), 190, V(0, 0, 0)); lab.touch(); stage.invalidate();
  }
  addEventListener('atlas-theme', () => { theme(); fill(); });
  /* the picture for the home page: three solids, side by side */
  function pair() {
    const move = (o, x) => Object.values(o).forEach((c) => { for (const m of c && c.mesh ? [c.mesh, c.ghost] : c && c.isMesh ? [c] : []) if (m) m.position.x = x; }), d = 150;
    S.L = 1; S.rule = 'both'; select('gauss', true); move(gauss, -d); move(cell, d); for (const k of ['rods', 'big', 'hollow', 'small']) cell[k].show(true);
    S.L = 0.5; place(); placeIns(); for (const k of ['light', 'dark', 'cuts', 'rim']) { ins[k].show(true); for (const m of [ins[k].mesh, ins[k].ghost]) if (m) m.position.y = -R * 1.33; } lab.items.forEach((t) => { t.alpha = 0; }); gauss.here.show(false); floor.position.y = -R * 1.34;
    const o = { yaw: 0.16, pitch: 0.24, persp: 0.6 }, b = new T.Box3(V(-d - R, -R * 1.5, -R), V(d + R, R * 1.16, R));
    stage.onresize = null; stage.resize(); stage.rig.go(stage.rig.frame(b, o, 1.02), true); stage.aim(V(-0.35, 1.3, 0.75), 260, V(0, 0, 0));
  }
  if (still) A.$('#hint').hidden = true;
  const first = (/^#([a-z]+)/.exec(location.hash) || [])[1];
  if (q.get('what')) S.what = q.get('what'); if (q.get('cut')) S.cut = q.get('cut'); if (q.get('m')) S.m = q.get('m');
  if (q.get('level')) S.h = +q.get('level');
  if (still) pair(); else select(PARTS.includes(first) ? first : 'all', true);
  if (!still) choose(null); else gauss.tag.alpha = 0;
  window.atlasCounts = () => ({ claims: document.querySelectorAll('[data-claim]').length, quotes: document.querySelectorAll('table.claims blockquote').length, cards: document.querySelectorAll('[data-go]').length });
  window.atlasView = { ins, placeIns, insShares, spot, HIGH, S, select, look, choose, solid, place, body, square, gauss, cell, box, placeBox, four, placeFour, Less, LESS, stage, lab, GM, SLOPE, Grid, NAMED, home, fill, T3: () => ({ stage }) };
  window.atlasReady = document.fonts.ready.then(() => true);
})();
