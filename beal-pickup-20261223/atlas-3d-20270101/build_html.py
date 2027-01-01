"""Writes index.html: a self-contained 3D atlas (three.js r170 embedded, MIT licence in THREE-LICENSE.txt)."""
import json
data = open("atlas-data.json").read()
three = open("three.module.min.js").read()
assert "</script" not in three and "</script" not in data
JS = r"""
const THREE = await import(URL.createObjectURL(new Blob([document.getElementById('three-src').textContent], {type: 'text/javascript'})));
const D = JSON.parse(document.getElementById('atlas-data').textContent);
const C = {ink: 0x1d2330, gold: 0xd9a621, blue: 0x2d6cdf, grey: 0xaab2c0, red: 0xc0392b, green: 0x1e8a4c, white: 0xf4f4f4, rim: 0x8d97a8};
const SLOT = [0xe6194b, 0x3cb44b, 0x4363d8, 0xf58231, 0x911eb4, 0x46a0a0, 0xf032e6, 0x808000, 0x000075];
const view = document.getElementById('view'), labels = document.getElementById('labels');
const renderer = new THREE.WebGLRenderer({antialias: true, preserveDrawingBuffer: true});
renderer.setPixelRatio(Math.min(window.devicePixelRatio, 2)); view.appendChild(renderer.domElement);
const camera = new THREE.PerspectiveCamera(42, 1, 0.1, 200);
let rot = {th: 0.6, ph: 1.05, r: 14}, target = new THREE.Vector3(0, 0, 0);
function placeCam() { camera.position.set(target.x + rot.r * Math.sin(rot.ph) * Math.cos(rot.th), target.y + rot.r * Math.cos(rot.ph), target.z + rot.r * Math.sin(rot.ph) * Math.sin(rot.th)); camera.lookAt(target); }
let drag = null;
renderer.domElement.addEventListener('pointerdown', e => { drag = {x: e.clientX, y: e.clientY}; });
window.addEventListener('pointerup', () => drag = null);
window.addEventListener('pointermove', e => { if (!drag) return; rot.th += (e.clientX - drag.x) * 0.008; rot.ph = Math.min(3.0, Math.max(0.15, rot.ph - (e.clientY - drag.y) * 0.008)); drag = {x: e.clientX, y: e.clientY}; });
renderer.domElement.addEventListener('wheel', e => { e.preventDefault(); rot.r = Math.min(60, Math.max(4, rot.r * (1 + Math.sign(e.deltaY) * 0.08))); }, {passive: false});
function resize() { const w = view.clientWidth, h = view.clientHeight; renderer.setSize(w, h); camera.aspect = w / h; camera.updateProjectionMatrix(); }
window.addEventListener('resize', resize);
function baseScene() { const s = new THREE.Scene(); s.background = new THREE.Color(0xfbfcfe);
  s.add(new THREE.HemisphereLight(0xffffff, 0x8899aa, 1.1)); const d = new THREE.DirectionalLight(0xffffff, 1.6); d.position.set(6, 10, 8); s.add(d); return s; }
const mat = (c, o = {}) => new THREE.MeshStandardMaterial(Object.assign({color: c, roughness: 0.42, metalness: 0.08}, o));
const sphereGeo = new THREE.SphereGeometry(1, 40, 24);
function ball(c, r, o) { const m = new THREE.Mesh(sphereGeo, mat(c, o)); m.scale.setScalar(r); return m; }
function rodBetween(m, a, b, r) { const d = new THREE.Vector3().subVectors(b, a), L = d.length(); m.position.copy(a).addScaledVector(d, 0.5);
  m.scale.set(r, L, r); m.quaternion.setFromUnitVectors(new THREE.Vector3(0, 1, 0), d.clone().normalize()); }
const cylGeo = new THREE.CylinderGeometry(1, 1, 1, 20);
function rod(c, r = 0.05, o) { const m = new THREE.Mesh(cylGeo, mat(c, o)); m.userData.r = r; return m; }
let labelEls = [];
function label(text, cls = '') { const el = document.createElement('div'); el.className = 'lab ' + cls; el.textContent = text; labels.appendChild(el); const L = {el, pos: new THREE.Vector3(), on: true}; labelEls.push(L); return L; }
function clearLabels() { labels.innerHTML = ''; labelEls = []; }
function drawLabels() { const w = view.clientWidth, h = view.clientHeight;
  for (const L of labelEls) { const p = L.pos.clone().project(camera); const vis = L.on && p.z < 1;
    L.el.style.display = vis ? 'block' : 'none'; if (vis) { L.el.style.left = ((p.x + 1) / 2 * w) + 'px'; L.el.style.top = ((1 - p.y) / 2 * h) + 'px'; } } }
// ---------- 4D helpers
function gramSchmidt(vs) { const out = []; for (let v of vs) { v = v.slice(); for (const u of out) { const d = v.reduce((s, x, i) => s + x * u[i], 0); v = v.map((x, i) => x - d * u[i]); }
  const n = Math.hypot(...v); out.push(v.map(x => x / n)); } return out; }
function rot4(p, a, b) { const [x, y, z, w] = p; const ca = Math.cos(a), sa = Math.sin(a), cb = Math.cos(b), sb = Math.sin(b);
  return [x * ca - w * sa, y * cb - z * sb, y * sb + z * cb, x * sa + w * ca]; }
// ---------- scene 1: selected square as K5, excursion
const H = D.square.H, S = D.square.S, EDGE = D.square.edge_of;
const basis = gramSchmidt([[1, -1, 0, 0, 0], [1, 1, -2, 0, 0], [1, 1, 1, -3, 0], [1, 1, 1, 1, -4]]);
const SIM4 = [0, 1, 2, 3, 4].map(i => basis.map(u => { const e = [0, 0, 0, 0, 0].map((_, k) => (k === i ? 1 : 0) - 0.2); return e.reduce((s, x, k) => s + x * u[k], 0) * 5.0; }));
const state = {run: 'E96', step: 0, conv: 'B', play: false, t0: 0, shown: 0};
let S1 = null;
function buildS1() { const s = baseScene(); clearLabels();
  const verts = H.map((h, i) => { const m = ball(C.gold, 0.32); s.add(m); return {m, lab: label('axis ' + h, 'gold')}; });
  const edges = []; for (let i = 0; i < 5; i++) for (let j = i + 1; j < 5; j++) { const r = rod(C.blue, 0.045, {transparent: true, opacity: 0.55}); s.add(r);
    const mid = ball(C.blue, 0.13); s.add(mid); const sv = H[i] ^ H[j]; edges.push({i, j, r, mid, lab: label('S ' + sv, 'blue'), s: sv}); }
  const slots = [...Array(9).keys()].map(k => { const m = ball(SLOT[k], 0.2); const halo = new THREE.Mesh(new THREE.TorusGeometry(0.33, 0.05, 12, 40), mat(C.green));
    s.add(m); s.add(halo); return {m, halo, lab: label('', 'slot'), cur: new THREE.Vector3(), tgt: new THREE.Vector3()}; });
  const arc = new THREE.Mesh(new THREE.TubeGeometry(new THREE.CatmullRomCurve3([new THREE.Vector3(), new THREE.Vector3(0, 1, 0), new THREE.Vector3(0, 0, 1)]), 40, 0.04, 8), mat(C.red));
  s.add(arc); const ring = new THREE.Mesh(new THREE.TorusGeometry(6.3, 0.015, 8, 120), mat(C.grey)); ring.rotation.x = Math.PI / 2; s.add(ring);
  S1 = {s, verts, edges, slots, arc}; }
function simPos(i, t) { const p = rot4(SIM4[i], 0.12 * t, 0.07 * t); return new THREE.Vector3(p[0], p[1], p[2]); }
function slotTarget(k, grade, V3) { const hi = H.indexOf(grade); if (hi >= 0) return V3[hi].clone().multiplyScalar(1.13);
  const e = EDGE[grade]; if (e) { const a = V3[H.indexOf(e[0])], b = V3[H.indexOf(e[1])]; return a.clone().add(b).multiplyScalar(0.5).add(new THREE.Vector3(0, 0.32, 0)); }
  const ang = (k / 9) * Math.PI * 2; return new THREE.Vector3(6.3 * Math.cos(ang), 0, 6.3 * Math.sin(ang)); }
function updateS1(time) { const run = D.runs[state.run]; const st = run.steps[state.step]; const V3 = H.map((_, i) => simPos(i, time));
  S1.verts.forEach((v, i) => { v.m.position.copy(V3[i]); v.lab.pos.copy(V3[i]).add(new THREE.Vector3(0, 0.55, 0)); });
  S1.edges.forEach(e => { rodBetween(e.r, V3[e.i], V3[e.j], 0.045); const mid = V3[e.i].clone().add(V3[e.j]).multiplyScalar(0.5); e.mid.position.copy(mid); e.lab.pos.copy(mid).add(new THREE.Vector3(0, -0.3, 0)); });
  const sg = state.conv === 'A' ? st.signA : st.signB;
  S1.slots.forEach((sl, k) => { sl.tgt.copy(slotTarget(k, st.grades[k], V3)); sl.cur.lerp(sl.tgt, 0.12); sl.m.position.copy(sl.cur); sl.halo.position.copy(sl.cur);
    sl.halo.lookAt(camera.position); sl.halo.visible = sg[k] !== null; sl.halo.material.color.setHex(sg[k] ? C.red : C.green);
    sl.lab.el.textContent = 'slot ' + k + ': ' + st.grades[k] + (sg[k] === null ? '' : (sg[k] ? '  (−)' : '  (+)')); sl.lab.pos.copy(sl.cur).add(new THREE.Vector3(0.0, -0.5, 0)); });
  if (state.step > 0) { const [a, b] = run.word[state.step - 1]; const pa = S1.slots[a].cur, pb = S1.slots[b].cur;
    const mid = pa.clone().add(pb).multiplyScalar(0.5).add(new THREE.Vector3(0, 1.6, 0));
    S1.arc.geometry.dispose(); S1.arc.geometry = new THREE.TubeGeometry(new THREE.CatmullRomCurve3([pa.clone(), mid, pb.clone()]), 40, 0.045, 8); S1.arc.visible = true; } else S1.arc.visible = false; }
// ---------- scene 2: nine-slot bank graph
let S2 = null;
function buildS2() { const s = baseScene(); clearLabels(); const pos = [...Array(9).keys()].map(k => { const a = k / 9 * Math.PI * 2; return new THREE.Vector3(4.6 * Math.cos(a), 1.2 * Math.sin(3 * a), 4.6 * Math.sin(a)); });
  const nodes = pos.map((p, k) => { const m = ball(C.grey, 0.38); m.position.copy(p); s.add(m); const L = label('', 'slot'); L.pos.copy(p).add(new THREE.Vector3(0, 0.7, 0)); return {m, L}; });
  const rods = []; for (let a = 0; a < 9; a++) for (let c = a + 1; c < 9; c++) { const r = rod(C.ink, 0.035); rodBetween(r, pos[a], pos[c], 0.035); s.add(r); rods.push({a, c, r}); }
  S2 = {s, pos, nodes, rods}; }
function updateS2() { const run = D.runs[state.run], st = run.steps[state.step];
  S2.nodes.forEach((n, k) => { const g = st.grades[k]; n.m.material.color.setHex(H.includes(g) ? C.gold : S.includes(g) ? C.blue : C.grey); n.L.el.textContent = 'slot ' + k + ' · ' + g; });
  S2.rods.forEach(({a, c, r}) => { const on = st.adj[a][c] === 1; r.visible = on; const both = H.includes(st.grades[a]) && H.includes(st.grades[c]); r.material.color.setHex(both ? C.gold : C.ink); r.scale.x = r.scale.z = both ? 0.07 : 0.03; });
  let w = ''; if (state.step > 0) { const [a, b] = run.word[state.step - 1]; w = `write: slot ${a} → slot ${b} (comparison b = ${D.runs[state.run].steps[state.step - 1].adj[a][b]})`; }
  document.getElementById('s2info').textContent = w; }
// ---------- scene 3: tesseract of cross matrices
let S3 = null;
function buildS3() { const s = baseScene(); clearLabels(); const V = D.cross.map(c => c.M.map(x => x - 0.5));
  const nodes = D.cross.map(c => { const m = ball({silent: C.grey, phase: C.gold, mixed: C.blue}[c.class], 0.22); s.add(m); return {m, L: label(c.M.slice(0, 2).join('') + '/' + c.M.slice(2).join(''), c.class)}; });
  const edges = []; for (let a = 0; a < 16; a++) for (let b = a + 1; b < 16; b++) { let d = 0; for (let k = 0; k < 4; k++) d += Math.abs(V[a][k] - V[b][k]); if (d === 1) { const r = rod(C.grey, 0.025); s.add(r); edges.push({a, b, r}); } }
  S3 = {s, V, nodes, edges}; }
function updateS3(t) { const P = S3.V.map(v => { const p = rot4(v, 0.35 * t, 0.22 * t); const k = 4.2 / (2.4 - p[3]); return new THREE.Vector3(p[0] * k * 2.2, p[1] * k * 2.2, p[2] * k * 2.2); });
  S3.nodes.forEach((n, i) => { n.m.position.copy(P[i]); n.L.pos.copy(P[i]).add(new THREE.Vector3(0, 0.45, 0)); }); S3.edges.forEach(e => rodBetween(e.r, P[e.a], P[e.b], 0.025)); }
// ---------- scene 4: B16 moment curve
let S4 = null, partner = 0;
function buildS4() { const s = baseScene(); clearLabels(); const sc = 4.0; const pts = [];
  for (let i = 0; i <= 160; i++) { const t = -1.08 + 2.16 * i / 160; pts.push(new THREE.Vector3(t * sc, t * t * sc, t * t * t * sc)); }
  s.add(new THREE.Mesh(new THREE.TubeGeometry(new THREE.CatmullRomCurve3(pts), 300, 0.03, 8), mat(C.grey)));
  const p = D.b16[partner]; const grp = new THREE.Group(); s.add(grp); const cnt = (arr) => { const m = new Map(); arr.forEach(x => m.set(x, (m.get(x) || 0) + 1)); return m; };
  const cen = new THREE.Vector3(p.centroid[0] * sc, p.centroid[1] * sc, p.centroid[2] * sc);
  for (const [t, n] of cnt(p.tB)) { const q = new THREE.Vector3(t * sc, t * t * sc, t * t * t * sc); const m = ball(C.blue, 0.07 + 0.025 * Math.sqrt(n)); m.position.copy(q); grp.add(m);
    const r = rod(C.blue, 0.008, {transparent: true, opacity: 0.35}); rodBetween(r, q, cen, 0.008); grp.add(r); }
  for (const [t, n] of cnt(p.tA)) { const q = new THREE.Vector3(t * sc, t * t * sc, t * t * t * sc); const m = ball(C.gold, 0.13 + 0.04 * n); m.position.copy(q); grp.add(m);
    const r = rod(C.gold, 0.016, {transparent: true, opacity: 0.6}); rodBetween(r, q, cen, 0.016); grp.add(r); }
  const c1 = ball(C.white, 0.2, {emissive: 0x333333}); c1.position.copy(cen); grp.add(c1);
  const ringA = new THREE.Mesh(new THREE.TorusGeometry(0.34, 0.04, 12, 40), mat(C.gold)); ringA.position.copy(cen); grp.add(ringA);
  const ringB = new THREE.Mesh(new THREE.TorusGeometry(0.46, 0.04, 12, 40), mat(C.blue)); ringB.position.copy(cen); ringB.rotation.x = Math.PI / 2; grp.add(ringB);
  const L = label('common centroid of A (7) and B (' + p.m + ')', 'gold'); L.pos.copy(cen).add(new THREE.Vector3(0, -0.9, 0));
  S4 = {s}; const f = (x) => x.toFixed(6);
  document.getElementById('s4info').innerHTML = `<b>m = ${p.m}</b> (${p.source}). Normalized centroid, moments 1–6, identical for A and B (checked exactly in fractions): <code>${p.centroid.map(f).join(', ')}</code>. Seventh mean ${p.seventh_mean_differs ? 'differs' : 'also equal (symmetric pair); the eighth differs'}.`; }
// ---------- scene 5: record landscape
let S5 = null;
function buildS5() { const s = baseScene(); clearLabels(); const keys = ['E36', 'E67', 'E96', 'E99', 'E100', 'U36', 'U67', 'U96', 'U99', 'U100'];
  keys.forEach((k, n) => { const c = D.costs[k]; const row = n < 5 ? -1.6 : 1.6, col = (n % 5 - 2) * 2.2;
    const h1 = c.bits * 0.5, h2 = Math.log2(c.best_signed_patterns) * 0.5;
    const b1 = new THREE.Mesh(new THREE.BoxGeometry(0.7, h1, 0.7), mat(C.ink)); b1.position.set(col - 0.42, h1 / 2, row); s.add(b1);
    const b2 = new THREE.Mesh(new THREE.BoxGeometry(0.7, Math.max(h2, 0.02), 0.7), mat(C.gold)); b2.position.set(col + 0.42, h2 / 2, row); s.add(b2);
    const L = label(`${k}: N = ${c.N} · ${c.bits} bits · signs ≤ ${Math.log2(c.best_signed_patterns).toFixed(1)}`, ''); L.pos.set(col, h1 + 0.5, row); });
  const grid = new THREE.GridHelper(14, 14, 0xc5ccd8, 0xe3e7ee); s.add(grid); S5 = {s}; }
// ---------- scene 6: symmetric short lists, class laws over residues mod 30
let S6 = null, symM = '33';
function buildS6() { const s = baseScene(); clearLabels(); const code = D.sym[symM]; const sc = 0.2, off = -2.9;
  const trip = []; for (let a = 0; a < 30; a++) for (let b = a; b < 30; b++) for (let c = b; c < 30; c++) trip.push([a, b, c]);
  const pass = [], fail3 = [], fail2 = [], fail5 = [];
  trip.forEach((t, i) => { const k = +code[i]; if (k === 0) pass.push(t); else if (k & 2) fail3.push(t); else if (k & 1) fail2.push(t); else fail5.push(t); });
  const put = (list, color, size, o) => { if (!list.length) return; const g = new THREE.BoxGeometry(size, size, size);
    const im = new THREE.InstancedMesh(g, mat(color, o), list.length); const M = new THREE.Matrix4();
    list.forEach((t, i) => { M.makeTranslation(off + t[0] * sc, off + t[2] * sc, off + t[1] * sc); im.setMatrixAt(i, M); }); s.add(im); };
  put(pass, C.gold, 0.19); put(fail2, C.blue, 0.07, {transparent: true, opacity: 0.55}); put(fail5, C.red, 0.07, {transparent: true, opacity: 0.55});
  put(fail3, C.ink, 0.035, {transparent: true, opacity: 0.25});
  const P = (a, b, c) => new THREE.Vector3(off + a * sc, off + c * sc, off + b * sc); const V = [P(0, 0, 0), P(0, 0, 29), P(0, 29, 29), P(29, 29, 29)];
  for (let i = 0; i < 4; i++) for (let j = i + 1; j < 4; j++) { const r = rod(C.rim, 0.012); rodBetween(r, V[i], V[j], 0.012); s.add(r); }
  const lab = (t, p) => { const L = label(t, ''); L.pos.copy(p); }; lab('a1 = a2 = a3 = 0', V[0]); lab('a3 = 29', V[1]); lab('a2 = a3 = 29', V[2]); lab('all 29', V[3]);
  S6 = {s}; const n = {pass: pass.length, f3: fail3.length, f2: fail2.length, f5: fail5.length};
  const verdict = {'26': 'Nothing survives in lowest form, and the one-class lists reduce by 3: no symmetric partner (descent).',
    '33': 'Only lists with every a<sub>i</sub> divisible by 3 survive (the period-3 lattice in gold); B is then forced into the same class, so the pair reduces by 3: no symmetric partner (descent).',
    '34': 'Lists with mixed classes mod 3 survive; parity keeps those with 0 or 2 of the a<sub>i</sub> even. Still open.',
    '39': 'Control: the known symmetric partner A4 = 7·{0, ±1, ±1, ±2} lies in the gold set.', '71': 'Control: the known symmetric partner A1 = 7·{0, ±1, ±1, ±3} lies in the gold set.'}[symM];
  document.getElementById('s6info').innerHTML = `<b>m = ${symM}</b>: ${n.pass} of 4,960 residue triples pass all three laws (gold); ${n.f3} fail the cube-root law (dark dots), ${n.f2} only parity (blue), ${n.f5} only the fifth-root law (red). ${verdict}`; }
// ---------- scene 7: the silent shifts of the source, as a 4-cube
let S7 = null;
function buildS7() { const s = baseScene(); clearLabels(); const pts = D.shift.points; const V = pts.map(p => p.c.map(x => x - 0.5));
  const nodes = pts.map(p => { const m = ball({zero: C.grey, refused: C.green, blind: C.red}[p.kind], p.kind === 'zero' ? 0.16 : 0.24); s.add(m);
    return {m, L: label(p.z === 0 ? 'true source (z = 0)' : `z = ${p.z}` + (p.kind === 'blind' ? ` · paid reads ${p.paid.join(', ')}` : ''), p.kind === 'refused' ? '' : p.kind === 'blind' ? '' : '')}; });
  const edges = []; for (let a = 0; a < 16; a++) for (let b = a + 1; b < 16; b++) { let d = 0; for (let k = 0; k < 4; k++) d += Math.abs(V[a][k] - V[b][k]);
    if (d === 1) { const same = pts[a].c[3] === pts[b].c[3]; const r = rod(same ? (pts[a].c[3] ? C.green : C.red) : C.grey, same ? 0.03 : 0.015, same ? {} : {transparent: true, opacity: 0.5}); s.add(r); edges.push({a, b, r}); } }
  S7 = {s, V, nodes, edges}; }
function updateS7(t) { const P = S7.V.map(v => { const p = rot4(v, 0.3 * t, 0.19 * t); const k = 4.2 / (2.4 - p[3]); return new THREE.Vector3(p[0] * k * 2.2, p[1] * k * 2.2, p[2] * k * 2.2); });
  S7.nodes.forEach((n, i) => { n.m.position.copy(P[i]); n.L.pos.copy(P[i]).add(new THREE.Vector3(0, 0.42, 0)); }); S7.edges.forEach(e => rodBetween(e.r, P[e.a], P[e.b], e.r.userData.r)); }
// ---------- app
const scenes = {1: [buildS1, (t) => updateS1(t)], 2: [buildS2, () => updateS2()], 3: [buildS3, (t) => updateS3(t)], 4: [buildS4, () => {}], 5: [buildS5, () => {}], 6: [buildS6, () => {}], 7: [buildS7, (t) => updateS7(t)]};
let cur = 1, scene = null;
function show(n) { cur = n; scenes[n][0](); scene = {1: () => S1.s, 2: () => S2.s, 3: () => S3.s, 4: () => S4.s, 5: () => S5.s, 6: () => S6.s, 7: () => S7.s}[n]();
  document.querySelectorAll('.tab').forEach(b => b.classList.toggle('on', +b.dataset.n === n)); document.querySelectorAll('.panel').forEach(p => p.style.display = +p.dataset.n === n ? 'block' : 'none');
  if (n === 4) { rot = {th: 0.9, ph: 1.13, r: 9}; target.set(0.4, 1.1, 0.3); } else if (n === 6) { rot = {th: 0.75, ph: 1.15, r: 13}; target.set(0, 0, 0); } else { rot.r = n === 5 ? 18 : 14; target.set(0, 0, 0); } }
document.querySelectorAll('.tab').forEach(b => b.onclick = () => show(+b.dataset.n));
const runSel = document.getElementById('run'); Object.keys(D.runs).forEach(k => { const o = document.createElement('option'); o.value = o.textContent = k; runSel.appendChild(o); }); runSel.value = 'E96';
const stepIn = document.getElementById('step');
function setStep(s) { state.step = Math.max(0, Math.min(10, s)); stepIn.value = state.step; const run = D.runs[state.run];
  let txt = `turn ${state.step} of 10` + (state.step === 0 ? ' · start bank' : state.step === 5 ? ' · hold point: all five axes present' : state.step === 10 ? ' · back at the start bank' : '');
  if (state.step > 0) { const [a, b] = run.word[state.step - 1]; txt += ` · actor slot ${a} writes slot ${b}` + (state.step > 5 ? (state.conv === 'B' ? ' (inverse sign)' : ' (uniform sign)') : ''); }
  if (state.step === 5) txt += ` · five-axis volume ${run.hold_volume > 0 ? '+1' : '−1'}`;
  if (state.step === 10) txt += ` · signs restored: ${state.conv === 'B' ? 'yes' : 'no'}`;
  document.getElementById('stepinfo').textContent = txt; const c = D.costs[state.run];
  document.getElementById('fam').textContent = `${state.run}: ${c.installs} installs, ${c.N} excursions, all ending on the start bank; saying which one needs ${c.bits} bits kept outside; the best fixed sign convention carries at most ${Math.log2(c.best_signed_patterns).toFixed(1)} bits.`; }
stepIn.oninput = () => setStep(+stepIn.value); runSel.onchange = () => { state.run = runSel.value; setStep(0); };
document.getElementById('prev').onclick = () => setStep(state.step - 1); document.getElementById('next').onclick = () => setStep(state.step + 1);
document.getElementById('play').onclick = (e) => { state.play = !state.play; e.target.textContent = state.play ? 'pause' : 'play'; };
document.getElementById('cA').onclick = () => { state.conv = 'A'; document.getElementById('cA').classList.add('on'); document.getElementById('cB').classList.remove('on'); setStep(state.step); };
document.getElementById('cB').onclick = () => { state.conv = 'B'; document.getElementById('cB').classList.add('on'); document.getElementById('cA').classList.remove('on'); setStep(state.step); };
const pSel = document.getElementById('partner'); D.b16.forEach((p, i) => { const o = document.createElement('option'); o.value = i; o.textContent = 'm = ' + p.m; pSel.appendChild(o); });
pSel.value = D.b16.findIndex(p => p.m === 47); partner = +pSel.value; pSel.onchange = () => { partner = +pSel.value; show(4); };
const mSel = document.getElementById('symm'); ['26', '33', '34', '39', '71'].forEach(k => { const o = document.createElement('option'); o.value = k; o.textContent = 'm = ' + k; mSel.appendChild(o); }); mSel.value = '33'; mSel.onchange = () => { symM = mSel.value; show(6); };
document.getElementById('spin').onclick = (e) => { spin = !spin; e.target.classList.toggle('on', spin); };
let spin = true, last = performance.now(), acc = 0;
resize(); show(1); setStep(0);
function frame(now) { const dt = (now - last) / 1000; last = now; const t = now / 1000;
  if (state.play) { acc += dt; if (acc > 1.1) { acc = 0; setStep(state.step >= 10 ? 0 : state.step + 1); } }
  if (spin && !drag) rot.th += dt * 0.08; placeCam(); scenes[cur][1](spin ? t : 0); renderer.render(scene, camera); drawLabels(); requestAnimationFrame(frame); }
requestAnimationFrame(frame);
window.__atlasReady = true;
"""
html = f"""<!DOCTYPE html><html lang="en"><head><meta charset="utf-8"><title>Obelisk joint work · 3D atlas</title>
<meta name="viewport" content="width=device-width, initial-scale=1"><style>
html,body{{margin:0;height:100%;font-family:system-ui,-apple-system,Segoe UI,sans-serif;color:#1d2330;background:#fbfcfe}}
#app{{display:grid;grid-template-columns:360px 1fr;height:100vh}}
#side{{padding:14px 16px;overflow:auto;border-right:1px solid #dde2ea;font-size:13.5px;line-height:1.45}}
h1{{font-size:17px;margin:0 0 4px}} .sub{{color:#5a6475;font-size:12.5px}} h2{{font-size:14px;margin:14px 0 6px}}
#view{{position:relative;overflow:hidden}} #labels{{position:absolute;inset:0;pointer-events:none}}
.lab{{position:absolute;transform:translate(-50%,-50%);font-size:11px;white-space:nowrap;padding:1px 5px;border-radius:4px;background:rgba(255,255,255,.78);color:#1d2330}}
.lab.gold{{color:#6b4e00;font-weight:600}} .lab.blue{{color:#1b4aa3}} .lab.slot{{font-size:10.5px}} .lab.phase{{color:#6b4e00;font-weight:700}} .lab.silent{{color:#59606c}} .lab.mixed{{color:#1b4aa3}}
button,select,input{{font-size:13px}} button{{padding:4px 9px;margin:2px;border:1px solid #9aa4b5;border-radius:5px;background:#fff;cursor:pointer}}
button.on,.tab.on{{background:#2d4a7a;color:#fff;border-color:#2d4a7a}} .tab{{width:100%;text-align:left;margin:3px 0}}
code{{background:#f3f5f9;padding:1px 4px;border-radius:3px;font-size:12px}} .panel{{display:none}} .key span{{display:inline-block;width:10px;height:10px;border-radius:50%;margin-right:4px}}
</style></head><body><div id="app"><div id="side">
<h1>Obelisk joint work · 3D atlas</h1>
<div class="sub">Lane claude/charming-lamport-jwhw0a · 1 January 2027 · every object computed and checked by <code>build_atlas.py</code> from the actual data. Drag to rotate, wheel to zoom.</div>
<h2>Scenes</h2>
<button class="tab" data-n="1">1 · Selected square as K5, and the excursion</button>
<button class="tab" data-n="2">2 · The nine-slot bank: live comparisons</button>
<button class="tab" data-n="3">3 · Sixteen cross matrices (a 4-cube)</button>
<button class="tab" data-n="4">4 · B16 partners on the moment curve</button>
<button class="tab" data-n="5">5 · Record-cost landscape</button>
<button class="tab" data-n="6">6 · B16 symmetric lists: class laws mod 30</button>
<button class="tab" data-n="7">7 · The source through the excursion (a 4-cube)</button>
<button id="spin" class="on">slow rotation</button>
<div class="panel" data-n="1"><h2>The finite reversible excursion</h2>
<div>The five axes H are the vertices of a 4-simplex (projected from 4D, slowly rotating in 4D); the ten S grades are its edges, exactly (h<sub>i</sub> + h<sub>j</sub> = S edge). Each coloured ball is one of the nine slots; slots outside the square sit on the outer ring. A red arc is the current write.</div>
</div>
<div class="panel" data-n="2"><h2>Live comparison graph</h2><div>Nine slots; a rod joins two slots whose grades compare positively (b = 1) at the current turn. Gold: axis H; blue: edge S; grey: outside the square. Gold rods join two axes.</div><div id="s2info" style="margin-top:6px;color:#5a6475"></div>
<div style="margin-top:6px">Guard law: two writes into one slot from anticommuting actors are never both allowed (the first makes the second comparison 1 + 1 = 0); over about 27.5 million pairs, no reordering ever changed signs without changing grades.</div></div>
<div class="panel" data-n="3"><h2>Order of two contacts</h2><div>The 16 cross matrices M (rows x, y; columns z, w) as the vertices of a 4-cube, rotating in 4D. Grey: all zero, UV = VU. Gold: all one, UV = −VU, the order is one retained sign. Blue: the 14 mixed, the signed actions of UV and VU differ.</div></div>
<div class="panel" data-n="4"><h2>Equal power means = common centroid</h2><div>On the normalized moment curve (t, t², t³), the 7 points of A (gold, size = multiplicity) and the m points of B (blue) have the same centroid (white, both rings). Moments 4–6 agree too (listed below).</div>
<div style="margin-top:6px">Partner <select id="partner"></select></div><div id="s4info" style="margin-top:6px"></div></div>
<div class="panel" data-n="5"><h2>Cost of the actual, against a same-image witness</h2><div>Dark: bits kept outside the bank needed to say which excursion occurred. Gold: the most any fixed sign convention can carry. The inverse-signed undo carries nothing.</div></div>
<div class="panel" data-n="6"><h2>Symmetric short lists, all at once</h2><div>A symmetric short list is c + 7·{{0, ±a1, ±a2, ±a3}}. The class laws at 2, 3 and 5 depend only on the a<sub>i</sub> mod 30, so the 4,960 sorted residue triples (a1 ≤ a2 ≤ a3, a tetrahedron in the 30 × 30 × 30 cube) cover every symmetric list of any size. Gold cubes pass all three laws. NEW-RESULTS section 45.</div>
<div style="margin-top:6px">Length <select id="symm"></select></div><div id="s6info" style="margin-top:6px"></div></div>
<div class="panel" data-n="7"><h2>What the excursion's guard catches</h2><div>The 16 silent shifts z of the admitted axis (h → h + z, invisible to the square) form a 4-cube, rotating in 4D. Green: the 8 shifts that some guarded write refuses, so the excursion reads them for free; this is one linear read (comparison with 1). Red: the 7 that pass every guard of every install, a 3-dimensional subspace (with the true source, the red cube). Each needs paid reads; comparisons with 8, 16 and 128 catch all 7, and no 2 reads do. Bank E, axis 96; theorems E5 and E6.</div></div>
<h2>Excursion controls</h2>
<div>run <select id="run"></select> <button id="prev">◀</button><button id="play">play</button><button id="next">▶</button></div>
<input id="step" type="range" min="0" max="10" value="0" style="width:100%">
<div>undo signs <button id="cA">uniform (A)</button><button id="cB" class="on">inverse (B)</button></div>
<div id="stepinfo" style="margin-top:6px;font-weight:600"></div>
<div id="fam" style="margin-top:6px;color:#5a6475"></div>
<h2>Also in this folder</h2>
<div><code>plates/</code> (eight matplotlib plates, PNG and SVG) · <code>cad/</code> (GLB with colours, and STL) · <code>renders/</code> · <code>build_atlas.py</code>, <code>build_plates_cad.py</code>, <code>build_html.py</code>.</div>
</div><div id="view"><div id="labels"></div></div></div>
<script type="text/plain" id="three-src">{three}</script>
<script type="application/json" id="atlas-data">{data}</script>
<script type="module">{JS}</script></body></html>"""
open("index.html", "w").write(html)
print("index.html", len(html) // 1024, "KB")
