/* The join. Agent-written. Data: data/join.js. None of the four obligations is forced, so each must be supplied. Does one contract supply all four?
   That is open. Here stand the trials: each puts two or more supplies into one model, and each is one strand between the obligations it joins.
   Hue is the evidence role of its record. Form is how it came out, in the words of the deep pass. */
(function () {
  'use strict';
  const A = window.Atlas, D = window.ATLAS, X = D.join, h = A.h, K = window.Kit, T = K.THREE, V = (p) => new T.Vector3(p[0], p[1], p[2]), UP = V([0, 1, 0]);
  const q = new URLSearchParams(location.search), still = q.get('still') === '1', N = X.cases.length, OUTS = Object.keys(X.outs), OBL = ['O1', 'O2', 'O3', 'O4'], TONES = ['none', 'derived', 'countermodel', 'price', 'supplied', 'open', 'ink', 'hair'];
  const S = { sel: -1, set: -1, out: null, view: 'angle' }, css = (n) => A.css('--' + n), of = (o) => X.cases.filter((c) => c.out === o).length, tone = (r) => TONES.indexOf(r || 'none'), many = (n, w) => `${n || 'no'} ${w}${n === 1 ? '' : 's'}`;
  const in1 = () => X.sets.filter((s) => s.of.length === 1).reduce((k, s) => k + s.cases.length, 0), outOf = (...o) => X.sets.filter((s) => s.of.length > 1).reduce((k, s) => k + s.cases.filter((i) => o.includes(X.cases[i].out)).length, 0), fitsOut = () => outOf('fits'), clashOut = () => outOf('clash', 'record');
  const nameOf = (l) => l.map((o) => `${o} ${A.OBL[o].name}`).join(' with '), token = (out, role) => h('span', { class: 'tok', 'aria-hidden': 'true', html: `<svg width="26" height="14" viewBox="-13 -7 26 14">${A.joinToken(out, 0, 0, role == null ? 'var(--ink)' : `var(--${role || 'ink-3'})`)}</svg>` });
  const on = (i) => (!S.out || X.cases[i].out === S.out) && (S.sel >= 0 ? S.sel === i : S.set < 0 || X.sets[S.set].cases.includes(i));
  A.bar('join', { key: () => A.openKey(['contract:join', 'roles', 'words'], h('p', { class: 'note' }, 'Each corner is one of the four obligations. Each strand is one trial. Follow it from corner to corner to see what it joins. Whole: in that model the supplies fit together. Broken: they do not fit as they stand.')) });
  A.$('#sub').textContent = `No obligation is forced, so each must be supplied. Do the least supplies join into one contract? That is open. Here are the ${N} trials of the lanes: ${in1()} stay inside one obligation, and ${N - in1()} join two or three. Of these ${N - in1()}, ${fitsOut()} fit and ${clashOut()} do not as they stand. None joins all four. ${A.builtFrom()}.`;

  /* ---------------------------------------------------------------- stage */
  const host = A.$('#stage'), stage = new K.Stage(host, { label: 'A tetrahedron with the four obligations at its corners and one strand for each trial. The grid and the table below hold the same facts. Arrow keys turn, shift and arrow keys move, plus and minus zoom, zero shows all.', shadowSize: 2048 });
  const mat = K.solids.dimmable(stage, { table: TONES.map(() => [[0.5, 0.5, 0.5], 0, 0.44]) }), lab = new K.Labels(stage, D.msdf, 40), toY = (d) => new T.Quaternion().setFromUnitVectors(UP, d.clone().normalize()), floor = new T.Mesh(new T.PlaneGeometry(1, 1).rotateX(-Math.PI / 2), new T.ShadowMaterial({ opacity: 0.2 }));
  floor.receiveShadow = true; floor.position.y = -97; floor.scale.set(4000, 1, 4000); stage.scene.add(floor); stage.radius = 700;
  /* a strand fades into the colour of the ground at its rim. So where two strands cross, their hues never touch, and the eye can follow each one (after the
     depth-dependent halos of Everts, Bekker, Roerdink and Isenberg, IEEE TVCG 15 (2009) 1299) */
  const silk = K.solids.dimmable(stage, { table: TONES.map(() => [[0.5, 0.5, 0.5], 0, 0.44]) }), plainSilk = silk.onBeforeCompile, rim = { value: new T.Color(1, 1, 1) };
  silk.onBeforeCompile = (s, r) => { plainSilk(s, r); s.uniforms.uRim = rim; s.fragmentShader = s.fragmentShader.replace('#include <common>', '#include <common>\nuniform vec3 uRim;').replace('#include <tonemapping_fragment>', 'gl_FragColor.rgb=mix(gl_FragColor.rgb,uRim,smoothstep(.62,.9,1.-abs(dot(normalize(normal),normalize(vViewPosition)))));\n#include <tonemapping_fragment>'); };
  silk.customProgramCacheKey = () => 'silk' + TONES.length;
  /* what is pale casts no shadow */
  const depth = new T.MeshDepthMaterial({ depthPacking: T.RGBADepthPacking });
  depth.onBeforeCompile = (s) => { s.vertexShader = 'attribute float dim;varying float vDim;\n' + s.vertexShader.replace('#include <begin_vertex>', '#include <begin_vertex>\nvDim=dim;'); s.fragmentShader = 'varying float vDim;\n' + s.fragmentShader.replace('void main() {', 'void main() {\nif(vDim<=.6)discard;'); };
  const crowd = (g, n, sh, m) => { const c = new K.solids.Crowd(stage, g, m || mat, Math.max(1, n)); c.mesh.castShadow = sh !== false; c.mesh.receiveShadow = false; c.mesh.customDepthMaterial = depth; return c; };
  const ball = (r, n) => K.solids.part(new T.SphereGeometry(r, n || 20, Math.round((n || 20) * 0.7)), 0), rod = (r, n) => K.solids.part(new T.CylinderGeometry(r, r, 1, n || 12, 1, true), 0), THICK = 1.22;
  const along = (c, i, a, b, w) => { const d = b.clone().sub(a), l = d.length(); c.put(i, (a.x + b.x) / 2, (a.y + b.y) / 2, (a.z + b.z) / 2, V([w || 1, Math.max(l, 1e-5), w || 1]), toY(d)); };
  const PATH = X.cases.map((_, i) => A.joinPath(i)), seg = [], pts = [], stop = [];
  PATH.forEach((p, i) => { const ask = X.cases[i].out === 'ask'; p.legs.forEach((l) => l.forEach((v, j) => { if (!j || j === l.length - 1) pts.push({ i, v: V(v), w: ask ? 0.01 : 1 }); if (j && !(ask && (j >> 1) % 2)) seg.push({ i, a: V(l[j - 1]), b: V(v), w: ask ? 0.42 : 1 }); })); if (X.cases[i].out === 'record') stop.push({ i, v: V(p.mid) }); });
  const rods = crowd(rod(THICK), seg.length, true, silk), joints = crowd(ball(THICK, 16), pts.length, true, silk), beads = crowd(ball(2.7, 24), stop.length, true, silk), corners = crowd(ball(4.4, 32), 4), edges = crowd(rod(0.22, 8), 6, false), none = X.sets.map((s, j) => ({ s, j })).filter((t) => t.s.of.length > 2 && !t.s.cases.length), rings = crowd(K.solids.part(new T.TorusGeometry(1, 0.062, 12, 72), 0), none.length + 2, false), pick = new K.Picker(stage);
  const LAP = 0.5;                                                                                   // the short rods of a strand reach into each other, so a bend shows no crack
  seg.forEach((s, k) => { const d = s.b.clone().sub(s.a).setLength(s.w < 1 ? 0 : LAP / 2); along(rods, k, s.a.clone().sub(d), s.b.clone().add(d), s.w); rods.paint(k, tone(X.cases[s.i].role)); });
  pts.forEach((p, k) => { joints.put(k, p.v.x, p.v.y, p.v.z, p.w); joints.paint(k, tone(X.cases[p.i].role)); });
  stop.forEach((p, k) => { beads.put(k, p.v.x, p.v.y, p.v.z, 1); beads.paint(k, tone(X.cases[p.i].role)); });
  OBL.forEach((o, k) => { const p = A.joinCorner(o); corners.put(k, p[0], p[1], p[2], 1); corners.paint(k, tone('ink')); });
  let e = 0;
  for (let a = 0; a < 4; a++) for (let b = 0; b < a; b++) { edges.paint(e, tone('hair')); along(edges, e++, V(A.joinCorner(OBL[a])), V(A.joinCorner(OBL[b]))); }
  const ringOf = [], Z = V([0, 0, 1]);
  none.forEach((t) => { const p = A.joinHub(t.s.of), all = t.s.of.length === 4; for (const d of all ? [[0, 0, 1], [1, 0, 0], [0, 1, 0]] : [p]) { const k = ringOf.length; rings.put(k, p[0], p[1], p[2], all ? 7 : 5.4, new T.Quaternion().setFromUnitVectors(Z, V(d).normalize())); rings.paint(k, tone('hair')); ringOf.push({ set: t.j }); } });
  pick.add(rods.mesh, seg.map((s) => ({ i: s.i })), 2.1); pick.add(joints.mesh, pts.map((p) => ({ i: p.i })), 2.1); pick.add(beads.mesh, stop.map((p) => ({ i: p.i })), 1.3); pick.add(rings.mesh, ringOf, 1.25); pick.add(corners.mesh, OBL.map((o) => ({ set: X.sets.findIndex((s) => s.of.length === 1 && s.of[0] === o) })), 1.15);
  lab.mat.depthTest = false; lab.mesh.renderOrder = 20;                                          // a name is never hidden by a strand
  const word = (text, at, o) => lab.add({ text, at, size: 14, align: 'center', color: css('ink'), token: 'ink', pill: true, ...o });
  const OFF = { wide: { O1: [-44, 21], O2: [66, -21], O3: [-22, -24], O4: [-58, 8] }, slim: { O1: [4, 21], O2: [6, -22], O3: [-10, -22], O4: [-46, 8] } }, slim = () => stage.w < 620, NAMES = OBL.map((o) => word(`${o} ${A.OBL[o].name}`, A.joinCorner(o), { off: OFF.wide[o] })), settle = () => { NAMES.forEach((t, k) => { t.off = OFF[slim() ? 'slim' : 'wide'][OBL[k]]; }); lab.touch(); };
  word('all four: no trial', [0, 0, 0], { size: 12.5, token: 'ink-2', off: [0, -27] });

  /* ---------------------------------------------------------------- state */
  const drawer = A.drawer(A.$('#drawer'), () => { A.$('#info').setAttribute('aria-pressed', 'false'); if (S.sel >= 0) { S.sel = -1; refresh(); } }), con = A.$('#console'), press = (sel, f) => document.querySelectorAll(sel + ' button').forEach((b) => b.setAttribute('aria-pressed', String(f(b))));
  function refresh() {
    /* what is not chosen loses its hue too: where two pale strands cross, their hues would mix into one that stands for nothing */
    const a = X.cases.map((_, i) => (on(i) ? 1 : 0.2)), t = X.cases.map((c, i) => tone(on(i) ? c.role : 'hair'));
    seg.forEach((s, k) => { rods.fade(k, a[s.i]); rods.paint(k, t[s.i]); }); pts.forEach((p, k) => joints.fade(k, p.w < 0.1 || a[p.i] < 1 ? 0 : 1)); stop.forEach((p, k) => { beads.fade(k, a[p.i]); beads.paint(k, t[p.i]); });
    const l = S.sel >= 0 ? X.cases[S.sel].sets : S.set >= 0 ? X.sets[S.set].of : OBL;
    OBL.forEach((o, k) => corners.fade(k, l.includes(o) ? 1 : 0.35));
    ringOf.forEach((r, k) => rings.fade(k, S.sel < 0 && (S.set < 0 || r.set === S.set) ? 1 : 0.3));
    fill(); stage.invalidate();
    if (!still) { try { history.replaceState(null, '', location.pathname + location.search + (S.sel >= 0 ? '#t=' + X.cases[S.sel].id : S.set >= 0 ? '#s=' + X.sets[S.set].of.join('') : '')); } catch (x) { /* file pages may refuse */ } }
  }
  function choose(i) { S.sel = i; if (i >= 0) { trial(i); A.say(A.joinSays(X.cases[i])); } else if (drawer.isOpen) drawer.close(); refresh(); }
  function pickSet(j) { S.set = S.set === j ? -1 : j; S.sel = -1; if (drawer.isOpen) drawer.close(); refresh(); if (S.set >= 0) A.say(`${nameOf(X.sets[j].of)}: ${many(X.sets[j].cases.length, 'trial')}.`); }
  function only(o) { S.out = S.out === o ? null : o; if (S.sel >= 0 && S.out && X.cases[S.sel].out !== S.out) { S.sel = -1; drawer.close(); } refresh(); }

  /* ---------------------------------------------------------------- the grid and what it says */
  const tally = (n, ...l) => X.sets.filter((s) => s.of.length === n && l.every((o) => s.of.includes(o))).reduce((k, s) => k + s.cases.length, 0);
  const line = (i) => { const c = X.cases[i]; return h('li', {}, h('button', { onclick: () => choose(i) }, token(c.out, c.role), h('span', {}, c.name, h('span', { class: 'rel' }, `${c.sides[0]} \u00b7 ${c.sides[1]}`)))); };
  let box = null;
  function fill() {
    const s = S.set >= 0 ? X.sets[S.set] : null, show = s ? s.cases.filter((i) => !S.out || X.cases[i].out === S.out) : [], rest = s ? s.cases.length - show.length : 0;
    const said = s ? [h('h3', {}, nameOf(s.of)), s.cases.length ? h('ul', { class: 'links' }, show.map(line)) : h('p', {}, h('b', {}, 'No trial on record. '), 'An empty place is no result. It says that the deep pass found no such trial, and not that one must fail.'), rest ? h('p', { class: 'note' }, `${rest} more came out in another way.`) : null, h('p', { class: 'note' }, `Of all ${A.fmt(D.meta.record_count)} records, ${A.fmt(s.named)} name ${s.of.length === 1 ? 'just this obligation' : 'just these obligations'}.`)]
      : [h('p', {}, h('b', {}, 'No trial joins all four. '), `${tally(1)} trials stay inside one obligation, and ${tally(2)} join two. ${tally(2, 'O2', 'O3')} of these put the sign beside the source, and only ${tally(2, 'O4')} have the measure in them. The one trial of three has no measure, and it does not fit.`), h('p', { class: 'note' }, 'Choose a strand, a column or a corner.')];
    con.replaceChildren(
      h('div', { class: 'outs', role: 'group', 'aria-label': 'Show only the trials that came out like this' }, OUTS.map((o) => h('button', { class: 'btn', 'data-o': o, 'aria-pressed': String(S.out === o), onclick: () => only(o) }, token(o), `${X.outs[o].name} `, h('span', { class: 'n' }, String(of(o)))))),
      h('div', { class: 'grid2' }, (box = h('div', { class: 'grid', role: 'group', 'aria-label': 'The fifteen ways to take some of the four obligations, with the trials of each' })), h('div', { class: 'said' }, said)));
    draw();
  }
  function draw() {
    const w = Math.max(690, Math.floor(box.clientWidth || 900)), had = document.activeElement && box.contains(document.activeElement) ? document.activeElement.dataset : null;
    box.innerHTML = A.joinGrid({ w, col: css, sel: S.sel, set: S.set, on, live: true }).svg;
    box.querySelectorAll('.tk').forEach((g) => g.addEventListener('click', () => choose(+g.dataset.t === S.sel ? -1 : +g.dataset.t)));
    box.querySelectorAll('.cl').forEach((g) => g.addEventListener('click', () => pickSet(+g.dataset.s)));
    box.querySelectorAll('.tk').forEach((g) => { g.addEventListener('pointermove', (ev) => A.tip.show(ev.clientX, ev.clientY, tip({ i: +g.dataset.t }))); g.addEventListener('pointerleave', () => A.tip.hide()); });
    if (had) { const g = box.querySelector(had.t != null ? `.tk[data-t="${had.t}"]` : `.cl[data-s="${had.s}"]`); if (g) g.focus(); }
  }
  con.addEventListener('keydown', (ev) => { const g = ev.target.closest && ev.target.closest('.tk,.cl'); if (g && (ev.key === 'Enter' || ev.key === ' ')) { ev.preventDefault(); if (g.dataset.t != null) choose(+g.dataset.t === S.sel ? -1 : +g.dataset.t); else pickSet(+g.dataset.s); } });

  /* ---------------------------------------------------------------- panels and table */
  const cards = (l) => l.map((i) => { const r = A.record(i); return r ? A.recordCard(r) : null; }), src = (t) => h('p', { class: 'src mono', style: 'font-size:11px;color:var(--ink-2);overflow-wrap:anywhere' }, t), unstar = (t) => t.replace(/\*\*/g, '');
  const under = (c, k) => (c.sets.length === 2 ? h('span', { class: 'rel' }, `${c.sets[k]} ${A.OBL[c.sets[k]].name}`) : null);
  function trial(i) {
    const c = X.cases[i], g = X.sets.find((s) => s.cases.includes(i)).cases.filter((k) => k !== i);
    drawer.open([h('div', { class: 'chips' }, h('span', { class: 'chip' }, token(c.out), X.outs[c.out].name), c.role ? h('span', { class: 'chip' }, h('span', { html: A.glyphSVG(c.role, 'none', 16), 'aria-hidden': 'true' }), A.ROLE[c.role].name) : h('span', { class: 'chip q' }, c.said ? 'More than one role' : 'No role named'), c.sets.map((o) => h('span', { class: 'chip q' }, `${o} ${A.OBL[o].name}`))), h('h2', { style: 'margin-top:8px' }, c.name)], [
      h('div', { class: 'sides' }, h('div', {}, c.sides[0], under(c, 0)), h('div', { class: 'mid' }, token(c.out, c.role)), h('div', {}, c.sides[1], under(c, 1))),
      h('p', { class: 'full' }, c.say),
      A.section('In the words of the deep pass', h('p', { class: 'note' }, '\u201c\u2026 ' + unstar(c.words) + ' \u2026\u201d'), src(c.at), c.listed === false ? h('p', { class: 'note' }, 'The deep pass does not list this one under the join. The atlas took it in.') : null),
      c.why ? A.section('Why it stands here', h('p', { class: 'note' }, c.why)) : null,
      A.section('What it does not say', h('p', { class: 'note' }, `It holds in one supplied model, of the lane ${c.lane}. It is no general rule. It was reported from its source, and neither the deep pass nor this atlas ran it again.`)),
      A.novelty(c.records),
      A.section(c.records.length > 1 ? 'Records: the exact words' : 'Record: the exact words', cards(c.records)),
      g.length ? A.section(`The other trials of ${c.sets.join(' with ')}`, h('ul', { class: 'links' }, g.map(line))) : null]);
    A.$('#info').setAttribute('aria-pressed', 'false');
  }
  function panel() {
    const other = (t, lead, l) => A.section(t, h('p', { class: 'note' }, lead), h('ul', { class: 'free' }, l.map((c) => h('li', {}, c.say, ' ', h('details', { class: 'rec', style: 'display:inline-block;max-width:100%' }, h('summary', {}, c.records.join(', ')), cards(c.records))))));
    if (S.sel >= 0) { S.sel = -1; refresh(); }
    drawer.open([h('div', { class: 'chips' }, h('span', { class: 'chip' }, h('span', { html: A.glyphSVG('open', 'none', 16), 'aria-hidden': 'true' }), 'Open')), h('h2', { style: 'margin-top:8px' }, 'Does one contract supply all four?')], [
      h('p', { class: 'lead2' }, 'The existing primitives force none of the four obligations. So each one must be supplied. A full answer needs one contract that supplies all four at once.'),
      h('p', { class: 'lead2' }, h('b', {}, 'One contract is known, in one abstract class of models. '), 'Two additions settle all four there: the past of each thing, and acts in complete rounds. That is ', h('a', { href: 'results.html#proposition-13' }, 'Proposition 13'), '. Nobody has shown that these two are the least, or that anyone can carry them out. And no trial of the lanes joins all four.'),
      h('p', { class: 'lead2' }, `The lanes did try supplies together, two at a time and once three. Each trial is one model. ${X.lanes.length} lanes made the ${N} trials that are drawn here.`),
      A.section('How a trial can come out', h('dl', { class: 'ob outs2' }, OUTS.flatMap((o) => [h('dt', {}, token(o)), h('dd', {}, h('b', {}, X.outs[o].name + '. '), X.outs[o].say)]))),
      A.section('All four at once', h('p', { class: 'note' }, X.scope)),
      A.section('What the picture does not say', h('ul', { class: 'free', style: 'color:var(--ink)' }, X.limits.map((t) => h('li', {}, t)))),
      A.section('The claims about the join', A.claimLinks(X.claims)),
      other(`By analogy only: ${X.likes.length}`, X.like, X.likes), other(`In general: ${X.facts.length}`, X.fact, X.facts),
      A.section('Free in this drawing: it carries no fact', h('ul', { class: 'free' }, ['Which obligation stands at which corner', 'How far a strand bows out, and to which side of its bundle', 'The direction of a loop'].map((t) => h('li', {}, t)))),
      A.section('Drawn after', h('p', { class: 'note' }, 'The grid: A. Lex, N. Gehlenborg, H. Strobelt, R. Vuillemot and H. Pfister, UpSet: visualization of intersecting sets, IEEE Transactions on Visualization and Computer Graphics 20 (2014) 1983, ', h('a', { href: 'https://doi.org/10.1109/TVCG.2014.2346248' }, 'doi'), '. The pale rim of the strands: M. H. Everts, H. Bekker, J. B. T. M. Roerdink and T. Isenberg, Depth-dependent halos, the same journal 15 (2009) 1299, ', h('a', { href: 'https://doi.org/10.1109/TVCG.2009.138' }, 'doi'), '.'))]);
    A.$('#info').setAttribute('aria-pressed', 'true');
  }
  function table() {
    const row = (c, where, out) => h('tr', {}, h('td', {}, c.name || ''), h('td', {}, where), h('td', {}, c.sides ? c.sides.join(' \u00b7 ') : c.say), h('td', {}, out), h('td', {}, c.role || ''), h('td', { class: 'mono' }, c.records.join(', ')), h('td', {}, c.lane));
    A.$('#twin').replaceChildren(h('table', { class: 't' }, h('caption', {}, `All ${N} trials, then the ${X.likes.length + X.facts.length} entries that join no obligations.`), h('thead', {}, h('tr', {}, ['Trial', 'Obligations', 'What was put together', 'How it came out', 'Role', 'Records', 'Lane'].map((t) => h('th', { scope: 'col' }, t)))), h('tbody', {}, X.cases.map((c) => row(c, c.sets.join(', '), X.outs[c.out].name)), X.likes.map((c) => row(c, '', 'By analogy only')), X.facts.map((c) => row(c, '', 'In general')))));
  }

  /* ---------------------------------------------------------------- pointing, views and keys */
  const tip = (t) => { if (t.i != null) { const c = X.cases[t.i]; return { h: c.name, m: `${c.sets.join(' with ')}. ${X.outs[c.out].name}`, c: 'Click for the record' }; } const s = X.sets[t.set]; return { h: nameOf(s.of), m: many(s.cases.length, 'trial').replace(/^n/, 'N'), c: 'Click to see what is known' }; };
  const VIEW = { angle: { yaw: 0.3, pitch: 0.3, persp: 0.7 }, front: { yaw: 0, pitch: 0.04, persp: 0 }, top: { yaw: 0, pitch: Math.PI / 2, persp: 0 } }, home = () => { const more = slim() ? 14 : 0; return stage.rig.frame(new T.Box3(V([-78 - more, -95, -84]), V([78 + more, 68, 62])), VIEW[S.view] || VIEW.angle, { angle: 0.86, front: 1, top: 1.02 }[S.view] || 0.86); };
  let busy = false;
  stage.canvas.addEventListener('pointermove', (ev) => { if (stage.rig.dragging) { A.tip.hide(); return; } if (busy) return; busy = true; requestAnimationFrame(() => { busy = false; const b = stage.canvas.getBoundingClientRect(), t = pick.at(ev.clientX - b.left, ev.clientY - b.top); stage.canvas.style.cursor = t ? 'pointer' : ''; if (t) A.tip.show(ev.clientX, ev.clientY, tip(t)); else A.tip.hide(); }); });
  stage.canvas.addEventListener('pointerleave', () => A.tip.hide());
  stage.onclick = (x, y) => { const t = pick.at(x, y); if (!t) { if (S.sel >= 0) choose(-1); else if (S.set >= 0) pickSet(S.set); } else if (t.i != null) choose(t.i === S.sel ? -1 : t.i); else pickSet(t.set); };
  const look = (v, now) => { S.view = v; press('#cam', (b) => b.dataset.v === v); stage.rig.go(home(), now); };
  stage.rig.home = home; stage.onresize = () => { settle(); stage.rig.go(home(), true); if (box) draw(); };
  A.$('#cam').addEventListener('click', (ev) => { const b = ev.target.closest('button'); if (b) look(b.dataset.v); });
  A.$('#info').addEventListener('click', () => (drawer.isOpen && S.sel < 0 ? drawer.close() : panel()));
  A.$('#table').addEventListener('click', (ev) => { const t = A.$('#twin'); t.hidden = !t.hidden; ev.target.setAttribute('aria-pressed', String(!t.hidden)); if (!t.hidden) table(); });
  addEventListener('keydown', (ev) => { if (ev.target.closest && ev.target.closest('input,select,dialog')) return; if (ev.key === 'Escape') { if (drawer.isOpen) drawer.close(); else if (S.set >= 0) pickSet(S.set); } const v = { a: 'angle', f: 'front', t: 'top' }[ev.key]; if (v) look(v); const i = +ev.key; if (i >= 1 && i <= 4) only(OUTS[i - 1]); });
  addEventListener('atlas-layout', () => { setTimeout(() => stage.resize(), 30); setTimeout(() => { stage.resize(); if (box) draw(); }, 240); });
  addEventListener('resize', () => setTimeout(() => box && draw(), 60));
  function theme() {
    const dark = A.theme() === 'dark';
    stage.theme(dark, dark ? '#131313' : '#f4f4f4');
    for (const m of [mat, silk]) TONES.forEach((t, i) => m.userData.u.tC.value[i].set(css({ none: 'ink-3', hair: 'ink-3' }[t] || t)));
    rim.value.set(dark ? '#131313' : '#f4f4f4');
    floor.material.opacity = dark ? 0.42 : 0.17;
    for (const t of lab.items) t.color.set(css(t.token));
    stage.aim(V([-0.3, 1.3, 0.75]), 260, V([0, -10, 0]));
    lab.touch(); fill(); stage.invalidate();
  }
  addEventListener('atlas-theme', theme);
  if (still) { A.$('#hint').hidden = true; con.style.display = 'none'; }
  const [, tid] = /t=([\w-]+)/.exec(location.hash) || [], [, sid] = /s=([O\d]+)/.exec(location.hash) || [];
  settle(); look('angle', true); theme();
  if (tid) choose(X.cases.findIndex((c) => c.id === tid)); else if (sid) pickSet(X.sets.findIndex((s) => s.of.join('') === sid)); else refresh();
  const size = (c) => { const m = new T.Matrix4(); return c.goal.reduce((n, a, i) => { c.mesh.getMatrixAt(i, m); return n + (m.getMaxScaleOnAxis() > 0.02 && a > 0 ? 1 : 0); }, 0); };
  window.atlasCounts = () => ({ trials: new Set(seg.map((s) => s.i)).size, beads: size(beads), empty: new Set(ringOf.map((r) => r.set)).size, corners: size(corners), tokens: document.querySelectorAll('.tk').length, columns: document.querySelectorAll('.cl').length, stats: stage.stats() });
  window.atlasReady = Promise.all([document.fonts.ready, lab.ready]).then(() => true);
  const reset = () => { Object.assign(S, { sel: -1, set: -1, out: null }); drawer.close(); refresh(); };
  window.atlasView = { S, reset, choose, pickSet, only, look, panel, stage, lab, on, PATH, seg, stop, rods, LAP, T3: () => ({ stage }) };
})();
