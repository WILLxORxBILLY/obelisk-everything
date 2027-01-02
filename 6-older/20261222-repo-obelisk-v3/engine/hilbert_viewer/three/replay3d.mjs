// Three.js 3D replay ([R-028]) for experiments that export the native-cell replay data shape:
//   cells [{a, b, theta, active, coalesced}], selected, hosts [{name, slope, kind}],
//   clouds {host: [x, y, z, ...]}, truth [[x, y, z]], paths {model: [[x, y, z]]},
//   summary / summary_placed / checks / fits / pc_share.
// Bundled by build-replay3d.mjs into one self-contained HTML file (no network at view time).
import * as THREE from 'three';
import { OrbitControls } from 'three/examples/jsm/controls/OrbitControls.js';
import { Line2 } from 'three/examples/jsm/lines/Line2.js';
import { LineMaterial } from 'three/examples/jsm/lines/LineMaterial.js';
import { LineGeometry } from 'three/examples/jsm/lines/LineGeometry.js';

const D = JSON.parse(document.getElementById('model-data').textContent);
const css = (n) => getComputedStyle(document.documentElement).getPropertyValue(n).trim();
const MODELS = Object.keys(D.paths);
const MCOL = ['--m0', '--m1', '--m2', '--m3', '--m4'];
const TAU = 2 * Math.PI;

// ---------------------------------------------------------------- colour: cyclic map for theta
// Constant lightness and chroma in OKLCH, hue = theta: no false seam at 0 / 2 pi and no hue
// looks brighter than another (a cyclic map in the spirit of colorcet's CET-C maps).
function oklchToRgb(L, C, h) {
  const a = C * Math.cos(h), b = C * Math.sin(h);
  const l_ = L + 0.3963377774 * a + 0.2158037573 * b;
  const m_ = L - 0.1055613458 * a - 0.0638541728 * b;
  const s_ = L - 0.0894841775 * a - 1.2914855480 * b;
  const l = l_ ** 3, m = m_ ** 3, s = s_ ** 3;
  const lin = [4.0767416621 * l - 3.3077115913 * m + 0.2309699292 * s,
    -1.2684380046 * l + 2.6097574011 * m - 0.3413193965 * s,
    -0.0041960863 * l - 0.7034186147 * m + 1.7076147010 * s];
  return lin.map((v) => { v = Math.min(1, Math.max(0, v)); return v <= 0.0031308 ? 12.92 * v : 1.055 * v ** (1 / 2.4) - 0.055; });
}
const isDark = () => matchMedia('(prefers-color-scheme: dark)').matches && document.documentElement.dataset.theme !== 'light'
  || document.documentElement.dataset.theme === 'dark';
const thetaColor = (th) => new THREE.Color().setRGB(...oklchToRgb(isDark() ? 0.75 : 0.62, 0.13, th), THREE.SRGBColorSpace);

// ---------------------------------------------------------------- shared view plumbing

function makeView(container, label) {
  const renderer = new THREE.WebGLRenderer({ antialias: true, alpha: true });
  renderer.setPixelRatio(Math.min(2, window.devicePixelRatio || 1));
  container.appendChild(renderer.domElement);
  renderer.domElement.setAttribute('aria-label', label);
  const scene = new THREE.Scene();
  const camera = new THREE.PerspectiveCamera(35, 1, 0.01, 100);
  camera.up.set(0, 0, 1); // height is z, as in canon's (r, theta, h)
  const controls = new OrbitControls(camera, renderer.domElement);
  controls.enableDamping = true;
  const labels = document.createElement('div');
  labels.className = 'labels';
  container.appendChild(labels);
  const view = { renderer, scene, camera, controls, container, labels, tags: [], lines: [] };
  const resize = () => {
    const w = container.clientWidth, h = Math.round(w * (container.dataset.aspect ? +container.dataset.aspect : 0.95));
    renderer.setSize(w, h, false);
    renderer.domElement.style.width = `${w}px`;
    renderer.domElement.style.height = `${h}px`;
    camera.aspect = w / h;
    camera.updateProjectionMatrix();
    for (const m of view.lines) m.resolution.set(w, h);
  };
  new ResizeObserver(resize).observe(container);
  resize();
  scene.add(new THREE.AmbientLight(0xffffff, 1.6));
  const sun = new THREE.DirectionalLight(0xffffff, 1.4);
  sun.position.set(2, -3, 4);
  scene.add(sun);
  return view;
}

function tag(view, text, pos, cls = '') {
  const el = document.createElement('span');
  el.textContent = text;
  if (cls) el.className = cls;
  view.labels.appendChild(el);
  view.tags.push({ el, pos: pos.clone() });
}

function clearTags(view) { view.labels.innerHTML = ''; view.tags = []; }

function placeTags(view) {
  const w = view.renderer.domElement.clientWidth, h = view.renderer.domElement.clientHeight;
  const v = new THREE.Vector3();
  for (const t of view.tags) {
    v.copy(t.pos).project(view.camera);
    const hidden = v.z > 1;
    t.el.style.display = hidden ? 'none' : '';
    t.el.style.transform = `translate(${((v.x + 1) / 2) * w + 6}px, ${((1 - v.y) / 2) * h - 8}px)`;
  }
}

function fatLine(view, points, color, width, dashed = false, opacity = 1) {
  const g = new LineGeometry();
  g.setPositions(points.flatMap((p) => [p.x, p.y, p.z]));
  const m = new LineMaterial({ color, linewidth: width, dashed, dashSize: 0.02, gapSize: 0.015, transparent: opacity < 1, opacity });
  m.resolution.set(view.renderer.domElement.clientWidth, view.renderer.domElement.clientHeight);
  view.lines.push(m);
  const line = new Line2(g, m);
  if (dashed) line.computeLineDistances();
  return line;
}

function dispose(group) {
  group.traverse((o) => {
    if (o.geometry) o.geometry.dispose();
    if (o.material) {
      for (const m of [].concat(o.material)) m.dispose();
    }
  });
  group.clear();
}

// ---------------------------------------------------------------- interior view (host geometry)

let host = 0, zoom = true;
const interior = makeView(document.getElementById('cone'), 'Interior: host geometry, cells and the selected cell\'s native density');
const hostGroup = new THREE.Group();
interior.scene.add(hostGroup);

const surfFn = (h) => (Dd, th) => (h.kind === 'cone'
  ? new THREE.Vector3(h.slope * Dd * Math.cos(th), h.slope * Dd * Math.sin(th), 1 - Dd)
  : new THREE.Vector3(Math.cos(th), Math.sin(th), 1 - Dd * Dd * Dd));

function surfaceMesh(sp) {
  const nD = 48, nT = 120, pos = [], idx = [];
  for (let i = 0; i <= nD; i++) for (let j = 0; j <= nT; j++) { const p = sp(i / nD, (j / nT) * TAU); pos.push(p.x, p.y, p.z); }
  for (let i = 0; i < nD; i++) for (let j = 0; j < nT; j++) {
    const a = i * (nT + 1) + j, b = a + nT + 1;
    idx.push(a, b, a + 1, b, b + 1, a + 1);
  }
  const g = new THREE.BufferGeometry();
  g.setAttribute('position', new THREE.Float32BufferAttribute(pos, 3));
  g.setIndex(idx);
  g.computeVertexNormals();
  return new THREE.Mesh(g, new THREE.MeshStandardMaterial({
    color: new THREE.Color(css('--surface')), transparent: true, opacity: 0.35, side: THREE.DoubleSide,
    depthWrite: false, roughness: 0.9, metalness: 0,
  }));
}

function gridLines(sp) {
  const pts = [];
  for (let i = 1; i <= 10; i++) for (let j = 0; j < 72; j++) { pts.push(sp(i / 10, (j / 72) * TAU), sp(i / 10, ((j + 1) / 72) * TAU)); }
  for (let j = 0; j < 24; j++) for (let i = 0; i < 20; i++) { pts.push(sp(i / 20, (j / 24) * TAU), sp((i + 1) / 20, (j / 24) * TAU)); }
  const g = new THREE.BufferGeometry().setFromPoints(pts);
  return new THREE.LineSegments(g, new THREE.LineBasicMaterial({ color: new THREE.Color(css('--line')), transparent: true, opacity: 0.8 }));
}

function sphere(pos, r, color) {
  const m = new THREE.Mesh(new THREE.SphereGeometry(r, 18, 12), new THREE.MeshStandardMaterial({ color, roughness: 0.5 }));
  m.position.copy(pos);
  return m;
}

function buildHost() {
  dispose(hostGroup);
  interior.lines = [];
  clearTags(interior);
  const h = D.hosts[host], sp = surfFn(h);
  hostGroup.add(surfaceMesh(sp), gridLines(sp));

  // every cell's two peak spots (setpoints P_r, P_v) on the boundary, coloured by theta
  const peaks = D.cells.filter((c) => !c.coalesced);
  const inst = new THREE.InstancedMesh(new THREE.SphereGeometry(0.011, 10, 8), new THREE.MeshStandardMaterial({ roughness: 0.6 }), peaks.length * 2);
  const mtx = new THREE.Matrix4(), silent = new THREE.Color(css('--neg'));
  peaks.forEach((c, i) => {
    [1 - c.a, 1 - c.b].forEach((Dd, k) => {
      mtx.makeTranslation(sp(Dd, c.theta));
      inst.setMatrixAt(2 * i + k, mtx);
      inst.setColorAt(2 * i + k, c.active ? thetaColor(c.theta) : silent);
    });
  });
  hostGroup.add(inst);
  for (const c of D.cells.filter((x) => x.coalesced)) {
    const p = sp(1 - c.a, c.theta);
    hostGroup.add(sphere(p, 0.018, new THREE.Color(css('--wo'))));
    tag(interior, 'coalesced (d = 0)', p, 'small');
  }

  // the selected cell's native density cloud p = phi^2
  const cl = D.clouds[h.name];
  const cg = new THREE.BufferGeometry();
  cg.setAttribute('position', new THREE.Float32BufferAttribute(cl, 3));
  hostGroup.add(new THREE.Points(cg, new THREE.PointsMaterial({
    color: new THREE.Color(css('--pos')), size: 0.012, transparent: true, opacity: 0.55, depthWrite: false,
  })));

  // the selected cell: peaks, axle P -> Phi(P) and arms (cones only; the twin does not carry the exterior)
  const c = D.cells[D.selected], Da = 1 - c.a, Db = 1 - c.b, th = c.theta;
  const pr = sp(Da, th), pv = sp(Db, th), ink = new THREE.Color(css('--ink')), acc = new THREE.Color(css('--accent'));
  hostGroup.add(sphere(pr, 0.016, ink), sphere(pv, 0.016, ink));
  tag(interior, 'P_r', pr);
  tag(interior, 'P_v', pv);
  if (h.kind === 'cone') {
    const k = h.slope;
    const cell = new THREE.Vector3(k * Db * Math.cos(th), k * Db * Math.sin(th), 1 - Da);
    const part = new THREE.Vector3(k * Da * Math.cos(th), k * Da * Math.sin(th), 1 - Db);
    hostGroup.add(fatLine(interior, [cell, part], acc, 2.5));
    hostGroup.add(fatLine(interior, [cell, pr], acc, 1.5, true), fatLine(interior, [cell, pv], acc, 1.5, true));
    hostGroup.add(sphere(cell, 0.014, acc), sphere(part, 0.014, acc));
    tag(interior, 'P', cell);
    tag(interior, 'Φ(P)', part);
    const apex = new THREE.Vector3(0, 0, 1);
    hostGroup.add(sphere(apex, 0.012, ink));
    tag(interior, 'apex (A)', apex);
  }
  document.getElementById('cone-legend').innerHTML =
    `<span><span class="sw" style="background:${css('--pos')}"></span>samples of p = φ² for cell ${D.selected}</span>`
    + `<span><span class="sw" style="background:${css('--ink')}"></span>its peaks P_r, P_v</span>`
    + (h.kind === 'cone' ? `<span><span class="sw" style="background:${css('--accent')}"></span>axle P → Φ(P) (solid), arms (dashed)</span>`
      : '<span>twin: r′ = r/D, height D³/3 (drawn ×3); the exterior is not carried</span>')
    + `<span><span class="sw cyc"></span>other cells' peaks, coloured by θ</span>`
    + `<span><span class="sw" style="background:${css('--neg')}"></span>silent cells (α = 0)</span>`;
  frameInterior();
}

function frameInterior() {
  const h = D.hosts[host], sp = surfFn(h), c = D.cells[D.selected];
  const mid = sp(1 - (c.a + c.b) / 2, c.theta);
  if (zoom) {
    interior.controls.target.copy(mid);
    // face the cell's meridional plane (as the 2D replay does), so P, Phi(P), P_r, P_v separate
    const out = new THREE.Vector3(-Math.sin(c.theta), Math.cos(c.theta), 0.15).normalize();
    interior.camera.position.copy(mid).addScaledVector(out, 1.6);
  } else {
    const r = h.kind === 'cone' ? h.slope : 1;
    interior.controls.target.set(0, 0, 0.5);
    interior.camera.position.set(1.7 * r + 0.8, -1.7 * r - 0.8, 1.2 + 0.5 * r);
  }
  interior.controls.update();
}

const hb = document.getElementById('hostbar');
D.hosts.forEach((h, i) => {
  const b = document.createElement('button');
  b.textContent = h.name;
  b.setAttribute('aria-pressed', String(i === host));
  b.onclick = () => { host = i; [...hb.children].forEach((x, j) => x.setAttribute('aria-pressed', String(j === i))); buildHost(); };
  hb.appendChild(b);
});
document.getElementById('zoom').onclick = (e) => { zoom = !zoom; e.currentTarget.setAttribute('aria-pressed', String(zoom)); frameInterior(); };

// ---------------------------------------------------------------- Hilbert view (returns S a)

const TRAIL = 40;
let t = D.truth.length - 1, playing = null;
const shown = new Set([MODELS[0], MODELS[3], MODELS[4]]);
const hil = makeView(document.getElementById('hil'), 'Hilbert space: held-out returns and each model\'s forecast, top three principal directions');
let ext = 1e-9;
for (const p of D.truth) for (let k = 0; k < 3; k++) ext = Math.max(ext, Math.abs(p[k]));
const SC = 1 / ext; // fit the truth into the unit cube
const V = (p) => new THREE.Vector3(p[0] * SC, p[1] * SC, p[2] * SC);
const staticGroup = new THREE.Group(), trailGroup = new THREE.Group();
hil.scene.add(staticGroup, trailGroup);

function buildHilStatic() {
  dispose(staticGroup);
  clearTags(hil);
  const muted = new THREE.Color(css('--muted'));
  ['PC1', 'PC2', 'PC3'].forEach((lab, k) => {
    const a = [0, 0, 0], b = [0, 0, 0];
    a[k] = -1.1; b[k] = 1.1;
    staticGroup.add(new THREE.Line(new THREE.BufferGeometry().setFromPoints([new THREE.Vector3(...a), new THREE.Vector3(...b)]),
      new THREE.LineBasicMaterial({ color: muted })));
    tag(hil, lab, new THREE.Vector3(...b), 'small');
  });
  // the whole held-out truth trajectory, faint, so its 3D shape stays visible
  staticGroup.add(new THREE.Line(new THREE.BufferGeometry().setFromPoints(D.truth.map(V)),
    new THREE.LineBasicMaterial({ color: new THREE.Color(css('--ink')), transparent: true, opacity: 0.12 })));
  hil.camera.position.set(2.4, -3.0, 1.9);
  hil.controls.target.set(0, 0, 0);
  hil.controls.update();
}

function buildTrail() {
  dispose(trailGroup);
  hil.lines = [];
  const lo = Math.max(0, t - TRAIL);
  const seg = (arr) => arr.slice(lo, t + 1).map(V);
  const ink = new THREE.Color(css('--ink'));
  trailGroup.add(fatLine(hil, seg(D.truth), ink, 3));
  trailGroup.add(sphere(V(D.truth[t]), 0.03, ink));
  MODELS.forEach((m, i) => {
    if (!shown.has(m)) return;
    const col = new THREE.Color(css(MCOL[i]));
    trailGroup.add(fatLine(hil, seg(D.paths[m]), col, 2, true));
    trailGroup.add(sphere(V(D.paths[m][t]), 0.022, col));
  });
  document.getElementById('where').textContent = `held-out event ${t + 1} / ${D.truth.length}`;
  document.getElementById('hil-legend').innerHTML = `<span><span class="sw" style="background:${css('--ink')}"></span>truth (data from canon's 45° law, seed 1); faint: the whole held-out run</span>`
    + MODELS.map((m, i) => (shown.has(m) ? `<span><span class="sw" style="background:${css(MCOL[i])}"></span>${m} forecast (NMSE ${D.fits[m].test_nmse.toFixed(4)})</span>` : '')).join('')
    + `<span>last ${TRAIL} events drawn bold</span>`;
}

const mb = document.getElementById('modelbar');
MODELS.forEach((m, i) => {
  const b = document.createElement('button');
  b.textContent = m;
  b.style.borderLeft = `4px solid ${css(MCOL[i])}`;
  b.setAttribute('aria-pressed', String(shown.has(m)));
  b.onclick = () => { shown.has(m) ? shown.delete(m) : shown.add(m); b.setAttribute('aria-pressed', String(shown.has(m))); buildTrail(); };
  mb.appendChild(b);
});
const slider = document.getElementById('slider');
slider.max = D.truth.length - 1;
slider.value = t;
slider.oninput = () => { t = +slider.value; buildTrail(); };
document.getElementById('play').onclick = (e) => {
  const btn = e.currentTarget;
  if (playing) { clearInterval(playing); playing = null; btn.textContent = 'Play'; return; }
  if (t >= D.truth.length - 1) t = 0;
  btn.textContent = 'Pause';
  playing = setInterval(() => {
    t = Math.min(D.truth.length - 1, t + 1);
    slider.value = t;
    buildTrail();
    if (t >= D.truth.length - 1) { clearInterval(playing); playing = null; btn.textContent = 'Play'; }
  }, 60);
};

// ---------------------------------------------------------------- tables (same content as replay.html)

function table(summary, title) {
  const truths = Object.keys(summary), cols = Object.keys(summary[truths[0]].mean_test_nmse);
  let s = `<p class="note"><b>${title}</b></p><table><tr><th>data from ↓ / model →</th>${cols.map((c) => `<th>${c}</th>`).join('')}<th>true host wins</th></tr>`;
  for (const tr of truths) {
    const row = summary[tr].mean_test_nmse, best = cols.reduce((a, b) => (row[a] <= row[b] ? a : b));
    s += `<tr><td>${tr}</td>${cols.map((c) => `<td class="${c === best ? 'best' : ''}">${row[c].toFixed(4)}</td>`).join('')}<td>${summary[tr].true_host_wins}</td></tr>`;
  }
  return `${s}</table>`;
}
document.getElementById('tables').innerHTML = table(D.summary, 'Ring layout (7 rings, 97 cells + 1 coalesced; 3 silent)')
  + table(D.summary_placed, 'Cells placed by the learned map (60 cells; 5 silent)');
const ck = D.checks;
const rows = [
  ['Max |G − G_canon| over hosts', Math.max(...Object.values(ck.G_max_gap_vs_canon)).toExponential(1)],
  ...Object.entries(ck.A_rel_gap_vs_canon).map(([k, v]) => [`‖A − A_canon‖ / ‖A_canon‖, ${k}`, v.toFixed(3)]),
  ['‖K_H W − W H‖ (learned H on native cells)', ck.K_H_W_minus_W_H.toExponential(1)],
  ['‖[R, K_H]‖', ck.R_K_H_commutator.toExponential(1)],
  ['Silent cells: largest state change after a correction', ck.silent_cell_state_change_max.toExponential(1)],
  ['Silent cells: change in interior write when they are dropped', ck.silent_cell_interior_write_gap.toExponential(1)],
];
document.getElementById('checks').innerHTML = `<table>${rows.map((r) => `<tr><td>${r[0]}</td><td>${r[1]}</td></tr>`).join('')}</table>`;
document.getElementById('basis').textContent = `Hilbert-space basis: the three principal directions of the true held-out returns S a (${(100 * D.pc_share).toFixed(1)}% of their variance). Each model's one-step forecast before correction is drawn in the same basis. Drag to orbit, scroll or pinch to zoom, right-drag to pan.`;

// ---------------------------------------------------------------- run

function rebuildAll() { buildHost(); buildHilStatic(); buildTrail(); }
matchMedia('(prefers-color-scheme: dark)').addEventListener('change', rebuildAll);
rebuildAll();
function loop() {
  for (const v of [interior, hil]) { v.controls.update(); v.renderer.render(v.scene, v.camera); placeTags(v); }
  requestAnimationFrame(loop);
}
loop();
