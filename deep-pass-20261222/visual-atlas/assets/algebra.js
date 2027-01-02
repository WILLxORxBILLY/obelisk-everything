/* The algebra exhibits. Agent-written. Data: data/algebra.js, computed exactly by tools/algebra.py, which also gives the CAD files.
   One grammar for all five (tools/encodings.json, view 'algebra'): grey has no sign; white is +1 and black is -1 against a named reference;
   a black rod joins two things that are other; a thin track is one contact; a coin is the sign of going round once. */
(function () {
  'use strict';
  const A = window.Atlas, D = window.ATLAS, X = D.algebra, EX = X.exhibits, NOTE = X.notes, MOD = D.models || {}, h = A.h, K = window.Kit, T = K.THREE;
  const q = new URLSearchParams(location.search), still = q.get('still') === '1', IDS = ['cover', 'cross', 'turns', 'band', 'ring'];
  const TONES = ['grey', 'white', 'black', 'hair', 'supplied'], tone = (m) => TONES.indexOf(m), GREY = 0, WHITE = 1, BLACK = 2;
  const MINUS = '\u2212', DOT = '\u00b7', V = (p) => new T.Vector3(p[0], p[1], p[2]), sgn = (s) => (s > 0 ? '+1' : MINUS + '1');
  A.bar('algebra', { key: () => A.openKey(['contract:algebra', 'roles', 'evidence', 'words'], h('p', { class: 'note' }, 'Every mark here stands for one fact of the algebra. What is free in a drawing, because it carries no fact, is listed in the panel of each object.')) });
  A.$('#sub').textContent = `Five objects, computed exactly and built from one geometry file, in the browser and as CAD. Nothing here is derived from the primitives alone: each object stands on supplied premises. ${A.builtFrom()}.`;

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
    const name = (k) => E.contacts[k].join(''), S = { all: false, A: [0, 5], B: [5, 0], act: 'A' }, turn = DIR.map(() => ({ now: 0, goal: 0 }));
    const base = E.shell.map((s, x) => [s, x]).filter((p) => p[0] === 0).map((p) => p[1]), steps = [];
    for (const x of base) for (const k of CH) if (x < nx[x][k]) steps.push([x, nx[x][k], k]);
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
    const walk = (w) => { const s = [0]; for (const k of w) s.push(nx[s[s.length - 1]][k]); return s; };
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
    const crossing = () => new Set(steps.filter(([x, y]) => outside(x) !== outside(y)).map(([x, y]) => key2(E.vert[x], E.vert[y])));
    const oddFaces = () => { const c = crossing(); return rim.filter((r) => [...r].filter((e) => c.has(e)).length % 2).length; };
    function place() {
      if (!S.all) {
        for (const x of base) { const p = at(x); beads.put(ix.get(x), p.x, p.y, p.z, 1); }
        verts.forEach(([x, y], v) => along(bars, v, at(x), at(y)));
        steps.forEach(([x, y], i) => { const p = at(x), r = at(y); tracks.set(i, p, bow(x, y, p, r), r); });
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
      for (let f = 0; f < C2.mesh.count; f++) { C2.paint(f, BLACK); C2.fade(f, !talk || F.includes(f) ? 1 : 0.2); }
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
    const gaugeText = () => { const n = crossing().size; return `Crossed contacts: ${n} of 36. Faces with an odd number of them: ${oddFaces()} of 14.${n === 7 ? ' For these lift signs, seven is the least possible.' : ''}`; };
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
          row('Contacts', pair([[false, 'The chain 12, 23, 34'], [true, 'All six: eight shells']], S.all, (v) => { if (!v) for (const w of ['A', 'B']) if (S[w].some((k) => !CH.includes(k))) S[w] = []; mode(v); }), S.all ? null : btn('Fewest crossings', () => { turn.forEach((t) => (t.goal = Math.round(t.goal / (2 * Math.PI)) * 2 * Math.PI)); go(); }))),
        info);
      if (!talk) info.append(h('div', { class: 'say' }, S.all ? [h('b', {}, `${E.size[0]} literal acts, ${E.size[1]} signed acts, ${E.size[2]} arrangements of the marks. `), 'The chain alone stays on one shell. The other three contacts lead to the other seven.'] : [h('b', {}, '48 literal acts on 24 bars. '), 'Press contacts to build two words, or click a bar to swap its two beads.']));
      else {
        info.append(h('div', { class: 'say' }, rel === 1 ? [h('b', {}, 'The same literal act. '), 'Nothing differs.'] : rel === -1 ? [h('b', {}, 'The same signed act, and opposite signs. '), 'Conjugation compares only the first two lines below, so it sees no difference.'] : [h('b', {}, 'Two different signed acts. '), 'Conjugation can tell them apart.'], F.length ? ` ${F.length === 1 ? 'One face lies' : F.length + ' faces lie'} between the two paths: (${MINUS}1)${F.length > 1 ? ' to the power ' + F.length : ''} = ${sgn(F.length % 2 ? -1 : 1)}.` : ''),
          h('table', {}, h('tbody', {}, h('tr', {}, h('th', {}, ''), h('th', { scope: 'col' }, 'A'), h('th', { scope: 'col' }, 'B')), h('tr', {}, h('th', { scope: 'row' }, 'Marks go'), h('td', { class: 'm' }, marks(x)), h('td', { class: 'm' }, marks(y))), h('tr', {}, h('th', { scope: 'row' }, 'Turned negative'), h('td', {}, neg(x)), h('td', {}, neg(y))), h('tr', {}, h('th', { scope: 'row' }, 'Sign, if A is the reference'), h('td', {}, dot(1), '+1'), h('td', {}, rel ? [dot(rel), sgn(rel)] : [dot(0), 'none: not the same signed act'])))));
      }
      info.append(h('div', { class: 'note', id: 'gauge' }, S.all ? `${A.fmt(nx.length)} literal acts on ${E.size[1]} bars: eight shells, one for each set of marks that can turn negative. 13, 14 and 24 take you from shell to shell.` : gaugeText()));
      paint();
    }
    const go = () => { moving = true; stage.invalidate(); };
    const show = (on) => { for (const c of own) c.show(on && (!S.all || c === pa || c === pb || c === heads)); for (const c of six) c.show(on && S.all); };
    const mode = (v) => { S.all = v; if (v && !big) big = grow(); show(true); draw(); aimAt(); };
    const home = () => { const r = S.all ? 78 : 31; return [new T.Box3(new T.Vector3(-r, S.all ? -92 : -47, -r), new T.Vector3(r, S.all ? 96 : 45, r)), S.all ? { yaw: 0.44, pitch: 0.2, persp: 1 } : { yaw: 0.3, pitch: 0.16, persp: 1 }]; };
    const first = (x) => { /* the shortest word to an act, first in the order of the contacts */
      const P = new Map([[0, null]]), Q = [0];
      for (const v of Q) { if (v === x) break; for (const k of S.all ? [0, 1, 2, 3, 4, 5] : CH) { const w = nx[v][k]; if (!P.has(w)) { P.set(w, [v, k]); Q.push(w); } } }
      const w = [];
      for (let v = x; P.get(v); v = P.get(v)[0]) w.unshift(P.get(v)[1]);
      return w;
    };
    const negs = (x) => list(E.sign[x].map((s, j) => (s < 0 ? j + 1 : 0)).filter(Boolean));
    return {
      id: 'cover', own, show, draw, home, floor: () => (S.all ? -104 : -48.6),
      pick: (px, py) => (S.all ? big.pick : pick).at(px, py),
      tip: (t) => { if (t.f != null) { const f = E.faces[t.f]; return { h: `Face: ${f.pair.map((p) => name(CH[p])).join(' and ')}`, m: f.ring.length === 4 ? 'They share no mark. Four contacts round it.' : 'They share a mark. Six contacts round it.', c: `Once round: every mark is home, and the sign is ${MINUS}1` }; } const w = first(t.x); return { h: w.length ? 'Shortest word: ' + w.map(name).join(DOT) : 'The unit, +1', m: `Marks go ${E.perm[t.x].map((m, j) => `${j + 1}\u2192${m}`).join(', ')}. Negative: ${negs(t.x)}.`, c: S.all ? 'Click to make this the active word' : 'Click to swap the two beads of this bar' }; },
      click: (t) => { if (!t || t.f != null) return; if (S.all) { S[S.act] = first(t.x); draw(); } else { turn[E.vert[t.x]].goal += Math.PI; go(); } },
      tick: (dt) => { if (!moving || S.all) return false; let m = false; for (const t of turn) if (t.now !== t.goal && tick(t, 'now', t.goal, dt, 7)) m = true; place(); moving = m; if (!m) { paint(); const g = A.$('#gauge'); if (g) g.textContent = gaugeText(); } return m; },
      table: () => ({ cap: `The ${E.chain[0]} literal acts that the chain 12, 23, 34 can reach, in pairs over ${E.chain[1]} signed acts.`, head: ['Signed act: marks go', 'Turned negative', 'Shortest word to one act', 'Shortest word to the other', 'Contacts'], rows: verts.map((l) => { const w = l.map(first).sort((p, r) => p.length - r.length); return [E.perm[l[0]].map((m, j) => `${j + 1}\u2192${m}`).join(' '), negs(l[0]), w[0].length ? w[0].map(name).join(DOT) : 'none: the unit', w[1].map(name).join(DOT), `${w[0].length} and ${w[1].length}`]; }) }),
      count: () => ({ beads: beads.mesh.count, bars: bars.mesh.count, tracks: tracks.n, coins: coins.mesh.count, crossed: crossing().size, odd: oddFaces(), ...(big ? { beads6: big.beads.mesh.count, bars6: big.bars.mesh.count, tracks6: big.tracks.n, coins6: big.coins.mesh.count } : {}) }),
      test: { set: (a, b, all) => { if (all != null && all !== S.all) mode(all); S.A = a; S.B = b; draw(); const [p, r, x, y] = ends(); return { x, y, rel: x === y ? 1 : E.twin[x] === y ? -1 : 0, faces: E.vert[x] === E.vert[y] && !S.all ? between(p, r).length : null }; }, flip: (v) => { turn[v].goal += Math.PI; go(); }, at, state: S, verts }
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
    const E = EX.band, own = [], P = fromSpec(own, E), S = { k: 0 }, marker = crowd(own, 'ring', 4, 2), pick = new K.Picker(stage), now = { k: 0 }, B = E.bands;
    for (const p of P) if (p.c && p.g.kind !== 'slab') pick.add(p.c.mesh, p.tag.map((t) => (Array.isArray(t) ? { b: t[0], k: t[1] } : { b: t })), p.g.kind === 'ball' ? 1.5 : 1);
    /* a point on the edge that the word runs along, k contacts from the start */
    const edge = (b, k) => { const a = (Math.PI * k) / 3, half = B[b].lap < 0 ? 1 : 0, t = ((Math.PI * k) / 6) * half, r = E.R + (Math.sin(t) * E.width) / 2; return [E.centres[b][0] + r * Math.sin(a), (Math.cos(t) * E.width) / 2, r * Math.cos(a)]; };
    const sign = (b, k) => { const n = B[b].marks.length; return k % 6 ? 0 : B[b].lap < 0 ? (k % n === 0 ? 1 : -1) : 1; }, marks = (b, k) => B[b].marks[k % B[b].marks.length].map(([m, s], j) => `${j + 1}\u2192${s < 0 ? MINUS : ''}${m}`).join('  ');
    const follow = () => { for (const b of [0, 1]) marker.put(b, ...edge(b, now.k), 1, stage.camera.quaternion); };
    function paint() {
      follow();
      lab.clear();
      pill('shared mark with equal signs', [E.centres[0][0], -15, 41], { size: 12.5 }); pill('shared mark with opposite signs', [E.centres[1][0], -15, 41], { size: 12.5 });
      for (const b of [0, 1]) { const p = edge(b, 0); pill('start: +1', [p[0], p[1] + 6.5, p[2]], { size: 12 }); if (B[b].lap < 0) pill('after one lap: ' + MINUS + '1', [p[0], -p[1] - 4.6, p[2] + 2], { size: 12 }); }
      lab.touch();
      stage.invalidate();
    }
    function draw() {
      const set = (k) => { S.k = Math.max(0, Math.min(12, k)); draw(); }, w = Array.from({ length: S.k }, (_, i) => 'uv'[i % 2]).join(DOT) || 'nothing';
      const cell = (b) => { const s = sign(b, S.k); return s ? [dot(s), sgn(s)] : [dot(0), 'not home yet']; };
      con.replaceChildren(
        h('div', { class: 'ctl' },
          row('Contacts', btn('One less', () => set(S.k - 1), { disabled: S.k === 0 }), btn('One more', () => set(S.k + 1), { disabled: S.k === 12 }), h('input', { type: 'range', min: 0, max: 12, value: S.k, 'aria-label': 'Number of contacts', oninput: (e) => set(+e.target.value) })),
          row('Go to', btn('Start', () => set(0)), btn('One lap: 6', () => set(6)), btn('Two laps: 12', () => set(12))),
          row('Word', h('span', { class: 'mono', style: 'font-size:12.5px' }, w))),
        h('div', { class: 'out' },
          h('div', { class: 'say' }, S.k === 6 ? [h('b', {}, 'One lap: every mark is home on both strips. '), `On the left the word is ${MINUS}1. On the right it is +1.`] : S.k === 12 ? [h('b', {}, 'Two laps: both words are +1. ')] : S.k === 0 ? [h('b', {}, 'At the start. '), 'Add contacts and watch the ring run along the edge.'] : S.k < 6 ? 'On the way round. The marks are not home yet.' : 'Second lap. On the left the word runs along the same edge, now on the other side of the strip.'),
          h('table', {}, h('tbody', {}, h('tr', {}, h('th', {}, ''), h('th', { scope: 'col' }, 'Left: equal shared signs'), h('th', { scope: 'col' }, 'Right: opposite shared signs')), h('tr', {}, h('th', { scope: 'row' }, 'Marks go'), h('td', { class: 'm' }, marks(0, S.k)), h('td', { class: 'm' }, marks(1, S.k))), h('tr', {}, h('th', { scope: 'row' }, 'The word'), h('td', {}, cell(0)), h('td', {}, cell(1))), h('tr', {}, h('th', { scope: 'row' }, 'Literal acts over signed acts'), h('td', {}, `${B[0].literal} over ${B[0].signed}`), h('td', {}, `${B[1].literal} over ${B[1].signed}`))))));
      paint();
    }
    return {
      id: 'band', own, draw, follow, show: (on) => own.forEach((c) => c.show(on)), home: () => [new T.Box3(new T.Vector3(-80, -17, -34), new T.Vector3(80, 15, 40)), { yaw: 0.12, pitch: 0.5, persp: 1 }], floor: () => -17.6, pick: (x, y) => pick.at(x, y),
      tip: (t) => (t.k == null ? { h: `Once round: ${sgn(B[t.b].lap)}`, m: 'Six contacts: u and v in turn, three times each' } : { h: t.k ? `After ${t.k} contact${t.k > 1 ? 's' : ''}` : 'The start: +1, the reference', m: `Marks go ${marks(t.b, t.k).replace(/ {2}/g, ', ')}`, c: 'Conditions: fixed lifts, real coefficients, even rank, every pair of marks anticommutes' }),
      click: (t) => { if (t && t.k != null) { S.k = t.k; draw(); } },
      tick: (dt) => { if (now.k === S.k) return false; const m = tick(now, 'k', S.k, dt, 5); follow(); return m; },
      table: () => ({ cap: 'The word u, v, u, v, \u2026 one contact at a time, on both strips.', head: ['Contacts', 'Left: marks go', 'Left: sign when home', 'Right: marks go', 'Right: sign when home'], rows: Array.from({ length: 13 }, (_, k) => [k, marks(0, k), sign(0, k) ? sgn(sign(0, k)) : '', marks(1, k), sign(1, k) ? sgn(sign(1, k)) : '']) }),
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
  const MAKE = { cover, cross, turns, band, ring }, made = {}, twin = A.$('#twin');
  let cur = null;
  const ground = () => { const [b] = cur.home(), c = b.getCenter(new T.Vector3()), r = b.getSize(new T.Vector3()).length() / 2; floor.position.set(c.x, cur.floor(), c.z); floor.scale.set(r * 12, 1, r * 12); stage.radius = r * 7; stage.aim(new T.Vector3(-0.55, 1.35, 0.75), r * 1.25, c); };
  const aimAt = (now) => { const [b, v] = cur.home(); stage.rig.go(stage.rig.frame(b, v, 1.02), now); ground(); };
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
  stage.rig.home = () => { const [b, v] = cur.home(); return stage.rig.frame(b, v, 1.02); };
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
  addEventListener('keydown', (e) => { if (e.target.closest && e.target.closest('input,dialog')) return; const i = +e.key; if (i >= 1 && i <= 5) select(IDS[i - 1]); });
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
