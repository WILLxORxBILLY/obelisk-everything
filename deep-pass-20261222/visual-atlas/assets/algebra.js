/* The algebra exhibits. Agent-written. Data: data/algebra.js, computed exactly by tools/algebra.py, which also gives the CAD files.
   One grammar for all eight (tools/encodings.json, view 'algebra'): grey has no sign; white is +1 and black is -1 against a named reference;
   a black rod joins two things that are other; a thin track is one contact; a coin is the sign of going round once. */
(function () {
  'use strict';
  const A = window.Atlas, D = window.ATLAS, X = D.algebra, EX = X.exhibits, NOTE = X.notes, MOD = D.models || {}, h = A.h, K = window.Kit, T = K.THREE;
  const q = new URLSearchParams(location.search), still = q.get('still') === '1', IDS = ['cover', 'cross', 'turns', 'band', 'ring', 'charts', 'lap', 'apart'];
  const TONES = ['grey', 'white', 'black', 'hair', 'supplied'], tone = (m) => TONES.indexOf(m), GREY = 0, WHITE = 1, BLACK = 2;
  const MINUS = '\u2212', DOT = '\u00b7', V = (p) => new T.Vector3(p[0], p[1], p[2]), sgn = (s) => (s > 0 ? '+1' : MINUS + '1');
  A.bar('algebra', { key: () => A.openKey(['contract:algebra', 'roles', 'evidence', 'words'], h('p', { class: 'note' }, 'Every mark here stands for one fact of the algebra. What is free in a drawing, because it carries no fact, is listed in the panel of each object.')) });
  A.$('#sub').textContent = `Eight objects, computed exactly and built from one geometry file, in the browser and as CAD. Nothing here is derived from the primitives alone: each object stands on supplied premises. ${A.builtFrom()}.`;

  /* ---------------------------------------------------------------- stage and parts */
  const host = A.$('#stage'), stage = new K.Stage(host, { label: 'The object in 3D. Every control below it works without the picture, and the table holds the same facts. Arrow keys turn, shift and arrow keys move, plus and minus zoom, zero shows all.', shadowSize: 2048 });
  const mat = K.solids.dimmable(stage, { table: TONES.map((m) => X.materials[m]) }), lab = new K.Labels(stage, D.msdf, 320), UP = new T.Vector3(0, 1, 0);
  const floor = new T.Mesh(new T.PlaneGeometry(1, 1).rotateX(-Math.PI / 2), new T.ShadowMaterial({ opacity: 0.25 }));
  floor.receiveShadow = true;
  stage.scene.add(floor);
  lab.mat.depthTest = false; // a name is never hidden behind a part
  const toY = (d) => new T.Quaternion().setFromUnitVectors(UP, d.clone().normalize());
  const along = (c, i, a, b) => { const d = b.clone().sub(a), l = d.length() || 1e-6; c.put(i, (a.x + b.x) / 2, (a.y + b.y) / 2, (a.z + b.z) / 2, new T.Vector3(1, l, 1), toY(d)); };
  const GAP = 0.22;
  const SHAPE = {
    ball: (r, d, fine) => (fine === false ? new T.SphereGeometry(r, 16, 11) : new T.SphereGeometry(r, 28, 20)),
    rod: (r) => new T.CylinderGeometry(r, r, 1, 16),
    coin: (r, d) => new T.CylinderGeometry(r, r, d[6], 48),
    half: (r) => K.solids.join([new T.SphereGeometry(r, 32, 14, 0, Math.PI * 2, 0, Math.acos(GAP / r)), new T.CircleGeometry(Math.sqrt(r * r - GAP * GAP), 32).rotateX(Math.PI / 2).translate(0, GAP, 0)].map((g) => K.solids.part(g, 0))),
    slab: () => new T.BoxGeometry(1, 1, 1),
    cell: (r) => new T.BoxGeometry(r, r / 2, r),
    cone: (r) => new T.ConeGeometry(r, r * 2.3, 20),
    ring: (r) => new T.TorusGeometry(r, r * 0.17, 12, 44),
    arc: (r, d) => new T.TorusGeometry(d[9], r, 12, Math.max(10, Math.round((d[11] - d[10]) * 14)), d[11] - d[10])
  };
  const PUT = {
    ball: (c, i, d) => c.put(i, d[0], d[1], d[2], 1),
    rod: (c, i, d) => along(c, i, V(d), V(d.slice(3))),
    coin: (c, i, d) => c.put(i, d[0], d[1], d[2], 1, toY(V(d.slice(3)))),
    half: (c, i, d) => c.put(i, d[0], d[1], d[2], 1, toY(V(d.slice(3)))),
    slab: (c, i, d) => c.put(i, d[0], d[1], d[2], new T.Vector3(d[3], d[4], d[5])),
    arc: (c, i, d) => { const u = V(d.slice(3)), v = V(d.slice(6)), a = d[10], x = u.clone().multiplyScalar(Math.cos(a)).addScaledVector(v, Math.sin(a)), w = u.clone().cross(v); c.put(i, d[0], d[1], d[2], 1, new T.Quaternion().setFromRotationMatrix(new T.Matrix4().makeBasis(x, w.clone().cross(x), w))); }
  };
  /* a set of equal parts. All sets share one material; the tone of a part is grey, white, black, hairline or supplied */
  const crowd = (own, kind, r, n, d, fine) => { const c = new K.solids.Crowd(stage, K.solids.part(SHAPE[kind](r, d, fine), 0), mat, n); c.mesh.castShadow = kind !== 'slab'; c.mesh.receiveShadow = true; own.push(c); return c; };
  const M0 = X.materials.grey, GREYMAT = new T.MeshStandardMaterial({ color: new T.Color(...M0[0]), metalness: M0[1], roughness: M0[2] });
  function fromSpec(own, spec, want) {
    const out = [];
    for (const g of spec.groups) {
      if (want && !want(g)) continue;
      if (g.kind === 'band') { g.data.forEach((d, i) => { const m = new T.Mesh(bandGeo(d[3], d[4], d[5], d[6]), GREYMAT); m.position.set(d[0], d[1], d[2]); m.castShadow = m.receiveShadow = true; stage.scene.add(m); own.push({ show: (on) => { m.visible = on; }, mesh: m }); out.push({ g, n: 1, tag: [g.tags[i]] }); }); continue; }
      const same = new Map(); // arcs of one length share a shape
      g.data.forEach((d, i) => { const k = g.kind === 'arc' ? d[9] + '|' + (d[11] - d[10]).toFixed(3) : ''; if (!same.has(k)) same.set(k, []); same.get(k).push(i); });
      for (const ix of same.values()) { const c = crowd(own, g.kind, g.r, ix.length, g.data[ix[0]]); ix.forEach((i, j) => { PUT[g.kind](c, j, g.data[i]); c.paint(j, tone(g.mat)); }); out.push({ g, c, n: ix.length, tag: ix.map((i) => g.tags[i]) }); }
    }
    return out;
  }
  /* the strip: a flat bar carried round a circle, turned by half a turn or not */
  function bandGeo(R, w, t, half) {
    const n = 220, P = [], N = [], I = [];
    const put = (c, a) => [(R + c[1]) * Math.sin(a), c[0], (R + c[1]) * Math.cos(a)];
    for (let i = 0; i <= n; i++) {
      const a = (2 * Math.PI * i) / n, u = (a / 2) * half, e = [Math.cos(u), Math.sin(u)], o = [-Math.sin(u), Math.cos(u)], S = [[1, 1], [1, -1], [-1, -1], [-1, 1]].map(([s, k]) => [(s * e[0] * w + k * o[0] * t) / 2, (s * e[1] * w + k * o[1] * t) / 2]), F = [e, o.map((v) => -v), e.map((v) => -v), o];
      for (let k = 0; k < 4; k++) for (const c of [S[k], S[(k + 1) % 4]]) { P.push(...put(c, a)); N.push(F[k][1] * Math.sin(a), F[k][0], F[k][1] * Math.cos(a)); }
    }
    for (let i = 0; i < n; i++) for (let k = 0; k < 4; k++) { const a = i * 8 + 2 * k, b = a + 8; I.push(a, b, a + 1, a + 1, b, b + 1); }
    const v = (i) => new T.Vector3(P[3 * i], P[3 * i + 1], P[3 * i + 2]), a = v(I[0]), c = v(I[1]).sub(a).cross(v(I[2]).sub(a));
    if (c.dot(new T.Vector3(N[0], N[1], N[2])) < 0) for (let i = 0; i < I.length; i += 3) { const s = I[i]; I[i] = I[i + 1]; I[i + 1] = s; }
    const g = new T.BufferGeometry();
    g.setAttribute('position', new T.Float32BufferAttribute(P, 3)); g.setAttribute('normal', new T.Float32BufferAttribute(N, 3)); g.setIndex(I);
    return g;
  }
  /* many bent tubes in one mesh, closed at both ends, that can move every frame */
  class Tubes {
    constructor(own, n, seg, sides, r) {
      Object.assign(this, { n, seg, sides, r, rings: seg + 5 });
      const c = n * this.rings * sides, I = [], g = (this.geo = new T.BufferGeometry());
      this.p = new T.BufferAttribute(new Float32Array(c * 3), 3); this.nn = new T.BufferAttribute(new Float32Array(c * 3), 3);
      for (let t = 0; t < n; t++) for (let i = 0; i < this.rings - 1; i++) for (let k = 0; k < sides; k++) { const a = (t * this.rings + i) * sides, b = a + sides, l = (k + 1) % sides; I.push(a + k, a + l, b + k, a + l, b + l, b + k); }
      g.setAttribute('position', this.p); g.setAttribute('normal', this.nn); g.setIndex(I);
      this.mat = GREYMAT.clone();
      this.mat.side = T.DoubleSide;
      this.mesh = new T.Mesh(g, this.mat);
      this.mesh.frustumCulled = false; this.mesh.castShadow = true;
      stage.scene.add(this.mesh);
      own.push(this);
      this.used = n; this.alpha = 1;
    }
    show(on) { this.mesh.visible = on; }
    fade(a) { if (a === this.alpha) return; this.alpha = a; this.mat.transparent = a < 1; this.mat.opacity = a; this.mat.depthWrite = a >= 1; this.mesh.castShadow = a >= 1; this.mat.needsUpdate = true; stage.invalidate(); }
    count(n) { this.used = n; this.geo.setDrawRange(0, n * (this.rings - 1) * this.sides * 6); }
    /* tube t from a to b through a control point m, from s0 to s1 of its length */
    set(t, a, m, b, s0, s1) {
      const { seg, sides, r, rings } = this, P = this.p.array, N = this.nn.array, at = (s) => a.clone().multiplyScalar((1 - s) * (1 - s)).addScaledVector(m, 2 * s * (1 - s)).addScaledVector(b, s * s), tan = (s) => m.clone().sub(a).multiplyScalar(1 - s).addScaledVector(b.clone().sub(m), s).normalize();
      let n = null, o = t * rings * sides * 3;
      const ring = (c, d, e, rad, cap) => { for (let k = 0; k < sides; k++) { const w = (k / sides) * Math.PI * 2, x = Math.cos(w), y = Math.sin(w), vx = d.x * x + e.x * y, vy = d.y * x + e.y * y, vz = d.z * x + e.z * y; P[o] = c.x + vx * rad; P[o + 1] = c.y + vy * rad; P[o + 2] = c.z + vz * rad; if (cap) { N[o] = cap.x; N[o + 1] = cap.y; N[o + 2] = cap.z; } else { N[o] = vx; N[o + 1] = vy; N[o + 2] = vz; } o += 3; } };
      for (let i = 0; i <= seg; i++) {
        const s = (s0 || 0) + ((s1 == null ? 1 : s1) - (s0 || 0)) * (i / seg), c = at(s), d = tan(s);
        if (!n) n = Math.abs(d.y) < 0.9 ? new T.Vector3(0, 1, 0) : new T.Vector3(1, 0, 0);
        n.addScaledVector(d, -n.dot(d)).normalize();
        const e = d.clone().cross(n);
        if (i === 0) { const k = d.clone().negate(); ring(c, n, e, 0, k); ring(c, n, e, r, k); }
        ring(c, n, e, r);
        if (i === seg) { ring(c, n, e, r, d); ring(c, n, e, 0, d); }
      }
    }
    done() { this.p.needsUpdate = this.nn.needsUpdate = true; stage.invalidate(); }
  }

  /* ---------------------------------------------------------------- small pieces of interface */
  const con = A.$('#console'), btn = (t, f, o) => h('button', { class: 'btn', onclick: f, ...(o || {}) }, t), row = (l, ...k) => h('div', { class: 'row' }, l ? h('span', { class: 'lb' }, l) : null, ...k);
  /* a sign in the text: white or black on the grey that stands between them; grey alone when no sign is given */
  const dot = (s) => h('span', { class: 'dot', html: `<svg width="17" height="17" viewBox="0 0 17 17" aria-hidden="true"><rect width="17" height="17" rx="4.5" fill="#808080"/>${s ? `<circle cx="8.5" cy="8.5" r="5" fill="${s > 0 ? '#fff' : '#000'}"/>` : ''}</svg>` });
  const pair = (opts, cur, f) => h('span', { class: 'seg' }, opts.map(([v, t]) => h('button', { 'aria-pressed': String(v === cur), onclick: () => f(v) }, t)));
  const list = (l) => (l.length === 0 ? 'none' : l.length === 1 ? String(l[0]) : l.slice(0, -1).join(', ') + ' and ' + l[l.length - 1]);
  const pill = (text, at, o) => lab.add({ text, at, size: 13, align: 'center', pill: true, token: 'ink', ...o });
  const tick = (o, k, goal, dt, rate) => { const d = goal - o[k]; if (Math.abs(d) < 0.002) { o[k] = goal; return false; } o[k] += stage.reduced ? d : d * (1 - Math.exp(-dt * (rate || 9))); return true; };
  const key2 = (a, b) => (a < b ? a + '-' + b : b + '-' + a);

  /* ================================================================ 1. the cover */
  function cover() {
    const E = EX.cover, own = [], six = [], nx = E.next, CH = E.chainOf, [RO, RI] = E.R, MID = (RO + RI) / 2, HF = (RO - RI) / 2, DIR = E.dir.map(V), TAN = DIR.map((d) => { const t = new T.Vector3(0, 1, 0).cross(d); return (t.length() < 0.2 ? new T.Vector3(1, 0, 0).cross(d) : t).normalize(); });
    const name = (k) => E.contacts[k].join(''), S = { all: false, A: [0, 5], B: [5, 0], act: 'A', neg: [0, 0, 0] }, turn = DIR.map(() => ({ now: 0, goal: 0 }));
    const base = E.shell.map((s, x) => [s, x]).filter((p) => p[0] === 0).map((p) => p[1]), steps = [];
    for (const x of base) for (const k of CH) if (x < nx[x][k]) steps.push([x, nx[x][k], k]);
    /* the sign of each lift is a choice. Turned round, a contact leads to the other act over the same signed act. Each of the eight choices is in the data */
    const turned = (k) => !S.all && !!S.neg[CH.indexOf(k)], step = (x, k) => (turned(k) ? E.twin[nx[x][k]] : nx[x][k]), choice = () => E.signs[S.neg[0] * 4 + S.neg[1] * 2 + S.neg[2]], costs = (f) => (S.all || choice().minus.includes(f) ? -1 : 1), ties = () => steps.map(([x, y, k]) => [x, turned(k) ? E.twin[y] : y]);
    const AT8 = E.at8.map(V), mid8 = (x) => (S.all ? AT8[E.shell[x]] : new T.Vector3());
    /* where a literal act is: on its bar, outside or inside, however far the bar has been turned */
    const at = (x) => { const v = E.vert[x], s = E.side[x], f = S.all ? 0 : turn[v].now, p = DIR[v].clone().multiplyScalar(MID + s * HF * Math.cos(f)).addScaledVector(TAN[v], s * HF * Math.sin(f)); return S.all ? p.add(AT8[E.shell[x]]) : p; };
    const outside = (x) => at(x).sub(mid8(x)).length() > MID;
    const bow = (x, y, p, r) => { /* two tracks that cross pass each other on two sides */
      const a = E.vert[x], b = E.vert[y], m = p.clone().add(r).multiplyScalar(0.5);
      if (E.shell[x] !== E.shell[y]) return m.addScaledVector(m.length() > 1 ? m.clone().normalize() : UP, p.distanceTo(r) * 0.16);
      const n = DIR[Math.min(a, b)].clone().cross(DIR[Math.max(a, b)]).normalize(), o = mid8(x), [f, g] = a < b ? [p, r] : [r, p];
      return m.addScaledVector(n, (4.6 * (f.distanceTo(o) - g.distanceTo(o))) / (RO - RI));
    };
    const fixed = fromSpec(own, E, (g) => g.kind === 'coin' || g.kind === 'slab'), coins = fixed.find((p) => p.g.kind === 'coin').c;
    const beads = crowd(own, 'ball', 2.5, 48), bars = crowd(own, 'rod', 0.8, 24), tracks = new Tubes(own, steps.length, 9, 8, 0.55), ix = new Map(base.map((x, i) => [x, i]));
    const verts = DIR.map((_, v) => base.filter((x) => E.vert[x] === v));
    const pick = new K.Picker(stage);
    pick.add(beads.mesh, base.map((x) => ({ x })), 1.5); pick.add(bars.mesh, verts.map((l) => ({ x: l[0] })), 2.2); pick.add(coins.mesh, E.faces.map((_, f) => ({ f })));
    let big = null;
    const grow = () => { /* all six contacts: eight copies of the shell, drawn once and then kept */
      const n = nx.length, st = [];
      for (let x = 0; x < n; x++) for (const k of CH) if (x < nx[x][k]) st.push([x, nx[x][k]]);
      const b = crowd(six, 'ball', 2.5, n, null, false), r = crowd(six, 'rod', 0.8, n / 2), t = new Tubes(six, st.length, 4, 6, 0.55), c = crowd(six, 'coin', 5, 8 * 14, [0, 0, 0, 0, 0, 0, 1.3]), hair = crowd(six, 'rod', 0.25, 12), pk = new K.Picker(stage);
      for (let x = 0; x < n; x++) { const p = at(x); b.put(x, p.x, p.y, p.z, 1); }
      let i = 0;
      for (let x = 0; x < n; x++) if (x < E.twin[x]) along(r, i++, at(x), at(E.twin[x]));
      st.forEach(([x, y], k) => { const p = at(x), s = at(y); t.set(k, p, bow(x, y, p, s), s); });
      t.done();
      AT8.forEach((o, s) => E.faces.forEach((f, j) => { const p = V(f.c).add(o); c.put(s * 14 + j, p.x, p.y, p.z, 1, toY(V(f.n))); c.paint(s * 14 + j, BLACK); }));
      i = 0;
      for (const a of AT8) for (const k of ['x', 'y', 'z']) if (a[k] < 0) { const e = a.clone(); e[k] = -e[k]; along(hair, i, a, e); hair.paint(i++, tone('hair')); }
      pk.add(b.mesh, nx.map((_, x) => ({ x })), 1.4);
      return { beads: b, bars: r, tracks: t, coins: c, hair, pick: pk, steps: st };
    };
    /* the two words as thick tubes along the tracks: A whole, B dashed */
    const LEN = 24, DASH = 4, pa = new Tubes(own, LEN, 10, 12, 1.35), pb = new Tubes(own, LEN * DASH, 3, 12, 1.7), heads = crowd(own, 'cone', 3.1, LEN * 2);
    const walk = (w) => { const s = [0]; for (const k of w) s.push(step(s[s.length - 1], k)); return s; };
    let txt = [], moving = false;
    const ends = () => { const a = walk(S.A), b = walk(S.B); return [a, b, a[a.length - 1], b[b.length - 1]]; };
    /* the faces between two paths that end at the same bar: cross the loop and you change side */
    const rim = E.faces.map((f) => new Set(f.ring.map((v, i) => key2(v, f.ring[(i + 1) % f.ring.length]))));
    function between(a, b) {
      const L = new Map();
      for (const s of [a, b]) for (let i = 1; i < s.length; i++) { const k = key2(E.vert[s[i - 1]], E.vert[s[i]]); L.set(k, !L.get(k)); }
      const on = new Set([...L].filter((e) => e[1]).map((e) => e[0])), side = rim.map(() => null), todo = [0];
      side[0] = 0;
      while (todo.length) { const f = todo.pop(); rim.forEach((r, g) => { if (side[g] != null) return; for (const e of rim[f]) if (r.has(e)) { side[g] = side[f] ^ (on.has(e) ? 1 : 0); todo.push(g); break; } }); }
      const one = side.map((s, f) => (s ? f : -1)).filter((f) => f >= 0), two = side.map((s, f) => (s ? -1 : f)).filter((f) => f >= 0);
      return on.size ? (one.length <= two.length ? one : two) : [];
    }
    /* contacts whose two tracks cross, as edges of the figure, and how many of them lie round each face */
    const crossing = () => new Set(ties().filter(([x, y]) => outside(x) !== outside(y)).map(([x, y]) => key2(E.vert[x], E.vert[y])));
    const oddFaces = () => { const c = crossing(); return rim.filter((r) => [...r].filter((e) => c.has(e)).length % 2).length; };
    function place() {
      if (!S.all) {
        for (const x of base) { const p = at(x); beads.put(ix.get(x), p.x, p.y, p.z, 1); }
        verts.forEach(([x, y], v) => along(bars, v, at(x), at(y)));
        ties().forEach(([x, y], i) => { const p = at(x), r = at(y); tracks.set(i, p, bow(x, y, p, r), r); });
        tracks.done();
      }
      const [a, b] = ends();
      let n = 0;
      const head = (p, m, r) => { const s = 0.56, c = p.clone().multiplyScalar((1 - s) ** 2).addScaledVector(m, 2 * s * (1 - s)).addScaledVector(r, s * s), d = m.clone().sub(p).multiplyScalar(1 - s).addScaledVector(r.clone().sub(m), s); heads.put(n++, c.x, c.y, c.z, 1, toY(d)); };
      for (const [s, t, w] of [[a, pa, 'A'], [b, pb, 'B']]) {
        for (let i = 1; i < s.length; i++) { const p = at(s[i - 1]), r = at(s[i]), m = bow(s[i - 1], s[i], p, r); if (w === 'A') pa.set(i - 1, p, m, r); else for (let j = 0; j < DASH; j++) pb.set((i - 1) * DASH + j, p, m, r, (j + 0.2) / DASH, (j + 0.8) / DASH); head(p, m, r); }
        t.count((s.length - 1) * (w === 'A' ? 1 : DASH));
        t.done();
      }
      for (; n < LEN * 2; n++) heads.put(n, 0, 0, 0, 0);
      for (const t of txt) t.o.at.copy(t.f());
      lab.touch();
    }
    function paint() {
      const [a, b, x, y] = ends(), talk = S.A.length + S.B.length > 0, B = S.all ? big.beads : beads, bar = S.all ? big.bars : bars, id = S.all ? (v) => v : (v) => ix.get(v), on = new Set([...a, ...b]), all = S.all ? nx.map((_, i) => i) : base;
      const t = new Map(talk ? [[x, WHITE], ...(y === E.twin[x] ? [[y, BLACK]] : [])] : [[0, WHITE], [E.twin[0], BLACK]]);
      for (const v of all) { B.paint(id(v), t.has(v) ? t.get(v) : GREY); B.fade(id(v), !talk || on.has(v) || v === E.twin[x] ? 1 : 0.26); }
      let i = 0;
      if (S.all) { for (const v of all) if (v < E.twin[v]) bar.fade(i++, !talk || on.has(v) || on.has(E.twin[v]) ? 1 : 0.26); } else verts.forEach(([v, w], k) => bar.fade(k, !talk || on.has(v) || on.has(w) ? 1 : 0.26));
      (S.all ? big.tracks : tracks).fade(talk ? 0.3 : 1);
      const F = talk && !S.all && E.vert[x] === E.vert[y] ? between(a, b) : [], C2 = S.all ? big.coins : coins;
      for (let f = 0; f < C2.mesh.count; f++) { C2.paint(f, costs(f) < 0 ? BLACK : WHITE); C2.fade(f, !talk || F.includes(f) ? 1 : 0.2); }
      lab.clear();
      txt = [];
      const say = (text, f, o) => txt.push({ o: pill(text, f().toArray(), o), f }), out = (v, k) => at(v).sub(mid8(v)).multiplyScalar(k).add(mid8(v)), bead = (v) => () => at(v), left = { size: 14, align: 'right', off: [-18, -6] }, right = { size: 14, align: 'left', off: [18, 6] };
      if (talk) {
        for (const [s, w] of [[a, S.A], [b, S.B]]) w.forEach((k, j) => say(name(k), () => { const p = at(s[j]), r = at(s[j + 1]), m = bow(s[j], s[j + 1], p, r), o = mid8(s[j]); return p.clone().multiplyScalar(0.25).addScaledVector(m, 0.5).addScaledVector(r, 0.25).sub(o).multiplyScalar(1.16).add(o); }, { size: 12 }));
        if (x === y) say('A and B: the same act', bead(x), right);
        else { const o = outside(x) && !outside(y) ? [right, left] : [left, right]; say('A, the reference: +1', bead(x), o[0]); say(y === E.twin[x] ? 'B: ' + MINUS + '1' : 'B: no sign, another signed act', bead(y), o[1]); }
        if (x !== 0 && y !== 0) say('start', () => out(0, 1.17), { size: 12 });
      } else if (!S.all) { say('the unit, the reference: +1', bead(0), { ...left, size: 13 }); say(MINUS + '1', bead(E.twin[0]), { ...right, size: 13 }); }
      if (S.all) E.patterns.forEach((n, s) => { const neg = n.map((v, j) => (v < 0 ? j + 1 : 0)).filter(Boolean); say(neg.length ? 'negative: ' + neg.join(' ') : 'none negative', () => AT8[s].clone().add(new T.Vector3(0, 50, 0)), { size: 11.5, token: 'ink-2', alpha: talk ? 0.55 : 1 }); });
      place();
    }
    const word = (w) => h('button', { class: 'word', 'aria-pressed': String(S.act === w), title: 'Contacts you press go to this word', onclick: () => { S.act = w; draw(); } }, h('b', {}, w), h('span', { class: 'ln', html: `<svg width="34" height="8" viewBox="0 0 34 8" aria-hidden="true"><path d="M1 4H33" stroke="var(--ink-2)" stroke-width="4"${w === 'B' ? ' stroke-dasharray="5 3.3"' : ''}/></svg>` }), S[w].length ? S[w].map((k) => h('span', { class: 'tk' }, name(k))) : h('span', { class: 'none' }, 'nothing: stay at the start'));
    const PRE = [['12\u00b734 and 34\u00b712', [0, 5], [5, 0]], ['12\u00b723\u00b712 and 23\u00b712\u00b723', [0, 3, 0], [3, 0, 3]], ['Three times 12\u00b723, and nothing', [0, 3, 0, 3, 0, 3], []], ['Control: 12\u00b712, and nothing', [0, 0], []]];
    const same = (p, r) => p.length === r.length && p.every((v, i) => v === r[i]);
    const gaugeText = () => { const n = crossing().size; return `Crossed contacts: ${n} of 36. Faces with an odd number of them: ${oddFaces()} of 14, and these are the faces that cost ${MINUS}1. ${n === choice().least ? `For these signs ${words[n]} is the least possible.` : `The least for these signs is ${words[choice().least]}.`}`; }, words = { 6: 'six', 7: 'seven' };
    function draw() {
      const push = (k) => { if (S[S.act].length < LEN) { S[S.act] = [...S[S.act], k]; draw(); } };
      const [a, b, x, y] = ends(), one = E.vert[x] === E.vert[y] && E.shell[x] === E.shell[y], rel = x === y ? 1 : E.twin[x] === y ? -1 : 0, talk = S.A.length + S.B.length > 0, F = !S.all && one ? between(a, b) : [];
      const marks = (v) => E.perm[v].map((m, j) => `${j + 1}\u2192${m}`).join('  '), neg = (v) => list(E.sign[v].map((s, j) => (s < 0 ? j + 1 : 0)).filter(Boolean));
      const info = h('div', { class: 'out' });
      con.replaceChildren(
        h('div', { class: 'ctl' },
          row('Compare', PRE.map(([t, p, r]) => btn(t, () => { S.A = p; S.B = r; draw(); }, { 'aria-pressed': String(same(S.A, p) && same(S.B, r)) })), btn('No words', () => { S.A = []; S.B = []; draw(); }, { 'aria-pressed': String(!talk) })),
          word('A'), word('B'),
          row('Add', (S.all ? E.contacts.map((_, k) => k) : CH).map((k) => btn(name(k), () => push(k), { 'aria-label': `Add contact ${name(k)} to word ${S.act}` })), btn('Undo', () => { S[S.act] = S[S.act].slice(0, -1); draw(); }, { disabled: !S[S.act].length }), btn('Clear', () => { S[S.act] = []; draw(); }, { disabled: !S[S.act].length })),
          row('Contacts', pair([[false, 'The chain 12, 23, 34'], [true, 'All six: eight shells']], S.all, (v) => { if (!v) for (const w of ['A', 'B']) if (S[w].some((k) => !CH.includes(k))) S[w] = []; mode(v); })),
          S.all ? null : row('Sign of each lift', CH.map((k, i) => btn((S.neg[i] ? MINUS : '+') + name(k), () => { S.neg[i] ^= 1; draw(); }, { 'aria-pressed': String(!!S.neg[i]), 'aria-label': `The lift of contact ${name(k)} has the sign ${S.neg[i] ? 'minus' : 'plus'}. Turn it round`, 'data-lift': name(k) })), btn('Fewest crossings', () => { const c = choice().turn; turn.forEach((t, v) => (t.goal = (2 * Math.round(t.goal / (2 * Math.PI) - c[v] / 2) + c[v]) * Math.PI)); go(); }))),
        info);
      if (!talk) info.append(h('div', { class: 'say' }, S.all ? [h('b', {}, `${E.size[0]} literal acts, ${E.size[1]} signed acts, ${E.size[2]} arrangements of the marks. `), 'The chain alone stays on one shell. The other three contacts lead to the other seven.'] : [h('b', {}, '48 literal acts on 24 bars. '), 'Press contacts to build two words, or click a bar to swap its two beads.']));
      else {
        info.append(h('div', { class: 'say' }, rel === 1 ? [h('b', {}, 'The same literal act. '), 'Nothing differs.'] : rel === -1 ? [h('b', {}, 'The same signed act, and opposite signs. '), 'Conjugation compares only the first two lines below, so it sees no difference.'] : [h('b', {}, 'Two different signed acts. '), 'Conjugation can tell them apart.'], F.length ? ((m) => ` ${F.length === 1 ? 'One face lies' : F.length + ' faces lie'} between the two paths${m === F.length ? '' : m === 0 ? (F.length === 1 ? ', and it costs nothing' : `, and none of them costs ${MINUS}1`) : `, and ${m === 1 ? 'one of them costs' : m + ' of them cost'} ${MINUS}1`}: ${m === F.length ? `(${MINUS}1)${m > 1 ? ' to the power ' + m : ''} = ` : 'the sign is '}${sgn(m % 2 ? -1 : 1)}.`)(F.filter((f) => costs(f) < 0).length) : ''),
          h('table', {}, h('tbody', {}, h('tr', {}, h('th', {}, ''), h('th', { scope: 'col' }, 'A'), h('th', { scope: 'col' }, 'B')), h('tr', {}, h('th', { scope: 'row' }, 'Marks go'), h('td', { class: 'm' }, marks(x)), h('td', { class: 'm' }, marks(y))), h('tr', {}, h('th', { scope: 'row' }, 'Turned negative'), h('td', {}, neg(x)), h('td', {}, neg(y))), h('tr', {}, h('th', { scope: 'row' }, 'Sign, if A is the reference'), h('td', {}, dot(1), '+1'), h('td', {}, rel ? [dot(rel), sgn(rel)] : [dot(0), 'none: not the same signed act'])))));
      }
      info.append(h('div', { class: 'note', id: 'gauge' }, S.all ? `${A.fmt(nx.length)} literal acts on ${E.size[1]} bars: eight shells, one for each set of marks that can turn negative. 13, 14 and 24 take you from shell to shell.` : gaugeText()));
      if (!S.all) { const m = choice().minus, six = m.filter((f) => E.faces[f].ring.length === 6).length; info.append(h('div', { class: 'note', id: 'lifts' }, h('b', {}, `${m.length === 14 ? 'All 14 faces' : m.length + ' of the 14 faces'} cost ${MINUS}1: `), `${six === 8 ? 'all eight' : (six || 'none') + ' of the eight'} with six sides, and all six with four sides. `, six === 8 ? 'Turn the sign of 23 round.' : `The signs of the six-sided faces are a choice. Those of the four-sided ones are not: 12 and 34 share no mark.`)); }
      paint();
    }
    const go = () => { moving = true; stage.invalidate(); };
    const show = (on) => { for (const c of own) c.show(on && (!S.all || c === pa || c === pb || c === heads)); for (const c of six) c.show(on && S.all); };
    const mode = (v) => { S.all = v; if (v) S.neg = [0, 0, 0]; if (v && !big) big = grow(); show(true); draw(); aimAt(); };
    const home = () => { const r = S.all ? 78 : 31; return [new T.Box3(new T.Vector3(-r, S.all ? -92 : -47, -r), new T.Vector3(r, S.all ? 96 : 45, r)), S.all ? { yaw: 0.44, pitch: 0.2, persp: 1 } : { yaw: 0.3, pitch: 0.16, persp: 1 }]; };
    const first = (x) => { /* the shortest word to an act, first in the order of the contacts */
      const P = new Map([[0, null]]), Q = [0];
      for (const v of Q) { if (v === x) break; for (const k of S.all ? [0, 1, 2, 3, 4, 5] : CH) { const w = step(v, k); if (!P.has(w)) { P.set(w, [v, k]); Q.push(w); } } }
      const w = [];
      for (let v = x; P.get(v); v = P.get(v)[0]) w.unshift(P.get(v)[1]);
      return w;
    };
    const negs = (x) => list(E.sign[x].map((s, j) => (s < 0 ? j + 1 : 0)).filter(Boolean));
    return {
      id: 'cover', own, show, draw, home, floor: () => (S.all ? -104 : -48.6),
      pick: (px, py) => (S.all ? big.pick : pick).at(px, py),
      tip: (t) => { if (t.f != null) { const f = E.faces[t.f]; return { h: `Face: ${f.pair.map((p) => name(CH[p])).join(' and ')}`, m: f.ring.length === 4 ? 'They share no mark. Four contacts round it.' : 'They share a mark. Six contacts round it.', c: `Once round: every mark is home, and the sign is ${sgn(costs(t.f))}${f.ring.length === 4 ? ', for every choice of the signs of the lifts' : '. It is a choice: turn the sign of one of the two lifts round, and it changes'}` }; } const w = first(t.x); return { h: w.length ? 'Shortest word: ' + w.map(name).join(DOT) : 'The unit, +1', m: `Marks go ${E.perm[t.x].map((m, j) => `${j + 1}\u2192${m}`).join(', ')}. Negative: ${negs(t.x)}.`, c: S.all ? 'Click to make this the active word' : 'Click to swap the two beads of this bar' }; },
      click: (t) => { if (!t || t.f != null) return; if (S.all) { S[S.act] = first(t.x); draw(); } else { turn[E.vert[t.x]].goal += Math.PI; go(); } },
      tick: (dt) => { if (!moving || S.all) return false; let m = false; for (const t of turn) if (t.now !== t.goal && tick(t, 'now', t.goal, dt, 7)) m = true; place(); moving = m; if (!m) { paint(); const g = A.$('#gauge'); if (g) g.textContent = gaugeText(); } return m; },
      table: () => ({ cap: `The ${E.chain[0]} literal acts that the chain 12, 23, 34 can reach, in pairs over ${E.chain[1]} signed acts.`, head: ['Signed act: marks go', 'Turned negative', 'Shortest word to one act', 'Shortest word to the other', 'Contacts'], rows: verts.map((l) => { const w = l.map(first).sort((p, r) => p.length - r.length); return [E.perm[l[0]].map((m, j) => `${j + 1}\u2192${m}`).join(' '), negs(l[0]), w[0].length ? w[0].map(name).join(DOT) : 'none: the unit', w[1].map(name).join(DOT), `${w[0].length} and ${w[1].length}`]; }) }),
      count: () => ({ beads: beads.mesh.count, bars: bars.mesh.count, tracks: tracks.n, coins: coins.mesh.count, crossed: crossing().size, odd: oddFaces(), ...(big ? { beads6: big.beads.mesh.count, bars6: big.bars.mesh.count, tracks6: big.tracks.n, coins6: big.coins.mesh.count } : {}) }),
      test: { set: (a, b, all) => { if (all != null && all !== S.all) mode(all); S.A = a; S.B = b; draw(); const [p, r, x, y] = ends(); return { x, y, rel: x === y ? 1 : E.twin[x] === y ? -1 : 0, faces: E.vert[x] === E.vert[y] && !S.all ? between(p, r).length : null, cost: E.vert[x] === E.vert[y] && !S.all ? between(p, r).filter((f) => costs(f) < 0).length : null }; }, flip: (v) => { turn[v].goal += Math.PI; go(); }, tones: () => Array.from(coins.tone.array).map((v) => (v === BLACK ? -1 : v === WHITE ? 1 : 0)), at, state: S, verts }
    };
  }

  /* ================================================================ 2. sixteen meetings */
  function cross() {
    const E = EX.cross, own = [], P = fromSpec(own, E), S = { sel: null, any: true }, AT = E.at.map(V), BIT = [['x', 'z', 0], ['x', 'w', 1], ['y', 'z', 2], ['y', 'w', 3]];
    const ball = crowd(own, 'ball', 3.1, 2), pick = new K.Picker(stage);
    ball.put(0, ...E.at[0], 1); ball.put(1, ...E.at[15], 1); ball.paint(0, WHITE); ball.paint(1, BLACK);
    for (const p of P) if (p.c && p.g.kind !== 'slab' && p.g.mat !== 'hair') pick.add(p.c.mesh, p.tag.map((t) => ({ m: Array.isArray(t) ? t[0] : t })), 1.25);
    const says = (r) => (r.m === 0 ? 'UV = VU' : r.m === 15 ? `UV = ${MINUS}VU` : 'UV is not \u00b1VU');
    function paint() {
      const halves = (m) => E.rows[m].rank === 1 && S.any;
      for (const p of P) { if (!p.c) continue; p.tag.forEach((t, i) => { if (p.g.kind === 'slab') return; const ms = p.g.mat === 'hair' ? t.slice(0, 2) : [Array.isArray(t) ? t[0] : t], near = S.sel == null || ms.includes(S.sel); p.c.fade(i, p.g.kind === 'half' && !halves(ms[0]) ? 0 : p.g.mat === 'hair' ? (near ? 1 : 0.35) : near ? 1 : 0.38); }); }
      for (const i of [0, 1]) ball.fade(i, S.any ? 0 : S.sel == null || S.sel === (i ? 15 : 0) ? 1 : 0.5);
      lab.clear();
      E.rows.forEach((r) => { const t = S.any ? (r.first ? String(r.first[0]) : '') : r.m === 0 ? '+1' : r.m === 15 ? MINUS + '1' : ''; if (t) pill(t, AT[r.m].toArray(), { size: 12.5, align: 'left', off: [13, 11], alpha: S.sel == null || S.sel === r.m ? 1 : 0.5 }); });
      if (S.sel != null) 'xyzw'.split('').forEach((n, i) => pill(n, AT[S.sel].clone().add(V(E.parents[i]).multiplyScalar(1.62)).toArray(), { size: 13 }));
      lab.touch();
      stage.invalidate();
    }
    /* the same sixteen on a flat map, where none can hide another. Rows: to whom x is other. Columns: to whom y is other. Neighbours differ in one comparison */
    const WHO = A.CROSS_WHO;
    function map() {
      const cell = (i, j) => {
        const m = A.crossCase(i, j), r = E.rows[m], t = S.any ? (r.first ? r.first[0] : '') : m === 0 ? '+1' : m === 15 ? MINUS + '1' : '';
        return h('button', { class: 'mt', 'data-m': m, 'aria-pressed': String(S.sel === m), 'aria-label': `x other to ${WHO[i]}, y other to ${WHO[j]}. ${S.any ? (r.first ? `A hidden sign from ${r.first[0]} contacts on` : 'No hidden sign at any length') : says(r)}`, onclick: () => { S.sel = S.sel === m ? null : m; draw(); }, html: `<svg viewBox="0 0 44 44" width="44" height="44" aria-hidden="true">${A.crossMini(m, 'var(--ink)', 'var(--ink-3)')}</svg><span>${t}</span>` });
      };
      return h('div', { class: 'map16', role: 'group', 'aria-label': 'The sixteen cases on a map of four by four' }, h('span', { class: 'hd' }, 'x other to'), WHO.map((w) => h('span', { class: 'hd' }, 'y: ' + w)), [0, 1, 2, 3].map((i) => [h('span', { class: 'hd' }, WHO[i]), [0, 1, 2, 3].map((j) => cell(i, j))]));
    }
    function draw() {
      const r = S.sel == null ? null : E.rows[S.sel];
      con.replaceChildren(
        h('div', { class: 'out flat' }, h('div', { class: 'out' },
          h('div', { class: 'ctl' }, row('Question', pair([[false, 'Swap U and V once'], [true, 'Any number of contacts']], S.any, (v) => { S.any = v; draw(); }), btn('All sixteen', () => { S.sel = null; draw(); }, { 'aria-pressed': String(!r) }))), ...(r ? [
          h('div', { class: 'say' }, S.any ? (r.first ? [h('b', {}, `A hidden sign, from ${r.first[0]} contacts on. `), `${r.first[1].split('').join(DOT)} and ${r.first[2].split('').join(DOT)} use the same contacts and give the same signed act, with opposite signs.`] : [h('b', {}, 'No hidden sign, at any length. '), r.m ? 'Up to eight contacts this was computed here. For longer words the source gives a written proof.' : 'This is the negative control: two contacts whose sides are silent.']) : r.two === 1 ? [h('b', {}, 'Swapping costs nothing: UV = VU. '), 'All four crossings are silent.'] : r.two === -1 ? [h('b', {}, `Swapping costs exactly ${MINUS}1: UV = ${MINUS}VU. `), 'All four crossings are other.'] : [h('b', {}, 'Swapping gives a different act. '), 'UV is not VU times a number, so the question of a sign does not arise for one swap.']),
          h('table', {}, h('tbody', {}, h('tr', {}, h('th', {}, ''), h('th', { scope: 'col' }, 'z'), h('th', { scope: 'col' }, 'w'), h('th', {}, '')), ...['x', 'y'].map((n, i) => h('tr', {}, h('th', { scope: 'row' }, n), h('td', {}, r.M[i][0] ? [dot(-1), 'other'] : [dot(1), 'silent']), h('td', {}, r.M[i][1] ? [dot(-1), 'other'] : [dot(1), 'silent']), h('td', {}, i ? `Crossings that are other: ${r.ones}` : `Rank ${r.rank} over the two-element field`))))),
          r.central4 && !r.scalar4 ? h('div', { class: 'note' }, 'Inside the four parents alone, the leftover of a double swap commutes with everything here and is still not a number. So the premise of a space with no hidden central direction is really needed.') : null
        ] : [h('div', { class: 'say' }, S.any ? [h('b', {}, 'Nine of the sixteen can hide a sign. '), 'They are the ones of rank one. Six have rank two and never do. One has no crossing at all.'] : [h('b', {}, 'Only two of the sixteen answer one swap with a sign. '), 'All silent gives +1. All other gives \u22121. In the other fourteen, UV and VU are different acts.']), h('div', { class: 'note' }, S.any ? 'On the map these are the first row, the first column and the diagonal: x or y is silent to both, or the two stand alike to z and w. The number is the fewest contacts at which two words with the same contacts and the same signed act carry opposite signs: 6 with one crossing, 4 with two, 2 with four.' : 'On the map these are two corners of the diagonal.'), h('div', { class: 'note' }, 'Click a case, on the map or in the picture.')])), map()));
      paint();
    }
    return {
      id: 'cross', own, draw, show: (on) => own.forEach((c) => c.show(on)), home: () => [new T.Box3(new T.Vector3(-60, -66, -46), new T.Vector3(60, 74, 46)), { yaw: 0.36, pitch: 0.14, persp: 1 }], floor: () => -68.6, pick: (x, y) => pick.at(x, y),
      tip: (t) => { const r = E.rows[t.m], on = BIT.filter(([, , k]) => r.m >> k & 1).map(([a, b]) => a + b); return { h: on.length ? `Other: ${on.join(', ')}` : 'All four crossings are silent', m: `${says(r)}. ${r.first ? `A hidden sign from ${r.first[0]} contacts on.` : 'No hidden sign at any length.'}`, c: 'Conditions: independent parents, no hidden central direction, signed lifts' }; },
      click: (t) => { S.sel = t ? t.m : null; draw(); },
      table: () => ({ cap: 'The sixteen cases. \u201cFewest contacts\u201d is the length of the shortest two words with the same contacts, the same signed act and opposite signs.', head: ['x, z', 'x, w', 'y, z', 'y, w', 'Rank', 'One swap', 'Fewest contacts for a hidden sign', 'Two such words'], rows: E.rows.map((r) => [...BIT.map(([, , k]) => (r.m >> k & 1 ? 'other' : 'silent')), r.rank, says(r), r.first ? r.first[0] : 'never', r.first ? r.first[1] + ' and ' + r.first[2] : '']) }),
      count: () => { const n = (f) => P.filter((p) => p.c && f(p.g)).reduce((s, p) => s + p.n, 0); return { beads: n((g) => g.kind === 'ball'), rods: n((g) => g.kind === 'rod' && g.mat === 'black'), axes: n((g) => g.mat === 'hair'), halves: n((g) => g.kind === 'half') }; },
      test: { set: (m, any) => { S.sel = m; S.any = any; draw(); return con.querySelector('.say').textContent; }, where: (m) => AT[m] }
    };
  }

  /* ================================================================ 3. quarter turns */
  function turns() {
    const E = EX.turns, own = [], P = fromSpec(own, E), S = { a: [1, 1, 0], all: true, path: ['+1'], by: null }, pick = new K.Picker(stage), mark = crowd(own, 'ring', 3.6, 1);
    const find = () => E.rules.findIndex((r) => (r.squares[0] < 0 ? 1 : 0) === S.a[0] && (r.squares[1] < 0 ? 1 : 0) === S.a[1] && r.beta[1] === S.a[2]), nm = (s) => s.replace('-', MINUS);
    for (const p of P) if (p.c && (p.g.kind === 'ball' || p.g.kind === 'arc')) pick.add(p.c.mesh, p.tag.map((t) => ({ i: t[0], n: t[1] })), p.g.kind === 'ball' ? 1.5 : 1.03);
    const follow = () => { const c = E.at[find()][S.path[S.path.length - 1]]; mark.put(0, c[0], c[1], c[2], S.all ? 0 : 1, stage.camera.quaternion); };
    function paint() {
      const i = find();
      for (const p of P) if (p.c && p.g.kind !== 'slab') p.tag.forEach((t, j) => p.c.fade(j, p.g.mat === 'hair' ? 1 : S.all || t[0] === i ? 1 : 0.34));
      follow();
      lab.clear();
      const o = E.at[i], m = V(o['+1']).add(V(o['-1'])).multiplyScalar(0.5);
      if (!S.all) for (const [n, p] of Object.entries(o)) pill(nm(n), V(p).sub(m).multiplyScalar(1.32).add(m).toArray(), { size: 13 });
      const L = E.D, out = { size: 12, token: 'ink-2' };
      pill('x\u00b2 = ' + MINUS + '1', [-L, -L - 21, L + 14], out); pill('x\u00b2 = +1', [L, -L - 21, L + 14], out);
      pill('y\u00b2 = ' + MINUS + '1', [-L - 31, -L, L], out); pill('y\u00b2 = +1', [-L - 31, L, L], out);
      pill('sign on yx', [L + 24, -L - 21, L], out); pill('sign on xy', [L + 24, -L - 21, -L], out);
      lab.touch();
      stage.invalidate();
    }
    function draw() {
      const r = E.rules[find()], set = (k, v) => { S.a[k] = v; S.all = false; S.path = ['+1']; S.by = null; draw(); }, last = S.path[S.path.length - 1], homeNow = last === '+1' && S.path.length > 1;
      const step = (b) => { S.all = false; if (S.by !== b || homeNow) S.path = ['+1']; S.by = b; S.path = [...S.path, r.times[S.path[S.path.length - 1]][b]]; draw(); };
      con.replaceChildren(
        h('div', { class: 'ctl' },
          row('x squared', pair([[1, MINUS + '1'], [0, '+1']], S.all ? null : S.a[0], (v) => set(0, v))), row('y squared', pair([[1, MINUS + '1'], [0, '+1']], S.all ? null : S.a[1], (v) => set(1, v))), row('Sign is on', pair([[0, 'yx'], [1, 'xy']], S.all ? null : S.a[2], (v) => set(2, v)), btn('All eight', () => { S.all = true; draw(); }, { 'aria-pressed': String(S.all) })),
          row('Step by', ['x', 'y', 'xy'].map((b) => btn(b, () => step(b), { 'aria-label': 'Multiply by ' + b })), btn('Start again', () => { S.path = ['+1']; S.by = null; draw(); }, { disabled: S.path.length < 2 }))),
        S.all ? h('div', { class: 'out' }, h('div', { class: 'say' }, h('b', {}, 'Eight rules. Six have one quarter turn, and two have three. '), 'The comparison table does not choose between them. Count the black rings in each globe.'), h('div', { class: 'note' }, 'Click a globe, or answer the three questions on the left.')) : h('div', { class: 'out' },
          h('div', { class: 'say' }, h('b', {}, r.quarter === 3 ? 'Three quarter turns: the quaternion rule. ' : 'One quarter turn: the dihedral rule. '), `The square of xy follows from the other two: ${MINUS}(${sgn(r.squares[0])})(${sgn(r.squares[1])}) = ${sgn(r.squares[2])}. So the number of quarter turns is always one or three.`),
          h('table', {}, h('tbody', {}, h('tr', {}, h('th', {}, 'Meaning'), ...['x', 'y', 'xy'].map((n) => h('th', { scope: 'col' }, n))), h('tr', {}, h('th', { scope: 'row' }, 'Its square'), ...r.squares.map((s) => h('td', {}, dot(s), sgn(s)))), h('tr', {}, h('th', { scope: 'row' }, 'Steps to come home'), ...r.squares.map((s) => h('td', {}, s < 0 ? 'four: a quarter turn' : 'two: a half turn'))))),
          h('div', { class: 'note' }, S.path.length > 1 ? `Stepping by ${S.by}: ${S.path.map(nm).join(' \u2192 ')}. ${homeNow ? `Home after ${S.path.length - 1} steps.` : ''}` : 'Six of the eight rules have one quarter turn. Two have three.')));
      paint();
    }
    return {
      id: 'turns', own, draw, follow, show: (on) => own.forEach((c) => c.show(on)), home: () => [new T.Box3(new T.Vector3(-46, -47, -34), new T.Vector3(46, 46, 34)), { yaw: 0.42, pitch: 0.2, persp: 1 }], floor: () => -47.6, pick: (x, y) => pick.at(x, y),
      tip: (t) => { const r = E.rules[t.i], b = t.n.replace('-', ''), k = ['x', 'y', 'xy'].indexOf(b); return { h: `${r.name === 'quaternion' ? 'Quaternion' : 'Dihedral'} rule: x\u00b2 = ${sgn(r.squares[0])}, y\u00b2 = ${sgn(r.squares[1])}, (xy)\u00b2 = ${sgn(r.squares[2])}`, m: k < 0 ? `The bead ${nm(t.n)}` : `${nm(t.n)}: its square is ${sgn(r.squares[k])}`, c: 'Condition: the outcome is kept as one bit that composes' }; },
      click: (t) => { if (!t) return; const r = E.rules[t.i]; S.a = [r.squares[0] < 0 ? 1 : 0, r.squares[1] < 0 ? 1 : 0, r.beta[1]]; S.all = false; S.path = ['+1']; S.by = null; draw(); },
      table: () => ({ cap: 'The eight one-bit rules for a pair that is other.', head: ['x squared', 'y squared', 'xy squared', 'Sign is written on', 'Quarter turns', 'Group'], rows: E.rules.map((r) => [...r.squares.map(sgn), r.beta[1] ? 'xy' : 'yx', r.quarter, r.name + ', order 8']) }),
      count: () => { const n = (f) => P.filter((p) => p.c && f(p.g)).reduce((s, p) => s + p.n, 0); return { beads: n((g) => g.kind === 'ball'), rings: n((g) => g.kind === 'arc' && g.mat === 'black'), arcs: n((g) => g.kind === 'arc' && g.mat === 'white') }; },
      test: { walk: (a, by) => { S.a = a; S.all = false; S.path = ['+1']; S.by = null; draw(); const r = E.rules[find()]; let p = '+1', k = 0; do { p = r.times[p][by]; k++; } while (p !== '+1'); return k; } }
    };
  }

  /* ================================================================ 4. the half twist */
  function band() {
    const E = EX.band, own = [], P = fromSpec(own, E), S = { k: 0 }, marker = crowd(own, 'ring', 4, 3), pick = new K.Picker(stage), now = { k: 0 }, B = E.bands;
    for (const p of P) if (p.c && p.g.kind !== 'slab') pick.add(p.c.mesh, p.tag.map((t) => (Array.isArray(t) ? { b: t[0], k: t[1] } : { b: t })), p.g.kind === 'ball' ? 1.5 : 1);
    /* a point on the edge that the word runs along, k contacts from the start */
    const edge = (b, k) => { const a = (2 * Math.PI * k) / B[b].n, half = B[b].lap < 0 ? 1 : 0, t = ((Math.PI * k) / B[b].n) * half, r = E.R + (Math.sin(t) * E.width) / 2; return [E.centres[b][0] + r * Math.sin(a), (Math.cos(t) * E.width) / 2, r * Math.cos(a)]; };
    const ALL = B.map((_, b) => b), WHERE = ['Left', 'Middle', 'Right'], PAIR = B.map((q) => q.pair.map((p) => p.join('')).join(' and ')), SHARE = B.map((q) => (q.shared > 0 ? 'shared mark, equal signs' : q.shared < 0 ? 'shared mark, opposite signs' : 'no shared mark'));
    const sign = (b, k) => { const n = B[b].marks.length; return k % B[b].n ? 0 : B[b].lap < 0 ? (k % n === 0 ? 1 : -1) : 1; }, marks = (b, k) => B[b].marks[k % B[b].marks.length].map(([m, s], j) => `${j + 1}\u2192${s < 0 ? MINUS : ''}${m}`).join('  ');
    const follow = () => { for (const b of ALL) marker.put(b, ...edge(b, now.k), 1, stage.camera.quaternion); };
    function paint() {
      follow();
      lab.clear();
      for (const b of ALL) {
        pill(`${PAIR[b]}: ${SHARE[b]}`, [E.centres[b][0], -15, 41], { size: 12 }); const p = edge(b, 0); pill('start: +1', [p[0], p[1] + 6.5, p[2]], { size: 12 }); if (B[b].lap < 0) pill('after one lap: ' + MINUS + '1', [p[0], -p[1] - 4.6, p[2] + 2], { size: 12 }); }
      lab.touch();
      stage.invalidate();
    }
    function draw() {
      const set = (k) => { S.k = Math.max(0, Math.min(12, k)); draw(); }, w = Array.from({ length: S.k }, (_, i) => 'uv'[i % 2]).join(DOT) || 'nothing';
      const cell = (b) => { const s = sign(b, S.k); return s ? [dot(s), sgn(s)] : [dot(0), 'not home yet']; };
      con.replaceChildren(
        h('div', { class: 'ctl' },
          row('Contacts', btn('One less', () => set(S.k - 1), { disabled: S.k === 0 }), btn('One more', () => set(S.k + 1), { disabled: S.k === 12 }), h('input', { type: 'range', min: 0, max: 12, value: S.k, 'aria-label': 'Number of contacts', oninput: (e) => set(+e.target.value) })),
          row('Go to', btn('Start', () => set(0)), ...[4, 6, 8, 12].map((k) => btn(String(k), () => set(k), { 'aria-label': `${k} contacts`, 'aria-pressed': String(S.k === k) }))),
          row('Word', h('span', { class: 'mono', style: 'font-size:12.5px' }, w))),
        h('div', { class: 'out' },
          h('div', { class: 'say' }, S.k === 0 ? [h('b', {}, 'At the start. '), 'Add contacts and watch the rings run along the edges.'] : ALL.some((b) => sign(b, S.k)) ? [h('b', {}, 'Home: '), ALL.filter((b) => sign(b, S.k)).map((b) => `${WHERE[b].toLowerCase()} ${sgn(sign(b, S.k))}`).join(', '), '. ', S.k === 12 ? 'Both contacts that share a mark have gone round twice.' : ''] : 'On the way round. The marks are not home yet.'),
          h('table', {}, h('tbody', {}, h('tr', {}, h('th', {}, ''), ALL.map((b) => h('th', { scope: 'col' }, `${WHERE[b]}: ${PAIR[b]}`))), h('tr', {}, h('th', { scope: 'row' }, 'Marks go'), ALL.map((b) => h('td', { class: 'm' }, marks(b, S.k)))), h('tr', {}, h('th', { scope: 'row' }, 'The word'), ALL.map((b) => h('td', {}, cell(b)))), h('tr', {}, h('th', { scope: 'row' }, 'Turn the sign of one lift round'), ALL.map((b) => h('td', {}, ['becomes the middle strip', 'becomes the left strip', 'stays as it is'][b])))))));
      paint();
    }
    return {
      id: 'band', own, draw, follow, show: (on) => own.forEach((c) => c.show(on)), home: () => [new T.Box3(new T.Vector3(-118, -17, -34), new T.Vector3(118, 15, 42)), { yaw: 0.1, pitch: 0.56, persp: 1 }], floor: () => -17.6, pick: (x, y) => pick.at(x, y),
      tip: (t) => (t.k == null ? { h: `Once round: ${sgn(B[t.b].lap)}`, m: `${PAIR[t.b]}: ${SHARE[t.b]}. ${B[t.b].n === 6 ? 'Six contacts' : 'Four contacts'}: u and v in turn`, c: t.b < 2 ? 'It is a choice: turn the sign of one lift round, and it changes' : 'For every choice of the signs of the two lifts' } : { h: t.k ? `After ${t.k} contact${t.k > 1 ? 's' : ''}` : 'The start: +1, the reference', m: `Marks go ${marks(t.b, t.k).replace(/ {2}/g, ', ')}`, c: 'Conditions: fixed lifts, real coefficients, even rank, every pair of marks anticommutes' }),
      click: (t) => { if (t && t.k != null) { S.k = t.k; draw(); } },
      tick: (dt) => { if (now.k === S.k) return false; const m = tick(now, 'k', S.k, dt, 5); follow(); return m; },
      table: () => ({ cap: 'The word u, v, u, v, \u2026 one contact at a time, on the three strips.', head: ['Contacts', ...ALL.flatMap((b) => [`${WHERE[b]}, ${PAIR[b]}: marks go`, 'Sign when home'])], rows: Array.from({ length: 13 }, (_, k) => [k, ...ALL.flatMap((b) => [marks(b, k), sign(b, k) ? sgn(sign(b, k)) : ''])]) }),
      count: () => { const n = (f) => P.filter((p) => f(p.g)).reduce((s, p) => s + p.n, 0); return { strips: n((g) => g.kind === 'band'), beads: n((g) => g.kind === 'ball'), bars: n((g) => g.kind === 'rod'), coins: n((g) => g.kind === 'coin') }; },
      test: { at: (b, k) => [sign(b, k), marks(b, k)] }
    };
  }

  /* ================================================================ 5. the odd ring */
  const bits = (v) => { let n = 0; for (; v; v &= v - 1) n++; return n; };
  const RING = {
    suits: (g, s) => g % 2 === 1 && s !== 0 && bits(s) % 2 === 0, // the start condition: an odd ring, and an even number of residents that may hit, not zero
    hit: (g, s, i) => s ^ (1 << ((i + g - 1) % g)) ^ (1 << ((i + 1) % g)),
    legal(g, s, o) { for (const i of o) { if (!(s >> i & 1)) return null; s = RING.hit(g, s, i); } return s; },
    /* two legal orders with one hit each and opposite signs, by the construction in the source (Hits.md) */
    orders(g, s) {
      if (!RING.suits(g, s)) return null;
      const f = [0], after = Array.from({ length: g }, () => []), o = [];
      for (let i = 1; i < g; i++) f.push(f[i - 1] ^ (s >> i & 1));
      for (let i = 0; i < g; i++) { const [a, b] = f[i] ? [i, (i + 1) % g] : [(i + 1) % g, i]; after[b].push(a); }
      while (o.length < g) o.push(after.findIndex((l, k) => !o.includes(k) && l.every((v) => o.includes(v))));
      return [o, [...o].reverse()];
    },
    turned: (g, a, b) => { let n = 0; for (let i = 0; i < g; i++) { const j = (i + 1) % g; if (a.indexOf(i) < a.indexOf(j) !== b.indexOf(i) < b.indexOf(j)) n++; } return n; }
  };
  function ring() {
    const E = EX.ring, own = [], S = { g: 5, s: E.start, hand: false, A: null, B: null, see: 'A', t: 0, now: [], msg: '' }, N = 9, O = new T.Vector3();
    fromSpec(own, E, (g) => g.kind === 'slab');
    const res = crowd(own, 'ball', 2.9, N), rods = crowd(own, 'rod', 0.95, N), link = crowd(own, 'rod', 0.95, N), heads = crowd(own, 'cone', 2.6, N), thing = crowd(own, 'ball', 2.9, 1), coin = crowd(own, 'coin', 5, 1, [0, 0, 0, 0, 0, 0, 1.3]), pick = new K.Picker(stage);
    pick.add(res.mesh, Array.from({ length: N }, (_, i) => ({ i })), 2.2);
    thing.put(0, 0, 0, 0, 1);
    for (let i = 0; i < N; i++) { rods.paint(i, BLACK); link.paint(i, BLACK); }
    const at = (i) => V(E.sizes[S.g][i]), cur = () => (S.hand ? S.now : S[S.see] || []), state = () => { let s = S.s; for (const i of cur().slice(0, S.hand ? 99 : S.t)) s = RING.hit(S.g, s, i); return s; };
    const sign = () => (S.A && S.B ? (RING.turned(S.g, S.A, S.B) % 2 ? -1 : 1) : 0);
    function place() {
      const s = state(), o = cur(), full = o.length === S.g;
      for (let i = 0; i < N; i++) {
        if (i >= S.g) { for (const c of [res, rods, link, heads]) c.put(i, 0, 0, 0, 0); continue; }
        const p = at(i), n = at((i + 1) % S.g);
        res.put(i, p.x, p.y, p.z, 1);
        along(rods, i, p, n);
        if (s >> i & 1) along(link, i, p, O); else link.put(i, 0, 0, 0, 0);
        if (full) { const fwd = o.indexOf(i) < o.indexOf((i + 1) % S.g), d = fwd ? n.clone().sub(p) : p.clone().sub(n), m = p.clone().add(n).multiplyScalar(0.5); heads.put(i, m.x, m.y, m.z, 1, toY(d)); } else heads.put(i, 0, 0, 0, 0);
      }
      const g = sign();
      coin.put(0, 0, 14, 0, g ? 1 : 0, toY(new T.Vector3(0, 0.75, 1)));
      if (g) coin.paint(0, g > 0 ? WHITE : BLACK);
      lab.clear();
      for (let i = 0; i < S.g; i++) { const p = at(i).multiplyScalar(1.19), k = o.indexOf(i); pill(k >= 0 && (full || S.hand) ? `${i + 1}: hit ${k + 1}` : `${i + 1}`, [p.x, p.y, p.z], { size: 13.5 }); }
      pill('the thing', [0, -5.5, 0], { size: 12, token: 'ink-2' });
      if (g) pill(`between A and B: ${sgn(g)}`, [0, 22, 0], { size: 13 });
      lab.touch();
      stage.invalidate();
    }
    function draw() {
      const reset = (o) => Object.assign(S, { A: null, B: null, see: 'A', t: 0, now: [], msg: '', ...o }), on = Array.from({ length: S.g }, (_, i) => i).filter((i) => S.s >> i & 1), suits = RING.suits(S.g, S.s), why = S.g % 2 === 0 ? 'The ring is even, so no start gives opposite signs.' : on.length === 0 ? 'No resident may hit at the start.' : on.length % 2 ? `An odd number of residents may hit at the start (${on.length}), so this start does not fit.` : `An even number of residents may hit at the start (${on.length}), and the ring is odd. So the start fits.`;
      const two = () => { const o = RING.orders(S.g, S.s); if (o) { reset({ A: o[0], B: o[1], t: S.g, hand: false }); draw(); } }, show = (o) => (o ? o.map((i) => i + 1).join(' ') : 'not found yet'), g = sign(), n = S.A && S.B ? RING.turned(S.g, S.A, S.B) : 0;
      con.replaceChildren(
        h('div', { class: 'ctl' },
          row('Residents', pair([3, 4, 5, 6, 7, 8, 9].map((v) => [v, String(v)]), S.g, (v) => { reset({ g: v, s: v % 2 ? (1 << (v - 1)) | 1 : 1, hand: false }); draw(); })),
          row('May hit', ...Array.from({ length: S.g }, (_, i) => btn(String(i + 1), () => { reset({ s: S.s ^ (1 << i), hand: false }); draw(); }, { 'aria-pressed': String(!!(S.s >> i & 1)), 'aria-label': `Resident ${i + 1} and the thing are other at the start` }))),
          row('Orders', btn('Find two orders', two, { disabled: !suits }), btn('Hit by hand', () => { reset({ hand: !S.hand }); draw(); }, { 'aria-pressed': String(S.hand) }), S.A && S.B && !S.hand ? pair([['A', 'Show A'], ['B', 'Show B']], S.see, (v) => { S.see = v; S.t = S.g; draw(); }) : null),
          S.hand ? row('Hit', ...Array.from({ length: S.g }, (_, i) => btn(String(i + 1), () => strike(i), { disabled: !(state() >> i & 1) || S.now.includes(i), 'aria-label': `Resident ${i + 1} hits` })), btn('Undo', () => { S.now = S.now.slice(0, -1); draw(); }, { disabled: !S.now.length })) : S.A ? row('Hits done', h('input', { type: 'range', min: 0, max: S.g, value: S.t, 'aria-label': 'Hits done', oninput: (e) => { S.t = +e.target.value; draw(); } }), h('span', { class: 'note' }, `${S.t} of ${S.g}`)) : null),
        h('div', { class: 'out' },
          h('div', { class: 'say' }, g ? [h('b', {}, g < 0 ? 'The same hits, and opposite signs. ' : 'The same hits, and the same sign. '), `From A to B, ${n} of ${S.g} arrows turn round: (${MINUS}1) to the power ${n} = ${sgn(g)}.`] : S.hand ? [h('b', {}, S.A ? 'Now find a second order. ' : 'Hit by hand. '), 'Each resident hits once. ' + (S.msg || 'Only a resident with a rod to the middle may hit.')] : why),
          h('table', {}, h('tbody', {}, h('tr', {}, h('th', { scope: 'row' }, 'Order A'), h('td', { class: 'm' }, show(S.A))), h('tr', {}, h('th', { scope: 'row' }, 'Order B'), h('td', { class: 'm' }, show(S.B))), S.hand ? h('tr', {}, h('th', { scope: 'row' }, 'This one'), h('td', { class: 'm' }, S.now.map((i) => i + 1).join(' ') || 'nobody has hit yet')) : null)),
          h('div', { class: 'note' }, g ? 'Each hit turns the rods of the two neighbours. Both orders end with the same rods to the middle.' : S.hand ? why : 'Press \u201cFind two orders\u201d, or hit by hand and compare.')));
      place();
    }
    function strike(i) {
      if (!(state() >> i & 1)) { S.msg = `Resident ${i + 1} and the thing are silent, so it may not hit now.`; return draw(); }
      if (S.now.includes(i)) { S.msg = `Resident ${i + 1} has hit already.`; return draw(); }
      S.msg = '';
      S.now = [...S.now, i];
      if (S.now.length === S.g) { if (!S.A) S.A = S.now; else S.B = S.now; S.now = []; if (S.B) { S.hand = false; S.see = 'B'; S.t = S.g; } }
      draw();
    }
    return {
      id: 'ring', own, draw, show: (v) => own.forEach((c) => c.show(v)), home: () => [new T.Box3(new T.Vector3(-41, -8, -38), new T.Vector3(41, 24, 40)), { yaw: 0.16, pitch: 0.66, persp: 1 }], floor: () => -8.6, pick: (x, y) => pick.at(x, y),
      tip: (t) => ({ h: `Resident ${t.i + 1}`, m: state() >> t.i & 1 ? 'Other to the thing: it may hit now' : 'Silent to the thing: it may not hit now', c: S.hand ? 'Click to hit' : 'Click to change the start' }),
      click: (t) => { if (!t || t.i >= S.g) return; if (S.hand) strike(t.i); else { Object.assign(S, { s: S.s ^ (1 << t.i), A: null, B: null, t: 0, now: [] }); draw(); } },
      table: () => ({ cap: 'How many starts fit, by the number of residents. Recomputed here for 3, 5, 7 and 9 by exhaustive search, and for 4, 6 and 8 to confirm that none fits.', head: ['Residents', 'Starts', 'Starts that fit', 'Example order A', 'Example order B', 'Arrows that turn'], rows: [3, 4, 5, 6, 7, 8, 9].map((g) => { let n = 0; for (let s = 0; s < 1 << g; s++) n += RING.suits(g, s); const o = RING.orders(g, 3); return [g, 1 << g, n, o ? o[0].map((i) => i + 1).join(' ') : 'none', o ? o[1].map((i) => i + 1).join(' ') : 'none', o ? RING.turned(g, ...o) : '']; }) }),
      count: () => ({ residents: S.g, rods: S.g }),
      test: { RING, state: S, two: (g, s) => { Object.assign(S, { g, s, hand: false, A: null, B: null }); const o = RING.orders(g, s); if (o) Object.assign(S, { A: o[0], B: o[1], see: 'A', t: g }); draw(); return sign(); } }
    };
  }

  /* ================================================================ 6. every sign chart on four marks */
  function charts() {
    const E = EX.charts, own = [], R = E.reach, W = 2 * R + 1, N = W * W * W, D = E.pitch, B = E.block, S = { step: 4, sel: null, only: null, h: E.half, goal: E.half, had: N, part: 1 }, BIG = (R + 1.5) * D;
    const spot = (i) => [Math.floor(i / (W * W)) - R, (Math.floor(i / W) % W) - R, (i % W) - R], index = (p) => ((p[0] + R) * W + p[1] + R) * W + p[2] + R;
    const size = (i) => E.sizes[E.cells.charCodeAt(i) - 97], hides = (i) => size(i)[0] > size(i)[1];
    /* the two contacts of an axis at a place on it: the signs at their ends, or null. The same rule as in tools/algebra.py */
    const option = (c) => { const k = Math.abs(c) - 1, s = E.signs; if (c === 0) return [null, null]; if (k < 4) return c < 0 ? [s[k], null] : [null, s[k]]; const [i, j] = k < 8 ? [0, k - 4] : [1, 11 - k]; return c < 0 ? [s[3 - i], s[j]] : [s[i], s[3 - j]]; };
    const chart = (i) => spot(i).flatMap((c, a) => option(c).map((s, k) => s && { e: E.axes[a][k], s })).filter(Boolean).sort((a, b) => a.e[0] * 10 + a.e[1] - b.e[0] * 10 - b.e[1]);
    const nameOf = (c) => c.e.join(''), signed = (c) => `${nameOf(c)} (${c.s.map((s) => (s > 0 ? '+' : MINUS)).join(', ')})`, at = (c, m) => c.s[c.e.indexOf(m)];
    /* why a chart hides a sign: the two contacts that do it, or null */
    function why(ch) {
      for (let i = 0; i < ch.length; i++) for (let j = i + 1; j < ch.length; j++) if (!ch[i].e.some((m) => ch[j].e.includes(m))) return { two: [ch[i], ch[j]], mark: 0 };
      for (let i = 0; i < ch.length; i++) for (let j = i + 1; j < ch.length; j++) { const m = ch[i].e.find((v) => ch[j].e.includes(v)); if (at(ch[i], m) === at(ch[j], m)) return { two: [ch[i], ch[j]], mark: m }; }
      return null;
    }
    /* the last step that a chart survives: 4 if it hides no sign. The blocks stand in the list in this order, so that the first ones are the ones that are left */
    const PLACE = Array.from({ length: N }, (_, i) => spot(i)), HIDES = PLACE.map((_, i) => hides(i)), COUNT = PLACE.map((p) => p.filter(Boolean).length);
    const LAST = PLACE.map((p, i) => { const a = p.findIndex((c) => Math.abs(c) > E.near); return a >= 0 ? a : HIDES[i] ? 3 : 4; }), ORDER = PLACE.map((_, i) => i).sort((a, b) => LAST[b] - LAST[a] || a - b), inStep = (i, s) => LAST[i] >= s;
    const big = new Float32Array(N).fill(1);
    /* what each block shows: white above; below white too, or black if the chart hides a sign */
    const top = crowd(own, 'cell', B, N), low = crowd(own, 'cell', B, N), pick = new K.Picker(stage);
    const set = (n) => { const [x, y, z] = PLACE[ORDER[n]].map((v) => v * D), k = big[n]; top.put(n, x, y + (k * B) / 4, z, k); low.put(n, x, y - (k * B) / 4, z, k); };
    ORDER.forEach((i, n) => { set(n); top.paint(n, WHITE); low.paint(n, HIDES[i] ? BLACK : WHITE); });
    const both = [[top, pick.add(top.mesh, ORDER.map((i) => ({ i })))], [low, pick.add(low.mesh, ORDER.map((i) => ({ i })))]], draws = (n) => both.forEach(([c, t]) => { c.mesh.count = t.count = n; if (c.ghost) c.ghost.count = n; });
    /* blocks that go shrink to nothing, blocks that come back grow. Then only the ones that are left are drawn */
    const move = (dt) => { const keep = E.steps[S.step], from = Math.min(keep, S.had), to = Math.max(keep, S.had), goal = keep < S.had ? 0 : 1; if (from === to) return false; S.part = stage.reduced || still ? 1 : Math.min(1, S.part + dt / 0.45); const k = goal ? S.part : 1 - S.part, e = k * k * (3 - 2 * k); for (let n = from; n < to; n++) { big[n] = e; set(n); } if (S.part === 1) { S.had = keep; draws(keep); } return S.part < 1; };
    /* the four marks, the six places for a contact and the three axes: the corners and edges of a tetrahedron round the blocks */
    const fixed = E.groups.filter((g) => g.kind !== 'slab' || g.mat === 'supplied').map((g) => { const c = crowd(own, g.kind, g.r, g.data.length, g.data[0]); g.data.forEach((_, i) => c.paint(i, tone(g.mat))); return { g, c }; });
    const MARK = E.marks.map(V), tracks = crowd(own, 'rod', 1.15, 6), ends = crowd(own, 'ball', 2.7, 12), halo = crowd(own, 'rod', 0.42, 12);
    for (let i = 0; i < 6; i++) tracks.paint(i, GREY);
    for (let i = 0; i < 12; i++) halo.paint(i, BLACK);
    function frame() {
      const k = S.h / E.half;
      for (const { g, c } of fixed) g.data.forEach((d, i) => { const e = d.map((v) => v * k); if (g.kind === 'ball') c.put(i, e[0], e[1], e[2], Math.sqrt(k)); else PUT[g.kind](c, i, e); });
      const ch = S.sel == null ? [] : chart(S.sel), r = Math.sqrt(k);
      for (let i = 0; i < 6; i++) {
        const c = ch[i];
        tracks.fade(i, c ? 1 : 0); ends.fade(2 * i, c ? 1 : 0); ends.fade(2 * i + 1, c ? 1 : 0);
        if (!c) continue;
        const [a, b] = c.e.map((m) => MARK[m - 1].clone().multiplyScalar(k));
        along(tracks, i, a, b);
        [[a, b, 0], [b, a, 1]].forEach(([p, q, j]) => { const v = p.clone().lerp(q, 0.17); ends.put(2 * i + j, v.x, v.y, v.z, r); ends.paint(2 * i + j, c.s[j] > 0 ? WHITE : BLACK); });
      }
      const box = S.sel == null ? null : PLACE[S.sel].map((v) => v * D), u = B / 2 + 0.55;
      let n = 0;
      for (let a = 0; a < 3; a++) for (const s of [-1, 1]) for (const t of [-1, 1]) { halo.fade(n, box ? 1 : 0); if (box) { const p = [0, 0, 0], q = [0, 0, 0]; p[a] = -u; q[a] = u; p[(a + 1) % 3] = q[(a + 1) % 3] = s * u; p[(a + 2) % 3] = q[(a + 2) % 3] = t * u; along(halo, n, V(p.map((v, i) => v + box[i])), V(q.map((v, i) => v + box[i]))); } n++; }
      lab.clear();
      names = [...MARK.map((m, i) => pill(String(i + 1), m.clone().multiplyScalar(k * 1.02).toArray(), { size: 14, off: [0, m.y > 0 ? 21 : -21] })), ...E.axes.flatMap((pr, a) => pr.map((e, j) => { const p = [0, 0, 0]; p[a] = (j ? 1 : -1) * S.h; return pill(e.join(''), p, { size: 12.5, token: ch.some((c) => c.e === e) || !ch.length ? 'ink' : 'ink-3' }); }))];
      follow(); lab.touch(); stage.invalidate();
    }
    let names = [], seen = '';
    /* a name behind the blocks is drawn faint: does the line from it to the eye go through the solid part? */
    function follow() {
      const eye = stage.camera.position, half = [0, 1, 2].map((a) => (a < S.step ? E.near : R) * D + B / 2), is = names.map((t) => { if (S.step === 4) return 1; let lo = 0, hi = 1; for (let a = 0; a < 3; a++) { const o = t.at.getComponent(a), d = eye.getComponent(a) - o; if (Math.abs(d) < 1e-6) { if (Math.abs(o) > half[a]) return 1; continue; } const u = (-half[a] - o) / d, v = (half[a] - o) / d; lo = Math.max(lo, Math.min(u, v)); hi = Math.min(hi, Math.max(u, v)); } return hi > lo ? 0.28 : 1; });
      if (is.join() === seen && names.every((t, i) => t.alpha === is[i])) return;
      seen = is.join(); names.forEach((t, i) => { t.alpha = is[i]; }); lab.touch();
    }
    function paint() {
      for (let n = 0; n < E.steps[4]; n++) { const v = S.only == null || S.only === COUNT[ORDER[n]] ? 1 : 0.16; top.fade(n, v); low.fade(n, v); }
      frame();
    }
    const STEP = ['All charts. Almost every one hides a sign.', 'Without charts that have both 12 and 34', 'and without both 13 and 24', 'and without both 14 and 23. Now every two contacts share a mark.', 'and without equal signs at a shared mark'];
    const SUM = [['No contact', 'the empty chart'], ['One contact', '6 contacts \u00d7 4 pairs of signs'], ['Two that share a mark', '12 pairs \u00d7 8: the signs at the shared mark must differ'], ['Three in a triangle', '4 triangles \u00d7 8: a free sign at each of the three marks'], ['Three at one mark', 'there are only two signs for three contacts']], PART = [1, 24, 96, 32, 0];
    const four = (ch) => { const P = [[14, 12], [62, 12], [14, 60], [62, 60]], has = (i, j) => ch.find((c) => c.e[0] === i && c.e[1] === j); let s = ''; for (let i = 1; i < 5; i++) for (let j = i + 1; j < 5; j++) { const c = has(i, j), [a, b] = [P[i - 1], P[j - 1]], L = Math.hypot(b[0] - a[0], b[1] - a[1]), at2 = (t) => [a[0] + ((b[0] - a[0]) * t) / L, a[1] + ((b[1] - a[1]) * t) / L]; s += `<path d="M${a}L${b}" stroke="var(--${c ? 'ink-3' : 'line'})" stroke-width="${c ? 3.4 : 1}"/>`; if (c) [[13, 0], [L - 13, 1]].forEach(([t, k]) => { const p = at2(t); s += `<circle cx="${p[0]}" cy="${p[1]}" r="4.2" fill="${c.s[k] > 0 ? '#fff' : '#000'}" stroke="#808080" stroke-width="1.4"/>`; }); } return h('span', { class: 'four', html: `<svg viewBox="0 0 76 72" width="114" height="108" aria-hidden="true">${s}${P.map(([x, y], i) => `<circle cx="${x}" cy="${y}" r="6.4" fill="var(--surface)" stroke="var(--ink-2)"/><text x="${x}" y="${y + 3.2}" font-size="9" font-weight="650" text-anchor="middle" fill="var(--ink)">${i + 1}</text>`).join('')}</svg>` }); };
    const words = (i) => { const ch = chart(i), w = why(ch), [L, G] = size(i); return { ch, w, L, G, say: !w ? (ch.length ? 'Every word of these contacts that brings all marks home is +1.' : 'No contact, so nothing can happen.') : w.mark ? `${nameOf(w.two[0])} and ${nameOf(w.two[1])} have the same sign at mark ${w.mark}. Do them in turn, three times: every mark is home, and the word is ${MINUS}1.` : `${nameOf(w.two[0])} and ${nameOf(w.two[1])} share no mark, so swapping them costs ${MINUS}1. Do them in turn, twice: every mark is home, and the word is ${MINUS}1.` }; };
    function draw() {
      const c = S.sel == null ? null : words(S.sel), most = E.steps[0], acts = (n, w) => `${A.fmt(n)} ${w} act${n > 1 ? 's' : ''}`;
      const bars = STEP.map((w, i) => h('button', { class: 'sv', role: 'radio', 'aria-checked': String(i === S.step), onclick: () => step(i) }, h('span', { class: 'n' }, A.fmt(E.steps[i])), h('span', { class: 'b' }, h('i', { style: `width:${(100 * E.steps[i]) / most}%` })), h('span', { class: 't' }, w)));
      const choose = (i) => { S.only = S.only === i ? null : i; if (S.only != null && S.step !== 4) { const o = S.only; step(4); S.only = o; } draw(); };
      const line = ([t, w], i) => h('tr', {}, h('th', { scope: 'row' }, PART[i] ? h('button', { class: 'lk', 'aria-pressed': String(S.only === i), onclick: () => choose(i) }, t) : t), h('td', { class: 'm' }, String(PART[i])), h('td', {}, w));
      const left = h('div', { class: 'ctl' }, h('div', { class: 'sieve', role: 'radiogroup', 'aria-label': 'Which charts to show' }, bars), h('div', { class: 'note' }, c ? 'Click the block again to let it go.' : 'Click a block to read its chart.'));
      const one = c && h('div', { class: 'picked' }, four(c.ch), h('div', { class: 'out' }, h('div', { class: 'say' }, h('b', {}, c.w ? 'This chart hides a sign. ' : 'This chart hides no sign. '), c.say), h('div', { class: 'note' }, c.ch.length ? c.ch.map(signed).join(', ') + '. ' : '', `${acts(c.L, 'literal')} over ${acts(c.G, 'signed')}.`), h('div', { class: 'row' }, btn('All blocks', () => { S.sel = null; draw(); }))));
      const all = !c && h('div', { class: 'out' }, h('div', { class: 'say' }, h('b', {}, 'Why exactly 153? '), 'Two contacts that share no mark hide a sign. So do two with the same sign at a shared mark. Little is left:'), h('table', { class: 'why' }, h('tbody', {}, SUM.map(line))), h('div', { class: 'note' }, 'For n marks the same count gives 1 + 4\u00b7n(n\u22121)/2 + 32\u00b7n(n\u22121)(n\u22122)/6. ', E.any.slice(1, 4).map(([n, k, m]) => `${n} marks: ${A.fmt(m)} of ${A.fmt(k)}`).join('. ') + '.'));
      con.replaceChildren(left, h('div', { class: 'out' }, c ? one : all));
      paint();
    }
    const go = () => { S.goal = S.step < 3 ? BIG : E.half; if (stage.reduced || still) S.h = S.goal; aimAt(stage.reduced || still); };
    function step(v) { if (S.had !== E.steps[S.step]) { S.part = 1; move(0); } S.step = v; S.part = 0; draws(Math.max(S.had, E.steps[v])); S.only = null; if (S.sel != null && !inStep(S.sel, v)) S.sel = null; go(); draw(); if (stage.reduced || still) move(0); else stage.invalidate(); }
    S.part = 1; move(0);
    return {
      id: 'charts', own, draw, follow, show: (on) => own.forEach((c) => c.show(on)), floor: () => -1.235 * S.goal, pick: (x, y) => pick.at(x, y),
      home: () => { const g = S.goal; return [new T.Box3(new T.Vector3(-g * 1.06, -g * 1.16, -g * 1.06), new T.Vector3(g * 1.06, g * 1.22, g * 1.06)), { yaw: 0.3, pitch: 0.19, persp: 1 }]; },
      tick: (dt) => { const a = S.had !== E.steps[S.step] && move(dt), b = S.h !== S.goal && tick(S, 'h', S.goal, dt, 8); if (a || b) { frame(); ground(); } return a || b; },
      tip: (t) => { const c = words(t.i); return { h: c.ch.length ? c.ch.map(signed).join(', ') : 'No contact', m: c.say, c: `${A.fmt(c.L)} literal over ${A.fmt(c.G)} signed` }; },
      click: (t) => { S.sel = t && t.i !== S.sel ? t.i : null; draw(); },
      table: () => ({ cap: 'All 15,625 charts by their contacts. The rule: a chart hides a sign if two of its contacts share no mark, or have the same sign at a mark that they share.', head: ['Contacts', 'Ways to choose them', 'Charts', 'Hide no sign', 'Literal over signed acts'], rows: E.kinds.map((k) => [k.name.charAt(0).toUpperCase() + k.name.slice(1), k.graphs, A.fmt(k.charts), k.clear || 'none', k.sizes.map(([a, b]) => `${a} over ${b}`).join(', ')]) }),
      count: () => ({ blocks: top.goal.length, shown: top.mesh.count, lit: ORDER.slice(0, top.mesh.count).filter((_, n) => top.goal[n] === 1).length, black: ORDER.reduce((n, _, i) => n + (low.tone.array[i] === BLACK), 0), blackShown: ORDER.slice(0, low.mesh.count).reduce((n, _, i) => n + (low.tone.array[i] === BLACK), 0), marks: fixed.find((f) => f.g.kind === 'ball').c.mesh.count, places: E.groups.filter((g) => g.mat === 'hair').reduce((n, g) => n + g.data.length, 0) }),
      test: {
        state: S, step, chart, why, words, index, size, place: (i) => PLACE[i], choose: (i) => { S.sel = i; draw(); },
        blocks: (f) => ORDER.forEach((i, n) => f(i, top.tone.array[n], low.tone.array[n], top.mesh.instanceMatrix.array.subarray(16 * n, 16 * n + 16), low.mesh.instanceMatrix.array.subarray(16 * n, 16 * n + 16))),
        /* the contacts drawn on the marks: the tone at each end, and how far the track is from the two marks it should join */
        drawn: () => { const ch = S.sel == null ? [] : chart(S.sel), m = new T.Matrix4(), k = S.h / E.half; return [0, 1, 2, 3, 4, 5].filter((i) => tracks.goal[i] === 1).map((i) => { tracks.mesh.getMatrixAt(i, m); const [a, b] = ch[i].e.map((v) => MARK[v - 1].clone().multiplyScalar(k)), c = new T.Vector3().setFromMatrixPosition(m), l = new T.Vector3().setFromMatrixColumn(m, 1).length(); return [ends.tone.array[2 * i], ends.tone.array[2 * i + 1], c.distanceTo(a.clone().add(b).multiplyScalar(0.5)) + Math.abs(l - a.distanceTo(b))]; }); }
      }
    };
  }

  /* ================================================================ 7. the lap that the handoff names */
  function lap() {
    const E = EX.lap, own = [], AT = new Map(E.points.map((p) => [p.v, V(p.at)])), INFO = new Map(E.points.map((p) => [p.v, p])), VALS = E.points.map((p) => p.v), C = V(E.centre), H = E.half, way = [...E.round, E.round[0]], SELF = E.held.length;
    const S = { mode: 'sign', held: 0, same: true, reuse: true, k: 4, a: 4, sel: null };
    const arcs = fromSpec(own, E, (g) => g.kind === 'arc').map((p) => p.c), FRAME = E.groups.find((g) => g.kind === 'slab'), dashes = [0, 1].map((k) => { const l = FRAME.data.filter((d) => d[0] < -20 === !k), c = crowd(own, 'slab', FRAME.r, l.length); l.forEach((d, i) => { PUT.slab(c, i, d); c.paint(i, tone(FRAME.mat)); }); return c; }); // one frame for each object
    const group = (n) => E.groups.find((g) => g.name === n), FREE = group('a mark of the free chart').data.map(V), LINK = group('other: two marks of the free chart').data;
    const free = crowd(own, 'ball', 2.9, 4), link = crowd(own, 'rod', 0.95, 6), beads = crowd(own, 'ball', 2.9, VALS.length), bars = crowd(own, 'rod', 0.8, 4), rods = crowd(own, 'rod', 0.95, 8), hairs = crowd(own, 'rod', 0.3, 3), heads = crowd(own, 'cone', 2.3, 4), here = crowd(own, 'cone', 2.7, 1), coin = crowd(own, 'coin', 8, 1, [0, 0, 0, 0, 0, 0, 1.2]), pick = new K.Picker(stage);
    FREE.forEach((p, i) => free.put(i, p.x, p.y, p.z, 1)); LINK.forEach((d, i) => { along(link, i, V(d), V(d.slice(3))); link.paint(i, BLACK); });
    VALS.forEach((v, i) => { const p = AT.get(v); beads.put(i, p.x, p.y, p.z, 1); });
    group('axis: two meanings that are silent, and their sum 96 between them').data.forEach((d, i) => { along(hairs, i, V(d), V(d.slice(3))); hairs.paint(i, tone('hair')); });
    for (let i = 0; i < 8; i++) rods.paint(i, BLACK);
    const round = (a) => C.clone().add(new T.Vector3(-H * Math.cos((a * Math.PI) / 2), 0, H * Math.sin((a * Math.PI) / 2)));
    for (let i = 0; i < 4; i++) { const p = round(i + 0.5), d = round(i + 0.51).sub(round(i + 0.49)); heads.put(i, p.x, p.y, p.z, 1, toY(d)); }
    coin.put(0, C.x, C.y, C.z, 1);
    pick.add(beads.mesh, VALS.map((v) => ({ v })), 1.6);
    /* the mirror of an act: a pane of glass through the middle */
    const glass = new T.Mesh(new T.PlaneGeometry(2.5 * H, 2.3 * H), new T.MeshStandardMaterial({ color: new T.Color(0.3, 0.3, 0.3), transparent: true, opacity: 0.2, roughness: 0.2, side: T.DoubleSide, depthWrite: false }));
    glass.position.copy(C); glass.renderOrder = 5; stage.scene.add(glass);
    let seen = true, paneOn = false;
    own.push({ show: (on) => { seen = on; glass.visible = on && paneOn; } });
    const other = (x, y) => INFO.get(x).other.includes(y), hit = (a, x) => (other(a, x) ? x ^ a : x), self = () => S.held === SELF, hold = () => E.held[S.held], result = () => (self() ? (S.same ? 1 : -1) : hold().sign) * (S.reuse ? 1 : -1);
    const swaps = (a) => VALS.filter((x) => x < hit(a, x)).map((x) => `${x} with ${hit(a, x)}`).join(', ');
    function place() {
      const sign = S.mode === 'sign', h1 = sign && !self() ? hold() : null, act = S.k ? E.acts[S.k - 1] : 0, on = new Set(sign ? [...E.round, ...E.acts, ...(h1 ? [...h1.u, ...h1.v] : [])] : E.round);
      if (seen) { for (const c of [free, link, dashes[0]]) c.show(!sign); for (const c of [hairs, here]) c.show(sign); }
      VALS.forEach((v, i) => { const p = AT.get(v); beads.put(i, p.x, p.y, p.z, sign || on.has(v) ? 1 : 0); beads.fade(i, S.sel != null ? (v === S.sel || other(S.sel, v) ? 1 : 0.38) : on.has(v) ? 1 : 0.38); });
      const bar = h1 && S.sel == null ? [[h1.u[0], 32], [h1.u[1], 32], [h1.v[0], 64], [h1.v[1], 64]] : [];
      for (let i = 0; i < 4; i++) if (bar[i]) along(bars, i, AT.get(bar[i][0]), AT.get(bar[i][1])); else bars.put(i, 0, 0, 0, 0);
      const black = S.sel != null ? INFO.get(S.sel).other.map((v) => [S.sel, v]) : !sign ? E.round.map((v, i) => [v, way[i + 1]]) : h1 ? h1.u.flatMap((a) => h1.v.filter((b) => other(a, b)).map((b) => [a, b])) : [];
      for (let i = 0; i < 8; i++) if (black[i]) along(rods, i, AT.get(black[i][0]), AT.get(black[i][1])); else rods.put(i, 0, 0, 0, 0);

      const home = sign && S.k === 4, r = result();
      coin.put(0, C.x, C.y, C.z, home && r ? 1 : 0); if (r) coin.paint(0, r > 0 ? WHITE : BLACK);
      for (let i = 0; i < 4; i++) { const done = !sign || i < S.k ? 1 : 0.38; heads.fade(i, done); arcs.forEach((c) => c.fade(i, done)); }
      paneOn = sign && !!act; glass.visible = seen && paneOn;
      if (act) glass.quaternion.setFromUnitVectors(new T.Vector3(0, 0, 1), V(E.mirror[act]).normalize());
      lab.clear();
      if (!sign) FREE.forEach((p, i) => pill(String(i + 1), p.clone().sub(V(E.left[0])).multiplyScalar(1.22).add(V(E.left[0])).toArray(), { size: 13 }));
      for (const v of VALS) { const p = AT.get(v), d = p.clone().sub(C), full = S.sel != null ? v === S.sel || other(S.sel, v) : on.has(v); if (full || sign) pill(String(v), p.clone().add(d.length() < 1 ? new T.Vector3(0, 0, 0) : d.normalize().multiplyScalar(6.4)).toArray(), { size: full ? 13 : 11, alpha: full ? 1 : 0.5, off: d.length() < 1 ? [0, 17] : [0, 0] }); }
      if (!sign) { pill('the free chart', [E.left[0][0], -33, 0], { size: 12.5, token: 'ink-2' }); pill('the lap', [C.x, -33, 0], { size: 12.5, token: 'ink-2' }); }
      point(); lab.touch(); stage.invalidate();
    }
    function point() { const p = round(S.a); here.put(0, p.x, p.y + 9.5, p.z, 1, new T.Quaternion().setFromUnitVectors(UP, new T.Vector3(0, -1, 0))); }
    const says = () => {
      const r = result(), h1 = hold();
      if (!S.reuse) return [h('b', {}, r ? `Now one lap leaves ${sgn(r)}. ` : `The word ${h1.word} only changes its sign. `), self() ? `At its second act, 32 has the opposite sign. That turns the sign of the lap. No mark shows it.` : `At the second act of 32, both its parents have the opposite sign. That turns the sign of the lap. The act is still the same mirror, so no mark shows it.`, ' So \u201cthe same signs on reuse\u201d is a premise, and it is supplied.'];
      if (self()) return [h('b', {}, `Kept as words, one lap leaves ${sgn(r)}. `), `A thing is then the product of its makers. 32 and 64 are silent to each other, so the two words commute. What is left is the product of their squares. That is ${S.same ? '+1, for the squares are equal' : MINUS + '1, for the squares have opposite signs'}. The squares are supplied too.`];
      if (r < 0) return [h('b', {}, `One lap leaves ${MINUS}1. `), `Each parent of 32 is other to each parent of 64. So swapping the two acts costs ${MINUS}1, and 32, 64, 32, 64 is ${MINUS}1, for all 16 choices of the signs.`];
      if (r > 0) return [h('b', {}, 'One lap leaves +1. '), 'No parent of 32 is other to a parent of 64. So the two acts commute, and nothing is left, for all 16 choices of the signs.'];
      return h1.word === 32 ? [h('b', {}, 'One lap leaves no number, but the word 32. '), 'Some parents of the two acts are other and some are silent. Every meaning comes home as a value. But 7 comes back with the other sign, for 7 is other to 32.'] : [h('b', {}, 'One lap leaves no number, but the word 96. '), 'The two acts share the parent 39. 7 comes back with its sign, for 96 is silent to the whole lap. But 3, 35, 4 and 68 come back with the other sign.'];
    };
    /* the same fifteen as operators on two qubits: row, the first one; column, the second one. Each act swaps X and Y on one of them */
    const grid = () => h('div', { class: 'g4', role: 'group', 'aria-label': 'The fifteen meanings as operators on two qubits' }, h('span', { class: 'hd' }, ''), ['1', 'X', 'Y', 'Z'].map((t) => h('span', { class: 'hd' }, t)), ['I', 'X', 'Y', 'Z'].map((a) => [h('span', { class: 'hd' }, a === 'I' ? '1' : a), ['I', 'X', 'Y', 'Z'].map((b) => { const p = E.points.find((q) => q.op === a + b); return p ? h('button', { 'data-v': p.v, 'data-lap': String(E.round.includes(p.v)), 'aria-pressed': String(S.sel === p.v || (S.sel == null && way[S.k] === p.v)), 'aria-label': `${p.v}, operator ${p.op}`, onclick: () => { S.sel = S.sel === p.v ? null : p.v; draw(); } }, String(p.v)) : h('span', { class: 'zero' }, '0'); })]));
    const left = (i) => (i === SELF ? 'the product of two squares' : E.held[i].sign ? sgn(E.held[i].sign) : `the word ${E.held[i].word}`);
    function draw() {
      const sign = S.mode === 'sign', act = S.k ? E.acts[S.k - 1] : 0, h1 = sign && !self() ? hold() : null;
      const opt = (i) => { const q = E.held[i], me = i === SELF; return h('button', { class: 'hv', role: 'radio', 'aria-checked': String(S.held === i), onclick: () => { S.held = i; S.sel = null; draw(); } }, h('span', { html: me ? '' : `<svg viewBox="0 0 44 44" width="30" height="30" aria-hidden="true">${A.crossMini(q.m, 'var(--ink)', 'var(--ink-3)')}</svg>` }), h('span', {}, me ? '32 itself' : q.u.join(', ')), h('span', {}, me ? '64 itself' : q.v.join(', ')), h('span', { class: 'rs' }, !me && q.sign ? dot(q.sign) : null, left(i))); };
      con.replaceChildren(
        h('div', { class: 'ctl' },
          row('Look at', pair([['sign', 'The sign after one lap'], ['chart', 'The lap and the free chart']], S.mode, (v) => { const was = S.mode; S.mode = v; S.sel = null; draw(); if (was !== v) aimAt(); })),
          sign ? h('div', { class: 'held', role: 'radiogroup', 'aria-label': 'What holds the two acts' }, h('div', { class: 'hv hd' }, h('span', {}, ''), h('span', {}, '32 is held by'), h('span', {}, '64 is held by'), h('span', {}, 'One lap leaves')), Array.from({ length: SELF + 1 }, (_, i) => opt(i))) : null,
          sign && self() ? row('Squares', pair([[true, 'Equal'], [false, 'Opposite']], S.same, (v) => { S.same = v; draw(); })) : null,
          sign ? row('Lap', h('span', { class: 'seg' }, way.map((v, i) => h('button', { 'aria-pressed': String(i === S.k), 'aria-label': i ? `After act ${i}: ${v}` : `Start: ${v}`, onclick: () => { S.k = i; S.sel = null; draw(); stage.invalidate(); } }, String(v))))) : null,
          sign ? row('Second use of 32', pair([[true, 'Same signs'], [false, 'Signs turned']], S.reuse, (v) => { S.reuse = v; S.sel = null; draw(); })) : null),
        h('div', { class: sign ? 'out two' : 'out' }, h('div', { class: 'out' }, ...(S.sel != null ? [h('div', { class: 'say' }, h('b', {}, `${S.sel} is other to eight of the fifteen. `), `${list(INFO.get(S.sel).other)}. To the six others it is silent.`), h('div', { class: 'note' }, `${S.sel} = ${INFO.get(S.sel).sum.join(' \u2295 ')}, added mark by mark. As an operator on two qubits: ${INFO.get(S.sel).op}.`), h('div', { class: 'row' }, btn('Back to the lap', () => { S.sel = null; draw(); }))]
          : sign ? [h('div', { class: 'say' }, ...says()),
            h('div', { class: 'note' }, act ? `Act ${S.k}: ${act} hits ${way[S.k - 1]}, and ${way[S.k - 1]} \u2295 ${act} = ${way[S.k]}. The act is a mirror. It swaps ${swaps(act)}.` : 'Start at 7. Step through the four acts.'),
            h('div', { class: 'note' }, 'In all six cases the four acts move the marks in the same way, and every mark comes home. So the marks alone do not tell which case it is.'),
            h1 ? h('div', { class: 'note' }, 'The source calls this case \u201c' + h1.says + '\u201d: ', h('code', {}, `${E.held_at.split(':')[1]}:${h1.line}`), `, commit ${E.held_at.slice(0, 8)}.`) : h('div', { class: 'note' }, 'Record R36-29 says: \u201cKept as words, with equal squares, Origin\u2019s lap is hidden from the sign too.\u201d And: \u201cIf the two squares differ, the lap of four shows.\u201d')]
          : [h('div', { class: 'say' }, h('b', {}, 'The lap is not the free chart. '), 'So a result that needs the free chart says nothing about these four marks.'),
            h('table', {}, h('tbody', {}, h('tr', {}, h('th', {}, ''), h('th', { scope: 'col' }, 'Free chart'), h('th', { scope: 'col' }, 'The lap')), ...[['Its four marks', 'are independent', '7 \u2295 39 \u2295 103 \u2295 71 = 0, so only three are'], ['Neighbours', 'other', 'other'], ['Opposite marks', 'other', 'silent: 7 and 103, 39 and 71'], ['Shape', 'a tetrahedron', 'a flat square']].map((r) => h('tr', {}, h('th', { scope: 'row' }, r[0]), h('td', {}, r[1]), h('td', {}, r[2]))))),
            h('div', { class: 'note' }, 'Several lanes say this. They had read each other, so it counts once.')])), sign ? h('div', { class: 'out' }, h('div', { class: 'note' }, 'As operators on two qubits'), grid(), h('div', { class: 'note nar' }, 'The lap is the block in the middle. The act 32 swaps X and Y on the first qubit, the act 64 on the second.')) : null)
      );
      place();
    }
    return {
      id: 'lap', own, draw, show: (on) => own.forEach((c) => c.show(on)), floor: () => -47.4, pick: (x, y) => (S.mode === 'sign' ? pick.at(x, y) : null),
      home: () => (S.mode === 'sign' ? [new T.Box3(new T.Vector3(C.x - 50, -52, -46), new T.Vector3(C.x + 50, 46, 50)), { yaw: 0.07, pitch: 0.36, persp: 1 }] : [new T.Box3(new T.Vector3(-92, -52, -44), new T.Vector3(90, 30, 52)), { yaw: 0.1, pitch: 0.36, persp: 1 }]),
      tick: (dt) => { if (S.a === S.k) return false; const more = tick(S, 'a', S.k, dt, 7); point(); return more; },
      tip: (t) => ({ h: `${t.v} = ${INFO.get(t.v).sum.join(' \u2295 ')}`, m: `Other to ${list(INFO.get(t.v).other)}`, c: `Operator ${INFO.get(t.v).op}. Click to see its rods` }),
      click: (t) => { S.sel = t && t.v !== S.sel ? t.v : null; draw(); },
      table: () => ({ cap: 'The fifteen sums of the parents 3, 35, 4 and 68, compared by the table of the roster. \u2295 adds two rows mark by mark, without a carry.', head: ['Meaning', 'Sum of', 'Part in the lap', 'Operator', 'Other to'], rows: E.points.map((p) => [p.v, p.sum.join(' \u2295 '), E.round.includes(p.v) ? 'a mark of the lap' : E.acts.includes(p.v) ? 'acts' : p.sum.length === 1 ? 'parent' : '', p.op, p.other.join(', ')]) }),
      count: () => { const m = new T.Matrix4(), n = (c) => c.goal.reduce((s, _, i) => { c.mesh.getMatrixAt(i, m); return s + (c.mesh.visible && m.getMaxScaleOnAxis() > 0.01 ? 1 : 0); }, 0); return { beads: n(beads), free: n(free), links: n(link), arcs: arcs.reduce((s, c) => s + n(c), 0), heads: n(heads), rods: n(rods), bars: n(bars), coin: n(coin) ? (coin.tone.array[0] === WHITE ? 1 : -1) : 0 }; },
      test: {
        state: S, set: (o) => { Object.assign(S, { sel: null }, o); S.a = S.k; draw(); return con.querySelector('.say').textContent; }, at: (v) => AT.get(v).toArray(), here: () => round(S.a).toArray(),
        /* the image of a point in the pane that is shown */
        mirror: (p) => { const n = new T.Vector3(0, 0, 1).applyQuaternion(glass.quaternion), q = V(p).sub(C); return q.addScaledVector(n, -2 * q.dot(n)).add(C).toArray(); }, pane: () => glass.visible
      }
    };
  }

  /* ================================================================ 8. contacts that share no mark */
  function apart() {
    const E = EX.apart, own = [], HF = 6.2, SIDE = V([Math.SQRT1_2, Math.SQRT1_2, 0]), TURNED = V([0, 0, 1]), S = { k: 3, mode: 'orders', B: [0, 1, 2], swept: new Map() }, turn = Array.from({ length: 16 }, () => ({ now: 0, goal: 0 }));
    fromSpec(own, E, (g) => g.kind === 'slab');
    const balls = crowd(own, 'ball', 2.9, 16), bars = crowd(own, 'rod', 0.8, 16), beads = crowd(own, 'ball', 2.5, 32), rods = crowd(own, 'rod', 0.8, 32), tracks = new Tubes(own, 64, 9, 8, 0.55), coins = crowd(own, 'coin', 6, 24, [0, 0, 0, 0, 0, 0, 1.2]), pa = new Tubes(own, 4, 3, 12, 1.45), DASH = 4, pb = new Tubes(own, 4 * DASH, 3, 12, 1.85), heads = crowd(own, 'cone', 3.1, 8), pick = new K.Picker(stage);
    pick.add(balls.mesh, Array.from({ length: 16 }, (_, v) => ({ v })), 1.5); pick.add(bars.mesh, Array.from({ length: 16 }, (_, v) => ({ v })), 2.6); pick.add(beads.mesh, Array.from({ length: 32 }, (_, i) => ({ v: i >> 1 })), 1.3); pick.add(coins.mesh, Array.from({ length: 24 }, (_, f) => ({ f })));
    const full = () => (1 << S.k) - 1, spot = (v) => V(E.at[S.k - 1][v]), squares = () => E.squares[S.k - 1], done = (v) => [0, 1, 2, 3].filter((i) => v >> i & 1).map((i) => i + 1), least = () => E.least[S.k - 1];
    /* the sign of contact i after the set v, against the contacts in rising order. The same rule as in tools/algebra.py */
    const sign = (v, i) => { let n = 0; for (let j = i + 1; j < 4; j++) n += v >> j & 1; return n % 2 ? -1 : 1; };
    const edges = () => { const l = []; for (let v = 0; v <= full(); v++) for (let i = 0; i < S.k; i++) if (!(v >> i & 1)) l.push([v, i]); return l; };
    /* a literal act e = 1 or -1 over the set v, on its bar, however far the bar has been turned */
    const act = (v, e) => spot(v).addScaledVector(SIDE, e * HF * Math.cos(turn[v].now)).addScaledVector(TURNED, e * HF * Math.sin(turn[v].now)), upper = (v, e) => (Math.round(turn[v].goal / Math.PI) % 2 ? -e : e), cross = () => edges().filter(([v, i]) => upper(v, 1) !== upper(v | 1 << i, sign(v, i))), odd = () => { const c = new Set(cross().map(([v, i]) => v + '.' + i)); return squares().filter((q) => { const [s] = q.ring, [i, j] = q.pair.map((n) => n - 1); return [[s, i], [s | 1 << i, j], [s | 1 << j, i], [s, j]].filter(([v, n]) => c.has(v + '.' + n)).length % 2; }).length; };
    /* B is pushed across one square at a time: two neighbours in the order change places */
    const swapAt = (p) => { let s = 0; for (const i of S.B.slice(0, p)) s |= 1 << i; const a = S.B[p], b = S.B[p + 1], f = squares().findIndex((q) => q.ring[0] === s && q.pair[0] === Math.min(a, b) + 1 && q.pair[1] === Math.max(a, b) + 1); if (S.swept.has(f)) S.swept.delete(f); else S.swept.set(f, 1); S.B.splice(p, 2, b, a); };
    const start = () => { S.B = Array.from({ length: S.k }, (_, i) => i); S.swept = new Map(); }, back = () => { start(); for (;;) { const p = S.B.findIndex((x, i) => i < S.k - 1 && x < S.B[i + 1]); if (p < 0) break; swapAt(p); } };
    const swaps = () => { let n = 0; for (let i = 0; i < S.k; i++) for (let j = 0; j < i; j++) n += S.B[j] > S.B[i]; return n; }, rel = () => (swaps() % 2 ? -1 : 1), path = (w) => { const s = [0]; for (const i of w) s.push(s[s.length - 1] | 1 << i); return s; };
    let moving = false;
    back();
    function place() {
      const two = S.mode === 'copies', n = full(), L = edges(), Q = squares();
      for (let v = 0; v < 16; v++) {
        const on = v <= n, p = on ? spot(v) : null, bar = on && (two || v === n);
        balls.put(v, ...(on && !bar ? [p.x, p.y, p.z, 1] : [0, 0, 0, 0]));
        if (bar) along(bars, v, act(v, 1), act(v, -1)); else bars.put(v, 0, 0, 0, 0);
        [1, -1].forEach((e, j) => { const q = bar ? act(v, e) : null; beads.put(2 * v + j, ...(q ? [q.x, q.y, q.z, 1] : [0, 0, 0, 0])); });
      }
      for (let i = 0; i < 32; i++) if (!two && i < L.length) along(rods, i, spot(L[i][0]), spot(L[i][0] | 1 << L[i][1])); else rods.put(i, 0, 0, 0, 0);
      let t = 0;
      if (two) for (const [v, i] of L) { const w = v | 1 << i, s = sign(v, i), d = spot(w).sub(spot(v)).normalize(), side = d.clone().cross(SIDE).normalize(); for (const e of [1, -1]) { const p = act(v, e), r = act(w, e * s), x = (p.clone().sub(spot(v)).dot(SIDE) - r.clone().sub(spot(w)).dot(SIDE)) / (2 * HF); tracks.set(t++, p, p.clone().add(r).multiplyScalar(0.5).addScaledVector(side, 4.4 * x), r); } }
      tracks.count(t); tracks.done();
      for (let f = 0; f < 24; f++) { if (f >= Q.length) { coins.put(f, 0, 0, 0, 0); continue; } const q = Q[f], far = q.ring.filter((v) => v & 8).length, p = V(q.c); coins.put(f, p.x, p.y, p.z, [1, 0, 0.63, 0, 0.5][far], toY(V(q.n))); }
      let m = 0;
      const a = path(S.B.slice().sort()), b = path(S.B), ends = (s, i, e) => (s[i] === n ? act(n, e) : spot(s[i]));
      if (!two) [[a, pa, 1, 1], [b, pb, DASH, rel()]].forEach(([s, tube, parts, e]) => {
        for (let i = 1; i < s.length; i++) { const p = ends(s, i - 1, e), r = ends(s, i, e), c = p.clone().add(r).multiplyScalar(0.5), d = r.clone().sub(p); for (let j = 0; j < parts; j++) tube.set((i - 1) * parts + j, p, c, r, parts > 1 ? (j + 0.2) / parts : undefined, parts > 1 ? (j + 0.8) / parts : undefined); const g = p.clone().addScaledVector(d, 0.58); heads.put(m++, g.x, g.y, g.z, 1, toY(d)); }
        tube.count((s.length - 1) * parts); tube.done();
      });
      else for (const c of [pa, pb]) { c.count(0); c.done(); }
      for (; m < 8; m++) heads.put(m, 0, 0, 0, 0);
      lab.touch();
    }
    function paint() {
      const two = S.mode === 'copies', n = full(), Q = squares(), r = rel(), a = path(S.B.slice().sort()), b = path(S.B), on = new Set([...a, ...b]);
      for (let v = 0; v < 16; v++) { balls.fade(v, two || on.has(v) ? 1 : 0.38); [1, -1].forEach((e, j) => { beads.paint(2 * v + j, two ? (v ? GREY : e > 0 ? WHITE : BLACK) : e > 0 ? WHITE : BLACK); }); }
      for (let i = 0; i < 32; i++) rods.fade(i, 0.45);
      for (let f = 0; f < 24; f++) { coins.paint(f, BLACK); coins.fade(f, two || S.swept.has(f) ? 1 : 0.16); }
      lab.clear();
      const mid = (v, i) => spot(v).add(spot(v | 1 << i)).multiplyScalar(0.5), push = (p, k) => p.clone().multiplyScalar(k).toArray();
      if (two) { for (let i = 0; i < S.k; i++) pill(`contact ${i + 1}`, i === 3 ? spot(0).lerp(spot(8), 0.86).toArray() : push(mid(0, i), S.k === 1 ? 1 : 1.16), { size: 12, off: i === 3 ? [46, 0] : [0, 0] }); pill('the unit: +1', act(0, upper(0, 1)).toArray(), { size: 12.5, off: [0, upper(0, 1) > 0 ? 16 : -18] }); pill(`its twin: ${MINUS}1`, act(0, -1).toArray(), { size: 12.5, off: [0, upper(0, 1) > 0 ? -18 : 16] }); }
      else {
        const names = new Map(); [[a, S.B.slice().sort()], [b, S.B]].forEach(([s, w]) => w.forEach((c, i) => names.set(s[i] + '.' + c, [s[i], c])));
        for (const [v, c] of names.values()) pill(String(c + 1), push((v | 1 << c) === n ? spot(v).lerp(spot(n), 0.34) : mid(v, c), v & 8 || c === 3 ? 1.12 : 1.1), { size: 13, off: n === 15 && (v | 1 << c) === n ? [20, -3] : [0, 0] });
        pill('start', spot(0).toArray(), { size: 12, off: [0, -17], token: 'ink-2' });
        if (r > 0) pill('A and B: +1', act(n, 1).toArray(), { off: [0, 18] }); else { pill('A: +1', act(n, 1).toArray(), { off: [0, 18] }); pill(`B: ${MINUS}1`, act(n, -1).toArray(), { off: [0, -18] }); }
      }
      place(); stage.invalidate();
    }
    const word = (w) => w.map((i) => i + 1).join(' '), ORD = ['1st and 2nd', '2nd and 3rd', '3rd and 4th'];
    const say2 = () => { const c = cross().length, e = edges().length; return [h('b', {}, `${E.size[S.k - 1][0]} literal acts over ${E.size[S.k - 1][1]} signed acts. `), S.k === 1 ? 'One contact has no square, so its two copies stay apart.' : `${c} of the ${e} steps ${c === 1 ? 'leads' : 'lead'} from one copy to the other. Every square has an odd number of them: ${odd()} of ${squares().length}. So no choice of signs keeps the copies apart. The fewest possible ${least() === 1 ? 'is' : 'are'} ${least()}.`]; };
    function draw() {
      const two = S.mode === 'copies', n = swaps(), r = rel(), k = S.k;
      con.replaceChildren(
        h('div', { class: 'ctl' },
          row('Look at', pair([['orders', 'Two orders'], ['copies', 'The two copies']], S.mode, (v) => { S.mode = v; draw(); })),
          row('Contacts', pair([1, 2, 3, 4].map((v) => [v, String(v)]), k, (v) => { S.k = v; back(); draw(); aimAt(); })),
          two ? row('Bars', btn('Fewest crossings', () => { turn.forEach((t, v) => { t.goal = E.turned[k - 1].includes(v) ? Math.PI : 0; }); go(); }), btn('Rising order', () => { turn.forEach((t) => { t.goal = 0; }); go(); }))
            : row('Swap in B', ORD.slice(0, k - 1).map((t, p) => btn(t, () => { swapAt(p); draw(); })), btn('Backwards', () => { back(); draw(); }, { disabled: k < 2 }), btn('As A', () => { start(); draw(); }, { disabled: !n }))),
        h('div', { class: 'out' },
          h('div', { class: 'say', id: 'apart-say' }, two ? say2() : [h('b', {}, r < 0 ? 'The same marks, and opposite signs. ' : n ? 'The same marks, and the same sign. ' : 'A and B are the same order. '), n ? `${n === 1 ? 'One swap' : n + ' swaps'} of two neighbours lead${n === 1 ? 's' : ''} from A to B. Each one pushes the path across a square, and a square costs ${MINUS}1. (${MINUS}1) to the power ${n} is ${sgn(r)}.` : 'Swap two neighbours in B, and watch the path.']),
          two ? h('div', { class: 'note' }, 'Click a bar to turn it: its two literal acts change places. In physics this cube is called fully frustrated. B. Derrida, Y. Pomeau, G. Toulouse and J. Vannimenus found these least numbers in 1979.') : h('table', {}, h('tbody', {}, h('tr', {}, h('th', { scope: 'row' }, 'A, the whole line: the reference'), h('td', { class: 'm' }, word(S.B.slice().sort()))), h('tr', {}, h('th', { scope: 'row' }, 'B, the dashed line'), h('td', { class: 'm' }, word(S.B))))),
          two ? null : h('div', { class: 'note' }, `In every order the marks end at the same places. All contacts backwards take ${(k * (k - 1)) / 2} swap${k === 2 ? '' : 's'}: ${sgn(((k * (k - 1)) / 2) % 2 ? -1 : 1)} for ${k} contact${k === 1 ? '' : 's'}.`)));
      paint();
    }
    const go = () => { moving = true; stage.invalidate(); };
    return {
      id: 'apart', own, draw, show: (on) => own.forEach((c) => c.show(on)), floor: () => -58.6, pick: (x, y) => pick.at(x, y),
      home: () => { return [new T.Box3(new T.Vector3(-56, -60, -54), new T.Vector3(56, S.k === 1 ? 40 : 66, 54)), { yaw: 0.42, pitch: 0.28, persp: 1 }]; },
      tip: (t) => (t.f != null ? { h: `Contacts ${squares()[t.f].pair.join(' and ')}`, m: 'They share no mark. Once round: all marks are home', c: `The sign is ${MINUS}1` } : { h: t.v ? `Done: ${done(t.v).length > 1 ? 'contacts' : 'contact'} ${list(done(t.v))}` : 'Nothing done yet', m: 'One signed act', c: S.mode === 'copies' ? 'Click to turn the bar' : '' }),
      click: (t) => { if (!t || t.v == null || S.mode !== 'copies') return; turn[t.v].goal += Math.PI; go(); },
      tick: (dt) => { if (!moving) return false; let m = false; for (const t of turn) if (t.now !== t.goal && tick(t, 'now', t.goal, dt, 7)) m = true; place(); moving = m; if (!m) { paint(); const g = A.$('#apart-say'); if (g && S.mode === 'copies') g.replaceChildren(...say2()); } return m; },
      table: () => ({ cap: 'Contacts that share no mark, by their number. The fewest crossings up to four contacts are found here by search, and up to six by the squares argument.', head: ['Contacts', 'Signed acts', 'Literal acts', 'Squares, each \u22121', 'Steps', 'Fewest crossings', 'Least size of matrices'], rows: E.bound.map((b, i) => { const k = i + 1; return [k, 2 ** k, 2 ** (k + 1), k * (k - 1) * 2 ** (k - 3), k * 2 ** (k - 1), b, 2 ** Math.floor(k / 2)]; }) }),
      count: () => { const m = new T.Matrix4(), n = (c) => c.goal.reduce((s, _, i) => { c.mesh.getMatrixAt(i, m); return s + (m.getMaxScaleOnAxis() > 0.01 ? 1 : 0); }, 0); return { balls: n(balls), bars: n(bars), beads: n(beads), rods: n(rods), coins: n(coins), lit: coins.goal.reduce((s, a, i) => s + (a === 1 && i < squares().length ? 1 : 0), 0), tracks: tracks.used }; },
      test: { state: S, set: (k, mode, B) => { S.k = k; S.mode = mode; start(); if (B) for (;;) { const at = S.B.map((i) => B.indexOf(i)), p = at.findIndex((x, i) => i < k - 1 && x > at[i + 1]); if (p < 0) break; swapAt(p); } draw(); }, flip: (v) => { turn[v].goal += Math.PI; go(); }, cross: () => cross().length, odd, sign: rel, swept: () => S.swept.size, squares: () => squares().length, act: (v, e) => act(v, e).toArray(), ends: () => [S.B.slice().sort(), S.B].map((w, j) => { const s = path(w); return [s[s.length - 1], j ? rel() : 1]; }) }
    };
  }

  /* ---------------------------------------------------------------- the panel: what it shows, on what terms, from which records */
  const drawer = A.drawer(A.$('#drawer'), () => A.$('#info').setAttribute('aria-pressed', 'false'));
  const MB = (b) => (b > 1e6 ? (b / 1e6).toFixed(1) + ' MB' : Math.round(b / 1e3) + ' kB');
  function panel(id) {
    const n = NOTE[id], m = MOD[id], by = new Map(D.claims.nodes.map((c) => [c.id, c]));
    drawer.open([h('div', { class: 'chips' }, h('span', { class: 'chip q' }, n.name)), h('h2', { style: 'margin-top:8px' }, n.title)], [
      h('p', { class: 'lead2' }, n.lead), A.formula(n.formulas),
      A.section('What each part stands for', h('ul', { class: 'rd' }, n.read.map(([a, b]) => h('li', {}, h('b', {}, a + '. '), h('span', {}, b))))),
      A.section('Supplied: what it stands on', h('ul', { class: 'links' }, n.conditions.map(([i, t]) => h('li', {}, i ? h('a', { href: 'claims.html#n=' + i }, h('span', { html: A.glyphSVG('supplied', by.get(i).recheck, 21) }), h('span', {}, t, h('span', { class: 'rel' }, by.get(i).short))) : h('span', { style: 'display:grid;grid-template-columns:22px 1fr;gap:8px;padding:6px;font-size:13.5px;line-height:1.38' }, h('span', { html: A.glyphSVG('supplied', 'none', 21) }), h('span', {}, t)))))),
      A.section('Free in this drawing: it carries no fact', h('ul', { class: 'free' }, n.free.map((t) => h('li', {}, t)))),
      n.claims.length ? A.section('Claims it shows', A.claimLinks(n.claims)) : null,
      n.check ? A.section('Who checked it', h('p', { class: 'note' }, h('b', {}, n.check[0] + '. '), n.check[1])) : null,
      n.limits.length ? A.section('What limits it', A.claimLinks(n.limits)) : null,
      ...[...n.claims, ...n.limits].map((i) => A.changes(i, `Changed later: \u201c${by.get(i).short}\u201d`)),
      A.section('Computed again for this picture', h('p', { class: 'note' }, n.recomputed + ' This checks the picture. It does not raise the evidence role of any claim.')),
      m ? A.section('CAD files', h('div', { class: 'dl' }, [['glb', 'GLB', 'for viewers, with materials'], ['step', 'STEP', 'exact solids, for CAD'], ['stl', 'STL', 'mesh, without the frame']].map(([e, t, w]) => h('a', { href: `models/${id}.${e}`, download: `obelisk-${id}.${e}` }, h('b', { style: 'font-weight:600' }, t), h('span', {}, `${w}, ${MB(m[e].bytes)}`)))), h('p', { class: 'note', style: 'margin-top:8px' }, `${m.parts} named parts. ${m.stl.size_mm.map((v) => Math.round(v)).join(' \u00d7 ')} mm. The mesh has ${m.stl.pieces} separate piece${m.stl.pieces > 1 ? 's' : ''}.`)) : null,
      A.section('Records: the exact words', n.cites.map((i) => (D.claims.records[i] ? A.recordCard(D.claims.records[i]) : null)))
    ]);
    A.$('#info').setAttribute('aria-pressed', 'true');
  }

  /* ---------------------------------------------------------------- choosing an exhibit */
  const MAKE = { cover, cross, turns, band, ring, charts, lap, apart }, made = {}, twin = A.$('#twin');
  let cur = null;
  const ground = () => { const [b] = cur.home(), c = b.getCenter(new T.Vector3()), r = b.getSize(new T.Vector3()).length() / 2; floor.position.set(c.x, cur.floor(), c.z); floor.scale.set(r * 12, 1, r * 12); stage.radius = r * 7; stage.aim(new T.Vector3(-0.55, 1.35, 0.75), r * 1.25, c); };
  /* the names have one size in pixels, so a small picture needs more room around the object */
  const room = () => 1.02 + 24 / Math.max(200, stage.h), aimAt = (now) => { const [b, v] = cur.home(); stage.rig.go(stage.rig.frame(b, v, room()), now); ground(); };
  const fillTable = () => { const t = cur.table(); twin.replaceChildren(h('table', { class: 't' }, h('caption', {}, t.cap), h('thead', {}, h('tr', {}, t.head.map((x) => h('th', { scope: 'col' }, x)))), h('tbody', {}, t.rows.map((r) => h('tr', {}, r.map((c) => h('td', {}, String(c)))))))); };
  function select(id, now) {
    if (cur) cur.show(false);
    const was = cur;
    cur = made[id] || (made[id] = MAKE[id]());
    cur.show(true);
    cur.draw();
    aimAt(now || !was);
    document.querySelectorAll('#ex button').forEach((b) => b.setAttribute('aria-pressed', String(b.dataset.id === id)));
    if (!twin.hidden) fillTable();
    if (drawer.isOpen || (!was && !still && innerWidth > 1100)) panel(id);
    if (!still) history.replaceState(null, '', location.pathname + location.search + '#e=' + id);
    A.say(NOTE[id].title);
  }
  A.$('#ex').append(...IDS.map((i) => h('button', { 'data-id': i, onclick: () => select(i) }, NOTE[i].name)));
  A.$('#info').addEventListener('click', () => (drawer.isOpen ? drawer.close() : panel(cur.id)));
  A.$('#table').addEventListener('click', (e) => { twin.hidden = !twin.hidden; e.target.setAttribute('aria-pressed', String(!twin.hidden)); if (!twin.hidden) fillTable(); });
  addEventListener('atlas-layout', () => { setTimeout(() => stage.resize(), 30); setTimeout(() => stage.resize(), 240); });
  stage.rig.home = () => { const [b, v] = cur.home(); return stage.rig.frame(b, v, room()); };
  stage.onresize = () => { if (cur) aimAt(true); };
  stage.ticks.push((dt) => !!(cur && cur.tick && cur.tick(dt)));
  stage.before.push(() => { if (cur && cur.follow) cur.follow(); });
  let busy = false;
  stage.canvas.addEventListener('pointermove', (e) => {
    if (stage.rig.dragging) { A.tip.hide(); return; }
    if (busy) return;
    busy = true;
    requestAnimationFrame(() => { busy = false; const b = stage.canvas.getBoundingClientRect(), t = cur.pick(e.clientX - b.left, e.clientY - b.top); stage.canvas.style.cursor = t ? 'pointer' : 'grab'; if (t) A.tip.show(e.clientX, e.clientY, cur.tip(t)); else A.tip.hide(); });
  });
  stage.canvas.addEventListener('pointerleave', () => A.tip.hide());
  stage.onclick = (x, y) => cur.click(cur.pick(x, y));
  addEventListener('keydown', (e) => { if (e.target.closest && e.target.closest('input,dialog')) return; const i = +e.key; if (i >= 1 && i <= IDS.length) select(IDS[i - 1]); });
  function theme() { const dark = A.theme() === 'dark'; /* the same lamps in both themes: white, grey and black carry signs, so they must look the same everywhere */ stage.theme(false, dark ? '#565656' : '#d2d2d2'); floor.material.opacity = dark ? 0.42 : 0.28; for (const t of lab.items) t.color.set(A.css('--' + t.token)); lab.touch(); }
  addEventListener('atlas-theme', () => { theme(); if (cur) cur.draw(); });
  const add = lab.add.bind(lab);
  lab.add = (o) => add({ ...o, color: A.css('--' + (o.token || 'ink')) });
  theme();
  if (still) { A.$('#hint').hidden = true; con.style.display = 'none'; }
  select((/e=(\w+)/.exec(location.hash) || [])[1] || q.get('e') || 'cover', true);
  window.atlasCounts = () => ({ exhibits: document.querySelectorAll('#ex button').length, made: Object.fromEntries(Object.entries(made).map(([k, v]) => [k, v.count()])), stats: stage.stats() });
  window.atlasReady = Promise.all([document.fonts.ready, lab.ready]).then(() => true);
  window.atlasView = { select, made, cur: () => cur, T3: () => ({ stage }), stage };
})();
