/* Who read whom. Agent-written. Data: data/lanes.js. Left: every lane is a thread of a ring. Height is the rank of a commit: how many hand-overs
   from lane to lane lie before it in the longest chain of readings. No clock is used. Choose a commit, and the part of every thread that lies in
   its past turns dark, and everything under the edge line is in that past. Choose two, and the overlap is what they share. Right: the same facts as a table. */
(function () {
  'use strict';
  const A = window.Atlas, D = window.ATLAS, X = D.lanes, R = A.reading, { L, N } = R, h = A.h, K = window.Kit, q = new URLSearchParams(location.search);
  const S = { one: null, two: null, mode: q.get('panes') || (innerWidth < 1900 ? '2d' : 'both'), flat: +(q.get('unroll') || 1), hover: null };
  const host3 = A.$('#ring'), host2 = A.$('#stage2'), still = q.get('still') === '1';
  let T3 = null, tab = null;
  const plural = (n, w) => `${A.fmt(n)} ${w}${n === 1 ? '' : 's'}`;
  A.bar('lanes', { search: true, key: () => A.openKey(['contract:lanes', 'words'], key()) });
  const alone = L.filter((l, i) => !R.others(R.last(i), i)), apart = L.reduce((s, l, i) => s + L.filter((m, j) => j < i && !R.last(i).known.some((k, u) => k && R.last(j).known[u])).length, 0), dep = X.agree.filter((a) => a.verdict !== 'none').length;
  A.$('#sub').textContent = `${N} lanes of work by AI sessions, ${A.fmt(X.commits)} commits, and ${A.fmt(X.readings)} places where one lane starts from, merges or names work of another. Some lanes carry the name of a scientist: it is only the name of a session. ${alone.length ? alone.map((l) => l.id).join(', ') + ' had no other lane in its past. ' : 'Every lane had other lanes in its past. '}${apart ? `${apart} pairs of lanes share no past.` : `Each of the ${A.fmt((N * (N - 1)) / 2)} pairs of lanes shares a past.`} ${A.builtFrom()}.`;
  const P = (s) => { const [i, k] = s.split('.').map(Number); return { i, k, p: L[i].pins[k] }; }, idOf = (i, k) => i + '.' + k;
  const label = (c) => `${L[c.i].id}, ${c.p.commit}`;

  function key() {
    const c = (f, o) => `<svg width="20" height="20" viewBox="0 0 20 20" aria-hidden="true"><rect x=".5" y=".5" width="19" height="19" fill="none" stroke="var(--line-2)"/>${f ? `<rect x="2" y="${18 - 16 * f}" width="16" height="${16 * f}" fill="var(--ink)" fill-opacity="${o}"/>` : ''}</svg>`;
    return h('div', {}, h('p', { class: 'note' }, 'A commit has a fingerprint, its hash. Nobody can know it before the commit exists. So a lane that writes down the hash of another lane\u2019s commit came after it. That gives an order of reading with no clock in it. This view draws that order. In a few places a lane names a file of another lane and no commit. Each was read by hand, and it counts as having the commit that made the file.'),
      h('div', { class: 'cellkey' }, h('span', {}, h('span', { html: c(1, 0.94) }), 'starts from it or merged it'), h('span', {}, h('span', { html: c(1, 0.56) }), 'names it in its own text'), h('span', {}, h('span', { html: c(1, 0.22) }), 'only through other lanes'), h('span', {}, h('span', { html: c(0.5, 0.56) }), 'had half of its commits'), h('span', {}, h('span', { html: c(0) }), 'nothing on record')),
      h('p', { class: 'note' }, 'What the record cannot show: how closely something was read, and anything that was read but never named. So \u201cnothing on record\u201d is not a proof of independence. Files over 1 MB were not searched.'));
  }

  /* ---------------------------------------------------------------- the 3D view */
  function build3() {
    const T = K.THREE, stage = new K.Stage(host3, { label: 'The lanes as threads on a ring. The table beside it and the list hold the same facts. Arrow keys turn, shift and arrow keys move, plus and minus zoom, zero shows all.', shadows: false });
    const POST = 0.3, U = 5, GAP = 41, R0 = (N * GAP) / (2 * Math.PI), H = X.top * U, lab = new K.Labels(stage, D.msdf, 160), UP = new T.Vector3(0, 1, 0), TONE = { thread: 0, past: 1, bead: 2, tie: 3, grid: 4 };
    const mat = K.solids.dimmable(stage, { table: [[[1, 1, 1], 0, 0.6], [[1, 1, 1], 0, 0.5], [[1, 1, 1], 0, 0.4], [[1, 1, 1], 0, 0.6], [[1, 1, 1], 0, 0.8]] });
    const crowd = (g, n, t) => { const c = new K.solids.Crowd(stage, K.solids.part(g, 0), mat, n); for (let i = 0; i < n; i++) { c.paint(i, TONE[t]); c.put(i, 0, 0, 0, 1e-4); } return c; };
    const rod = (r, s) => new T.CylinderGeometry(r, r, 1, s || 14), Y = (rank) => rank * U - H / 2;
    /* the ring, unrolled by f: the arc keeps its length, so lanes that are neighbours stay at the same distance */
    const place = (j, f) => { const a = (j - (N - 1) / 2) * GAP, phi = 2 * Math.PI * (1 - f); if (phi < 1e-3) return [a, 0, 0]; const r = (N * GAP) / phi, t = a / r; return [r * Math.sin(t), r * Math.cos(t) - r + R0 * (1 - f), t]; };
    const threads = crowd(rod(1), N, 'thread'), past = [crowd(rod(2.1, 18), N, 'past'), crowd(new T.CylinderGeometry(4.4, 4.4, 1, 24, 1, true), N, 'past')], caps = [0, 1].map(() => crowd(new T.TorusGeometry(4.4, 0.55, 10, 30).rotateX(Math.PI / 2), N, 'past'));
    const list = L.flatMap((l, i) => l.pins.map((p, k) => ({ i, k, p }))), beads = crowd(new T.SphereGeometry(3.4, 22, 16), list.length, 'bead'), rings = crowd(new T.TorusGeometry(7.4, 0.9, 12, 40).rotateX(Math.PI / 2), 2, 'past'), ties = crowd(rod(0.75, 8), 1600, 'tie');
    past[1].mesh.material.side = T.DoubleSide;
    const skin = new T.Mesh(new T.BufferGeometry(), new T.MeshBasicMaterial({ transparent: true, side: T.DoubleSide, depthWrite: false, opacity: 0.16 })), edge = [crowd(rod(0.95, 8), N, 'past'), crowd(rod(0.95, 8), N * 7, 'past')];
    skin.frustumCulled = false; skin.renderOrder = 4; stage.scene.add(skin);
    const grid = [];
    for (let r = 0; r <= X.top; r += 20) { const g = new T.Line(new T.BufferGeometry(), new T.LineBasicMaterial({ transparent: true, opacity: 0.75 })); stage.scene.add(g); grid.push({ r, g, t: lab.add({ text: r ? String(r) : '0 hand-overs', at: [0, 0, 0], size: 14, world: true, align: 'right', token: 'ink-2' }) }); }
    const names = L.map((l) => lab.add({ text: l.id, at: [0, 0, 0], size: 15, world: true, token: 'ink', pill: true }));
    lab.mat.depthTest = false;
    const V = (x, y, z) => new T.Vector3(x, y, z), vertical = (c, n, x, z, a, b) => c.put(n, x, (a + b) / 2, z, V(1, Math.max(b - a, 1.2), 1));
    const along = (c, n, a, b) => { const d = b.clone().sub(a), l = d.length() || 1e-4; c.put(n, (a.x + b.x) / 2, (a.y + b.y) / 2, (a.z + b.z) / 2, V(1, l, 1), new T.Quaternion().setFromUnitVectors(UP, d.divideScalar(l))); };
    const at = (j, rank, f) => { const [x, z] = place(j, f); return V(x, Y(rank), z); }, hide = (c, n) => c.put(n, 0, 0, 0, 1e-4);
    const sig = { f: -1, one: 0, two: 0 };
    let drawn = { past: [0, 0], ties: 0, skin: 0 };
    function lay(f) {
      const pts = L.map((l, j) => place(j, f));
      drawn = { past: [0, 0], ties: 0, skin: 0 };
      L.forEach((l, j) => { const [x, z] = pts[j]; vertical(threads, j, x, z, Y(l.foot) - 0.6, Y(l.head) + 0.6); names[j].at.set(x, Y(l.head) + 11, z); });
      list.forEach((b, n) => { const [x, z] = pts[b.i]; beads.put(n, x, Y(b.p.rank), z, 1); });
      [S.one, S.two].forEach((s, w) => {
        const c = s && P(s);
        rings.show(!!(S.one || S.two));
        if (c) rings.put(w, pts[c.i][0], Y(c.p.rank), pts[c.i][1], 1); else hide(rings, w);
        const cut = L.map((l, j) => (c && c.p.cut[j] >= 0 ? c.p.cut[j] : null));
        cut.forEach((r, j) => { if (r == null) { hide(past[w], j); hide(caps[w], j); } else { vertical(past[w], j, pts[j][0], pts[j][1], Y(L[j].foot) - 0.6, Y(r)); w ? caps[1].put(j, pts[j][0], Y(r), pts[j][1], 1) : hide(caps[0], j); drawn.past[w]++; } });
        /* how far the past reaches in each lane: the top of a post for the first commit, a dashed line for the second. Between two lanes there is nothing */
        let n = 0;
        for (let j = 0; j < N; j++) {
          if (!w) { if (cut[j] != null) along(edge[0], j, at(j - POST, cut[j], f), at(j + POST, cut[j], f)); else hide(edge[0], j); }
          else { const a = cut[j] != null ? [at(j - POST - 0.08, cut[j], f), at(j + POST + 0.08, cut[j], f)] : null, m = a ? Math.min(7, Math.max(2, Math.round(a[0].distanceTo(a[1]) / 9))) : 0; for (let u = 0; u < 7; u++, n++) { if (u < m) along(edge[1], n, a[0].clone().lerp(a[1], (u + 0.2) / m), a[0].clone().lerp(a[1], (u + 0.8) / m)); else hide(edge[1], n); } }
        }
        if (!w) { /* the posts, and what the lane itself names or holds */
          const v = [];
          for (let j = 0; j < N; j++) { if (cut[j] == null) continue; const a = at(j - POST, cut[j], f), b = at(j + POST, cut[j], f), a0 = at(j - POST, 0, f), b0 = at(j + POST, 0, f); for (const p of [a, b, a0, b, b0, a0]) v.push(p.x, p.y, p.z); drawn.skin++; }
          skin.geometry.dispose();
          skin.geometry = new T.BufferGeometry().setAttribute('position', new T.BufferAttribute(new Float32Array(v), 3));
          skin.visible = v.length > 0;
          let m = 0;
          for (const [o, y, x, t] of c ? c.p.ties : []) {
            const a = at(o, y, f), b = at(c.i, x, f), len = a.distanceTo(b), on = t === 4 ? len : 9, step = t === 4 ? len : 12;
            drawn.ties++;
            for (let d = 0; d < len - 0.5 && m < 1600; d += step) along(ties, m++, a.clone().lerp(b, d / len), a.clone().lerp(b, Math.min(1, (d + on) / len)));
          }
          for (let u = m; u < (lay.ties || 0); u++) hide(ties, u);
          lay.ties = m;
        }
      });
      for (const g of grid) { const p = []; for (let j = -0.5; j <= N - 0.5; j += 0.25) { const [x, z] = place(j, f); p.push(V(x, Y(g.r), z)); } g.g.geometry.dispose(); g.g.geometry = new T.BufferGeometry().setFromPoints(p); g.t.at.set(...(f > 0.02 ? [place(-0.5, f)[0] - 8, Y(g.r), place(-0.5, f)[1]] : [0, Y(g.r), 0])); }
      stage.radius = Math.hypot(Math.max((N * GAP) / 2 * f, (N * GAP) / (2 * Math.PI)), H) + 200;
      Object.assign(sig, { f, one: S.one, two: S.two });
      light();
    }
    let f = S.flat;
    stage.ticks.push((dt) => { const d = S.flat - f; if (Math.abs(d) < 0.001) { if (sig.f !== S.flat || sig.one !== S.one || sig.two !== S.two) { f = S.flat; lay(f); } return false; } f = stage.reduced ? S.flat : f + d * (1 - Math.exp(-dt * 7)); lay(f); return true; });
    /* names stand upright along their thread and always read the right way round */
    stage.before.push(() => {
      const b = stage.rig.axes(stage.rig.cur.yaw, stage.rig.cur.pitch), phi = 2 * Math.PI * (1 - f);
      let moved = false;
      names.forEach((t, j) => { const a = f > 0.98 ? 0 : ((j - (N - 1) / 2) * GAP) / ((N * GAP) / phi), n = V(Math.sin(a), 0, Math.cos(a)), front = n.dot(b.back) >= 0 ? 1 : -1, u = [-Math.cos(a) * front, 0, Math.sin(a) * front], al = base(j) * (front > 0 || f > 0.5 ? 1 : 0.42); if (t.up[0] !== u[0] || t.up[2] !== u[2] || t.alpha !== al) { t.right = [0, 1, 0]; t.up = u; t.alpha = al; moved = true; } });
      for (const g of grid) { const r = f > 0.02 ? [1, 0, 0] : [b.right.x, b.right.y, b.right.z], e = R0 + 12; if (f <= 0.02) g.t.at.set(-b.right.x * e, Y(g.r), -b.right.z * e); g.t.right = r; moved = true; }
      if (moved) lab._dirty = true;
    });
    const known = (j) => [S.one, S.two].some((s) => s && P(s).p.known[j]);
    const base = (j) => (!S.one || known(j) || [S.one, S.two].some((s) => s && P(s).i === j) ? 1 : 0.3);
    function light() {
      const on = [S.one, S.two].filter(Boolean);
      L.forEach((l, j) => threads.fade(j, S.hover && S.hover.i === j ? 1 : 0.62));
      for (let j = 0; j < N; j++) past[1].fade(j, 0.34);
      list.forEach((b, n) => { const me = on.includes(idOf(b.i, b.k)), inside = on.some((s) => R.has(P(s).p, b.p)); beads.fade(n, me || inside || !on.length ? 1 : 0.34); });
      for (let k = 0; k < (lay.ties || 0); k++) ties.fade(k, 1);
      lab.touch();
    }
    function paint() {
      const c = (n) => A.css('--' + n), dark = A.theme() === 'dark', tC = mat.userData.u.tC.value;
      stage.theme(dark, c('page'));
      [dark ? '#8f8f8f' : '#a2a2a2', c('ink'), dark ? '#d8d8d8' : '#4a4a4a', c('ink-2'), c('line-2')].forEach((v, i) => tC[i].set(v));
      skin.material.color.set(c('ink')); skin.material.opacity = dark ? 0.13 : 0.1;
      for (const g of grid) g.g.material.color.set(c('line-2'));
      for (const t of lab.items) t.color.set(c(t.token));
      stage.aim(V(-0.5, 0.9, 1.2), H);
      stage.invalidate();
    }
    const box = () => { const b = new T.Box3(); for (let j = 0; j < N; j++) { const [x, z] = place(j, f); b.expandByPoint(V(x, -H / 2 - 10, z)); b.expandByPoint(V(x, H / 2 + 150, z)); } b.expandByVector(V(24, 0, 8)); if (f > 0.5) b.min.x -= 84; return b; };
    const view = () => (S.flat > 0.98 ? { yaw: 0, pitch: 0, persp: 0 } : S.flat > 0.2 ? { yaw: 0, pitch: 0.17, persp: 0.8 } : { yaw: 0.62, pitch: 0.26, persp: 0.8 });
    const look = (now) => stage.rig.go(stage.rig.frame(box(), view(), 1.02), now);
    stage.rig.home = () => { const was = f; f = S.flat; const r = stage.rig.frame(box(), view(), 1.02); f = was; return r; };
    /* what is under the pointer: the nearest bead, or else the nearest thread, on the screen */
    const near = (x, y) => {
      let best = null, d0 = 15;
      for (const b of list) { const p = stage.project(at(b.i, b.p.rank, f)), d = Math.hypot(p[0] - x, p[1] - y); if (d < d0 - 0.01 || (best && Math.abs(d - d0) < 0.01 && p[2] < best.z)) { d0 = d; best = { ...b, z: p[2] }; } }
      if (best) return best;
      d0 = 9;
      L.forEach((l, j) => { const a = stage.project(at(j, l.foot, f)), b = stage.project(at(j, l.head, f)), t = Math.max(0, Math.min(1, ((x - a[0]) * (b[0] - a[0]) + (y - a[1]) * (b[1] - a[1])) / (Math.hypot(b[0] - a[0], b[1] - a[1]) ** 2 || 1))), d = Math.hypot(a[0] + t * (b[0] - a[0]) - x, a[1] + t * (b[1] - a[1]) - y); if (d < d0) { d0 = d; best = { i: j, k: l.pins.length - 1, p: R.last(j), thread: true }; } });
      return best;
    };
    stage.canvas.addEventListener('pointermove', (e) => { if (stage.rig.dragging) { A.tip.hide(); return; } const b = stage.canvas.getBoundingClientRect(), t = near(e.clientX - b.left, e.clientY - b.top); stage.canvas.style.cursor = t ? 'pointer' : 'grab'; hover(t, e.clientX, e.clientY); });
    stage.canvas.addEventListener('pointerleave', () => hover(null));
    stage.onclick = (x, y, e) => { const t = near(x, y); if (t) choose(idOf(t.i, t.k), e.shiftKey || e.ctrlKey || e.metaKey ? 'two' : 'one', true); };
    stage.onresize = () => stage.rig.go(stage.rig.home(), true);
    addEventListener('atlas-theme', () => { paint(); lay(f); });
    paint(); lay(f); look(true);
    if (still) { host3.querySelector('.hint').hidden = true; A.$('#say').hidden = true; stage.onresize = null; stage.rig.go(stage.rig.frame(box(), { yaw: 0.04, pitch: 0.1, persp: 1 }, 0.99), true); Object.assign(stage.rig.cur, stage.rig.goal); }
    return { stage, look, light, where: (s) => { const c = P(s), b = stage.canvas.getBoundingClientRect(), p = stage.project(at(c.i, c.p.rank, f)); return [b.left + p[0], b.top + p[1]]; }, count: () => ({ threads: N, beads: list.length, past: drawn.past.slice(), ties: drawn.ties, skin: drawn.skin }) };
  }

  /* ---------------------------------------------------------------- the table */
  const NS = 'http://www.w3.org/2000/svg';
  let svg, cur = [0, 1];
  function build2() {
    const cell = Math.max(12.5, Math.min(20, (host2.clientHeight - 190) / N));
    tab = A.readingTable({ cell, font: Math.max(9.6, cell * 0.64) });
    svg = document.createElementNS(NS, 'svg');
    svg.setAttribute('width', tab.w); svg.setAttribute('height', tab.h); svg.setAttribute('viewBox', `0 0 ${tab.w} ${tab.h}`);
    svg.setAttribute('tabindex', '0'); svg.setAttribute('role', 'application');
    svg.setAttribute('aria-label', 'Reading table. Rows are readers, columns are the lanes they read. Arrow keys move from cell to cell, Enter opens one. The list holds the same facts.');
    svg.innerHTML = tab.svg + '<rect class="mark m1" hidden/><rect class="mark m2 two" hidden/><rect class="mark mc" hidden/>';
    host2.replaceChildren(svg);
    const cellAt = (e) => { const b = svg.getBoundingClientRect(), x = e.clientX - b.left - tab.x0, y = e.clientY - b.top - tab.y0, j = Math.floor(x / tab.c), i = Math.floor(y / tab.c); return i >= 0 && i < N && x > -tab.x0 && j < N ? [i, j] : y < 0 && j >= 0 && j < N ? [-1, j] : null; };
    svg.addEventListener('pointermove', (e) => { const c = cellAt(e); if (!c) { A.tip.hide(); return; } const [i, j] = c; if (i >= 0 && j >= 0) tipCell(i, j, e.clientX, e.clientY); else A.tip.show(e.clientX, e.clientY, lane(i >= 0 ? i : j)); });
    svg.addEventListener('pointerleave', () => A.tip.hide());
    svg.addEventListener('click', (e) => { const c = cellAt(e); if (!c) return; const [i, j] = c; if (i >= 0 && j >= 0 && i !== j) { cur = c; openCell(i, j); } else { const k = i >= 0 ? i : j; choose(idOf(k, L[k].pins.length - 1), e.shiftKey ? 'two' : 'one', true); } });
    svg.addEventListener('keydown', (e) => {
      const d = { ArrowUp: [-1, 0], ArrowDown: [1, 0], ArrowLeft: [0, -1], ArrowRight: [0, 1] }[e.key];
      if (d) { cur = [(cur[0] + d[0] + N) % N, (cur[1] + d[1] + N) % N]; mark(); A.say(`${L[cur[0]].id} reading ${L[cur[1]].id}. ` + R.cell(cur[0], cur[1], R.last(cur[0])).say); e.preventDefault(); } else if (e.key === 'Enter') { cur[0] === cur[1] ? choose(idOf(cur[0], L[cur[0]].pins.length - 1), 'one', true) : openCell(...cur); e.preventDefault(); }
    });
    svg.addEventListener('focus', mark); svg.addEventListener('blur', mark);
    mark();
  }
  const lane = (i) => { const p = R.last(i); return { h: L[i].id, m: `${L[i].by} lane, ${plural(L[i].n, 'commit')}, pinned ${L[i].pins.length === 1 ? 'once' : L[i].pins.length + ' times'}.`, c: `At its last pinned commit it had ${R.others(p, i)} of ${N - 1} other lanes in its past. Click to choose it, shift-click to compare.` }; };
  const tipCell = (i, j, x, y) => { const c = R.cell(i, j, R.last(i)); A.tip.show(x, y, { h: i === j ? L[i].id : `${L[i].id} reading ${L[j].id}`, m: c.say, c: i === j ? '' : 'Click for the exact places.' }); };
  function mark() {
    if (!svg) return;
    const put = (s, i, j, w, hh) => { const e = svg.querySelector(s); e.toggleAttribute('hidden', i == null); e.style.display = i == null ? 'none' : ''; if (i != null) for (const [k, v] of Object.entries({ x: tab.x0 + j * tab.c, y: tab.y0 + i * tab.c, width: w, height: hh })) e.setAttribute(k, v); };
    put('.m1', S.one ? P(S.one).i : null, 0, N * tab.c, tab.c); put('.m2', S.two ? P(S.two).i : null, 0, N * tab.c, tab.c);
    put('.mc', document.activeElement === svg ? cur[0] : null, cur[1], tab.c, tab.c);
  }

  /* ---------------------------------------------------------------- panel */
  const drawer = A.drawer(A.$('#drawer'), () => {});
  const chips = (l, note) => h('ul', { class: 'll' }, l.map((j) => h('li', {}, h('button', { onclick: () => note.go(j) }, L[j].id, ' ', h('small', {}, note.t(j))))));
  const head = (c, w) => [h('div', { class: 'chips' }, h('span', { class: 'chip q' }, w), h('span', { class: 'chip q' }, L[c.i].by + ' lane'), h('span', { class: 'chip q mono' }, c.p.commit)), h('h2', { style: 'margin-top:8px' }, L[c.i].id)];
  function openOne(c) {
    const p = c.p, G = { 4: [], 3: [], 1: [], 2: [], 0: [] };
    L.forEach((l, j) => { if (j !== c.i) G[p.tight[j] === 2 && p.known[j] ? 1 : p.tight[j]].push(j); });
    const t = (j) => `${p.known[j]}/${L[j].n}`, go = (j) => openCell(c.i, j), had = L.map((l, j) => j).filter((j) => j !== c.i && R.has(R.last(j), p)), sec = (n, l, s) => (l.length ? A.section(`${n}: ${l.length}`, h('p', { class: 'note' }, s), chips(l, { t, go })) : null);
    drawer.open(head(c, 'Pinned in ' + R.roundName(p.round)), [
      h('p', { class: 'full' }, `Before ${L[c.i].id} wrote this commit, ${R.others(p, c.i)} of the ${N - 1} other lanes lay in its past. The longest chain of readings that leads to it has ${plural(p.rank, 'hand-over')}.`),
      h('p', { class: 'note', style: 'margin-top:8px' }, 'The numbers say how many commits of each lane it had, of how many.'),
      sec('It starts from these or merged them', G[4], 'It holds their files.'), sec('It names these in its own text', G[3], 'It writes down one of their commits, or one of their files.'),
      sec('It had these only through others', G[1], 'A lane that it read had read them.'), sec('It only lists these', G[2], 'Their head stands in a bare list. Nothing shows that it was read.'), sec('Nothing on record', G[0], 'It neither names them nor had them through others.'),
      A.section(`Lanes that had this commit in turn: ${had.length}`, chips(had, { t: () => '', go: (j) => openCell(j, c.i) })),
      A.section('Where this comes from', h('p', { class: 'note' }, 'The branch ', h('span', { class: 'mono' }, L[c.i].branch), ', read from its git history by tools/scan_lanes.py. The pin is in backfill-20261231/PINNED-COMMITS.tsv.'))]);
  }
  function openCell(i, j) {
    const c = R.cell(i, j, R.last(i)), p = R.pairs.get(i + ',' + j), v = R.via.get(i + ',' + j), b = R.pairs.get(j + ',' + i);
    drawer.open([h('h2', {}, `${L[i].id} reading ${L[j].id}`)], [h('p', { class: 'full' }, c.say),
      p && p[2] + p[3] ? h('p', { class: 'note', style: 'margin-top:8px' }, [p[2] ? `It starts from it or merges it ${p[2] === 1 ? 'once' : p[2] + ' times'}.` : '', p[3] ? `It names ${plural(p[3], 'commit')} of it${p[4].some((r) => r[2] === 'file') ? ', counting the commits that made the files it names' : ''}.` : ''].join(' ')) : null,
      p ? A.section(p[4].length > 1 ? 'The first place and the latest' : 'The place', p[4].map(R.evidence)) : null,
      v ? A.section(`The shortest chain: ${v.length} hand-overs`, R.chain(v)) : null,
      A.section('The other way round', h('p', { class: 'note' }, R.cell(j, i, R.last(j)).say, ' ', b || R.last(j).known[i] ? h('button', { class: 'disclose', onclick: () => openCell(j, i) }, 'Show it') : '')),
      A.section('Compare the two', h('button', { class: 'btn', onclick: () => { choose(idOf(i, L[i].pins.length - 1), 'one'); choose(idOf(j, L[j].pins.length - 1), 'two', true); } }, 'Are they independent?'))]);
  }
  function openTwo(a, b) {
    const c = R.compare(a.i, a.p, b.i, b.p), t = (j) => `${c.both[j]}/${L[j].n}`, more = [R.onlyFirst(a.p, b.p), R.onlyFirst(b.p, a.p)], d = (w) => L.map((l, j) => j).filter((j) => j !== a.i && j !== b.i && more[w][j]);
    drawer.open([h('h2', {}, `${L[a.i].id} and ${L[b.i].id}`)], [h('p', { class: 'full' }, h('b', { style: 'font-weight:640' }, c.say)),
      h('dl', { class: 'ob', style: 'display:grid;grid-template-columns:auto 1fr;gap:3px 12px;font-size:13px;margin-top:10px' }, [['First', label(a) + ', ' + R.roundName(a.p.round)], ['Second', label(b) + ', ' + R.roundName(b.p.round)], ['In both pasts', plural(c.sum, 'commit')], ['Only the first', plural(c.only[0], 'commit')], ['Only the second', plural(c.only[1], 'commit')]].flatMap(([x, y]) => [h('dt', { style: 'color:var(--ink-3)' }, x), h('dd', { style: 'margin:0' }, y)])),
      a.i !== b.i ? A.section('Between the two', h('p', { class: 'note' }, R.cell(a.i, b.i, a.p).say, ' ', h('button', { class: 'disclose', onclick: () => openCell(a.i, b.i) }, 'Show the places')), h('p', { class: 'note' }, R.cell(b.i, a.i, b.p).say, ' ', h('button', { class: 'disclose', onclick: () => openCell(b.i, a.i) }, 'Show the places'))) : null,
      c.share.length ? A.section(`Other lanes in both pasts: ${c.share.length}`, h('p', { class: 'note' }, 'The numbers say how many commits both had.'), chips(c.share, { t, go: (j) => openCell(a.i, j) })) : null,
      ...[0, 1].map((w) => { const l = d(w); return l.length ? A.section(`Only ${L[(w ? b : a).i].id} had these: ${l.length}`, chips(l, { t: (j) => `${more[w][j]}`, go: (j) => openCell((w ? b : a).i, j) })) : null; })]);
  }
  function openAgree() {
    const by = new Map(D.claims.nodes.map((n) => [n.id, n])), say = {};
    for (const a of X.agree) say[a.verdict] = (say[a.verdict] || 0) + 1;
    drawer.open([h('h2', {}, `${X.agree.length} agreements, ${X.agree.length - dep || 'none'} independent`)], [h('p', { class: 'full' }, `The claim graph has ${X.agree.length} relations of the kind \u201cagrees\u201d. For each one, this record tells whether the lanes on its two sides had each other\u2019s work when they wrote. In ${say.had || 0}, one side had the other. ${say.same ? `In ${say.same}, a lane agrees with itself.` : ''}`),
      h('p', { class: 'note', style: 'margin-top:8px' }, 'So an agreement here is a second reading of the same material. It is not a second, separate confirmation.'),
      ...X.agree.map((a) => h('div', { class: 'ag' }, h('p', {}, h('a', { href: 'claims.html#n=' + a.source }, by.get(a.source).short), ' agrees with ', h('a', { href: 'claims.html#n=' + a.target }, by.get(a.target).short)), h('p', { class: 'note' }, h('b', { style: 'font-weight:600' }, R.verdict(a.verdict) + '.')), h('details', { class: 'f' }, h('summary', { style: 'cursor:pointer;font-size:12.5px' }, `${a.tests.length} comparison${a.tests.length === 1 ? '' : 's'} of commits`), a.tests.map(R.test))))]);
  }

  /* ---------------------------------------------------------------- state and controls */
  function hover(t, x, y) { S.hover = t; if (!t) { A.tip.hide(); return; } A.tip.show(x, y, { h: L[t.i].id, m: t.thread ? lane(t.i).m : `Commit ${t.p.commit}, pinned in ${R.roundName(t.p.round)}.`, c: `${plural(t.p.rank, 'hand-over')} before it. It had ${R.others(t.p, t.i)} of ${N - 1} other lanes in its past.` }); }
  function choose(s, w, open) {
    if (w === 'two' && (!S.one || s === S.one)) { if (s === S.one) return; w = 'one'; }
    S[w] = s || null;
    if (S.two === S.one) S.two = null;
    A.$('#one').value = S.one || ''; A.$('#two').value = S.two || '';
    say(); mark();
    if (T3) T3.stage.invalidate();
    if (open) { if (S.two) openTwo(P(S.one), P(S.two)); else openOne(P(S.one)); }
    try { history.replaceState(null, '', '#c=' + S.one + (S.two ? '&d=' + S.two : '')); } catch (e) { /* file pages may refuse */ }
  }
  function say() {
    const a = S.one && P(S.one), b = S.two && P(S.two), e = A.$('#say');
    const t = b ? R.compare(a.i, a.p, b.i, b.p).say + ' Filled: in the past of the first. Outlined: in the past of the second.' : `Strong: in its past before it wrote ${a.p.commit}, ${R.others(a.p, a.i)} of ${N - 1} other lanes. {Pale}: not in it. Lines: what it names or holds itself.`;
    e.replaceChildren(h('b', {}, b ? `${L[a.i].id} and ${L[b.i].id}. ` : `${L[a.i].id}. `), h('span', {}, t));
    A.say(L[a.i].id + '. ' + A.toned(t));
  }
  const opts = (none) => [none ? h('option', { value: '' }, none) : null, ...L.map((l, i) => h('optgroup', { label: l.id }, l.pins.map((p, k) => h('option', { value: idOf(i, k) }, `${l.id}, ${R.roundName(p.round)}`))))].filter(Boolean);
  A.$('#one').append(...opts()); A.$('#two').append(...opts('no other'));
  A.$('#one').addEventListener('change', (e) => choose(e.target.value, 'one', true));
  A.$('#two').addEventListener('change', (e) => { if (e.target.value) choose(e.target.value, 'two', true); else { S.two = null; choose(S.one, 'one', true); } });
  A.$('#agree').addEventListener('click', openAgree);
  A.$('#unroll').addEventListener('input', (e) => { S.flat = e.target.value / 100; if (T3) { T3.stage.rig.go(T3.stage.rig.home()); T3.stage.invalidate(); } });
  const visible2 = () => S.mode !== '3d';
  function setMode(m) {
    S.mode = m;
    A.$('#stage3').classList.toggle('off', m === '2d'); host2.classList.toggle('off', m === '3d');
    document.querySelectorAll('#panes button').forEach((b) => b.setAttribute('aria-pressed', String(b.dataset.m === m)));
    A.$('#unroll').parentElement.style.display = m === '2d' ? 'none' : '';
    if (m !== '2d' && !T3) { try { T3 = build3(); } catch (e) { console.error(e); host3.replaceChildren(h('p', { class: 'note', style: 'padding:30px' }, 'This browser could not start WebGL 2, so the 3D view is off. The table has the same facts.')); } }
    if (T3) { T3.stage.resize(); T3.stage.invalidate(); }
    if (visible2()) requestAnimationFrame(build2);
  }
  A.$('#panes').addEventListener('click', (e) => { const b = e.target.closest('button'); if (b) setMode(b.dataset.m); });
  addEventListener('keydown', (e) => { if (e.target.closest && e.target.closest('input,select,dialog,svg')) return; if (e.key === 'Escape') { if (S.two) { S.two = null; choose(S.one, 'one'); } drawer.close(); } });
  const twin = A.$('#twin'), toggle = (on) => { twin.hidden = !on; A.$('#table').setAttribute('aria-pressed', String(on)); };
  const nm = (i, f) => L.map((l, j) => j).filter((j) => j !== i && f(R.last(i), j)).map((j) => `${L[j].id} ${R.last(i).known[j]}/${L[j].n}`).join(', ');
  twin.append(h('table', { class: 't' }, h('caption', {}, `Every lane at its last pinned commit. ${N} rows, lowest rank first. The numbers say how many commits of each lane it had, of how many.`), h('thead', {}, h('tr', {}, ['Lane', 'By', 'Commits', 'Last pinned commit', 'Hand-overs before it', 'Starts from or merged', 'Names in its own text', 'Only through others', 'Only lists', 'Nothing on record'].map((t) => h('th', { scope: 'col' }, t)))),
    h('tbody', {}, L.map((l, i) => { const p = R.last(i); return h('tr', {}, h('td', {}, h('button', { onclick: () => { toggle(false); choose(idOf(i, l.pins.length - 1), 'one', true); } }, l.id), h('div', { class: 'mono', style: 'color:var(--ink-3);font-size:11px' }, l.branch)), h('td', {}, l.by), h('td', {}, l.n), h('td', { class: 'mono' }, p.commit), h('td', {}, p.rank), h('td', {}, nm(i, (c, j) => c.tight[j] === 4)), h('td', {}, nm(i, (c, j) => c.tight[j] === 3)), h('td', {}, nm(i, (c, j) => c.tight[j] < 3 && c.known[j])), h('td', {}, nm(i, (c, j) => c.tight[j] === 2 && !c.known[j])), h('td', {}, L.filter((m, j) => j !== i && !p.tight[j]).map((m) => m.id).join(', '))); }))));
  A.$('#table').addEventListener('click', () => toggle(twin.hidden));
  A.finder([...L.flatMap((l, i) => l.pins.map((p, k) => ({ id: p.commit, title: `${l.id}, ${R.roundName(p.round)}`, sub: l.branch, go: () => { toggle(false); choose(idOf(i, k), 'one', true); } }))), { id: 'agree', title: 'Agreements and independence', sub: 'All relations of the kind \u201cagrees\u201d', boost: 1, go: openAgree }], 'Search lanes and commits');
  addEventListener('atlas-layout', () => setTimeout(() => { if (T3) T3.stage.resize(); }, 230));
  let rz; addEventListener('resize', () => { clearTimeout(rz); rz = setTimeout(() => { if (visible2()) build2(); }, 150); });

  /* the first thing shown is a commit that had about two thirds of the other lanes in its past: there one sees both what lay in it and what did not */
  const far = ([i, k]) => Math.abs(R.others(L[i].pins[k], i) - ((N - 1) * 2) / 3), best = L.flatMap((l, i) => l.pins.map((p, k) => [i, k])).filter(([i, k]) => L[i].pins[k].round !== 'audit').reduce((a, b) => (far(b) < far(a) || (far(b) === far(a) && L[b[0]].pins[b[1]].rank > L[a[0]].pins[a[1]].rank) ? b : a)), m = /c=(\d+\.\d+)(?:&d=(\d+\.\d+))?/.exec(location.hash), ok = (s) => s && L[+s.split('.')[0]] && P(s).p;
  S.one = m && ok(m[1]) ? m[1] : idOf(...best); S.two = m && ok(m[2]) ? m[2] : null;
  A.$('#one').value = S.one; A.$('#two').value = S.two || ''; A.$('#unroll').value = S.flat * 100;
  say();
  setMode(S.mode);
  window.atlasCounts = () => ({ lanes: N, rows: twin.querySelectorAll('tbody tr').length, ...(tab ? { cells: svg.querySelectorAll('[data-c]').length, lists: svg.querySelectorAll('[data-l]').length } : {}), ...(T3 ? { three: T3.count(), stats: (T3.stage.draw(), T3.stage.stats()) } : {}) });
  window.atlasReady = document.fonts.ready.then(() => new Promise((r) => requestAnimationFrame(() => requestAnimationFrame(r)))).then(() => true);
  window.atlasView = { S, choose, openCell, openAgree, setMode, idOf, T3: () => T3, flat: (v) => { S.flat = v; A.$('#unroll').value = v * 100; if (T3) { T3.stage.rig.go(T3.stage.rig.home()); T3.stage.invalidate(); } } };
})();
