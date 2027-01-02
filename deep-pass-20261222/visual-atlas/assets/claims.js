/* The claims view: one graph, two linked drawings. Agent-written. Data: data/claims.js (from dag.json) and data/claims-layout.js. */
(function () {
  'use strict';
  const A = window.Atlas, D = window.ATLAS, C = D.claims, L = D.claimsLayout.screen, h = A.h;
  const nodes = C.nodes, edges = C.edges, by = new Map(nodes.map((n) => [n.id, n])), E = new Map(nodes.map((n) => [n.id, []]));
  edges.forEach((e, i) => { E.get(e.source).push(i); E.get(e.target).push(i); });
  const BEAM = (id) => id === 'Q' || id === 'Q-join';
  const layers = D.meta.rounds.map((r) => r.id).filter((r) => nodes.some((n) => n.round === r));
  for (const n of nodes) if (!layers.includes(n.round)) layers.push(n.round);
  const carriers = A.carriers(C);
  /* claims under which the graph draws nothing that they rest on. Some name a supply in their own words */
  const BARE = nodes.filter((n) => n.terms != null), LIKE = { 'S-lift': (n) => /\blifts?\b/.test(n.terms) };
  const S = { sel: null, hover: null, cut: null, mode: '2d', open: 1, rounds: new Set(layers), filter: 'all', lit: null, group: null };
  const q = new URLSearchParams(location.search);
  if (q.get('panes')) S.mode = q.get('panes'); else if (/n=Q\b(?!-)/.test(location.hash) || (/n=/.test(location.hash) && innerWidth < 900)) S.mode = 'near';

  A.bar('claims', { search: true, key: () => A.openKey(['colour', 'roles', 'evidence', 'changes', 'edges', 'rounds', 'words', 'terms', 'contract:claims'], h('p', { class: 'note' }, 'Everything here stands for one fact. Two beams run across all four obligations. The lower one is the verdict, and countermodels carry it. The upper one is the open question, so its outline does not close.')) });
  A.$('#sub').textContent = `${nodes.length} claims and ${edges.length} relations from the joint audit. Countermodels carry the verdict. No claim is derived from the primitives alone. Of the ${nodes.filter((n) => n.status !== 'supplied').length} claims that are not premises, ${BARE.length} have no support in the graph: they carry a break line at their foot. ${A.builtFrom()}.`;

  /* ---------------------------------------------------------------- questions to the graph */
  const walk = (id, dir) => {
    const out = new Set();
    const go = (i) => { for (const k of E.get(i)) { const e = edges[k]; if (e.kind !== 'rests') continue; const o = dir === 'up' ? (e.target === i ? e.source : null) : e.source === i ? e.target : null; if (o && !out.has(o)) { out.add(o); go(o); } } };
    go(id);
    return out;
  };
  const fallen = (id) => walk(id, 'down');
  function focusSet(id) {
    const N = new Set([id]), W = new Set();
    if (BEAM(id)) { for (const k of E.get(id)) { W.add(k); N.add(edges[k].source); N.add(edges[k].target); } return { N, W }; }
    for (const x of walk(id, 'up')) N.add(x);
    for (const x of walk(id, 'down')) N.add(x);
    edges.forEach((e, k) => { if (e.kind === 'rests' && N.has(e.source) && N.has(e.target)) W.add(k); });
    for (const k of E.get(id)) { W.add(k); N.add(edges[k].source); N.add(edges[k].target); }
    return { N, W };
  }
  const shown = (n) => S.rounds.has(n.round) && (S.filter === 'all' || n.status === S.filter || (S.filter === 'checked' && n.recheck !== 'none') || (S.filter === 'reported' && n.recheck === 'none'));

  /* ---------------------------------------------------------------- the plate */
  const host2 = A.$('#stage2'), P = A.claimPlate(C, L, {});
  const svg = document.createElementNS('http://www.w3.org/2000/svg', 'svg');
  svg.setAttribute('class', 'plate');
  svg.setAttribute('role', 'group');
  svg.setAttribute('aria-label', 'Claim graph. Tab to a claim, arrow keys to move to the next one, Enter to open it.');
  svg.innerHTML = P.svg;
  host2.append(svg);
  const V = { x: 0, y: 0, k: 1 }, G = {};
  const size2 = () => { const r = svg.getBoundingClientRect(); return [Math.max(1, r.width), Math.max(1, r.height)]; };
  /* the banner lies over the upper edge. The plate starts under it */
  const top2 = () => { const b = A.$('#banner'); return b && !b.hidden ? b.offsetHeight + 16 : 0; };
  const draw2 = () => { const [w, hh] = size2(); svg.setAttribute('viewBox', `${V.x} ${V.y} ${w / V.k} ${hh / V.k}`); const r = mini.querySelector('.vp'), p = [Math.max(0, V.x), Math.max(0, V.y), Math.min(P.w, V.x + w / V.k), Math.min(P.h, V.y + hh / V.k)]; r.setAttribute('x', p[0]); r.setAttribute('y', p[1]); r.setAttribute('width', Math.max(0, p[2] - p[0])); r.setAttribute('height', Math.max(0, p[3] - p[1])); };
  /* a small map of the whole plate: where am I? Click or drag in it to go elsewhere */
  const mini = h('div', { class: 'mini', html: `<svg viewBox="-12 -12 ${P.w + 24} ${P.h + 24}" role="img" aria-label="A small map of the whole plate with a frame around the part that is shown">${Object.entries(L.boxes).map(([id, b]) => `<rect x="${b[0]}" y="${b[1]}" width="${b[2]}" height="${b[3]}" rx="8" fill="${BEAM(id) ? 'none' : 'var(--line-2)'}" stroke="${id === 'Q' ? 'var(--countermodel)' : id === 'Q-join' ? 'var(--open)' : 'none'}" stroke-width="14"/>`).join('')}<rect class="vp" fill="none" stroke="var(--ink)" stroke-width="16"/></svg>` });
  mini.append(h('div', { class: 'row' }, h('button', { class: 'btn', onclick: () => { want2 = null; to2(all2()); } }, 'Whole plate'), h('button', { class: 'btn', onclick: () => { want2 = start2; to2(start2()); } }, 'Read')));
  {
    const m = mini.querySelector('svg'), go = (e) => { const r = m.getBoundingClientRect(), [w, hh] = size2(), x = ((e.clientX - r.left) / r.width) * (P.w + 24) - 12, y = ((e.clientY - r.top) / r.height) * (P.h + 24) - 12; want2 = null; cancelAnimationFrame(anim2); V.x = x - w / V.k / 2; V.y = y - hh / V.k / 2; draw2(); };
    m.addEventListener('pointerdown', (e) => { m.setPointerCapture(e.pointerId); go(e); }); m.addEventListener('pointermove', (e) => { if (e.buttons) go(e); });
  }
  host2.append(mini, h('div', { class: 'strip' }, h('div', { 'aria-hidden': 'true' }, h('span', { html: `<svg width="28" height="12" viewBox="-14 -6 28 12"><path d="${A.breakLine(0, 0, 1)}" stroke="var(--ink-2)" stroke-width="1.5" fill="none" stroke-linejoin="round"/></svg>no support drawn` }), Object.entries(A.ROLE).map(([k, v]) => h('span', { html: A.glyphSVG(k, 'none', 17) + A.esc(v.name) })), Object.entries(A.EDGE).map(([k, v]) => h('span', { html: `<svg width="34" height="10" viewBox="0 0 34 10"><path d="M1 5H33" stroke="var(--ink-2)" stroke-width="${k === 'analogy' ? 2.2 : 1.7}"${v.dash ? ` stroke-dasharray="${v.dash}"` : ''} stroke-linecap="${k === 'analogy' ? 'round' : 'butt'}"/></svg>` + A.esc(v.name) })))));
  const frame2 = (b, pad, max) => { const [w, h0] = size2(), t = top2(), hh = h0 - t, k = Math.min((w - 2 * pad) / b[2], (hh - 2 * pad) / b[3], max || 9); return { k, x: b[0] + b[2] / 2 - w / 2 / k, y: b[1] + b[3] / 2 - (t + hh / 2) / k }; };
  let anim2;
  function to2(t) {
    cancelAnimationFrame(anim2);
    if (!(t.k > 0)) return;
    if (A.reduced()) { Object.assign(V, t); return draw2(); }
    const s = { ...V }, t0 = performance.now();
    const step = (n) => { const u = Math.min(1, (n - t0) / 340), e = 1 - Math.pow(1 - u, 3); for (const c of 'xyk') V[c] = s[c] + (t[c] - s[c]) * e; draw2(); if (u < 1) anim2 = requestAnimationFrame(step); };
    anim2 = requestAnimationFrame(step);
  }
  /* the page opens at a size that can be read: no word under 11 pixels, with the verdict near the top and the names of the levels at the left */
  const start2 = () => { const a = all2(), k = Math.max(a.k, 11.2 / 10.4), [w] = size2(); return k === a.k ? a : { k, x: Math.min(-8, P.w - w / k), y: Math.max(-8, L.boxes.Q[1] - 130 / k) }; };
  let want2 = q.get('panes') || location.hash ? null : start2; // what the plate is framing now, so a change of pane size can frame it again
  const all2 = () => frame2([-6, -6, P.w + 12, P.h + 12], 10);
  const visible2 = () => { const [w, hh] = size2(); return w > 60 && hh > 60; };
  new ResizeObserver(() => { if (!visible2()) return; cancelAnimationFrame(anim2); Object.assign(V, want2 ? want2() : all2()); draw2(); }).observe(host2);
  {
    const pt = new Map();
    let moved = 0, lp = null;
    svg.addEventListener('wheel', (e) => {
      e.preventDefault();
      cancelAnimationFrame(anim2);
      const r = host2.getBoundingClientRect(), f = Math.exp(-e.deltaY * (e.deltaMode ? 18 : 1) * (e.ctrlKey ? 3 : 1) * 0.0016), k = Math.min(6, Math.max(0.18, V.k * f)), px = (e.clientX - r.left) / V.k + V.x, py = (e.clientY - r.top) / V.k + V.y;
      V.x = px - (px - V.x) * (V.k / k); V.y = py - (py - V.y) * (V.k / k); V.k = k;
      draw2();
    }, { passive: false });
    svg.addEventListener('pointerdown', (e) => { pt.set(e.pointerId, [e.clientX, e.clientY]); moved = 0; lp = null; cancelAnimationFrame(anim2); });
    svg.addEventListener('pointermove', (e) => {
      if (!pt.has(e.pointerId)) return hover2(e);
      const a = pt.get(e.pointerId), dx = e.clientX - a[0], dy = e.clientY - a[1];
      moved += Math.abs(dx) + Math.abs(dy);
      if (moved > 4 && !svg.hasPointerCapture(e.pointerId)) svg.setPointerCapture(e.pointerId);
      pt.set(e.pointerId, [e.clientX, e.clientY]);
      if (pt.size === 1) { V.x -= dx / V.k; V.y -= dy / V.k; draw2(); } else { const [u, v] = [...pt.values()], l = Math.hypot(u[0] - v[0], u[1] - v[1]); if (lp) { V.k *= l / lp; draw2(); } lp = l; }
    });
    const up = (e) => { if (!pt.delete(e.pointerId)) return; if (moved < 5 && e.type === 'pointerup') click2(e); };
    svg.addEventListener('pointerup', up);
    svg.addEventListener('pointercancel', up);
    svg.addEventListener('pointerleave', () => hover(null));
  }
  svg.querySelectorAll('[data-n]').forEach((g) => (G[g.dataset.n] = g));
  const W2 = [...svg.querySelectorAll('[data-e]')];
  const what = (e) => { const g = e.target.closest && e.target.closest('[data-n],[data-e]'); return g ? (g.dataset.n ? { n: g.dataset.n } : { e: +g.dataset.e }) : null; };
  const hover2 = (e) => hover(what(e), e.clientX, e.clientY);
  const click2 = (e) => { const t = what(e); if (!t) select(null); else if (t.n) select(t.n); else openEdge(t.e); };
  svg.addEventListener('focusin', (e) => { const g = e.target.closest('[data-n]'); if (g && g.matches(':focus-visible')) { hover({ n: g.dataset.n }); A.say(describe(by.get(g.dataset.n))); } });
  svg.addEventListener('focusout', () => hover(null));
  svg.addEventListener('keydown', (e) => {
    const g = e.target.closest('[data-n]');
    if (!g) return;
    if (e.key === 'Enter' || e.key === ' ') { e.preventDefault(); select(g.dataset.n); return; }
    const d = { ArrowLeft: [-1, 0], ArrowRight: [1, 0], ArrowUp: [0, -1], ArrowDown: [0, 1] }[e.key];
    if (!d) return;
    e.preventDefault();
    const c = (id) => { const b = L.boxes[id]; return [b[0] + b[2] / 2, b[1] + b[3] / 2]; }, o = c(g.dataset.n);
    let best = null, bd = 1e9;
    for (const n of nodes) {
      if (n.id === g.dataset.n || !shown(n)) continue;
      const p = c(n.id), a = (p[0] - o[0]) * d[0] + (p[1] - o[1]) * d[1], b = Math.abs((p[0] - o[0]) * d[1]) + Math.abs((p[1] - o[1]) * d[0]);
      if (a > 8 && a + b * 2.2 < bd) { bd = a + b * 2.2; best = n.id; }
    }
    if (best) G[best].focus();
  });

  /* ---------------------------------------------------------------- the 3D scene, in the units of the plate */
  let T3 = null;
  const host3 = A.$('#stage3');
  function build3() {
    const K = window.Kit, T = K.THREE, stage = new K.Stage(host3, { label: 'Claim graph in 3D. The plate beside it holds the same claims as text. Arrow keys turn, shift and arrow keys move, plus and minus zoom, zero shows all, one to four choose a direction.', shadows: false });
    const STILL = !!q.get('still'), HERO = !!q.get('hero'), X = (x) => x - L.w / 2, Y = (y) => L.h / 2 - y, mid = (layers.length - 1) / 2, lay = (n) => layers.indexOf(n.round) - mid, GAP = 300;
    const cards = nodes.filter((n) => !BEAM(n.id)), BODY = (n) => (n.status === 'supplied' ? 'dashed' : n.status === 'open' ? 'broken' : 'solid'), FLAT = (n) => BODY(n) !== 'solid';
    const mats = {}, crowds = [], pick = new K.Picker(stage);
    const M = (name, o) => mats[name] || (mats[name] = K.solids.dimmable(stage, o));
    const crowd = (list, geo, mat, place, shade) => { if (!list.length) return null; const c = new K.solids.Crowd(stage, geo, mat, list.length); c.list = list; c.place = place; c.mesh.castShadow = shade !== false; crowds.push(c); return c; };
    const center = (n) => { const b = L.boxes[n.id]; return [X(b[0] + b[2] / 2), Y(b[1] + b[3] / 2)]; };
    /* bodies: one claim, one card of one size; a claim about all four is a bar. Supplied claims have only a dashed frame, open ones only a broken one */
    const groups = new Map(), shades = [];
    for (const n of cards) { const b = L.boxes[n.id], k = BODY(n) + b[2] + 'x' + b[3]; if (!groups.has(k)) groups.set(k, { body: BODY(n), w: b[2], h: b[3], list: [] }); groups.get(k).list.push(n); }
    for (const { body, w, h: hh, list } of groups.values()) {
      const at = (n) => [...center(n), 0, 1], ids = list.map((n) => ({ n: n.id }));
      if (body === 'solid') {
        pick.add(crowd(list, K.solids.card(w, hh, 5, 8), M('card', { roughness: 0.72, emissive: 0xffffff }), at).mesh, ids);
        crowd(list, K.solids.outline(w + 1.4, hh + 1.4, 8.5, 1.5, { on: 6, off: 0 }), M('edge', { roughness: 0.8 }), (n) => [...center(n), 0.6, 1], false);
        const sh = K.solids.softShadow(w, hh, 9, 9, 0.3), c = crowd(list, sh.geometry, sh.material, (n) => [center(n)[0] + 2, center(n)[1] - 5, -7.5, 1], false);
        c.mesh.renderOrder = 3;
        shades.push(c);
      } else {
        crowd(list, K.solids.outline(w, hh, 8, 1.7, body === 'dashed' ? { on: 5, off: 3.4 } : { gap: 32 }), M(body, { roughness: 0.6 }), at);
        /* no body, so this unseen plane makes them easy to hit with the pointer */
        pick.add(crowd(list, K.solids.part(new T.PlaneGeometry(w, hh), 0), M('pad', { depthWrite: false, colorWrite: false }), at, false).mesh, ids);
      }
    }
    /* from far away the words are too small to read. Then they give way, and the glyph of the role fills the card. near runs from 0, far, to 1, near: one number for all cards, so no card looks more important than another */
    let near = 1, fill = 28;
    const seen = { row: 1, col: 0, level: 1, roof: 0, long: 1 };
    const WIDE = (n) => n.obligation === 'all', big = (n) => (WIDE(n) ? 16 : fill), r = (n) => big(n) + (8.4 - big(n)) * near, gx = (n) => { const b = L.boxes[n.id], a = X(b[0] + 21); return WIDE(n) ? a : center(n)[0] + (a - center(n)[0]) * near; }, glyphs = [];
    for (const role of Object.keys(A.ROLE)) { const c = crowd(cards.filter((n) => n.status === role), K.solids.GLYPH[role](), M(role, {}), (n) => [gx(n), center(n)[1], FLAT(n) ? 0 : r(n) * 1.07, r(n)]); if (c) glyphs.push(c); }
    for (const ev of ['full', 'part']) crowd(cards.filter((n) => n.recheck === ev), K.solids.GLYPH[ev](), M('ring-' + ev, {}), (n) => [gx(n), center(n)[1], FLAT(n) ? 0 : r(n) * 0.95, r(n)]);

    /* revision triangles at the corner of every claim that a later edition changed */
    const revised = cards.filter((n) => n.changes), corner = (n) => { const b = L.boxes[n.id]; return [X(b[0] + b[2] - 11), Y(n.obligation === 'all' ? b[1] + b[3] / 2 : b[1] + 12.5)]; };
    crowd(revised, K.solids.GLYPH.revision(), M('revision', { roughness: 0.6 }), (n) => [...corner(n), FLAT(n) ? 0 : 1.5, 7.2 * near], false);

    /* a break line at the foot of each claim under which the graph draws nothing that it rests on */
    {
      const Z = [[-12, 0], [-5, 0], [-2.6, 4.4], [2.6, -4.4], [5, 0], [12, 0]], t = 1, quads = Z.slice(1).map((p, i) => { const q = Z[i], l = Math.hypot(p[0] - q[0], p[1] - q[1]), nx = (-(p[1] - q[1]) / l) * t, ny = ((p[0] - q[0]) / l) * t, e = t * 0.7, ex = ((p[0] - q[0]) / l) * e, ey = ((p[1] - q[1]) / l) * e; return new T.Shape([[q[0] - ex + nx, q[1] - ey + ny], [q[0] - ex - nx, q[1] - ey - ny], [p[0] + ex - nx, p[1] + ey - ny], [p[0] + ex + nx, p[1] + ey + ny]].map((v) => new T.Vector2(...v))); });
      crowd(cards.filter((n) => n.terms != null), K.solids.part(new T.ExtrudeGeometry(quads, { depth: 1.4, bevelEnabled: false }), 0), M('break', { roughness: 0.6 }), (n) => { const b = L.boxes[n.id]; return [center(n)[0], Y(b[1] + b[3]), 2.6, 1 + 2 * (1 - near)]; }, false);
    }

    /* beams: a box whose edges are drawn in the fragment shader. The open one is only its edges, with a gap */
    const beams = [], hits = [], Qb = L.boxes['Q'], Jb = L.boxes['Q-join'];
    const beamMat = (open) => {
      const m = new T.MeshStandardMaterial({ roughness: 0.6, side: open ? T.DoubleSide : T.FrontSide });
      const u = (m.userData.u = { half: { value: new T.Vector3(1, 1, 1) }, edge: { value: new T.Color() }, cut: { value: new T.Vector2(1e9, 0) }, uA: { value: 1 }, uBg: { value: new T.Color() }, th: { value: open ? 3.1 : 2.1 }, hollow: { value: 0 } });
      m.onBeforeCompile = (s) => {
        Object.assign(s.uniforms, u);
        s.vertexShader = s.vertexShader.replace('#include <common>', '#include <common>\nvarying vec3 vL;uniform vec3 half_;').replace('#include <begin_vertex>', 'vec3 transformed=position;transformed.z+=sign(position.z)*(half_.z-10.);vL=transformed;');
        s.fragmentShader = s.fragmentShader.replace('#include <common>', '#include <common>\nvarying vec3 vL;uniform vec3 half_,edge,uBg;uniform vec2 cut;uniform float uA,th,hollow;')
          .replace('#include <color_fragment>', `vec3 w_=max(fwidth(vL),vec3(1e-3)),t_=half_-max(vec3(th),w_*1.25),k_=smoothstep(t_-w_*.5,t_+w_*.5,abs(vL));float ed=clamp(max(k_.x*k_.y,max(k_.y*k_.z,k_.z*k_.x)),0.,1.);${open ? 'if(ed<.5||(vL.y>0.&&abs(vL.x-cut.x)<cut.y))discard;' : 'if(hollow>.5&&ed<.5)discard;'}diffuseColor.rgb=mix(diffuseColor.rgb,edge,ed);`)
          .replace('#include <dithering_fragment>', 'gl_FragColor.rgb=mix(uBg,gl_FragColor.rgb,uA);');
        s.uniforms.half_ = u.half;
      };
      stage.before.push(() => u.uBg.value.copy(stage.bg).convertLinearToSRGB());
      return m;
    };
    const addBeam = (id, x0, x1, b, open, part) => {
      const w = x1 - x0, m = new T.Mesh(K.solids.roundedBox(w, b[3], 20, open ? 1 : 5), beamMat(open)), hit = new T.Mesh(new T.BoxGeometry(w, b[3], 1), new T.MeshBasicMaterial());
      m.position.set(X((x0 + x1) / 2), Y(b[1] + b[3] / 2), 0);
      m.castShadow = true;
      m.frustumCulled = false;
      m.userData = { id, w, h: b[3], part };
      hit.position.copy(m.position);
      pick.add(hit, { n: id });
      stage.scene.add(m);
      beams.push(m);
      hits.push(hit);
      return m;
    };
    for (const o of ['O1', 'O2', 'O3', 'O4']) addBeam('Q', Math.max(Qb[0], L.bays[o][0]) + 2.5, Math.min(Qb[0] + Qb[2], L.bays[o][1]) - 2.5, Qb, false, o);
    const jb = addBeam('Q-join', Jb[0], Jb[0] + Jb[2], Jb, true);
    jb.material.userData.u.cut.value.set(0, 46); // the gap of the open question, in the middle of its top edge, as on the plate

    /* wires stay on their own sheet, and go through to an older sheet just before they arrive */
    const DASH = (k) => { if (!A.EDGE[k].dash) return [0, 0, 0, 0]; let [a, b] = A.EDGE[k].dash.split(' ').map(Number); if (a < 1) { a += 2.2; b -= 2.2; } return [a, b, a, b]; };
    const wires = new K.Wires(stage, edges.map((e, i) => {
      const la = BEAM(e.source) ? 0 : lay(by.get(e.source)), lb = BEAM(e.target) ? la : lay(by.get(e.target)), pts = L.paths[i].map(([x, y]) => [X(x), Y(y), la]);
      if (Math.abs(la - lb) > 1e-6) {
        const z = pts.pop(), y = pts[pts.length - 1], l = Math.hypot(z[0] - y[0], z[1] - y[1]), t = Math.max(0.12, 1 - 15 / l), m = [y[0] + (z[0] - y[0]) * t, y[1] + (z[1] - y[1]) * t];
        pts.push([...m, la], [...m, lb], [z[0], z[1], lb]);
      }
      return { points: pts, kind: e.kind, dash: DASH(e.kind), radius: e.kind === 'analogy' ? 1.2 : 1 };
    }), { radius: 1, round: 7, end: 5.2 });
    const grow = { value: 1 };
    for (const q of [wires.mesh, wires.faint]) { const f = q.material.onBeforeCompile; q.material.onBeforeCompile = (s) => { f(s); s.uniforms.uGrow = grow; s.vertexShader = s.vertexShader.replace('uniform float uGap;', 'uniform float uGap,uGrow;').replace('vec3 transformed=vec3(position.xy,position.z+axis.z*uGap);', 'vec3 transformed=vec3(axis.xy+(position.xy-axis.xy)*uGrow,position.z*uGrow+axis.z*uGap);'); }; }
    const wp = pick.add(wires.mesh, edges.map((e, i) => ({ e: i })), 4.5);
    wp.material.vertexShader = wp.material.vertexShader.replace('p.xyz=axis+(position-axis)*grow;', 'p.xyz=vec3(axis.xy+(position.xy-axis.xy)*grow,position.z*grow+axis.z*uGap);').replace('uniform float base,grow;', 'uniform float base,grow,uGap;');
    wp.material.uniforms.uGap = wires.uniforms.uGap;

    /* text: on the cards, on the beams, on the sheets */
    const lab = new K.Labels(stage, D.msdf, 512), text = {}, beamText = [], nearText = [], farText = [], roofText = [];
    for (const n of cards) { const b = L.boxes[n.id], fs = n.obligation === 'all' ? 12.6 : 12.2; text[n.id] = lab.add({ lines: lab.wrap(n.short || n.label, (b[2] - (n.changes ? 62 : 50)) / fs, 3), at: [X(b[0] + 42), center(n)[1], 0], size: fs, world: true, line: 1.2, token: 'ink' }); }
    const mark = {};
    for (const n of revised) mark[n.id] = lab.add({ text: String(n.changes), at: [corner(n)[0], corner(n)[1] - 1.1, 0], size: 7.4, world: true, align: 'center', token: 'ink-2' });
    for (const m of beams) {
      const u = m.userData, bx = m.position.x - u.w / 2, y = m.position.y;
      if (u.id === 'Q') { nearText.push(lab.add({ text: `${u.part} ${A.OBL[u.part].name}`, at: [bx + 15, y + 9, 0], size: 20, world: true, token: 'ink' }), lab.add({ text: `not forced: ${carriers[u.part].rests.length} countermodels`, at: [bx + 15, y - 14, 0], size: 12.5, world: true, token: 'ink-2' })); for (const long of [true, false]) { const t = u.part + (long ? ' ' + A.OBL[u.part].name : ''); farText.push(Object.assign(lab.add({ text: t, at: [bx + 22, y, 0], size: 20, min: 13, world: true, token: 'ink' }), { long, room: u.w - 30 })); roofText.push(Object.assign(lab.add({ lines: long ? [t, 'not forced'] : [t], at: [bx + 8, y + u.h / 2 + 40, 0], size: 20, min: 13, world: true, valign: 'bottom', right: [1, 0, 0], up: [0, 0, -1], token: 'ink' }), { long, room: u.w - 10 })); } }
      else for (const long of [true, false]) { const t = long ? 'Open: do minimal supplies for the four join into one contract?' : 'Open: do they join?'; if (long) nearText.push(lab.add({ text: t, at: [m.position.x, y, 0], size: 23, world: true, align: 'center', token: 'ink' })); farText.push(Object.assign(lab.add({ text: t, at: [m.position.x, y + u.h / 2 + 10, 0], size: 23, min: 13.5, world: true, align: 'center', valign: 'bottom', token: 'ink' }), { long, room: u.w * 0.7 })); }
    }
    const tag = new K.Labels(stage, D.msdf, 4);
    function name3() {
      tag.clear();
      const n = S.sel && by.get(S.sel);
      if (n && !BEAM(n.id)) { const t = tag.add({ lines: tag.wrap(n.short || n.label, 17, 3), at: [center(n)[0], center(n)[1], lay(n) * GAP * S.open + 2], off: [0, 0], size: 13, align: 'center', valign: 'bottom', pill: true, token: 'ink' }); t.color.set(A.css('--ink')); t.off = [0, 42 * stage.rig.pxPerUnit + 8]; t.alpha = near < 0.5 ? 1 : 0; }
      tag.touch();
    }
    const sheets = layers.map((id, i) => {
      const g = new T.Group(), w = L.w + 60, hh = L.h + 66;
      /* a sheet is only its edge on the ground: a veil or a frame in front of a claim would cost more than it tells. Its cross-outs hang on it, so they move with it */
      const xo = new T.Mesh(new T.BufferGeometry(), new T.MeshBasicMaterial({ side: T.DoubleSide }));
      xo.position.z = 7; xo.frustumCulled = false; xo.visible = false;
      const ln = new T.Line(new T.BufferGeometry().setFromPoints([[-1, -1], [1, -1]].map(([a, b]) => new T.Vector3((a * w) / 2, (b * hh) / 2, -9))), new T.LineBasicMaterial({ transparent: true }));
      g.add(xo, ln);
      stage.scene.add(g);
      const k = cards.filter((n) => n.round === id).length;
      return { g, xo, ln, i, id, t: lab.add({ text: `${A.roundName(id).replace(/ round/, '')}: ${k}`, at: [-w / 2, -hh / 2, 0], off: [-9, 0], size: 12.5, align: 'right', token: 'ink-2' }), v: lab.add({ lines: [A.roundName(id).replace(/ round/, ''), String(k)], at: [-w / 2, -hh / 2, 0], off: [0, -19], size: 12, align: 'center', token: 'ink-2' }) };
    });

    /* the floors of the building: one line along the left and the back for each support level, never in front of a claim, and its name at the corner */
    const floors = [];
    L.rowkind.forEach((k, i) => { if (k[0] !== 'cards') return; const z = floors[floors.length - 1]; if (z && z.k === k[1] && z.l === k[2]) z.b = L.rows[i][1]; else floors.push({ k: k[1], l: k[2], a: L.rows[i][0], b: L.rows[i][1] }); });
    const slab = new T.LineBasicMaterial({ transparent: true, opacity: 0.9 });
    for (const z of floors) {
      const y = Y(z.b + 13), a = -L.w / 2, b = L.w / 2;
      z.line = new T.Line(new T.BufferGeometry().setFromPoints([[a, 1], [a, -1], [b, -1]].map(([x, q]) => new T.Vector3(x, y, q))), slab);
      stage.scene.add(z.line);
      const [t1, t2] = A.LEVEL_SAY(z.k, z.l);
      z.far = lab.add({ text: t1, at: [a, Y((z.a + z.b) / 2), 0], off: [-9, 0], size: 12.5, align: 'right', token: 'ink' });
      z.t = [lab.add({ text: t1, at: [a, Y(z.a + 7), 0], size: 15, world: true, token: 'ink' }), lab.add({ lines: lab.wrap(t2, (L.margin - 16) / 10.8, 5), at: [a, Y(z.a + 19), 0], size: 10.8, world: true, valign: 'top', token: 'ink-2' })];
    }

    /* the answer of the whole storey, at the left end of the four beams */
    const answer = lab.add({ text: 'Not forced', at: [-L.w / 2, Y(Qb[1] + Qb[3] / 2), 0], off: [-9, 0], size: 12.5, align: 'right', token: 'ink' });
    /* which names can be read from here: words when near, names when far, each round where the sheets stand apart, each level unless one looks from above */
    function say() {
      const far = Math.max(0, 1 - near * 2);
      for (const t of nearText) t.alpha = Math.max(0, near * 2 - 1);
      for (const t of farText) t.alpha = t.long === !!seen.long ? far * seen.level : 0;
      for (const t of roofText) t.alpha = t.long === !!seen.long ? seen.roof : 0;
      for (const f of floors) { f.far.alpha = (f.b - f.a) * stage.rig.pxPerUnit > (HERO ? 32 : 15) ? far * seen.level : 0; for (const t of f.t) t.alpha = Math.max(0, near * 2 - 1) * seen.level; }
      answer.alpha = far * seen.level;
      for (const t of sheets) { const on = Math.min(1, gap * 4); t.t.alpha = on * seen.row; t.v.alpha = on * seen.col; }
      for (const m of beams) if (m.userData.id === 'Q') m.material.userData.u.hollow.value = seen.roof > 0.5 ? 1 : 0;
      lab.touch();
    }
    let gap = -1;
    function spread(z, force) {
      if (!force && Math.abs(z - gap) < 1e-4) return;
      gap = z;
      const Z = (n) => lay(n) * GAP * z, half = mid * GAP * z + 26;
      wires.uniforms.uGap.value = Math.max(GAP * z, 0.001);
      for (const c of crowds) c.list.forEach((n, i) => { const [x, y, dz, s] = c.place(n); c.put(i, x, y, Z(n) + dz, s); });
      for (const n of cards) text[n.id].at.z = Z(n) + 2.2;
      for (const n of revised) mark[n.id].at.z = Z(n) + 3;
      beams.forEach((m, i) => { m.material.userData.u.half.value.set(m.userData.w / 2, m.userData.h / 2, half); hits[i].scale.z = half * 2; });
      for (const t of [...beamText, ...nearText, ...farText]) t.at.z = half + 1;
      for (const f of floors) { f.line.scale.z = half; for (const t of [...f.t, f.far]) t.at.z = -half; }
      answer.at.z = -half; for (const t of roofText) t.at.z = -half - 14;
      const on = Math.min(1, z * 4);
      for (const s of sheets) { const zz = (s.i - mid) * GAP * z; s.g.position.z = zz; s.t.at.z = s.v.at.z = zz - 8; s.ln.material.opacity = on * 0.9; }
      say();
      stage.radius = Math.hypot(L.w, L.h, GAP * 2 * z) / 2 + 80;
      lab.touch();
    }
    /* how large one unit of the plate is on the screen, in pixels. At 0.58 a word is seven pixels high: from there on the cards show their words. A little slack keeps them from flickering */
    let want = 1;
    stage.ticks.push((dt) => {
      const u = stage.rig.pxPerUnit, fl = Math.round(Math.min(40, Math.max(28, 6 / u)));
      want = u > 0.58 ? 1 : u < 0.52 ? 0 : want; grow.value = Math.max(1, 0.85 / u);
      const d = want - near, k = stage.reduced || gap < 0 || Math.abs(d) < 0.01 ? want : near + d * (1 - Math.exp(-dt * 11));
      if (k !== near || fl !== fill) { near = k; fill = fl; spread(gap < 0 ? S.open : gap, true); light3(); }
      const R = stage.rig, step = GAP * S.open * u, ramp = (v, lo, hi) => Math.min(1, Math.max(0, (v - lo) / (hi - lo))), v = { row: STILL ? 0 : ramp(step * Math.abs(R.up.z), 4.5, 5.5), col: ramp(step * Math.abs(R.right.z), 84, 96) * (1 - ramp(step * Math.abs(R.up.z), 3, 5)), level: ramp(R.up.y, 0.35, 0.6), roof: ramp(-R.up.z, 0.72, 0.9), long: (STILL && !HERO) || farText.every((t) => !t.long || t.w * Math.max(t.min, t.size * u) < t.room * u * Math.max(0.5, Math.abs(R.right.x))) ? 1 : 0 };
      if (Object.keys(v).some((k) => Math.abs(v[k] - seen[k]) > 0.01)) { Object.assign(seen, v); say(); }
      return near !== want;
    });
    stage.ticks.push((dt) => { const d = S.open - gap; if (Math.abs(d) < 0.002) { spread(S.open); return false; } spread(stage.reduced ? S.open : gap + d * (1 - Math.exp(-dt * 8))); return !stage.reduced; });

    const box = (m) => { const v = stage.view, h = mid * GAP * S.open; return new T.Box3(new T.Vector3(-L.w / 2 - 30 - (v === 'side' ? 0 : m), -L.h / 2 - 96, -h - 30 - (v === 'side' ? m : v === 'top' ? 160 : 0)), new T.Vector3(L.w / 2 + 30, L.h / 2 + 50, h + 30)); };
    /* the smallest view that holds the building and the names at its left, which keep their size on the screen */
    const framed = (d, pad) => { const f = stage.rig.frame(box(0), d, pad); return stage.rig.frame(box((120 * f.span) / stage.h), d, pad); };
    const DIR = { angle: { yaw: -0.5, pitch: 0.15, persp: 0.8 }, front: { yaw: 0, pitch: 0, persp: 0 }, side: { yaw: -Math.PI / 2, pitch: 0, persp: 0 }, top: { yaw: 0, pitch: Math.PI / 2, persp: 0 } };
    const look = (v, now) => { stage.view = v; stage.rig.go(framed(DIR[v], 1.03), now); };
    stage.rig.home = () => framed(DIR[stage.view || 'angle'], 1.03);

    function paint() {
      const c = (n) => A.css('--' + n), dark = A.theme() === 'dark', paper = dark ? '#414141' : '#ffffff';
      stage.theme(dark, c('page'));
      const set = (m, a, b) => { m.userData.u.c0.value.set(a); m.userData.u.c1.value.set(b || a); };
      set(mats.card, paper); mats.card.emissiveIntensity = dark ? 0.012 : 0.16; set(mats.edge, c('line-2')); set(mats.dashed, c('supplied')); if (mats.broken) set(mats.broken, c('open')); set(mats.pad, paper); slab.color.set(c('line-2'));
      for (const k of Object.keys(A.ROLE)) if (mats[k]) set(mats[k], c(k), k === 'derived' ? c('supplied') : c(k));
      for (const k of ['full', 'part']) set(mats['ring-' + k], c('ink'));
      set(mats.revision, c('ink-2')); set(mats.break, c('ink-2'));
      for (const m of beams) { m.material.color.set(paper); m.material.userData.u.edge.value.set(m.userData.id === 'Q' ? c('countermodel') : c('open')); }
      for (const t of lab.items) t.color.set(c(t.token));
      for (const s of sheets) { s.xo.material.color.set(c('ink-3')); s.ln.material.color.set(c('line-2')); }
      for (const k of shades) k.mesh.material.uniforms.k.value = dark ? 0.75 : 0.26;
      stage.aim(new T.Vector3(-0.55, 0.9, 1.3), L.w * 0.62);
      spread(gap < 0 ? S.open : gap, true);
      light3();
    }
    /* two bars across each claim that loses its support, and across the premise that was withdrawn */
    function crosses() {
      const fall = S.cut ? fallen(S.cut) : null;
      for (const s of sheets) {
        const pos = [], bar = (x0, y0, x1, y1, r) => { const l = Math.hypot(x1 - x0, y1 - y0), nx = (-(y1 - y0) / l) * r, ny = ((x1 - x0) / l) * r; pos.push(x0 + nx, y0 + ny, 0, x1 + nx, y1 + ny, 0, x1 - nx, y1 - ny, 0, x0 + nx, y0 + ny, 0, x1 - nx, y1 - ny, 0, x0 - nx, y0 - ny, 0); };
        if (fall) for (const n of cards) if (n.round === s.id && (fall.has(n.id) || n.id === S.cut)) { const b = L.boxes[n.id], r = n.id === S.cut ? 2.4 : 1.2; bar(X(b[0] + 4), Y(b[1] + 4), X(b[0] + b[2] - 4), Y(b[1] + b[3] - 4), r); bar(X(b[0] + b[2] - 4), Y(b[1] + 4), X(b[0] + 4), Y(b[1] + b[3] - 4), r); }
        s.xo.visible = pos.length > 0; if (pos.length) s.xo.geometry.setAttribute('position', new T.Float32BufferAttribute(pos, 3));
      }
    }
    function light3() {
      crosses(); name3();
      const c = (n) => A.css('--' + n), ink = c('ink'), ink2 = c('ink-2'), lit = S.lit, fall = S.cut ? fallen(S.cut) : null;
      const al = (id) => (!shown(by.get(id)) ? 0.05 : S.cut ? (id === S.cut || fall.has(id) ? 0.45 : 1) : lit ? (lit.N.has(id) ? 1 : 0.12) : 1);
      for (const k of crowds) k.list.forEach((n, i) => k.fade(i, al(n.id)));
      const words = Math.max(0, near * 2 - 1), word = (id) => (al(id) < 0.2 ? 0 : al(id)) * words; // a faded card has no words: close to the eye they would be huge
      for (const n of cards) text[n.id].alpha = word(n.id);
      for (const n of revised) mark[n.id].alpha = word(n.id);
      beams.forEach((m) => { m.material.userData.u.uA.value = lit && !lit.N.has(m.userData.id) ? 0.3 : 1; });
      edges.forEach((e, i) => {
        const on = shown(by.get(e.source)) && shown(by.get(e.target)), lost = S.cut && e.kind === 'rests' && (e.source === S.cut || fall.has(e.source)), hot = S.hover && (S.hover.e === i || S.hover.n === e.source || S.hover.n === e.target);
        wires.set(i, hot || (lit && lit.W.has(i)) ? ink : ink2, !on ? 0.05 : lost ? 0.1 : lit ? (lit.W.has(i) ? 1 : 0.06) : 1);
      });
      lab.touch();
    }
    let busy = false;
    stage.canvas.addEventListener('pointermove', (e) => {
      if (stage.rig.dragging) { A.tip.hide(); return; }
      if (busy) return;
      busy = true;
      requestAnimationFrame(() => { busy = false; const b = stage.canvas.getBoundingClientRect(), t = pick.at(e.clientX - b.left, e.clientY - b.top); stage.canvas.style.cursor = t ? 'pointer' : 'grab'; hover(t, e.clientX, e.clientY); });
    });
    stage.canvas.addEventListener('pointerleave', () => hover(null));
    stage.onclick = (x, y) => { const t = pick.at(x, y); if (!t) select(null); else if (t.n) select(t.n); else openEdge(t.e); };
    stage.onresize = () => { if (T3 && T3.want) T3.see(T3.want); else if (stage.view) stage.rig.go(stage.rig.home(), true); };
    look(q.get('view') || 'angle', true);
    addEventListener('atlas-theme', paint);
    paint();
    if (STILL) { /* for the home page's still image: larger names, because it is shown smaller. The names of the rounds are metadata and stay out */
      for (const e of host3.querySelectorAll('.hint')) e.hidden = true;
      for (const t of lab.items) { const k = HERO ? 2 : 1.4; if (!t.world) { t.size *= k; t.off = t.off.map((v) => v * k); } else if (t.min) t.min *= HERO ? 2.1 : 1.2; }
      (stage.onresize = () => { const f = stage.rig.frame(box(HERO ? 560 : 90), { yaw: -0.44, pitch: 0.15, persp: 1 }, 1); stage.rig.go(HERO ? f : { ...f, span: f.span * 0.9, y: f.y + L.h * 0.055 }, true); })();
    }
    const see = (ids) => {
      const b = new T.Box3();
      for (const id of ids) { if (BEAM(id)) continue; const x = L.boxes[id], z = lay(by.get(id)) * GAP * S.open; b.expandByPoint(new T.Vector3(X(x[0]), Y(x[1]), z)); b.expandByPoint(new T.Vector3(X(x[0] + x[2]), Y(x[1] + x[3]), z)); }
      if (b.isEmpty()) return look(stage.view || 'angle');
      b.expandByScalar(40);
      const g = stage.rig.goal, f = stage.rig.frame(b, { yaw: g.yaw, pitch: g.pitch, persp: g.persp }, 1.2);
      f.span = Math.max(f.span, 420);
      stage.rig.go(f);
    };
    /* where a point of a claim's card is on the screen, and which claims lie on the front sheet (used by the page probe) */
    const where3 = (id, u, v) => { const b = L.boxes[id], p = stage.project(new T.Vector3(X(b[0] + b[2] * u), Y(b[1] + b[3] * v), lay(by.get(id)) * GAP * S.open)), c = stage.canvas.getBoundingClientRect(); return [c.left + p[0], c.top + p[1]]; };
    /* the names that can be seen now, each with its box on the screen and its size in pixels; and how many cards show words, and how small (used by the page probe) */
    const named = () => {
      const out = [], put = (kind, t, ax, ay) => { if (t.alpha < 0.05) return; const p = stage.project(t.at), one = t.world ? Math.hypot(...stage.project(t.at.clone().add(new T.Vector3(...t.up))).slice(0, 2).map((v, i) => v - p[i])) : 1, wide = t.world ? Math.hypot(...stage.project(t.at.clone().add(new T.Vector3(...t.right))).slice(0, 2).map((v, i) => v - p[i])) : 1, size = t.world ? Math.max(t.size, (t.min || 0) / stage.rig.pxPerUnit) : t.size, w = t.w * size * wide, hh = t.h * size * one, x = p[0] + t.off[0] - ax * w, y = p[1] - t.off[1] - ay * hh; out.push([kind, size * one, x, y, x + w, y + hh]); };
      for (const s of sheets) { put('round', s.t, 1, 0.5); put('round', s.v, 0.5, 0.5); }
      for (const f of floors) put('level', f.far, 1, 0.5);
      put('answer', answer, 1, 0.5);
      for (const t of farText) put('beam', t, t.room > 1500 ? 0.5 : 0, t.room > 1500 ? 1 : 0.5);
      for (const t of roofText) put('roof', t, 0, 1);
      const words = cards.map((n) => text[n.id]).filter((t) => t.alpha > 0.05);
      return { out, words: [words.length, words.length ? 12.2 * stage.rig.pxPerUnit : 0], size: [stage.w, stage.h] };
    };
    return { stage, look, light3, see, pick, named, where: where3, front: cards.filter((n) => n.round === layers[layers.length - 1]).map((n) => n.id), count: () => ({ cards: [...groups.values()].reduce((s, g) => s + g.list.length, 0) + new Set(beams.map((m) => m.userData.id)).size, wires: wires.count, glyphs: glyphs.reduce((s, k) => s + k.mesh.count, 0), revised: revised.length, breaks: crowds.filter((k) => k.mesh.material === mats.break).reduce((s, k) => s + k.mesh.count, 0) }) };
  }

  /* ---------------------------------------------------------------- one state, both drawings */
  const describe = (n) => `${n.short || n.label}. ${A.ROLE[n.status].name}. ${A.EVID[n.recheck].name}.`;
  const names = (l) => l.map((i) => by.get(i).short || i).join('; ');
  function paint2() {
    svg.classList.toggle('focus', !!S.lit && !S.cut);
    const fall = S.cut ? fallen(S.cut) : null;
    for (const n of nodes) { const c = G[n.id].classList; c.toggle('on', !!S.lit && S.lit.N.has(n.id)); c.toggle('sel', S.sel === n.id); c.toggle('gone', !shown(n)); c.toggle('cut', S.cut === n.id); c.toggle('fall', !!fall && fall.has(n.id) && !BEAM(n.id)); }
    W2.forEach((g, i) => { const e = edges[i], c = g.classList; c.toggle('on', !!S.lit && S.lit.W.has(i)); c.toggle('hot', !!S.hover && (S.hover.e === i || S.hover.n === e.source || S.hover.n === e.target)); c.toggle('gone', !shown(by.get(e.source)) || !shown(by.get(e.target)) || (!!S.cut && e.kind === 'rests' && (e.source === S.cut || fall.has(e.source)))); });
  }
  const refresh = () => { S.lit = S.hover && S.hover.n && !S.sel ? focusSet(S.hover.n) : S.sel ? focusSet(S.sel) : S.group; paint2(); if (T3) T3.light3(); };
  let hk = '';
  function hover(t, x, y) {
    const k = t ? t.n || 'e' + t.e : '';
    if (t && x != null) {
      if (t.n) { const n = by.get(t.n); A.tip.show(x, y, { h: n.short || n.label, m: n.id === 'Q' ? C.verdict.split('. ').slice(0, 2).join('. ') + '.' : n.label, c: `${A.ROLE[n.status].name}. ${A.EVID[n.recheck].name}.${n.premises.length && !BEAM(n.id) ? ' Stands on: ' + names(n.premises) + '.' : ''}` }); }
      else { const e = edges[t.e], a = by.get(e.source), b = by.get(e.target); A.tip.show(x, y, { h: e.kind === 'rests' ? `\u201c${b.short}\u201d rests on \u201c${a.short}\u201d` : `\u201c${a.short}\u201d ${A.EDGE[e.kind].from} \u201c${b.short}\u201d`, c: A.EDGE[e.kind].say }); }
    } else if (!t) A.tip.hide();
    if (k === hk) return;
    hk = k;
    S.hover = t;
    refresh();
  }
  const setHash = (s) => { try { history.replaceState(null, '', s ? '#' + s : location.pathname + location.search); } catch (e) { /* some browsers refuse this on file pages */ } };
  function select(id) {
    S.sel = id; S.group = null;
    if (!id) { want2 = null; if (T3) T3.want = null; drawer.close(); S.cut = null; banner(); refresh(); if (S.mode === 'near') near(); setHash(''); return; }
    if (S.mode === 'near' && (id === 'Q' || innerWidth < 900)) { if (drawer.isOpen) { S.sel = null; drawer.close(); S.sel = id; } } else openNode(by.get(id));   // the verdict needs the whole width, and on a phone the panel would hide the close-up
    refresh();
    if (S.mode === 'near') near();
    setHash('n=' + id);
    A.say(describe(by.get(id)) + (drawer.isOpen ? ' Panel opened.' : ''));
    setTimeout(() => {
      if (S.sel !== id) return;
      const ids = [...focusSet(id).N].filter((i) => !BEAM(i)), b = ids.map((i) => L.boxes[i]);
      want2 = null;
      if (b.length && !BEAM(id)) { const x0 = Math.min(...b.map((v) => v[0])), y0 = Math.min(...b.map((v) => v[1])), x1 = Math.max(...b.map((v) => v[0] + v[2])), y1 = Math.max(...b.map((v) => v[1] + v[3])); want2 = () => frame2([x0 - 20, y0 - 20, x1 - x0 + 40, y1 - y0 + 40], 20, 1.15); to2(want2()); } else to2(all2());
      if (T3) { T3.want = BEAM(id) ? [] : ids; T3.see(T3.want); }
    }, 240);
  }

  /* ---------------------------------------------------------------- the record panel */
  const drawer = A.drawer(A.$('#drawer'), () => { if (S.sel || S.group) { S.sel = null; S.group = null; S.cut = null; banner(); refresh(); setHash(''); } });
  const link = (id, rel) => { const n = by.get(id); return h('li', {}, h('button', { onclick: () => select(id) }, h('span', { html: A.glyphSVG(n.status, n.recheck, 21) }), h('span', {}, n.short || n.label, rel ? h('span', { class: 'rel' }, rel) : ''))); };
  const list = (ids) => (ids.length ? h('ul', { class: 'links' }, ids.map((i) => link(i))) : null);
  const cards = (ids) => ids.map((i) => (C.records[i] ? A.recordCard(C.records[i]) : C.findings[i] ? A.findingCard(C.findings[i]) : null));
  const where = (...l) => h('p', { class: 'src mono', style: 'font-size:11px;color:var(--ink-2);overflow-wrap:anywhere' }, l.map((x, i) => [i ? h('br') : '', x]));
  const relCard = (r) => h('details', { class: 'rec' }, h('summary', {}, `${r.id}: ${r.headline}`), h('dl', {}, [['Lane and commit', `${r.lane}, ${r.commit}`], ['Premises it states', r.premises], ['Evidence', r.evidence], ['Missing', r.missing], ['Novelty', r.novelty], ['Status change', r.change]].flatMap(([a, b]) => [h('dt', {}, a), h('dd', {}, b)])), h('button', { class: 'disclose', onclick: () => openRelease(r) }, 'Light up this release in the graph'));
  const H = C.history, title = A.edition, changes = (n) => A.changes(n.id);
  const SHARES = { 'S-proc': 'rounds', 'R5-conv': 'rounds', 'R5-any': 'single', 'MD-memory': 'rule' };
  const JOIN = { 'Q-join': '', 'D-clash': 't=armwitness', 'L-nocomp': 't=lifts', 'AF-keptrec': 't=editflag', 'EV-adds': 't=twobits', 'EV-clash': 't=optima', 'LT-pinned': 't=balances', 'NT-trit': 't=trit', 'R10-comp': 't=supports' };
  const twinOf = (id) => Object.entries((window.ATLAS.twins || { notes: {} }).notes).filter(([, t]) => t.claims.includes(id) || t.adds.some((a) => a.node === id)).map(([o]) => o)[0];
  /* what the graph does not say about a claim under which it draws nothing */
  const gapSay = (n) => `The graph draws nothing that it rests on. That is a gap in the record. ${n.terms ? `Its own words name this: \u201c${n.terms}\u201d.` : 'Its own words name nothing either.'}`;
  const checkSay = (o) => { const a = A.answer(C, o), e = C.evidence[o]; return `${a.checked ? `${a.checked} of these ${a.of} ${a.checked === 1 ? 'was' : 'were'} rechecked by the deep pass, an AI agent` : `None of these ${a.of} was rechecked`}. ${e.state === 'part' ? 'The audit rechecked something beside them: ' + A.plain(e.words.replace(/^my own/, 'its own')) + '.' : ''}`; };
  /* later claims that the graph ties to the verdict. An open claim cannot agree that something is shown */
  const laterLists = (o) => { const L = carriers[o].agrees.map((i) => by.get(i)), yes = L.filter((n) => n.status !== 'open').map((n) => n.id), open = L.filter((n) => n.status === 'open').map((n) => n.id); return [yes.length ? [h('p', { class: 'note', style: 'margin:8px 0 2px' }, `${yes.length === 1 ? 'A later claim agrees. Its lane' : 'Later claims that agree. Their lanes'} had read earlier work, so this is no independent support.`), list(yes)] : null, open.length ? [h('p', { class: 'note', style: 'margin:8px 0 2px' }, 'Open claims on the same question'), list(open)] : null]; };
  function openNode(n) {
    const e = E.get(n.id).map((k) => edges[k]), up = e.filter((x) => x.kind === 'rests' && x.target === n.id).map((x) => x.source), down = e.filter((x) => x.kind === 'rests' && x.source === n.id).map((x) => x.target), other = e.filter((x) => x.kind !== 'rests');
    const head = [h('div', { class: 'chips' }, h('span', { class: 'chip' }, h('span', { html: A.glyphSVG(n.status, 'none', 16) }), A.ROLE[n.status].name), h('span', { class: 'chip q' }, A.EVID[n.recheck].name), h('span', { class: 'chip q' }, n.obligation === 'all' ? 'All four' : n.obligation + ' ' + A.OBL[n.obligation].name)), h('h2', { style: 'margin-top:8px' }, n.short || n.label)];
    if (n.id === 'Q') {
      drawer.open(head, [h('p', { class: 'full' }, A.marked(C.verdict)), h('p', { class: 'note' }, '\u201cI\u201d is the AI agent of the deep pass. \u201cPublished\u201d means: in a branch of a repository. No journal and no human expert has reviewed it.'), where('deep-pass-20261222/joint-audit-20270101/AUDIT.md, section 1'),
        changes(n),
        ...C.status.map((s) => A.section(`${s.id} ${A.OBL[s.id].name}: ${A.OBL[s.id].ask}`, h('dl', { class: 'ob' }, h('dt', {}, 'Audit'), h('dd', {}, s.before), h('dt', {}, 'Replies'), h('dd', {}, s.added), h('dt', {}, 'Now'), h('dd', {}, h('b', {}, s.now))), window.ATLAS.twins ? h('p', { style: 'margin:8px 0 0' }, h('a', { href: 'twins.html#' + s.id }, 'See the two worlds')) : null, h('p', { class: 'note', style: 'margin:10px 0 2px' }, 'Carried by'), list(carriers[s.id].rests), h('p', { class: 'note', style: 'margin:6px 0 0' }, checkSay(s.id)), ...laterLists(s.id)))]);
      return;
    }
    const fall = [...fallen(n.id)].filter((i) => !BEAM(i));
    drawer.open(head, [
      h('p', { class: 'full' }, n.label), A.wordsIn(n.label).length ? A.wordList(A.wordsIn(n.label)) : null, A.formula(n.tex),
      n.id === 'Q-join' ? h('p', { class: 'full' }, A.marked(C.open)) : null,
      n.status === 'supplied' ? h('p', { class: 'warn', style: 'margin-top:12px' }, 'Supplied. Nothing in the existing primitives forces it, and nobody adopted it.') : null,
      fall.length && n.status === 'supplied' ? h('div', { style: 'margin-top:12px' }, h('button', { class: 'btn', onclick: () => withdraw(n.id) }, 'Withdraw this premise and see what loses it')) : n.status === 'supplied' ? h('p', { class: 'note', style: 'margin-top:10px' }, 'Nothing in the graph rests on it, so there is nothing to withdraw here.') : null,
      twinOf(n.id) ? h('p', { style: 'margin-top:12px' }, h('a', { class: 'btn', style: 'text-decoration:none;display:inline-flex;align-items:center', href: 'twins.html#' + twinOf(n.id) }, 'See the two worlds')) : null,
      n.id in JOIN ? h('p', { style: 'margin-top:12px' }, h('a', { class: 'btn', style: 'text-decoration:none;display:inline-flex;align-items:center', href: 'join.html' + (JOIN[n.id] && '#' + JOIN[n.id]) }, 'See which supplies were tried together')) : null,
      SHARES[n.id] ? h('p', { style: 'margin-top:8px' }, h('a', { class: 'btn', style: 'text-decoration:none;display:inline-flex;align-items:center', href: 'shares.html#' + SHARES[n.id] }, 'See what the order does to the shares')) : null,
      n.id === 'R5-conv' ? A.section('Who proved it, and at what price', h('p', { class: 'note', id: 'equal' }, D.meta.equal.say), h('p', { class: 'note' }, `The one premise below stands for ${D.meta.equal.needs.length} on the page Premises: ${D.meta.equal.needs.join(', ')}. `, h('a', { href: 'ledger.html#r=equal' }, 'See each of them'))) : null,
      n.solid.length ? A.section('As a solid object', h('ul', { class: 'links' }, n.solid.map(([i, name, how]) => h('li', {}, h('a', { href: 'algebra.html#e=' + i, style: 'grid-template-columns:1fr' }, h('span', {}, name, h('span', { class: 'rel' }, { shows: 'shows this claim', limited: 'is limited by this claim', stands: 'stands on this premise' }[how]))))))) : null,
      n.premises.length && n.status !== 'supplied' ? A.section('Stands on these supplied premises', list(n.premises)) : n.terms != null ? A.section('Stands on', h('p', { class: 'note' }, gapSay(n), ' The records and the release\u2019s own premises below say more.')) : null,
      A.section('Who checked it', h('p', { class: 'note' }, h('b', {}, A.EVID[n.recheck].name + '. '), n.recheck === 'none' ? 'The evidence below is the source\u2019s own.' : n.recheck_why), h('dl', { class: 'ob' }, h('dt', {}, 'Evidence'), h('dd', {}, n.evidence), n.checked_here ? [h('dt', {}, 'Tool'), h('dd', {}, n.checked_here)] : null)),
      A.section('Rests on', list(up)), A.section('Used by', list(down)),
      A.section('Other relations', other.length ? h('ul', { class: 'links' }, other.map((x) => link(x.source === n.id ? x.target : x.source, x.source === n.id ? 'this claim ' + A.EDGE[x.kind].from + ' it' : 'it ' + A.EDGE[x.kind].from + ' this claim'))) : null),
      changes(n),
      n.cites.length ? A.section('Records: the exact words', cards(n.cites)) : null,
      A.novelty(n.cites),
      A.section('Releases', n.releases.map((r) => relCard(C.releases.find((x) => x.id === r)))),
      A.section('Where this claim is written down', where(n.at, n.built_at), h('p', { class: 'note', style: 'margin-top:6px' }, `Read in the ${A.roundName(n.round).toLowerCase()}${n.also.length ? ', corrected with the ' + n.also.map((r) => A.roundName(r).toLowerCase()).join(' and ') : ''}. That is when it was collected, not when it holds.`))
    ]);
  }
  function openEdge(k) {
    const e = edges[k], K = A.EDGE[e.kind], rests = e.kind === 'rests';
    S.sel = null; S.group = { N: new Set([e.source, e.target]), W: new Set([k]) };
    const ag = e.kind === 'agrees' && A.reading && A.reading.agree(k);
    drawer.open([h('span', { html: A.edgeSVG(e.kind) }), h('h2', {}, K.name.charAt(0).toUpperCase() + K.name.slice(1))], [h('p', { class: 'full' }, K.say), A.section(rests ? 'This claim' : 'From', list([rests ? e.target : e.source])), A.section(rests ? 'uses this one' : 'To', list([rests ? e.source : e.target])), ag ? A.section('Is this agreement independent?', h('p', { class: 'full' }, h('b', { style: 'font-weight:640' }, A.reading.verdict(ag.verdict) + '.')), h('p', { class: 'note' }, 'From the record of who read whom. ', h('a', { href: 'lanes.html' }, 'See it drawn'), '.'), ag.tests.map(A.reading.test)) : null, (H.edges[e.source + '>' + e.target] || []).length ? A.section('What later editions changed', H.edges[e.source + '>' + e.target].map((c) => h('div', { class: 'edit' }, h('h4', {}, title(c.version)), A.diff(A.EDGE[c.old].name, A.EDGE[c.new].name)))) : null, A.section('Where this relation is written down', where(e.at))]);
    refresh();
  }
  const light = (hit) => { S.sel = null; S.group = hit.length ? { N: new Set(hit), W: new Set(edges.map((e, i) => (hit.includes(e.source) && hit.includes(e.target) ? i : -1)).filter((i) => i >= 0)) } : null; };
  function openRelease(r) {
    const hit = nodes.filter((n) => n.releases.includes(r.id)).map((n) => n.id), role = { D: 'derived under its supplied premises', C: 'countermodel', S: 'supplied', P: 'price' }, roles = Object.entries(r.roles).filter(([, v]) => v);
    light(hit);
    drawer.open([h('div', { class: 'chips' }, h('span', { class: 'chip q' }, 'Release ' + r.id), h('span', { class: 'chip q' }, r.lane)), h('h2', { style: 'margin-top:8px' }, r.label)], [h('p', { class: 'full' }, r.headline),
      A.section('What it does for each obligation', roles.length ? h('dl', { class: 'ob' }, roles.flatMap(([o, v]) => [h('dt', {}, o), h('dd', {}, role[v])])) : h('p', { class: 'note' }, 'None of the four.')),
      A.section('In the graph', list(hit)), ...[['Premises it states', r.premises], ['Evidence', r.evidence], ['Missing', r.missing], ['Novelty', r.novelty], ['Status change', r.change]].map(([a, b]) => A.section(a, h('p', { class: 'note' }, b))), A.section('Commit', where(r.commit)), A.section('Records: the exact words', cards(r.cites))]);
    refresh();
  }
  function openReply(r) {
    const hit = nodes.filter((n) => n.cites.includes(r.record)).map((n) => n.id);
    light(hit);
    drawer.open([h('div', { class: 'chips' }, h('span', { class: 'chip q' }, 'Lane reply'), h('span', { class: 'chip q mono' }, r.head)), h('h2', { style: 'margin-top:8px' }, r.lane)], [A.section('In the graph', hit.length ? list(hit) : h('p', { class: 'note' }, 'This record is listed in RELEASES.md. No claim of the graph cites it directly.')), A.section('Record: the exact words', cards([r.record]))]);
    refresh();
  }
  function openRecord(r) {
    const hit = nodes.filter((n) => n.cites.includes(r.id)).map((n) => n.id);
    light(hit);
    drawer.open([h('h2', {}, 'Record ' + r.id)], [hit.length ? A.section('Cited by', list(hit)) : null, A.recordCard(r, { open: true })]);
    refresh();
  }

  /* ---------------------------------------------------------------- one claim from close by: what it rests on, step by step, and what uses it */
  const host4 = A.$('#near'), EVSAY = (n) => `${A.ROLE[n.status].name}. ${n.status === 'supplied' ? 'Nothing forces it.' : A.EVID[n.recheck].name + '.'}`;
  const nc = (n, cls, extra) => h('button', { class: `nc ${n.status} ${cls || ''}`, 'data-c': n.id, onclick: () => select(n.id) }, h('span', { html: A.glyphSVG(n.status, n.recheck, 23), 'aria-hidden': 'true' }), h('span', {}, h('b', {}, n.short || n.label), h('small', {}, extra || EVSAY(n))));
  const gap = (n) => h('div', { class: 'brkn', 'data-gap': n.id }, h('span', { html: `<svg width="30" height="12" viewBox="-15 -6 30 12"><path d="${A.breakLine(0, 0, 1)}" stroke="var(--ink-2)" stroke-width="1.5" stroke-linejoin="round" fill="none"/></svg>`, 'aria-hidden': 'true' }), h('span', {}, 'No support is drawn. ', n.terms ? `Its words name: \u201c${n.terms}\u201d.` : 'Its words name none.'));
  const under = (id) => edges.filter((e) => e.kind === 'rests' && e.target === id).map((e) => by.get(e.source));
  const tree = (L) => h('ul', {}, L.map((n) => h('li', {}, nc(n), n.terms != null ? gap(n) : null, under(n.id).length ? tree(under(n.id)) : null)));
  function near() {
    const id = S.sel && S.sel !== 'Q' ? S.sel : 'Q', w = host4.clientWidth || innerWidth;
    host4.classList.toggle('slim', w < 980); host4.classList.toggle('thin', w < 560);
    if (id === 'Q') {
      host4.replaceChildren(h('h2', {}, 'None of the four is fixed by the primitives'), h('p', {}, 'Each column is one question. The cards under it are countermodels: in each of them everything that the primitives say holds, and the fact is free. A line leads down to what a card rests on. The dashed amber cards are premises that someone supplied. Choose a card to see its words and its records. ', h('button', { class: 'btn', id: 'audit', style: 'margin-left:4px', onclick: () => { S.sel = 'Q'; openNode(by.get('Q')); } }, 'The words of the audit')),
        h('div', { class: 'cols' }, C.status.map((s) => { const a = A.answer(C, s.id); return h('div', { 'data-col': s.id }, h('div', { class: 'tree' }, h('div', { class: 'nc ans', style: 'cursor:default' }, h('span', { html: A.glyphSVG('countermodel', a.ring, 23), 'aria-hidden': 'true' }), h('span', {}, h('b', {}, `${s.id} ${A.OBL[s.id].name}: not fixed`), h('small', {}, `${a.line}, ${a.say}.`))), tree(under('Q').filter((n) => n.obligation === s.id))), h('details', {}, h('summary', {}, `${carriers[s.id].agrees.length} later claims on this question`), ...laterLists(s.id)), h('p', { class: 'note', style: 'margin:10px 0 0;display:flex;gap:6px 14px;flex-wrap:wrap' }, h('a', { href: 'twins.html#' + s.id }, 'The two models'), h('a', { href: 'results.html#theorem-' + s.id[1] }, 'Statement and proof'))); })));
    } else {
      const n = by.get(id), up = edges.filter((e) => e.kind === 'rests' && e.source === id).map((e) => by.get(e.target)), other = E.get(id).map((k) => edges[k]).filter((e) => e.kind !== 'rests');
      host4.replaceChildren(h('p', { style: 'margin:0 0 8px' }, h('button', { class: 'btn', onclick: () => select('Q') }, 'The verdict')),
        h('h3', {}, up.length ? 'What uses it' : 'Nothing in the graph rests on it'), up.length ? h('ul', { style: 'display:grid;grid-template-columns:repeat(auto-fill,minmax(230px,1fr));gap:0 14px;max-width:1000px' }, up.map((m) => h('li', {}, nc(m)))) : null,
        h('h3', {}, 'The claim'), h('div', { class: 'tree', style: 'margin-top:6px;max-width:860px' }, h('div', { class: `nc big ${n.status}` }, h('span', { html: A.glyphSVG(n.status, n.recheck, 24), 'aria-hidden': 'true' }), h('span', {}, h('b', {}, n.short || n.label), h('small', {}, n.label), h('small', {}, EVSAY(n)))), n.terms != null ? gap(n) : null, under(id).length ? tree(under(id)) : null),
        other.length ? h('h3', {}, 'Other relations') : null, other.length ? h('ul', { style: 'display:grid;grid-template-columns:repeat(auto-fill,minmax(230px,1fr));gap:0 14px;max-width:1000px' }, other.map((e) => { const m = by.get(e.source === id ? e.target : e.source); return h('li', {}, nc(m, '', `${e.source === id ? 'The claim ' + A.EDGE[e.kind].from + ' it' : 'It ' + A.EDGE[e.kind].from + ' the claim'}. ${EVSAY(m)}`)); })) : null);
    }
    host4.scrollTop = 0;
  }
  new ResizeObserver(() => { if (S.mode !== 'near') return; const w = host4.clientWidth; host4.classList.toggle('slim', w < 980); host4.classList.toggle('thin', w < 560); }).observe(host4);

  /* ---------------------------------------------------------------- withdraw a premise */
  function withdraw(id) {
    if (S.mode === 'near') setMode('2d');
    S.sel = null; S.group = null; want2 = null;
    if (T3) T3.want = null;
    drawer.close();
    S.cut = id;
    banner(); refresh(); to2(all2());
    if (T3) { T3.stage.roof = top2(); T3.look(T3.stage.view || 'angle'); }
  }
  function banner() {
    const b = A.$('#banner');
    if (!S.cut) { b.hidden = true; if (T3) T3.stage.roof = 0; return; }
    const f = fallen(S.cut), lost = [...f].filter((i) => !BEAM(i)), O = ['O1', 'O2', 'O3', 'O4'], bad = O.filter((o) => carriers[o].rests.every((i) => f.has(i))), hit = O.filter((o) => carriers[o].rests.some((i) => f.has(i)));
    const keep = hit.map((o) => `${o} keeps ${carriers[o].rests.filter((i) => !f.has(i)).map((i) => '\u201c' + by.get(i).short + '\u201d').join(', ')}`).join('; ');
    b.hidden = false;
    b.replaceChildren(h('span', {}, `Without \u201c${by.get(S.cut).short}\u201d, ${lost.length} claim${lost.length === 1 ? ' loses' : 's lose'} a premise: ${names(lost)}. `, h('b', {}, bad.length ? `The verdict on ${bad.join(', ')} would need another countermodel.` : hit.length ? `The verdict still stands: ${keep}.` : 'The verdict does not use it.'), ` This does not cover the ${BARE.length} claims with a break line, for the graph draws no support under them.${LIKE[S.cut] ? ` ${BARE.filter(LIKE[S.cut]).length} of them name such a lift in their own words: ${names(BARE.filter(LIKE[S.cut]).map((n) => n.id))}.` : ''}`), h('button', { class: 'btn', onclick: () => { S.cut = null; banner(); refresh(); } }, 'Put it back'));
    A.say(b.textContent);
  }

  /* ---------------------------------------------------------------- controls */
  const press = (sel, key, v) => document.querySelectorAll(sel + ' button').forEach((b) => b.setAttribute('aria-pressed', String(b.dataset[key] === v)));
  function setMode(m) {
    S.mode = m;
    host3.classList.toggle('off', m === '2d' || m === 'near');
    host2.classList.toggle('off', m === '3d' || m === 'near');
    host4.classList.toggle('off', m !== 'near');
    for (const e of ['#batches', '#filter']) { const t = A.$(e); (e === '#filter' ? t.parentElement : t).style.display = m === 'near' ? 'none' : ''; }
    if (m === 'near') { A.$('#rounds').hidden = true; A.$('#batches').setAttribute('aria-expanded', 'false'); near(); }
    press('#panes', 'm', m);
    A.$('#cam').style.display = A.$('#open').parentElement.style.display = m === '2d' || m === 'near' ? 'none' : '';
    if (m !== '2d' && m !== 'near' && !T3) {
      try { T3 = build3(); } catch (e) { console.error(e); host3.replaceChildren(h('p', { class: 'note', style: 'padding:30px' }, 'This browser could not start WebGL 2, so the 3D view is off. The plate has the same claims.')); }
    }
    if (T3) { T3.stage.resize(); T3.stage.invalidate(); }
    requestAnimationFrame(() => { if (!visible2()) return; Object.assign(V, want2 ? want2() : all2()); draw2(); });
  }
  A.$('#panes').addEventListener('click', (e) => { const b = e.target.closest('button'); if (b) setMode(b.dataset.m); });
  const camera = (v) => { if (!T3) return; press('#cam', 'v', v); T3.look(v); };
  A.$('#cam').addEventListener('click', (e) => { const b = e.target.closest('button'); if (b) camera(b.dataset.v); });
  A.$('#open').addEventListener('input', (e) => { S.open = e.target.value / 100; if (T3) T3.stage.invalidate(); });
  A.$('#batches').addEventListener('click', (e) => { const r = A.$('#rounds'); r.hidden = !r.hidden; e.currentTarget.setAttribute('aria-expanded', String(!r.hidden)); });
  A.$('#rounds').append(...layers.map((r) => h('label', { title: 'A batch is what the deep pass collected together. It is no time in the theory' }, h('input', { type: 'checkbox', checked: true, onchange: (e) => { e.target.checked ? S.rounds.add(r) : S.rounds.delete(r); refresh(); } }), A.roundName(r))));
  A.$('#filter').append(...[['all', 'all claims'], ...Object.entries(A.ROLE).map(([k, v]) => [k, v.short]), ['checked', 'rechecked here'], ['reported', 'reported only']].map(([v, t]) => h('option', { value: v }, t)));
  A.$('#filter').addEventListener('change', (e) => { S.filter = e.target.value; refresh(); });
  addEventListener('keydown', (e) => {
    if (e.target.closest && e.target.closest('input,select,dialog')) return;
    if (e.key === 'Escape') { if (S.cut) { S.cut = null; banner(); refresh(); } else select(null); }
    const v = { 1: 'angle', 2: 'front', 3: 'side', 4: 'top' }[e.key];
    if (v) camera(v);
  });

  /* ---------------------------------------------------------------- table twin */
  const twin = A.$('#twin');
  const toggle = (on) => { twin.hidden = !on; A.$('#table').setAttribute('aria-pressed', String(on)); };
  twin.append(h('table', { class: 't' }, h('caption', {}, `Every claim of the graph, with its role, its evidence and its relations. ${nodes.length} rows. Select a claim to open its record.`),
    h('thead', {}, h('tr', {}, ['Claim', 'Full label with conditions', 'Obligation', 'Role', 'Checked', 'Rests on', 'Other relations', 'Records', 'Changed by editions', 'Round (collection metadata)'].map((t) => h('th', { scope: 'col' }, t)))),
    h('tbody', {}, nodes.map((n) => {
      const e = E.get(n.id).map((k) => edges[k]);
      return h('tr', { 'data-row': n.id }, h('td', {}, h('button', { onclick: () => { toggle(false); select(n.id); } }, n.short || n.label), h('div', { class: 'mono', style: 'color:var(--ink-3);font-size:11px' }, n.id)), h('td', {}, n.label), h('td', {}, n.obligation), h('td', {}, A.ROLE[n.status].name), h('td', {}, A.EVID[n.recheck].name), h('td', {}, e.filter((x) => x.kind === 'rests' && x.target === n.id).map((x) => x.source).join(', ')), h('td', {}, e.filter((x) => x.kind !== 'rests').map((x) => `${x.source} ${A.EDGE[x.kind].from} ${x.target}`).join('; ')), h('td', { class: 'mono', style: 'font-size:11px' }, n.cites.join(' ')), h('td', {}, [...new Set((H.nodes[n.id] || []).map((c) => 'v' + c.version))].join(', ')), h('td', {}, A.roundName(n.round)));
    }))));
  A.$('#table').addEventListener('click', () => toggle(twin.hidden));

  /* ---------------------------------------------------------------- search */
  const go = (f) => () => { toggle(false); f(); };
  A.finder([
    ...nodes.map((n) => ({ id: n.id, title: n.short || n.label, sub: n.label, text: n.evidence + ' ' + n.sources, icon: A.glyphSVG(n.status, n.recheck, 20), boost: 4, go: go(() => select(n.id)) })),
    ...C.releases.map((r) => ({ id: r.id, title: r.headline, sub: 'Release: ' + r.label + ', ' + r.lane, text: r.premises + r.evidence, boost: 1, go: go(() => openRelease(r)) })),
    ...C.replies.map((r) => ({ id: r.record, title: r.quote, sub: 'Lane reply: ' + r.lane, boost: 0.5, go: go(() => openReply(r)) })),
    ...Object.values(C.records).map((r) => ({ id: r.id, title: r.claim.length > 150 ? r.claim.slice(0, 150) + '\u2026' : r.claim, sub: 'Record: ' + r.lane, text: r.source, go: go(() => openRecord(r)) }))
  ], 'Search claims, releases and records');
  addEventListener('atlas-layout', () => setTimeout(() => { if (T3) T3.stage.resize(); }, 230));

  setMode(S.mode);
  press('#cam', 'v', q.get('view') || 'angle');
  const m = /n=([\w-]+)/.exec(location.hash);
  if (m && by.has(m[1])) select(m[1]);
  /* what is really drawn, for tools/check.py */
  window.atlasCounts = () => ({ near: [...host4.querySelectorAll('[data-c]')].map((e) => e.dataset.c), cols: [...host4.querySelectorAll('[data-col]')].map((e) => [e.dataset.col, e.querySelector('.ans small').textContent, [...e.querySelectorAll('.tree [data-c]')].map((c) => c.dataset.c), [...e.querySelectorAll('.tree [data-gap]')].map((c) => c.dataset.gap)]), breaks2d: svg.querySelectorAll('.brk').length, nodes2d: svg.querySelectorAll('[data-n]').length, edges2d: svg.querySelectorAll('[data-e]').length, revisions2d: svg.querySelectorAll('.rev').length, rows: twin.querySelectorAll('tbody tr').length, ...(T3 ? { nodes3d: T3.count().cards, edges3d: T3.count().wires, glyphs3d: T3.count().glyphs, revisions3d: T3.count().revised, breaks3d: T3.count().breaks, stats: T3.stage.stats() } : {}) });
  window.atlasReady = document.fonts.ready.then(() => new Promise((r) => requestAnimationFrame(() => requestAnimationFrame(r)))).then(() => true);   /* the plate is drawn in the first frame */
  window.atlasView = { S, select, camera, setMode, withdraw, openEdge, near, drawer, T3: () => T3 };
})();
