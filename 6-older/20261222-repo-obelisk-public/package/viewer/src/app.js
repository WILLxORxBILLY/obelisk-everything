import './stage.js';
import {assessReading} from './reading.js';
import {mountWorkbench} from './workbench.js';
import * as CJ from './cells.js';
import * as FJ from './flow.js'; // tent/sector/sweep sections and the flow (tracker #21)
const cellPoint = c => { const r = 1 - c.height + c.departure; return { x: r * Math.cos(c.azimuth), y: r * Math.sin(c.azimuth), h: c.height }; };
let workbench = null;

const stage = document.querySelector('three-d-stage');
const { THREE } = await stage.ready;
stage.style.setProperty('--stage-bg', '#0e1022'); stage._ground.visible = false; stage._key.castShadow = false;
function parseCSV(t) { const rows = []; let row = [], f = '', q = false; for (let i = 0; i < t.length; i++) { const c = t[i]; if (q) { if (c === '"') { if (t[i + 1] === '"') { f += '"'; i++; } else q = false; } else f += c; } else if (c === '"') q = true; else if (c === ',') { row.push(f); f = ''; } else if (c === '\n') { row.push(f); rows.push(row); row = []; f = ''; } else if (c !== '\r') f += c; } if (f || row.length) { row.push(f); rows.push(row); } const hd = rows.shift(); return rows.filter(r => r.length === hd.length).map(r => Object.fromEntries(hd.map((k, i) => [k, r[i]]))); }
const TAGN = ['savonarola', 'sermon', 'procession', 'excommunication_interdict', 'pope', 'medici', 'french_king', 'pisa_war', 'plague_disease', 'famine_grain', 'violence_execution', 'devotion_miracle', 'fanciulli', 'compagnacci_arrabbiati', 'piagnoni', 'council_government', 'taxes'];
async function loadFlo() { const base = 'uploads/obelisk-florence-1490-1530/data/', get = async f => { const r = await fetch(base + f); if (!r.ok) throw new Error(f); return parseCSV(await r.text()); };
  const [ent, key, grain] = await Promise.all([get('florence_1490_1530_entries.csv'), get('key_events.csv'), get('grain_prices_coded.csv')]);
  return { entries: ent.filter(e => /^\d{4}-\d{2}-\d{2}$/.test(e.date) && e.date >= '1490-01-01' && e.date <= '1530-12-31').map((e, i) => ({ idx: i, date: e.date, page: e.page, prov: e.author_provenance, flags: e.flags, tags: TAGN.filter(t => e[t] === '1') })), key, grain }; }
let FLO = null;
const mat = (name, color, rough, o = {}) => { const m = new THREE.MeshStandardMaterial({ color, roughness: rough, metalness: 0, side: THREE.DoubleSide, ...o }); m.name = name; return m; };
const PAL = 'vec3 pal(float t){ t = fract(t) * 4.0; vec3 c0 = vec3(0.12,0.86,1.0), c1 = vec3(0.16,0.28,1.0), c2 = vec3(0.60,0.20,1.0), c3 = vec3(1.0,0.30,0.72); if (t < 1.0) return mix(c0, c1, smoothstep(0.0,1.0,t)); if (t < 2.0) return mix(c1, c2, smoothstep(0.0,1.0,t-1.0)); if (t < 3.0) return mix(c2, c3, smoothstep(0.0,1.0,t-2.0)); return mix(c3, c0, smoothstep(0.0,1.0,t-3.0)); }';
const tintN = (m, gray) => { m.onBeforeCompile = sh => { sh.vertexShader = sh.vertexShader.replace('#include <common>', '#include <common>\nvarying vec3 vWN;\nvarying float vWY;').replace('#include <begin_vertex>', '#include <begin_vertex>\nvWN = normalize(mat3(modelMatrix) * normal); vWY = (modelMatrix * vec4(position, 1.0)).y;');
  sh.fragmentShader = sh.fragmentShader.replace('#include <common>', '#include <common>\nvarying vec3 vWN;\nvarying float vWY;\n' + PAL).replace('#include <opaque_fragment>', 'vec3 n = normalize(vWN); if (!gl_FrontFacing) n = -n; float az = atan(n.z, n.x + 1e-5) / 6.2831853; float el = n.y; float tt = az + 0.35 * el; vec3 col = pal(tt); col = mix(col, vec3(1.0), 0.16 * max(el, 0.0)); float ln = smoothstep(0.43, 0.5, abs(fract(tt * 14.0) - 0.5)); col *= 1.0 - 0.10 * ln; float lum = dot(col, vec3(0.299, 0.587, 0.114)); col = mix(vec3(lum), col, smoothstep(0.03, 0.5, vWY)); if (normalize(vWN).y < -0.9' + (gray ? ' || true' : '') + ') col = vec3(lum); col = pow(col, vec3(2.2)); gl_FragColor = vec4(col, diffuseColor.a);'); }; m.customProgramCacheKey = () => 'tintN' + (gray ? 'g' : ''); return m; };
const bmat = (name, color, o = {}) => { const m = new THREE.MeshBasicMaterial({ color, ...o }); m.name = name; m.onBeforeCompile = sh => { sh.vertexShader = sh.vertexShader.replace('#include <common>', '#include <common>\nvarying vec3 vVN;').replace('#include <begin_vertex>', '#include <begin_vertex>\nvVN = normalize(normalMatrix * normal);');
  sh.fragmentShader = sh.fragmentShader.replace('#include <common>', '#include <common>\nvarying vec3 vVN;').replace('#include <opaque_fragment>', 'float rim = pow(1.0 - abs(normalize(vVN).z), 2.6); float hi = smoothstep(0.55, 0.9, normalize(vVN).y * 0.5 + 0.5); gl_FragColor = vec4(mix(mix(outgoingLight, vec3(1.0), 0.28 * hi), vec3(0.03, 0.04, 0.14), 0.92 * rim), diffuseColor.a);'); }; m.customProgramCacheKey = () => 'bmatRim'; return m; };
const idealM = mat('ideal_cone', 0xb4b4b4, 0.6, { transparent: true, opacity: 0.2904, depthWrite: false });
const scafM = mat('drawing_candidate_shadow_envelope', 0x8c8c8c, 0.6, { transparent: true, opacity: 0.44, depthWrite: false });
const cylM = mat('cylinder_candidate', 0x8c8c8c, 0.7, { transparent: true, opacity: 0.1, depthWrite: false });
const floorM = mat('shared_floor', 0xcfcfcf, 0.9, { transparent: true, opacity: 0.55, depthWrite: false });
const axisM = mat('axes', 0x555555, 0.8), poleM = mat('pole_marker', 0x6e6e6e, 0.5), cornerM = mat('application_choice_marker_corner', 0x9a9a9a, 0.5), ptM = mat('matched_expression', 0x1f2a36, 0.5);
[axisM, poleM, cornerM].forEach(m => tintN(m)); tintN(idealM, true); tintN(floorM, true);
{ scafM.onBeforeCompile = sh => { sh.vertexShader = sh.vertexShader.replace('#include <common>', '#include <common>\nattribute float dep;\nvarying float vDep;').replace('#include <begin_vertex>', '#include <begin_vertex>\nvDep = dep;');
  sh.fragmentShader = sh.fragmentShader.replace('#include <common>', '#include <common>\nvarying float vDep;\n' + PAL).replace('#include <opaque_fragment>', 'float t = clamp(vDep / 0.35, 0.0, 1.0); vec3 col = pal(0.75 * t); col = mix(vec3(0.62), col, smoothstep(0.0, 0.08, t)); float ln = smoothstep(0.43, 0.5, abs(fract(vDep * 20.0) - 0.5)); col *= 1.0 - 0.14 * ln; col = pow(col, vec3(2.2)); gl_FragColor = vec4(col, diffuseColor.a);'); }; scafM.customProgramCacheKey = () => 'depM'; }
let CAM0 = null;
const g = new THREE.Group(); g.name = 'obelisk_geometry';
const mk = (name, geo, m, x = 0, y = 0, z = 0) => { const o = new THREE.Mesh(geo, m); o.name = name; o.position.set(x, y, z); o.renderOrder = m.transparent ? 2 : 1; g.add(o); return o; };
const S = 2; // unit cone scaled to 2 m: height = base radius, 45 deg
mk('ideal_cone', new THREE.ConeGeometry(S, S, 128, 1, false), idealM, 0, S / 2, 0);
mk('apex_point', new THREE.SphereGeometry(0.05, 24, 16), tintN(mat('A_apex', 0x333333, 0.5)), 0, S, 0);
mk('shared_floor', new THREE.CylinderGeometry(S, S, 0.01, 128), floorM, 0, 0.005, 0);
const lineM = new THREE.LineBasicMaterial({ color: 0x9aa0d8, transparent: true, opacity: 0.8 }); lineM.name = 'axes';
const mkLn = (name, pts, loop) => { const l = new (loop ? THREE.LineLoop : THREE.Line)(new THREE.BufferGeometry().setFromPoints(pts.map(p => new THREE.Vector3(p[0], p[1], p[2]))), lineM); l.name = name; g.add(l); return l; };
mkLn('vertical_axis', [[0, 0, 0], [0, S, 0]]);
mkLn('axis_local_global', [[-S, 0.005, 0], [S, 0.005, 0]]); mkLn('axis_input_output', [[0, 0.005, -S], [0, 0.005, S]]);
// poles per THEORY.md: global 0, output 90, local 180, input 270 (deg)
mkLn('direction_rim', Array.from({ length: 192 }, (_, k) => [S * Math.cos(k / 192 * 2 * Math.PI), 0.012, S * Math.sin(k / 192 * 2 * Math.PI)]), true);
for (let d = 0; d < 360; d += 15) { const t = d * Math.PI / 180, L = d % 90 === 0 ? 0.17 : d % 45 === 0 ? 0.08 : 0.04, nm = d % 90 === 0 ? 'pole_' + { 0: 'global', 90: 'output', 180: 'local', 270: 'input' }[d] : 'direction_tick_' + d; mkLn(nm, [[(S - L) * Math.cos(t), 0.012, (S - L) * Math.sin(t)], [(S + L) * Math.cos(t), 0.012, (S + L) * Math.sin(t)]]); }
[45, 135, 225, 315].forEach(d => { const t = d * Math.PI / 180, r = S * 0.9; mk('application_choice_corner_marker_' + d, new THREE.SphereGeometry(0.05, 16, 10), cornerM, r * Math.cos(t), 0.05, r * Math.sin(t)); });

const qmats = {};
const qm = c => { const x = c.getHex(), q = v => Math.min(255, Math.round(v / 32) * 32), r = q(x >> 16 & 255), gg = q(x >> 8 & 255), b = q(x & 255), key = ((r << 16) | (gg << 8) | b).toString(16).padStart(6, '0'); return qmats[key] || (qmats[key] = bmat('expression_' + key, parseInt(key, 16))); };
function pool(name, geo, n, matFn, same) { const grp = new THREE.Group(); grp.name = name; const ms = []; for (let i = 0; i < n; i++) { const m = new THREE.Mesh(geo, qm(new THREE.Color(0x1f2a36))); m.name = same ? name : name + '_' + (i + 1); ms.push(m); } let cnt = 0;
  return { instanceMatrix: {}, instanceColor: {}, get count() { return cnt; }, set count(v) { v = Math.min(v, n); while (cnt < v) grp.add(ms[cnt++]); while (cnt > v) grp.remove(ms[--cnt]); if (cnt > 0 && !grp.parent) g.add(grp); else if (cnt === 0 && grp.parent) g.remove(grp); }, setMatrixAt(k, mx) { mx.decompose(ms[k].position, ms[k].quaternion, ms[k].scale); }, setColorAt(k, c) { ms[k].material = matFn ? matFn(c) : qm(c); }, nameAt(k, nm) { ms[k].name = nm; } }; }
const exMesh = pool('expressions_activation', new THREE.SphereGeometry(0.045, 14, 10), 56);
// ---------- state, geometry, measurement ----------
// Unit cone: apex (0,1), c(h)=1-h. Cell e (theory/changes/TC-020: the cell is the unit, identity by label): height ph < 1, azimuth th, axis distance rho = c(ph) + d, departure d >= 0. The older scenarios encode d = f*ph with f in (0,1) (inside the cylinder candidate; no departure at the base): a viewer choice.
// TC-020 (Will, 2026-10-22): a cell's height and azimuth may differ between moments, a turned cell is the same cell, and motion along a ray from A is measured change. The older scenarios still hold most points at one height and direction: a viewer choice, not theory. The Cells tab (cells.js) moves height, azimuth and distance from A freely.
// Drawing rule: SHADOW = C union conv(C + e) over present cells e, one L3 candidate (D6 open). With rule 'sector' the mesh draws the SECTOR rule instead (FINDINGS 11.2, cells.js), the other candidate. The hull is not an L3 candidate (D16) and is not drawn. Shadow slices are convex and contain the cone's disc, so S is star-shaped about the axis and
//   R(phi,h) = max( c(h), max_e max_beta [ beta*rho*cos(D) + sqrt((c(h)-beta*(1-ph))^2 - beta^2 rho^2 sin^2 D) ] ),  D = phi - th, 0<=beta<=min(h/ph,(1-h)/(1-ph)),
//   from q = beta*e + alpha*apex + gamma*(base disc point), alpha+beta+gamma=1. Gap g = vol(S) - pi/3 = int int (R^2 - c^2)/2 dphi dh.
const NA = 64, NH = 16, HT = 0.95, K = 14, dth = 2 * Math.PI / NA, dh = HT / NH, CONE = Math.PI / 3;
const geo = new THREE.BufferGeometry();
const pos = new Float32Array((NA + 1) * (NH + 1) * 3 + 3), idx = [];
for (let i = 0; i < NA; i++) for (let j = 0; j < NH; j++) { const a = i * (NH + 1) + j, b = (i + 1) * (NH + 1) + j; idx.push(a, b, a + 1, b, b + 1, a + 1); }
const APX = (NA + 1) * (NH + 1); pos[APX * 3 + 1] = S; for (let i = 0; i < NA; i++) idx.push(i * (NH + 1) + NH, (i + 1) * (NH + 1) + NH, APX);
geo.setAttribute('position', new THREE.BufferAttribute(pos, 3)); const depA = new Float32Array(APX + 1); geo.setAttribute('dep', new THREE.BufferAttribute(depA, 1)); geo.setIndex(idx);
const surf = mk('drawing_candidate_shadow_envelope', geo, scafM); surf.frustumCulled = false;
const Rg = new Float32Array((NA + 1) * (NH + 1)), Rdr = new Float32Array((NA + 1) * (NH + 1)), cph = new Float32Array(NA), sph = new Float32Array(NA);
for (let i = 0; i < NA; i++) { cph[i] = Math.cos(i * dth); sph[i] = Math.sin(i * dth); }
function envelope(E, rule) { // E: [{th,ph,rho}]; rule 'sector' draws the sector space, 'sweep' the sweep (flow.js), anything else the shadow (= tent)
  surf.name = rule === 'sector' ? 'drawing_candidate_sector_envelope' : rule === 'sweep' ? 'drawing_candidate_sweep_envelope' : 'drawing_candidate_shadow_envelope'; const SC = rule === 'sector' ? E.map(s => CJ.fromMember(s)) : null, SW = rule === 'sweep' ? E.map(s => cellPoint(CJ.fromMember(s))) : null;
  const n = E.length, ct = E.map(e => Math.cos(e.th)), st = E.map(e => Math.sin(e.th));
  for (let j = 0; j <= NH; j++) {
    const hq = j * dh, cq = 1 - hq;
    const bm = E.map(e => hq <= 0 ? 0 : Math.min(hq / e.ph, (1 - hq) / (1 - e.ph)));
    for (let i = 0; i < NA; i++) {
      let R = cq;
      if (SC) R = CJ.sectorRadius(SC, i * dth, hq); else if (SW) R = FJ.sectionRadius(SW, i * dth, hq, 'sweep'); else
      for (let e = 0; e < n; e++) {
        const rho = E[e].rho, s = 1 - E[e].ph, cD = cph[i] * ct[e] + sph[i] * st[e], sD = sph[i] * ct[e] - cph[i] * st[e];
        for (let k = 1; k <= K; k++) {
          const b = bm[e] * k / K, gq = cq - b * s, rad = gq * gq - b * b * rho * rho * sD * sD;
          if (rad < 0) continue;
          const r = b * rho * cD + Math.sqrt(rad); if (r > R) R = r;
        }
      }
      Rg[i * (NH + 1) + j] = R;
    }
    Rg[NA * (NH + 1) + j] = Rg[j];
  }
  let vol = 0;
  for (let j = 0; j <= NH; j++) { const w = (j === 0 || j === NH) ? 0.5 : 1, cq = 1 - j * dh; for (let i = 0; i < NA; i++) { const R = Rg[i * (NH + 1) + j]; vol += w * 0.5 * (R * R - cq * cq) * dth * dh; } }
  Rdr.set(Rg); const NC = 1 / Math.cos(dth / 2);
  for (let e = 0; e < n; e++) { let u = E[e].th % (2 * Math.PI); if (u < 0) u += 2 * Math.PI; const i0 = Math.min(NA - 1, Math.floor(u / dth)), j0 = Math.min(NH - 1, Math.floor(E[e].ph / dh)), need = E[e].rho * NC * 1.001; for (let di = 0; di <= 1; di++) for (let dj = 0; dj <= 1; dj++) { const k2 = (i0 + di) * (NH + 1) + j0 + dj; if (Rdr[k2] < need) Rdr[k2] = need; } }
  for (let j = 0; j <= NH; j++) { const v = Math.max(Rdr[j], Rdr[NA * (NH + 1) + j]); Rdr[j] = v; Rdr[NA * (NH + 1) + j] = v; }
  for (let i = 0; i <= NA; i++) for (let j = 0; j <= NH; j++) { const R = Rdr[i * (NH + 1) + j], k = (i * (NH + 1) + j) * 3; depA[i * (NH + 1) + j] = Math.max(0, R - (1 - j * dh)); pos[k] = S * R * Math.cos(i * dth); pos[k + 1] = S * j * dh; pos[k + 2] = S * R * Math.sin(i * dth); }
  geo.attributes.position.needsUpdate = true; geo.attributes.dep.needsUpdate = true; geo.computeVertexNormals(); geo.computeBoundingSphere();
  return vol;
}
// interior residual (dual interior, G33 pairing): cone point q is opposed by cell e when x_q.x_e + (1-h_q)(1-h_e) < 0. Coarse grid for the older scenarios; the Cells tab uses the exact-in-tilt estimator of cells.js.
const IQ = []; { const na = 24, nr = 6, nh = 10; for (let a = 0; a < na; a++) for (let b = 0; b < nr; b++) for (let c2 = 0; c2 < nh; c2++) { const hq = (c2 + 0.5) / nh, r = (b + 0.5) / nr * (1 - hq), th = (a + 0.5) / na * 2 * Math.PI; IQ.push({ th, hq, r, w: r * (1 / nr * (1 - hq)) * (2 * Math.PI / na) * (1 / nh) }); } }
const IQW = IQ.reduce((s, q) => s + q.w, 0);
function interiorShare(E) {
  let irv = 0; for (const q of IQ) { let opp = false; for (const e of E) if (q.r * e.rho * Math.cos(q.th - e.th) + (1 - q.hq) * (1 - e.ph) < 0) { opp = true; break; } if (opp) irv += q.w; }
  return irv / IQW; // share iota of cone volume, not a reading
}
const MAXP = 400, ptMesh = pool('expressions', new THREE.SphereGeometry(0.03, 10, 8), MAXP);
const ringM = tintN(mat('application_choice_marker', 0x7a7a7a, 0.5)), ring = mk('application_choice_zone_ring', new THREE.TorusGeometry(1, 0.012, 8, 96), ringM); ring.rotation.x = Math.PI / 2; ring.visible = false;
const gmats = {}, ghostMat = c => { const k = c.getHexString(); return gmats[k] || (gmats[k] = bmat('application_choice_reference_ghost_' + k, c.getHex(), { transparent: true, opacity: 0.4, depthWrite: false })); };
const ghostPools = [0, 1, 2, 3].map(k => pool('application_choice_reference_state_agent_' + (k + 1), new THREE.SphereGeometry(0.03, 10, 8), 40, ghostMat, true));
const mkLines = (name, color, op) => { const l = new THREE.LineSegments(new THREE.BufferGeometry(), new THREE.LineBasicMaterial({ color, transparent: true, opacity: op, depthWrite: false })); l.name = name; l.material.name = name; l.frustumCulled = false; return l; };
const pullL = [0, 1, 2, 3].map(k => mkLines('application_choice_reference_pull_agent_' + (k + 1), 0x888888, 0.6));
const oppL = mkLines('application_choice_opposition_all_pairs_negative_dot', 0xc23b3b, 0.22);
function setSegs(l, a) { l.geometry.dispose(); const gm = new THREE.BufferGeometry(); gm.setAttribute('position', new THREE.BufferAttribute(new Float32Array(a), 3)); l.geometry = gm; show(l, a.length > 0); }
function show(o, on) { if (on && !o.parent) g.add(o); else if (!on && o.parent) o.parent.remove(o); }
function hideCaseObjs() { show(oppL, false); pullL.forEach(l => show(l, false)); ghostPools.forEach(p => p.count = 0); }
let OPTXT = '';
function drawOpp(L) { const segs = []; let tot = 0; for (let i = 0; i < L.length; i++) for (let j = i + 1; j < L.length; j++) { tot++; const a = L[i], b = L[j]; if (a.rho * b.rho * Math.cos(a.th - b.th) + (1 - a.ph) * (1 - b.ph) < 0) segs.push(S * a.rho * Math.cos(a.th), S * a.ph, S * a.rho * Math.sin(a.th), S * b.rho * Math.cos(b.th), S * b.ph, S * b.rho * Math.sin(b.th)); }
  setSegs(oppL, segs); OPTXT = '\nopposed pairs = ' + segs.length / 6 + ' / ' + tot + ' (negative dot product from A)'; }
function drawRef(items, colors) { ghostPools.forEach((gp, gi) => { const L = items.filter(q => q.gi === gi); if (!L.length) { gp.count = 0; setSegs(pullL[gi], []); return; } const segs = [];
  L.forEach((q, n) => { dummy.position.set(q.gh[0], q.gh[1], q.gh[2]); dummy.scale.setScalar(1); dummy.updateMatrix(); gp.setMatrixAt(n, dummy.matrix); col.set(colors[gi]); gp.setColorAt(n, col); segs.push(q.cur[0], q.cur[1], q.cur[2], q.gh[0], q.gh[1], q.gh[2]); });
  gp.count = L.length; pullL[gi].material.color.set(colors[gi]); setSegs(pullL[gi], segs); }); }
function ringDefault() { ring.name = 'application_choice_zone_ring_floor_reference_r0_5'; ring.visible = true; ring.scale.setScalar(S * 0.5); ring.position.y = 0.012; }
ringDefault();
stage.setObject(g);
CAM0 = { p: stage._camera.position.clone(), t: stage._controls.target.clone() };

// ---------- cells, agents, dynamics (older scenarios) ----------
// Latent state per cell: logit y, f = 1/(1+e^-y) in (0,1) (H10 logit coordinate: never reaches 0). Law (declared, T3/H10 type): y' = -tau * a_i * u_k  (u>0 narrows departure).
// Activation a_i in [0,1] is supplied (TC-020: L2 is activation, a degree supplied by the application). Presence is the viewer's gate VC.gate: on (the default, this viewer's earlier behaviour) leaves a cell with a_i <= 0.04 out of the geometry; off keeps every cell, and activation only colours it.
// TC-020 (W-019) withdrew 'unexpressed content is stateless' (S24) as a gloss. Whether a cell at activation 0 is present is undecided (D13): the gate is a visible viewer choice, not a ruling.
const VC = { gate: true, rule: 'shadow' }; // viewer choices: presence gate (D13 undecided), drawing rule drawn in the Cells tab (D6 open)
const NAG = 4, NPE = 14, NE = NAG * NPE, TAU = 0.6, G0 = 0.1 * CONE, WIN = 4;
let seedE = 11; const rE = () => (seedE = (seedE * 1664525 + 1013904223) >>> 0) / 4294967296;
const AC = [[20, 0.3], [110, 0.6], [200, 0.4], [290, 0.7]];
const EX = []; AC.forEach(([d, hh], k) => { for (let n = 0; n < NPE; n++) EX.push({ k, th: (d + (rE() - 0.5) * 28) * Math.PI / 180, ph: hh + (rE() - 0.5) * 0.16, w: 0.8 + rE() * 1.6, p0: rE() * 6.28, f0: 0.35 + 0.45 * rE() }); });
const modes = {
  activation: { tab: 'Activation', title: 'Activation drives the state', desc: 'Expression activation varies; only expressed ones are in the state (shadow rule). Agent control u differs per agent. Every number is measured from the resulting geometry. When all activation hits zero the state is empty: L1 = 0, Inoperative.', period: 1e9 },
  h1: { tab: 'H1', title: 'H1: gap never zero', desc: 'All expressions fully active, u>0 for everyone (my input). Logit dynamics keep every departure positive, so the measured gap stays above zero while decaying. H1 itself asserts only never-zero.', period: 1e9 },
  zero: { tab: 'Zero net', title: 'Equal endpoints, real work', desc: 'u = sin(0.5 t) for all, activation constant. Departures return to their start each cycle: measured net L3 over a full cycle is zero while the gap moved.', period: 1e9 },
  church: { tab: 'Church', title: 'A small-town church, 24 monthly windows', desc: 'A = "Scripture is the final authority" at the apex. Height: 0 material (building, budget, potluck) to 1 constitutive. Poles: global 0\u00b0, output 90\u00b0, local 180\u00b0, input 270\u00b0. Colour = group (see legend); expression type is in the CSV. Month 10: new pastor, sermons drift. Month 18: a group stops taking A as its reference (grey, detached). L2 is a supplied input; L3 and V are measured from the geometry.', period: 1e9 },
  wsb: { tab: 'WSB', title: 'r/wallstreetbets, weekly windows Oct 2020 \u2013 Mar 2021', desc: 'A = placeholder "Holding is how retail investors win" (yours to fix). Local 180\u00b0 = subreddit, global 0\u00b0 = Wall Street and media, input 270\u00b0 = research posts, output 90\u00b0 = holds and orders. Low = gain/loss screenshots, high = diamond-hands identity posts. The committed core (gold) is an agent; from week 8 it pulls the wider community\u2019s expressions toward its pattern, ahead of the late-January squeeze. GME weekly close (Yahoo Finance, split-adjusted) is a separate dotted line, never L3.', period: 1e9 },
  field: { tab: 'EM Field', title: 'Earth\u2019s magnetic field, 2000 windows of 1,000 years (2 million years)', desc: 'A = placeholder (yours to fix). One agent. Field direction at sampled sites (local, 180\u00b0), global dipole (0\u00b0), core flow (input, 270\u00b0), surface field (output, 90\u00b0). Three excursions (windows 350, 700, 1000) swing outward and return to their ghost positions. One full reversal (window 1500) settles every direction half a turn away. Red lines join an expression and its own ghost when the two have a negative dot product from A (before vs after), plus negative-dot pairs among the live expressions. Excursion and reversal times are mine. Mechanism context: Busse & Simitev (toroidal flux oscillation).', period: 1e9 },
  filament: { tab: 'Solar', title: 'Failed solar eruption, 180 one-minute windows over 3 hours', desc: 'A = placeholder (yours to fix). One filament, one agent: threads, barbs, footpoints. Expressions climb and depart as it rises (L2 high). At window 90 it passes the instability threshold and each expression\u2019s direction rotates by its own 50\u2013130\u00b0 (range from Zhou et al. 2019). Branch 1: ejection, the expressions leave the state from window 140. Branch 2: it stalls, falls back from window 130 and heights and departures return, while the rotation remains. Rates and timings are mine.', period: 1e9 },
  geyser: { tab: 'Geyser', title: 'Steamboat Geyser, monthly windows 1955\u20132020', desc: 'A = placeholder (yours to fix). Expressions: eruptions (output), heat and water recharge (input), ground swelling (global input). Dormant windows have no expression referring to A: L1 = 0, so they read Inoperative with no number, and a new run of readings starts at each awakening. Anchors from Reed et al. 2021: 2018-03-15 awakening after 3.5 years of dormancy, 109 eruptions by 2020-07-31 (the model sums to exactly 109). The 1961 and 1982 phase dates and their eruption rates are my approximations. No data after July 2020: those windows read Unsigned.', period: 1e9 },
  river: { tab: 'River', title: 'Athabasca delta avulsion, yearly windows 1982\u20132021', desc: 'A = placeholder (yours to fix). Two channels, two agents. Expressions: flow share (output), channel width (local), delta growth (global). Side-channel share moves from 9% (1984) to 21% (2021) and its width grows 53% (Water Resources Research 2023); the number of flow-share expressions follows the share. Ghosts are each channel\u2019s own 1984 positions. Application choice: the side channel is not a new invocation, because the main channel keeps most of the flow and both still refer to the same A.', period: 1e9 },
  amoc: { tab: 'AMOC', title: 'AMOC record, yearly windows 1870\u20132020, two runs', desc: 'A = placeholder (yours to fix). Expressions: SST and salinity proxies (input), heat carried north (output). The true state is constant by construction; only observation coverage differs. Run 1: constant coverage, so gap and diagnostics stay flat. Run 2: coverage grows, so the measured gap rises while coverage ramps up, and the panel’s variance and autocorrelation diagnostics jump to about 10 times run 1’s level near 1969 (window 100) with no real change; they fade again once the gap saturates (the false alarm, after the argument in the Ditlevsen and the Ditlevsen/Boers-critique papers). Windows with fewer than 6 observations are too thin to read and read Unsigned. The coverage curve and the 6-observation cut are mine.', period: 1e9 },
  bees: { tab: 'Bees', title: 'Honeybee swarm choosing a nest, 288 ten-minute windows over 2 days', desc: 'A = placeholder (yours to fix). Five candidate sites, each a content with its own direction; colour = site. Waggle dances for a site are output expressions at that site\u2019s direction; scouts inspecting it are input (turned toward 270\u00b0). Stop signals are the red opposition lines between sites half a turn apart. Sites 1 and 2 are tied best. Stop-signal strength rises from hour 6 and breaks the deadlock, and the swarm gathers onto one site. L2 = dance intensity (supplied per window); L3 is measured. Dynamics: cross-inhibition model after Pais et al. 2013; every rate is mine.', period: 1e9 },
  locust: { tab: 'Locusts', title: 'Desert locusts, 26 weekly windows over a season', desc: 'A = placeholder (e.g. the genome; fixed throughout, only the expressions move). Below the crowding threshold: scattered, low, local expressions (avoidance, foraging alone). Past it each individual flips: tight, higher, outward and global (marching, migration), around weeks 11\u201316. Phase flip after Anstey et al. 2009 (serotonin); thresholds and positions are mine.', period: 1e9 },
  gut: { tab: 'Gut', title: 'Three gut communities after antibiotics, 26 weekly windows', desc: 'A = placeholder (yours to fix). Strains (local), metabolites (output), diet (input). Colour = community. Ghosts are each community\u2019s own baseline positions at week 4, joined to the live expression. Courses in weeks 6\u20137: community 1 returns to its ghosts, community 2 settles near them but shifted with different strains, community 3 loses strains and never returns. Which drug gets which outcome is my assignment; the pattern follows Anthony et al. 2022. Weeks 10, 16, 17, 22 have no samples and read Unsigned.', period: 1e9 },
  board: { tab: 'School board', title: 'Curriculum fight, 36 board meetings, two agents', desc: 'A = schools exist to educate every child in this district. Two agents in the same space and the same A: parents\u2019 coalition (blue) and teachers\u2019 union (orange). Faint ghosts are each agent’s reference state: the positions its own expressions held at meeting 12, each joined to its current expression by a thin line (the pull). Meeting 16: scandal. Red lines join every pair of expressions whose vectors from A have a negative dot product; this needs departure from the surface. Meetings 9, 21, 22 have no records.', period: 1e9 },
  cells: { tab: 'Cells (TC-020)', title: 'Cells: free height and azimuth, two of the candidate drawing rules', desc: 'Labelled cells (theory/changes/TC-020): a cell\u2019s height and azimuth may change between windows and it stays the same cell; motion along a ray from A is measured change. Both candidate gaps are computed on the same cells, shadow and sector (FINDINGS \u00a711), with the interior share beside them; the rule selector picks which one is drawn and read into L3. The hull is not an L3 candidate (D16) and is not drawn. Path (a): one cell down a ray from A (interior share flat, both gaps rising, the sector gap as s\u00b3). Path (b): fixed distance from A, tilt rising (all three rising). P \u2192 P\u2032: tilt rises while the cell comes nearer to A (interior share up, gaps lower at the end than at the start; the sector gap rises over the first steps, then falls). Free: edit cells with the sliders; window 1 is the start, window 2 the edited state. Activation colours a cell; with the presence gate off it never removes one (D13 undecided). L2 is supplied as 0.6 for every window, not computed from activation (D5 open).', period: 1e9 },
  cell: { tab: 'Cell lifecycle', title: 'Commit, then wear out (cell development and aging)', desc: 'A morphogen source at the apex ramps up; its concentration falls with depth, so a commitment front sweeps downward (French flag). Commitment is a one-way threshold: plastic expressions (high departure) lock to a canalized state (low departure) and stay locked. Committed expressions accrue wear and turn senescent: they stay in the state, stop responding, and raise their neighbours\u2019 departure (SASP). Clearance and regeneration decay with age, so cells are lost.', period: 1e9 },
  society: { tab: 'Social cycle', title: 'Complexity outgrows its subsidy (social growth and decay)', desc: 'Expressions are recruited while funded. Upkeep grows faster than headcount and returns on added complexity fall (Tainter). Slots shrink toward the apex; aspirants above the ring exceed its capacity (elite overproduction, Turchin), driving instability that raises departure. Past a threshold the system sheds expressions at once, the subsidy resets, and growth restarts.', period: 1e9 },
  corners: { tab: 'Corners', title: 'Corners: adjacent poles cost most context', desc: 'Hypothesis, as the generating rule: context needed peaks when two adjacent poles are invoked equally, so departure peaks there. Expressions arrive; geometry is the shadow envelope. Residual by angle is then measured from it.', period: 1e9 }
};
if (FLO) modes.florence = { tab: 'Florence', title: 'Florence 1490\u20131530, from Landucci\u2019s diary', desc: 'A = A_[Will fixes] at the apex (never named, never computed). One local space; every expression is a dated diary entry (date and page in the CSV and the panel). Windows: yearly 1490\u201393, a 1494-01\u201310 stub, monthly 1494-11 to 1498-06, a 1498-07\u201312 stub, yearly 1499\u20131530. APPLICATION CHOICES (all mine): height and direction per content (the table is in the legend); departure = 0.10 + 0.06 per extra vocabulary tag (max 4) + 0.45 \u00d7 crisis share of the window (famine, plague, violence, excommunication, war entries) \u00b1 0.015 to separate coincident entries; reference state of each agent = its contents at departure 0.15, drawn as ghosts with pull lines; L2 = share of the window\u2019s entries about sermons, processions, children\u2019s processions or the Friar (diary mentions measure the diarist\u2019s attention, not the city\u2019s); L3 reads the whole state at the previous and this window, drawing rule = shadow envelope. Entries with no vocabulary tag are not drawn. Windows with fewer than two readable entries read Unsigned; the 1498-04-07 ordeal never took place and nothing is invented for it. Toggle: whether the excommunication makes A inoperative is Will\u2019s call (default off); on, windows are cut at 18 Jun 1497 and 23 May 1498. Grain prices (Piazza market, official, cima, own sales; Pisa excluded) are a separate series shown in the panel, not L3. Source: Landucci, Diario fiorentino, ed. Del Badia (1883); the record is written from inside the Piagnoni.', period: 1e9 };
const ABOUT = {"activation":{"back":"A synthetic warm-up with no real-world referent. Four groups of fourteen dots stand for four agents, such as four teams pursuing one shared aim. Each dot is a piece of content that switches on and off over time. Each agent has its own colour (amber, green, orange, white). Watch the dots slide along fixed rays toward or away from the cone, wink out when they go quiet, and all disappear together for a few seconds near the end. That blank stretch is the run's real test.","concept":"The apex is A, the fixed aim, and the cone is perfect fit with it. A dot's distance outside the surface is its departure. The coloured envelope wraps the dots, so the gap is how far the whole state stands from A. Only active content belongs to the state. When every dot is silent the state is empty, A has nothing taking it as reference, and the window reads Inoperative with no number rather than zero.","tech":"56 expressions in 4 agents; 60 windows of 0.5 s. Departure f follows logit dynamics y′ = −τ·a·u with τ = 0.6 and agent control u_k = 0.7·sin(0.2t + 1.3k) + 0.1 (my input). An expression is in the state when its activation a > 0.04. L2 per agent = mean activation (supplied); L3 = signed change of the envelope gap between consecutive windows; V = L2·L3. Ghosts mark each expression's start-of-run position."},"h1":{"back":"A test of one claim, H1: the distance between what a system does and what it is for never reaches zero, however hard it works. Every dot is switched on and pushed toward the cone at a steady rate. Watch the envelope shrink toward the cone surface for the whole run, slowing as it closes. It gets very close but never lies flat on the surface.","concept":"Each dot's departure is its distance from full fit with A. A steady push (positive control) moves every departure downward, so L3 is positive in every window: the gap keeps narrowing. The geometry never allows departure to hit zero, so the gap stays above zero. H1 itself says only that: never zero. It makes no claim about how fast the gap closes or where it stops.","tech":"56 expressions, all active (activation 0.8); control u = 0.35 for everyone (my input); 60 windows of 0.5 s. Logit dynamics y′ = −τ·a·u keep f in (0, 1); the drawing floor is f = 0.02. Measured per-agent gaps fall from 0.05–0.18 to about 0.002 by the last window. L2 = 0.8 per agent (supplied); L3 per window; ghosts = start positions."},"zero":{"back":"A system that works hard and ends where it started, like a team that reorganises and then undoes the change, or a seasonal cycle. All dots stay active while the control swings back and forth. Watch the envelope tighten toward the cone, loosen, and return to its starting shape after one full cycle. Lots of motion, no net change.","concept":"L3 is read only from the state at the start and end of a window, so over the full cycle it is zero even though the gap moved the whole time. The State Law calls this a valid reading of zero, not a missing one: V = 0 exactly when L3 = 0. A measured zero, missing evidence and an inoperative A are three different reports and must never be merged.","tech":"56 expressions, activation constant at 0.8; control u = sin(0.5t), one full 4π-second cycle split into 50 windows. Logit departure dynamics as in Activation. L3 is positive while u > 0 and negative while u < 0, and nets to about zero across the cycle. L2 = 0.8 (supplied); ghosts = start positions."},"corners":{"back":"A geometric hypothesis about where context is most expensive. Content that mixes two neighbouring poles, say half local and half input, should need the most explaining. Dots (all one colour, amber) arrive four per window and fill in around the cone. Watch whether the envelope bulges at the four diagonals between the poles instead of at the poles themselves. The readout gives the diagonal-to-pole ratio.","concept":"Direction around the axis gives the mix of local/global and input/output, with the poles a quarter-turn apart. The hypothesis is a generating rule: departure peaks when two adjacent poles are mixed equally. Nothing is fitted. The diagonal bulge appears only if the shadow envelope carries it through, and the residual by direction is measured from that envelope, not from the rule.","tech":"160 expressions arriving 4 per window over 40 windows. Each has a random pole and mix weight w, so direction = pole + 90°·w and height is uniform on 0.08–0.92. Departure f = 0.06 + 0.9·(1 − |2w − 1|)·(0.45–1 random). Residual = mean R/c − 1 over heights in 16 sectors. L2 is a constant 0.6 I supply."},"cell":{"back":"How tissues form and age. A chemical signal from the apex (a morphogen) tells cells nearest it to commit to a fate, then the signal spreads down. Committed cells settle, wear out over time and turn senescent. Senescent cells linger and harm their neighbours, while clearance and repair slow with age. Each lineage has its own colour (amber, green, orange). The thin ring is the commitment front moving down the cone.","concept":"Plastic, uncommitted cells sit far from the cone. Commitment pulls them close, a one-way lock toward fit with A. Wear then pushes them back out, and senescent neighbours push nearby cells out too. So the gap first closes (positive L3) and later reopens (negative L3). Cells that are cleared leave the state, and regrowth adds new ones.","tech":"42 cells, 3 fates at 30°, 150°, 270°; 90 windows of 1 s. Morphogen M = min(1, t/18), felt as M·e^{−3(1−h)}; fate thresholds 0.5/0.35/0.2; commit after 1.5 s above threshold. Plastic f → 0.72, committed f → 0.12. Wear 0.03/s plus neighbour damage; senescent at 1. Clearance 0.1·e^{−t/30}, regrowth 0.5·e^{−t/35}. All rates are mine."},"locust":{"back":"Desert locusts are the same animals in two lives. Alone they avoid one another and forage singly. Crowded past a point, serotonin flips them into marching bands that become swarms (Anstey et al., 2009). All dots are one colour (amber), one population. Dots low on the cone near the local pole are solitary behaviour. Watch them vanish one by one around weeks 11–16 as tight, higher dots appear between the global and output poles.","concept":"The genome, the stand-in for A, never changes. Only the expressions move. That is exactly the split between A and its expressions: one A, two very different states. Each animal flips at its own crowding threshold, so the change is a tipping point spread over a few weeks, not one instant. The gap jumps when the swarming pattern takes over.","tech":"24 expressions over 26 weekly windows. Solitary: avoidance and foraging alone at 180° ± 70°, height 0.08–0.22, f = 0.12. Swarming: marching and migration at 30° ± 6°, height 0.35–0.5, f = 0.5. Each individual flips at week 11–16. Density index = 0.08·week, threshold about 1.0. L2 rises from 0.3 to 0.85 (supplied)."},"bees":{"back":"When a honeybee colony splits, a swarm hangs from a branch while scouts inspect possible new homes and dance for the ones they like. No single bee compares the sites. Scouts also head-butt dancers for rival sites with stop signals, which can break ties (Pais et al., 2013). Each candidate site has its own colour (amber, green, orange, white, red). Watch two equally good sites deadlock, then one take over as the stop signals strengthen.","concept":"Each site is a content with its own ray: dances sit at the site's direction, scouts tilt toward the input pole. Red lines join every pair of expressions more than a right angle apart as seen from A, the model's opposition. Here most of them join rival sites roughly half a turn apart. Contested sites carry higher departure, and L2 per site is dance intensity, supplied, never computed.","tech":"5 sites at 80°, 260°, 150°, 330°, 15° with qualities 1, 1, 0.6, 0.4, 0.3; 288 windows of 10 minutes (2 days). A cross-inhibition model with recruitment, abandonment and stop-signal strength rising from hour 6 and reaching 3.0 by hour 20. Dancers = round(14·committed share). Departure grows with rival commitment × stop-signal strength. The deadlock breaks near window 120 (hour 20)."},"filament":{"back":"Solar filaments are ribbons of cool plasma held up by magnetic fields. Some rise past the point where theory says they must erupt, yet fall back. In 16 such cases each one rotated 50–130° as it rose (Zhou et al., 2019). The dots (one colour, amber) are parts of one filament: threads, barbs and footpoints. Watch them climb and spread, twist past the threshold, then either leave (branch 1) or settle back (branch 2).","concept":"Activation is not result. L2 stays near 0.9 in both branches, maximum effort, but L3 differs. In the ejection branch the gap keeps widening and L3 is negative until the expressions leave the state and the window reads Inoperative. In the failed branch the gap closes again and L3 turns positive. The rotation is a change of direction around the axis, not a change of activation.","tech":"18 expressions: threads at 45°, barbs at 135°, footpoints at 270°; 180 one-minute windows. Height and departure rise smoothly to the threshold at window 90; each expression then rotates by its own 50–130°. Branch 1: departure +0.4, expressions leave from window 140. Branch 2: stall, then fall back from window 130 with the rotation kept. L2 = 0.9 (supplied)."},"field":{"back":"Earth's magnetic north and south have swapped many times. Sometimes the field heads toward a swap and swings back, an excursion; sometimes it completes the flip, a reversal. Why is unknown. This run covers two million years; the dots (one colour, amber) are one field. Watch them swing out three times and return to their faint ghost positions, then turn half a turn around the axis and stay there.","concept":"An agent is a pattern that returns to its reference state when disturbed. An excursion is a disturbance that returns, while a reversal settles somewhere new. Red lines join each dot to its own ghost when the two point more than a right angle apart as seen from A. After the reversal every dot opposes its old self. The gap shape is the same before and after.","tech":"12 expressions: site directions ×6 (local), dipole ×2 (global), core flow ×2 (input), surface field ×2 (output); 2,000 windows of 1,000 years. Excursions at windows 350, 700, 1000 swing 90–120° with departure +0.45 and return. The reversal at window 1500 rotates every direction 180° over about 12 windows. L2 = field intensity, dipping during events (supplied). Timings are mine."},"geyser":{"back":"Steamboat, in Yellowstone, is the world's tallest active geyser and sleeps for years at a time. It woke on 15 March 2018 after 3.5 years of quiet and erupted 109 times by 31 July 2020 (Reed et al., 2021). Each dot (one colour, amber) is an eruption, the recharge feeding it, or ground swelling. Watch the cone empty during dormancy and fill again at each awakening.","concept":"During dormancy nothing refers to A, so L1 = 0 and those windows read Inoperative: no number, not zero. The theory cuts windows wherever L1 changes, so each awakening starts a fresh run of readings, and its first window is Unsigned because there is no earlier state to compare. More eruptions in a month raise that window's L2, and the busier phases sit further from the cone.","tech":"Monthly windows 1955–2020. Active phases: 1961-06 to 1969-12, 1982-09 to 1984-12, 2018-03 to 2020-07, at 1.5, 2.5 and 109/29 eruptions per month (the model sums to exactly 109). Eruptions at 90°, recharge at 270°, swelling at 315°. The 1961 and 1982 dates and rates are my approximations. No data after July 2020: Unsigned."},"river":{"back":"Rivers on deltas change course slowly. A side channel of the Athabasca River in Canada has been taking over since 1982: its share of the flow rose from 9% to 21% between 1984 and 2021, and it widened by 53%. Amber is the main channel, green the side channel. Watch flow-share dots leave the main channel and appear in the side channel, year by year, with no single moment of change.","concept":"Both channels are agents in the same space under the same A. Content passes gradually from one to the other, which tests whether a handover needs a new invocation. I decided it does not: the main channel keeps most of the flow and L1 never drops. Each channel's ghosts are its own 1984 positions, so the pull lines show how far each has moved from its reference.","tech":"40 yearly windows, 1982–2021. Flow-share expressions per channel = round(20 × share), with side share 9% to 21% linear from 1984. Width at 180° and delta growth at 0°; side departure grows with width and share. L2: main 0.8, side 0.3 → 0.8 (supplied). Application choice: no new invocation."},"florence":{"back":"Florence, 1490–1530, through the diary of Luca Landucci, an apothecary and follower of the friar Savonarola. The years run from the Medici's fall to Savonarola's sermons and bonfire, famine and plague, the excommunication, his execution, the Medici's return, the Sack of Rome and the siege. Each dot is a dated diary entry; big dots are key events. Amber, green and orange are the three factions (Piagnoni, Arrabbiati, Palleschi).","concept":"A is left for Will to fix and is never named. Entries are expressions placed by their subject. The three factions are agents, each with a reference state shown as ghosts, and pale lavender is the world of popes, kings, grain and plague, which is not an agent. One reading per window: L2 is supplied from the share of entries about the Friar's movement. Whether the excommunication switches A off is a toggle.","tech":"Windows: yearly 1490–93, monthly 1494-11 to 1498-06, yearly after. 840 of 1,287 entries carry a vocabulary tag and are drawn. Height and direction per subject, departure = 0.10 + 0.06 per extra tag + 0.45 × crisis share, reference state = departure 0.15: all my choices, in the legend. Under two drawn entries = Unsigned. Grain prices are a separate series."},"church":{"back":"A small-town church over two years. In month 10 a new pastor arrives whose sermons drift from the founding conviction. Attendance stays strong, but by month 18 a small group (some prayer requests, posts and doubts) stops taking that conviction as its reference. Amber dots are the core congregation, green the group that splits. Watch the sermons move outward first, then the group drift away.","concept":"High activation is not good work. L2 (attendance) stays near 0.8 while the core's expressions move away from A, so L3 and V go negative: busy, and losing ground. When the group stops taking A as its reference, its L1 = 0. From then on its windows read Inoperative with no number, even though its dots are still visible.","tech":"33 expressions over 24 monthly windows: sermons and outreach at 90°, prayer at 180°, budget at 0°/180°, posts and doubts at 270°, denominational news at 0°. From month 10 sermon departure rises 0.07 per month and outreach 0.03. The splitting group drifts from month 12; L1 = 0 for it from month 18. L2 is supplied. A is an example placeholder."},"board":{"back":"A school district over three years of board meetings, with two organised camps: a parents' coalition and a teachers' union. Each speaks through speeches, emails, op-eds, votes and lawsuits. A scandal hits at meeting 16. Amber is the coalition, green the union. Watch the amber camp bounce away and come back toward its faint ghosts, while the green camp scatters and keeps drifting. Red lines appear between expressions that end up opposed.","concept":"An agent is a cluster that returns to its reference state when disturbed. The coalition behaves like one and the union does not. Both relate to the same A in the same space; neither lives inside a single state. Two expressions oppose when they are more than a right angle apart as seen from A, which can only happen once both have left the cone surface.","tech":"18 expressions over 36 meeting windows. Coalition: speeches (local), emails (input), votes (output), lawsuit (global). Union: campaign (global), statements (output), op-eds (local), grievance (input). Reference state = positions at meeting 12. After meeting 16 the coalition relaxes back with time constant 3.5; the union scatters. Meetings 9, 21 and 22 have no records: Unsigned."},"society":{"back":"How complex societies grow and break. Recruits join while the system can pay for them, but upkeep grows faster than headcount and each new layer returns less (Tainter). Too many people compete for the few top positions (Turchin). Each faction has its own colour (amber, green, orange, white); the thin ring marks the elite level. Watch numbers swell, crowding above the ring build pressure, then a sudden shedding and a restart.","concept":"The cone narrows toward A, so places near the top are scarce. Instability raises everyone's departure, and the gap widens before a collapse. A collapse removes expressions at once; membership change is part of L3 because the state is the set of expressions present. Each faction's L2 is its funded activity, supplied, so funding and fit are reported separately.","tech":"Four factions at 20°, 110°, 200°, 290°; 120 windows of 1 s. Upkeep = 0.12N + 0.0035N² against a capped subsidy; funded share F = subsidy/upkeep; returns 0.8/(1 + (N/45)²). Elite level at height 0.75, 8 slots. Instability grows with excess aspirants and under-funding; at I > 1 the system sheds expressions, likelier for higher ones. All rates are mine."}};
let ABTAB = 'concept', CURAB = {};
function renderAbout() { const t = document.getElementById('abtabs'); t.textContent = ''; [['back', 'Backstory'], ['concept', 'Concept'], ['tech', 'Technical']].forEach(([k, n]) => { const b = document.createElement('button'); b.textContent = n; b.className = k === ABTAB ? 'on' : ''; b.onclick = () => { ABTAB = k; renderAbout(); }; t.appendChild(b); }); document.getElementById('abtext').textContent = CURAB[ABTAB] || ''; }
function setAbout(k) { CURAB = ABOUT[k] || { concept: modes[k].desc }; renderAbout(); }
let SIM = null, mode = 'activation', t0 = performance.now(), lastNow = t0, hist = [], seed = 7, pts = [], gap0 = null, cache = null;
const rnd = () => (seed = (seed * 1664525 + 1013904223) >>> 0) / 4294967296;
const tabs = document.getElementById('tabs');
const TABGROUPS = [['Mechanics', ['activation', 'h1', 'zero', 'corners', 'cells']], ['Living systems', ['cell', 'locust', 'bees']], ['Earth and Sun', ['filament', 'field', 'geyser', 'river']], ['Human systems', ['church', 'board', 'society']]];
const selC = document.createElement('select'), selK = document.createElement('select'); selC.id = 'selC'; selK.id = 'selK'; tabs.append(selC, selK);
TABGROUPS.forEach(([title], gi) => { const o = document.createElement('option'); o.value = gi; o.textContent = title; selC.appendChild(o); });
const fillK = gi => { selK.textContent = ''; TABGROUPS[gi][1].forEach(k => { if (!modes[k]) return; const o = document.createElement('option'); o.value = k; o.textContent = modes[k].tab; selK.appendChild(o); }); };
const syncSel = k => { const gi = TABGROUPS.findIndex(g => g[1].includes(k)); if (gi < 0) return; if (+selC.value !== gi || !selK.options.length) { selC.value = gi; fillK(gi); } selK.value = k; };
selC.onchange = () => { fillK(+selC.value); setMode(selK.value); }; selK.onchange = () => setMode(selK.value); window.__setMode = k => setMode(k);
const yv = new Float32Array(NE), amp = [];
function updateStat() { const el = document.getElementById('stat'); if (!HDRF || !isCase(mode)) { el.style.display = 'none'; return; } el.style.display = 'block'; const f = HDRF, rows = document.getElementById('st-rows'), chips = document.getElementById('st-chips'), stt = document.getElementById('st-status'); document.getElementById('st-win').textContent = f.window; document.getElementById('st-mom').textContent = f.moment === f.window ? '' : f.moment;
  if (HDRR) { chips.style.display = 'none'; stt.style.display = 'none'; rows.style.display = 'grid'; rows.textContent = ''; const add = (cls, t, st) => { const d = document.createElement('div'); d.className = cls; d.textContent = t; if (st) d.style.cssText = st; rows.appendChild(d); return d; }; ['', 'L1', 'L2', 'L3', 'V'].forEach(t => add('hd', t, t ? 'text-align:right' : ''));
    HDRR.forEach(r => { const n = add('nm', ''); const dot = document.createElement('i'); dot.style.background = r.color; n.appendChild(dot); n.appendChild(document.createTextNode(r.name)); [r.L1, r.L2, r.L3, r.V].forEach((v, k) => add('', String(v), 'text-align:right;color:' + (v === 'n/a' || v === 'missing' ? '#6f77ad' : '#fff'))); if (r.status !== 'reading') add('un', r.status); }); }
  else { rows.style.display = 'none'; chips.style.display = 'grid'; stt.style.display = 'block'; ['L1', 'L2', 'L3', 'V'].forEach(k => { document.getElementById('st-' + k).textContent = f[k]; }); stt.textContent = f.status; } }
function setLegend(items) { items = [['linear-gradient(90deg,#9e9e9e,#1fdbff,#2947ff,#9933ff,#ff4db8)', 'shadow-envelope colour = departure from the cone surface, 0 (grey) to 0.35 (pink); the cone is the zero reference']].concat(items).concat([['transparent', 'angles run clockwise seen from above (+x to +z), an application choice']]); const el = document.getElementById('legend'); el.textContent = ''; items.forEach(([c, t]) => { const r = document.createElement('div'); r.style.cssText = 'display:flex;gap:6px;align-items:center'; const s = document.createElement('span'); s.style.cssText = 'flex:none;width:' + (c.startsWith('linear') ? 46 : 10) + 'px;height:10px;border-radius:5px;background:' + c + ';opacity:' + (t.startsWith('faint') ? 0.4 : 1); r.append(s, document.createTextNode(t)); el.appendChild(r); }); }
// Legend wording: 'present' / 'below the gate' refer to the viewer's presence gate (VC.gate; D13 undecided). Scenario texts written before TC-020 say 'expression' for a cell's placement at a moment.
function legendFor(k) {
  if (isCase(k)) { const c = csCfg(csKey(k)), L = c.groups.map(x => [x.color, x.name.toLowerCase() === x.name ? x.name : x.name.charAt(0) + x.name.slice(1).toLowerCase()]); L.unshift(['#ffffff', 'Colour = agent / group membership, not content']); if (c.agents) L.push(['#9aa3ad', c.refText || ('faint = agent\u2019s reference state (own expression positions at window ' + c.refM + '); thin line = pull to it')]); if (c.opp) L.push(['#c23b3b', 'red line = pair with negative dot product from A' + (c.oppRef ? ' (also each expression vs its own ghost)' : '')]); (c.legendExtra || []).forEach(x => L.push(x)); return L; }
  const B = { church: [['#ffffff', 'Colour = group membership, not content'], ['#ffc933', 'core congregation'], ['#ff7a30', 'the group that later splits'], ['#9aa0c8', 'the group, detached from A (month 18+)']],
    cell: [['#4aa3df', 'plastic (state)'], ['#1f2a36', 'committed (state)'], ['#8e44ad', 'senescent (state)'], ['#888888', 'grey ring = commitment front']],
    society: [['#c9a227', 'above the ring: elite aspirant'], ['#1f2a36', 'other expression'], ['#888888', 'grey ring = elite capacity level']],
    corners: [['#ffffff', 'Colour carries no meaning here'], ['#888888', 'grey ring = floor reference ring, r = 0.5']] }[k] || [['#1f2a36', 'present (orange tint = more active)'], ['#b9bec4', 'below the presence gate (D13 undecided)'], ['#888888', 'grey ring = floor reference ring, r = 0.5']]; const X = [['#c23b3b', 'red line = pair with negative dot product from A']]; if (k === 'cell' || !({ church: 1, society: 1, corners: 1 })[k]) X.unshift(['#9aa3ad', 'faint = each expression\u2019s start-of-run position; thin line = displacement']); return B.concat(X); }
function setMode(k) {
  mode = k; t0 = performance.now(); lastNow = t0; hist = []; pts = []; seed = 7; gap0 = null; cache = null; ptMesh.count = 0;
  EX.forEach((e, i) => yv[i] = Math.log(e.f0 / (1 - e.f0)));
  document.getElementById('ctl').style.display = 'none';
  document.getElementById('ctl2').style.display = isCase(k) ? 'flex' : 'none'; document.getElementById('exports').style.display = isCase(k) ? 'flex' : 'none'; hideCaseObjs(); if (CONE2) show(CONE2, false); wideCam(isCase(k) && csCfg(csKey(k)).twoCones); if (isCase(k)) caseInit(k);
  SIM = k === 'cell' ? cellInit() : k === 'society' ? socInit() : null; exMesh.count = 0; ringDefault(); setLegend(legendFor(k));
  document.getElementById('title').textContent = modes[k].title; setAbout(k);
  document.getElementById('agents').style.display = k === 'corners' ? 'none' : 'block';
  syncSel(k); renderChoices(k);
}
const plot = document.getElementById('plot').getContext('2d'), agc = document.getElementById('agents').getContext('2d'), read = document.getElementById('read'), dummy = new THREE.Object3D(), col = new THREE.Color();
const sm = x => x <= 0 ? 0 : x >= 1 ? 1 : x * x * (3 - 2 * x), sig = y => 1 / (1 + Math.exp(-y));
const mkR = s => { let a = s; return () => (a = (a * 1664525 + 1013904223) >>> 0) / 4294967296; }, lgt = f => Math.log(f / (1 - f));
const FP = lgt(0.72), FC = lgt(0.12), AS = [20, 110, 200, 290], ECAP = 8, EH = 0.75, SPD = 2;
function cellInit() { const r = mkR(5), C = [], ctr = [30, 150, 270], thr = [0.5, 0.35, 0.2];
  ctr.forEach((d, k) => { for (let n = 0; n < 14; n++) C.push({ k, th: (d + (r() - 0.5) * 50) * Math.PI / 180, ph: 0.1 + 0.8 * (n + r() * 0.8) / 14, y: FP, st: 0, dw: 0, dmg: r() * 0.15, vac: -1, thr: thr[k], w: 0.9 + r() * 1.4, p0: r() * 6.28 }); });
  return { t: 0, C, r: mkR(9), M: 0 }; }
const cpos = c => { const f = sig(c.y), rho = 1 - c.ph + f * c.ph; return [rho * Math.cos(c.th), c.ph, rho * Math.sin(c.th)]; };
function cellStep(Sx, dt) {
  Sx.t += dt; const t = Sx.t, M = Math.min(1, t / 18), C = Sx.C; Sx.M = M;
  const P = C.map(c => c.vac < 0 ? cpos(c) : null), sasp = C.map(() => 0);
  C.forEach((a, i) => { if (a.st !== 2 || a.vac >= 0) return; C.forEach((b, j) => { if (j === i || b.vac >= 0) return; const dx = P[i][0] - P[j][0], dy = P[i][1] - P[j][1], dz = P[i][2] - P[j][2]; sasp[j] += Math.exp(-(dx * dx + dy * dy + dz * dz) / 0.1); }); });
  const clr = 0.10 * Math.exp(-t / 30), reg = 0.5 * Math.exp(-t / 35);
  C.forEach((c, i) => {
    if (c.vac >= 0) { c.vac += dt; if (c.vac > 2 && Sx.r() < reg * dt) { c.vac = -1; c.st = 0; c.y = FP; c.dmg = 0; c.dw = 0; } return; }
    const m = M * Math.exp(-3 * (1 - c.ph));
    if (c.st === 0) { c.dw = m >= c.thr ? c.dw + dt : 0; if (c.dw > 1.5) c.st = 1; c.y += (-0.5 * (c.y - FP) + 1.4 * sasp[i]) * dt; }
    else if (c.st === 1) { c.y += (-0.9 * (c.y - FC) + 1.4 * sasp[i]) * dt; c.dmg += (0.03 + 0.05 * sasp[i]) * dt; if (c.dmg >= 1) c.st = 2; }
    else if (Sx.r() < clr * dt) c.vac = 0;
  }); }
function socAdd(Sx, F) { const r = Sx.r, k = Math.floor(r() * 4); Sx.E.push({ k, th: (AS[k] + (r() - 0.5) * 40) * Math.PI / 180, ph: 0.08 + 0.87 * Math.pow(r(), 1.8 - 0.8 * F), y: lgt(0.3 + 0.25 * r()), w: 0.8 + r() * 1.4, p0: r() * 6.28 }); }
function socInit() { const Sx = { t: 0, E: [], r: mkR(21), B: 12, age: 0, I: 0.05, lock: 0, col: 0, F: 1, A: 0, cost: 0, u: 0, tc: -99, bacc: 0, dacc: 0 }; for (let n = 0; n < 30; n++) socAdd(Sx, 1); return Sx; }
function socStep(Sx, dt) {
  Sx.t += dt; Sx.age += dt; const t = Sx.t, N = Sx.E.length;
  const cost = 0.12 * N + 0.0035 * N * N, B = 12 + Math.min(6, 0.2 * Sx.age), F = Math.min(1, B / cost), u = 0.8 / (1 + (N / 45) ** 2);
  Sx.B = B; Sx.cost = cost; Sx.F = F; Sx.u = u;
  const A = Sx.E.filter(e => e.ph > EH).length; Sx.A = A; const ex = Math.max(0, A - ECAP) / ECAP;
  Sx.I = Math.max(0, Sx.I + (0.35 * ex + 0.6 * Math.max(0, 1 - F) - 0.2 * Sx.I) * dt);
  Sx.E.forEach(e => { const a = F * (0.6 + 0.4 * Math.sin(e.w * t + e.p0)); e.y += (-0.6 * a * u + 0.9 * Sx.I * (e.ph > EH ? 1.6 : 0.6)) * dt; e.y = Math.max(-6, Math.min(6, e.y)); });
  if (Sx.lock <= 0) { Sx.bacc += 1.2 * F * Math.max(0, 1 - N / 110) * dt; while (Sx.bacc >= 1) { socAdd(Sx, F); Sx.bacc--; } } else Sx.lock -= dt;
  Sx.dacc += 0.04 * N * (1 - F) * dt; while (Sx.dacc >= 1 && Sx.E.length > 3) { Sx.E.splice(Math.floor(Sx.r() * Sx.E.length), 1); Sx.dacc--; } if (Sx.dacc >= 1) Sx.dacc = 0;
  if (Sx.I > 1 && t - Sx.tc > 15) { const keep = Sx.E.filter(e => Sx.r() >= 0.35 + 0.5 * e.ph); Sx.E = keep; while (Sx.E.length < 3) socAdd(Sx, 1); Sx.I = 0.1; Sx.age = 0; Sx.lock = 6; Sx.col++; Sx.tc = t; } }
function readLaws(t, gap, L2) {
  hist.push({ t, gap, L2 }); const inW = hist.filter(r => r.t >= t - WIN), ws = inW[0];
  const L1 = inW.every(r => r.L2 > 0.005) ? 1 : 0, L2w = inW.reduce((a, r) => a + r.L2, 0) / inW.length, ready = t >= WIN;
  const dg = ready ? ws.gap - gap : NaN, L3 = ready ? Math.tanh(dg / G0) : NaN, V = ready && L1 ? L2w * L3 : NaN;
  hist[hist.length - 1].V = isFinite(V) ? V : null; return { L1, L2w, dg, L3, V, ready };
}
// ---------- church case ----------
let CH_TXT = '', CH = null;
const CH_EV = { 10: 'new pastor arrives; sermons begin to drift', 18: 'split: the group stops taking A as its reference' }, CH_SPLIT_AT = 18;
const CH_TY = { sermon: [0xc23b3b, [90], 12, .72, .88, .15, 5], outreach: [0xe8741c, [90], 25, .30, .50, .20, 4], prayer: [0x2f5d8a, [180], 25, .45, .65, .25, 6], budget: [0x7a8a99, [0, 180], 20, .08, .20, .30, 5], post: [0x5aa07a, [270], 30, .15, .35, .30, 6], doubt: [0x8e44ad, [270], 20, .45, .60, .30, 4], news: [0x44505c, [0], 20, .25, .40, .25, 3] };
const CH_ENT = (() => { const r = mkR(33), E = [], cnt = {}; Object.entries(CH_TY).forEach(([ty, [c, ths, sp, lo, hi, f0, n]]) => { for (let i = 0; i < n; i++) { cnt[ty] = (cnt[ty] || 0) + 1; const split = (ty === 'prayer' && cnt[ty] <= 2) || (ty === 'post' && cnt[ty] <= 3) || (ty === 'doubt' && cnt[ty] <= 3);
  E.push({ id: ty + '_' + cnt[ty], type: ty, color: c, g: split ? 'split' : 'core', th: (ths[i % ths.length] + (r() - 0.5) * 2 * sp) * Math.PI / 180, ph: lo + (hi - lo) * r(), f0: f0 + 0.05 * (r() - 0.5), p0: r() * 6.28 }); } }); return E; })();
function chF(e, m) { m = Math.max(1, Math.min(24, m)); let f = e.f0 + 0.03 * Math.sin(m * 1.1 + e.p0);
  if (m >= 10) { const k = m - 9; if (e.type === 'sermon') f += 0.07 * k; else if (e.type === 'outreach') f += 0.03 * k; else if (e.g === 'core') f += 0.006 * k; }
  if (e.g === 'split' && m >= 12) f += 0.06 * (m - 11);
  return Math.min(0.92, Math.max(0.04, f)); }
const chPt = (e, f) => ({ th: e.th, ph: e.ph, rho: 1 - e.ph + f * e.ph });
function churchInit() {
  if (CH) return;
  const rows = [null], core = CH_ENT.filter(e => e.g === 'core'), spl = CH_ENT.filter(e => e.g === 'split');
  for (let m = 1; m <= 24; m++) { const gC = envelope(core.map(e => chPt(e, chF(e, m)))) / CONE, inop = m >= CH_SPLIT_AT, gS = inop ? null : envelope(spl.map(e => chPt(e, chF(e, m)))) / CONE;
    rows.push({ m, L2: (m < CH_SPLIT_AT ? 0.80 + 0.03 * Math.sin(m) + (m >= 10 && m <= 12 ? 0.04 : 0) : 0.70 + 0.02 * Math.sin(m)), gC, gS, inop }); }
  rows.forEach((r, m) => { if (!r) return; const p = rows[m - 1]; r.L3C = p ? Math.tanh((p.gC - r.gC) * CONE / G0) : null; r.VC = r.L3C === null ? null : r.L2 * r.L3C;
    r.L3S = (!r.inop && p && p.gS !== null) ? Math.tanh((p.gS - r.gS) * CONE / G0) : null; r.VS = r.L3S === null ? null : r.L2 * r.L3S; });
  CH = { rows, dm: 1, target: 1, playing: true, nextAt: 0, maxG: Math.max(...rows.slice(1).map(r => r.gC)) * 1.1 };
  const ctl = document.getElementById('ctl'), mkb = (t, fn) => { const b = document.createElement('button'); b.textContent = t; b.style.cssText = 'padding:4px 8px;border:1px solid #9aa3ad;background:#fff;font:inherit;font-size:11px;cursor:pointer'; b.onclick = fn; ctl.appendChild(b); return b; };
  const pb = mkb('Pause', () => { CH.playing = !CH.playing; pb.textContent = CH.playing ? 'Pause' : 'Play'; CH.nextAt = performance.now() + 1500; });
  const sl = document.createElement('input'); sl.type = 'range'; sl.min = 1; sl.max = 24; sl.step = 'any'; sl.value = 1; sl.style.cssText = 'flex:1 1 100%;min-width:90px;height:22px;margin:2px 0;cursor:ew-resize'; sl.oninput = () => { CH.playing = false; pb.textContent = 'Play'; CH.dm = CH.target = +sl.value; }; sl.onpointerdown = () => { CH.drag = true; }; sl.onpointerup = sl.onpointercancel = () => { CH.drag = false; }; ctl.appendChild(sl); CH.sl = sl; CH.pb = pb;
  mkb('CSV', () => dl('church_24_months_expressions.csv', chCsv(), 'text/csv'));
  mkb('OBJ', async () => { try { dl('church_24_months.obj', await chObj(), 'text/plain'); } catch (err) { console.error(err); } });
  mkb('JSON', () => dl('church_24_months_readings.json', JSON.stringify(rows.slice(1), null, 1), 'application/json'));
}
function dl(name, text, type) { const a = document.createElement('a'); a.href = URL.createObjectURL(text instanceof ArrayBuffer ? new Blob([text], { type }) : new Blob([text], { type })); a.download = name; document.body.appendChild(a); a.click(); a.remove(); }
function chCsv() { const L = ['month,id,type,group,status,theta_deg,height_unit,f,rho_unit,departure_rho_minus_c,x,y,z,in_gap_state']; for (let m = 1; m <= 24; m++) CH_ENT.forEach(e => { const f = chF(e, m), p = chPt(e, f), det = e.g === 'split' && m >= CH_SPLIT_AT;
  L.push([m, e.id, e.type, e.g, det ? 'detached' : 'referencing_A', (e.th * 180 / Math.PI).toFixed(1), e.ph.toFixed(4), f.toFixed(4), p.rho.toFixed(4), (f * e.ph).toFixed(4), (S * p.rho * Math.cos(e.th)).toFixed(4), (S * e.ph).toFixed(4), (S * p.rho * Math.sin(e.th)).toFixed(4), !det].join(',')); }); return L.join('\n') + '\n# x,y,z in model coordinates (unit cone scaled by 2, matching the OBJ export); divide by 2 for unit coordinates\n'; }
async function chObj() { const { OBJExporter } = await import('three/addons/exporters/OBJExporter.js'), root = new THREE.Group(), geo = new THREE.SphereGeometry(0.04, 10, 8); root.name = 'church_24_months';
  for (let m = 1; m <= 24; m++) { const pad = String(m).padStart(2, '0'), mg = new THREE.Group(); mg.name = 'month_' + pad;
    CH_ENT.forEach(e => { const f = chF(e, m), p = chPt(e, f), det = e.g === 'split' && m >= CH_SPLIT_AT, mesh = new THREE.Mesh(geo, new THREE.MeshBasicMaterial()); mesh.material.name = det ? 'detached' : e.type; mesh.name = 'm' + pad + '_' + e.id + (det ? '_detached' : ''); mesh.position.set(S * p.rho * Math.cos(e.th), S * e.ph, S * p.rho * Math.sin(e.th)); mg.add(mesh); }); root.add(mg); }
  root.updateMatrixWorld(true); return new OBJExporter().parse(root); }
function churchFrame(dt) {
  if (!CH) churchInit(); const now = performance.now();
  if (CH.playing && now > CH.nextAt) { CH.target = CH.target >= 24 ? 1 : CH.target + 1; CH.nextAt = now + (CH.target === 24 ? 4500 : 2200); if (CH.target === 1) CH.dm = 1; }
  CH.dm += Math.sign(CH.target - CH.dm) * Math.min(Math.abs(CH.target - CH.dm), dt / 0.8); if (!CH.drag) CH.sl.value = CH.dm;
  const dm = CH.dm, m0 = Math.floor(dm), tt = dm - m0, mm = Math.max(1, Math.min(24, Math.round(dm))), row = CH.rows[mm], cut = dm > CH_SPLIT_AT - 0.5;
  const inS = [], ALLC = [], col2 = new THREE.Color(); ptMesh.count = CH_ENT.length; exMesh.count = 0;
  CH_ENT.forEach((e, i) => { const f = chF(e, m0) * (1 - tt) + chF(e, m0 + 1) * tt, p = chPt(e, f), det = e.g === 'split' && cut; ALLC.push(p); if (!det) inS.push(p);
    dummy.position.set(S * p.rho * Math.cos(e.th), S * e.ph, S * p.rho * Math.sin(e.th)); dummy.scale.setScalar(det ? 1 : 1.4); dummy.updateMatrix(); ptMesh.setMatrixAt(i, dummy.matrix); col2.set(det ? 0x9aa0c8 : e.g === 'split' ? 0xff7a30 : 0xffc933); ptMesh.setColorAt(i, col2); });
  dummy.scale.setScalar(1); envelope(inS); drawOpp(ALLC);
  const f3 = x => x === null ? 'n/a' : x.toFixed(3), sm2 = CH_ENT.filter(e => e.type === 'sermon'), dep = sm2.reduce((a, e) => a + chF(e, mm) * e.ph, 0) / sm2.length, nS = CH_ENT.filter(e => e.g === 'split').length;
  CH_TXT = 'Month ' + mm + ' / 24' + (CH_EV[mm] ? '  \u2014 ' + CH_EV[mm] : '') + '\nL2 supplied, not computed = ' + row.L2.toFixed(2) + '\nsermon mean departure = ' + dep.toFixed(3) + '\n\nCORE (' + (CH_ENT.length - nS) + ' expressions)\n gap g/cone = ' + row.gC.toFixed(3) + '\n L3 = tanh(\u0394g/' + (G0 / CONE).toFixed(1) + ' cone) = ' + f3(row.L3C) + '\n ' + (row.VC === null ? 'Unsigned (no earlier record)' : 'V = L2 \u00b7 L3 = ' + f3(row.VC)) + '\n\nTHE GROUP (' + nS + ' expressions)\n ' + (row.inop ? 'Inoperative: no number\n L1 = 0, no longer takes A as reference' : 'gap g/cone = ' + row.gS.toFixed(3) + '\n L3 = ' + f3(row.L3S) + '\n ' + (row.VS === null ? 'Unsigned (no earlier record)' : 'V = L2 \u00b7 L3 = ' + f3(row.VS)));
  plot.clearRect(0, 0, 300, 90); const X = m => 8 + (m - 1) / 23 * 284; plot.strokeStyle = '#c23b3b'; plot.setLineDash([2, 2]); [10, 18].forEach(m => { plot.beginPath(); plot.moveTo(X(m), 12); plot.lineTo(X(m), 86); plot.stroke(); }); plot.setLineDash([]);
  plot.strokeStyle = '#d98f3a'; plot.beginPath(); CH.rows.slice(1).forEach((r, i) => { const y = 86 - r.gC / CH.maxG * 34; i ? plot.lineTo(X(r.m), y) : plot.moveTo(X(r.m), y); }); plot.stroke();
  plot.strokeStyle = '#2f5d8a'; plot.beginPath(); let st = false; CH.rows.slice(1).forEach(r => { if (r.VC === null) return; const y = 30 - r.VC * 16; st ? plot.lineTo(X(r.m), y) : plot.moveTo(X(r.m), y); st = true; }); plot.stroke();
  plot.strokeStyle = '#1f2a36'; plot.beginPath(); plot.moveTo(X(dm), 10); plot.lineTo(X(dm), 88); plot.stroke(); plot.fillStyle = '#1f2a36'; plot.font = '9px sans-serif'; plot.fillText('core V (blue, 0 at middle line), gap/cone (orange); red = months 10, 18', 8, 9);
  agc.clearRect(0, 0, 300, 70); CH.rows.slice(1).forEach(r => { const hh = r.L2 * 50; agc.fillStyle = r.m === mm ? '#1f2a36' : '#2f5d8a'; agc.fillRect(8 + (r.m - 1) * 12, 60 - hh, 9, hh); }); agc.fillStyle = '#1f2a36'; agc.font = '9px sans-serif'; agc.fillText('L2 supplied per month (attendance stays high)', 8, 69);
}
// ---------- generic case engine (writer, school board) ----------
let CS_TXT = '', CSA = null; const CSD = {}, CSS = {};
const OFF = 5, CASES = ['board', 'wsb', 'bees', 'locust', 'gut', 'field', 'filament', 'geyser', 'river', 'amoc', 'florence', 'church', 'activation', 'h1', 'zero', 'corners', 'cell', 'society', 'cells'];
let CAMP_BR = 'F', CONE2 = null, geo2 = null, pos2 = null, CAMW = false;
function isCase(k) { return CASES.includes(k); }
const BRS = { cells: { cur: 'A', o: [['A', 'Path (a): down a ray from A'], ['B', 'Path (b): tilt at fixed s'], ['M', 'P \u2192 P\u2032 (FINDINGS \u00a75)'], ['F', 'Free: edit cells']] }, camping: { cur: 'F', o: [['F', 'F: Festinger'], ['B', 'B: Balch']] }, ants: { cur: 'S', o: [['S', 'Spiral continues'], ['O', 'Obstacle breaks loop']] }, filament: { cur: 'E', o: [['E', 'Branch 1: ejection'], ['F', 'Branch 2: fails, falls back']] }, amoc: { cur: '2', o: [['1', 'Run 1: coverage constant'], ['2', 'Run 2: coverage grows']] }, florence: { cur: '0', o: [['0', 'Excommunication: A stays operative (default)'], ['1', 'Excommunication: A inoperative 18 Jun 1497 to 23 May 1498']] } };
function csKey(k) { return BRS[k] ? k + ':' + BRS[k].cur : k; }
function csCfg(key) { if (CSD[key]) return CSD[key]; const base = key.split(':')[0], br = key.split(':')[1], r = mkR({ writer: 77, board: 88, camping: 55, cofe: 66, wsb: 99, bees: 111, ants: 112, locust: 113, gut: 114, reef: 115, field: 121, filament: 122, geyser: 123, river: 124, amoc: 125 }[base]), E = [], D = Math.PI / 180, sm = x => x <= 0 ? 0 : x >= 1 ? 1 : x * x * (3 - 2 * x), clampF = f => Math.min(0.92, Math.max(0.02, f));
  const add = (ty, color, g, ths, sp, lo, hi, f0, n, o) => { o = (o && typeof o === 'object') ? o : { from: o }; for (let i = 0; i < n; i++) E.push({ id: ty + '_' + (E.filter(x => x.type === ty).length + 1), type: ty, color, g, th0: (ths[i % ths.length] + (r() - 0.5) * 2 * sp) * D, ph: lo + (hi - lo) * r(), f0: f0 + 0.03 * (r() - 0.5), p0: r() * 6.28, j: E.length, from: o.from ? (typeof o.from === 'function' ? o.from(i) : o.from) : 1, until: o.until ? o.until(i) : undefined, fl: o.fl, sp: o.sp || 0, on: o.on && (m => o.on(m, i)) }); };
  let cfg;
  if (base === 'writer') {
    add('thesis', 0xc23b3b, 'writer', [90], 12, .82, .9, .12, 3); add('essay', 0xe8741c, 'writer', [90], 15, .5, .7, .18, 4); add('note', 0xc9a227, 'writer', [90], 15, .2, .4, .25, 4); add('podcast', 0x8a6d3b, 'writer', [90], 15, .3, .5, .22, 2); add('viral', 0xff2d55, 'writer', [60], 3, .35, .36, .5, 1, 20);
    add('reading', 0x8e44ad, 'writer', [270], 25, .55, .8, .15, 4); add('reply', 0x5aa07a, 'writer', [270], 20, .3, .5, .25, 3); add('subscribers', 0x2f5d8a, 'writer', [180], 20, .08, .2, .3, 3); add('discourse', 0x44505c, 'writer', [0], 20, .2, .4, .3, 3);
    const outT = ['thesis', 'essay', 'note', 'podcast', 'viral'];
    cfg = { N: 52, unit: 'Week', ev: { 20: 'one post goes viral', 21: 'chasing the audience begins', 30: 'drift complete' }, miss: [8, 14, 33, 41, 47], speed: 3, step: 700, refM: 12, agents: false, opp: false, groups: [{ key: 'writer', name: 'THE WRITER', color: '#2f5d8a' }],
      extra: live => { const o = live.filter(s => outT.includes(s.e.type)); return 'mean departure (all) = ' + (live.reduce((q, s) => q + s.f * s.ph, 0) / live.length).toFixed(3) + '\nmean output direction = ' + (o.reduce((q, s) => q + s.th, 0) / Math.max(1, o.length) * 180 / Math.PI).toFixed(0) + '\u00b0  (90\u00b0 = pure output, 0\u00b0 = global)'; },
      L2: [m => m < 20 ? 0.45 + 0.03 * Math.sin(m * 0.9) : m === 20 ? 0.97 : 0.5 + 0.35 * Math.exp(-(m - 20) / 12) + 0.02 * Math.sin(m)],
      at: (e, m) => { let f = e.f0 + 0.015 * Math.sin(m * 1.1 + e.p0), th = e.th0; if (m >= 20) { const w = Math.min(1, (m - 19) / 10);
        if (outT.includes(e.type)) { th = e.th0 * (1 - 0.55 * w); f += (e.type === 'thesis' ? 0.15 : 0.45) * w; } else if (e.type === 'reading' || e.type === 'reply') { th = e.th0 + (2 * Math.PI - e.th0) * 0.4 * w; f += 0.3 * w; } else f += 0.15 * w; }
        return { f: clampF(f), th }; } };
  } else if (base === 'board') {
    add('speech', 0x2f5d8a, 'coalition', [180], 20, .65, .85, .07, 3); add('email', 0x5a9bd5, 'coalition', [270], 15, .35, .55, .07, 3); add('vote', 0x1f4e79, 'coalition', [90], 15, .3, .45, .07, 2); add('lawsuit', 0x7aa6c9, 'coalition', [0], 12, .15, .3, .08, 1);
    add('campaign', 0xe8741c, 'union', [0], 15, .5, .7, .07, 3); add('statement', 0xc9622a, 'union', [90], 15, .6, .8, .07, 3); add('oped', 0xf0a35e, 'union', [180], 15, .35, .5, .08, 2); add('grievance', 0xb85c1f, 'union', [270], 15, .2, .35, .08, 1);
    cfg = { N: 36, unit: 'Meeting', ev: { 16: 'scandal hits', 9: 'no records', 21: 'no records', 22: 'no records' }, miss: [9, 21, 22], speed: 1.5, step: 1100, refM: 12, agents: true, opp: true,
      groups: [{ key: 'coalition', name: 'PARENTS\u2019 COALITION', color: '#2f5d8a' }, { key: 'union', name: 'TEACHERS\u2019 UNION', color: '#e8741c' }],
      L2: [m => m < 16 ? 0.65 + 0.03 * Math.sin(m) : m === 16 ? 0.95 : 0.75 + 0.2 * Math.exp(-(m - 16) / 6), m => m < 16 ? 0.55 + 0.03 * Math.sin(m * 1.3) : Math.max(0.35, 0.95 - 0.03 * (m - 16))],
      at: (e, m) => { let f = e.f0 + 0.012 * Math.sin(m * 1.3 + e.p0), th = e.th0, d = m - 16;
        if (d >= 0) { if (e.g === 'coalition') { const k = Math.exp(-d / 3.5); f += 0.55 * k; th += 0.2 * k * Math.sin(m * 1.7 + e.p0); } else { f += 0.35 * (1 - Math.exp(-d / 4)) + (e.j % 2 ? 0.04 : 0.01) * d; th += (e.j % 2 ? 1 : -1) * (0.03 + 0.012 * (e.j % 5)) * d; } }
        return { f: clampF(f), th }; } };
  } else if (base === 'camping') {
    const F = br !== 'B', LATE = 21;
    add('billboard', 0xc23b3b, 'staff', [45], 12, .55, .7, .08, 4, { fl: .3 }); add('broadcast', 0xe8741c, 'staff', [45], 15, .5, .7, .08, 4, { fl: .3, until: F ? undefined : i => i < 2 ? 34 + 4 * i : undefined }); add('reaffirmation', 0xff2d55, 'staff', [60], 10, .85, .9, .06, 2, { fl: .25 });
    add('caller', 0x8e44ad, 'members', [225], 20, .35, .55, .1, 5, { until: F ? undefined : i => 24 + 2 * i }); add('donation', 0x5aa07a, 'members', [180], 20, .08, .15, .1, 3, { until: F ? undefined : i => 25 + 2 * i }); add('caravan', 0x7a8a99, 'members', [90], 20, .12, .2, .1, 3, { until: F ? undefined : i => 23 + 3 * i });
    if (F) { add('broadcast_x', 0xe8741c, 'staff', [45], 20, .5, .75, .3, 6, { from: i => 22 + 2 * i }); add('billboard_x', 0xc23b3b, 'staff', [45], 12, .55, .7, .3, 3, { from: i => 23 + 3 * i }); add('reaffirmation_x', 0xff2d55, 'staff', [60], 10, .8, .9, .35, 4, { from: i => 22 + i }); add('donation_x', 0x5aa07a, 'members', [180], 20, .08, .15, .25, 3, { from: i => 24 + 3 * i }); add('caller_x', 0x8e44ad, 'members', [225], 20, .4, .5, .25, 3, { from: i => 23 + 2 * i }); }
    else add('refund', 0x2f5d8a, 'members', [180], 20, .05, .12, .25, 4, { from: i => 22 + i, until: i => 33 + i });
    cfg = { N: 42, unit: 'Day', lab: m => m <= 31 ? 'May ' + m : 'Jun ' + (m - 31), ev: { 21: 'May 21: the predicted Judgment Day', 22: 'it does not come' }, miss: [], speed: 2, step: 800, refM: 20, agents: false, opp: false,
      groups: [{ key: 'staff', name: 'FAMILY RADIO STAFF', color: '#c23b3b' }, { key: 'members', name: 'FOLLOWERS', color: '#2f5d8a' }],
      L2: F ? [m => m < 22 ? 0.7 + 0.02 * Math.sin(m) : 0.7 + 0.28 * (1 - Math.exp(-(m - 21) / 5)), m => m < 22 ? 0.6 + 0.02 * Math.sin(m * 1.1) : 0.6 + 0.35 * (1 - Math.exp(-(m - 21) / 5))] : [m => m < 22 ? 0.7 + 0.02 * Math.sin(m) : 0.7 - 0.3 * (1 - Math.exp(-(m - 21) / 8)), m => m < 22 ? 0.6 + 0.02 * Math.sin(m * 1.1) : 0.6 * Math.exp(-(m - 21) / 6) + 0.05],
      at: (e, m) => { let f = e.f0 + 0.012 * Math.sin(m * 1.3 + e.p0); if (e.fl !== undefined) f += (e.fl - e.f0) * sm((m - LATE) / 4); return { f: clampF(f), th: e.th0 }; } };
  } else if (base === 'cofe') {
    const grp = (g, o, c) => { add('vote', c[0], g, [45], 15, .35, .5, .08, 3, o); add('sermon', c[1], g, [90], 12, .55, .75, .08, 3, o); add('letter', c[2], g, [0], 20, .4, .6, .08, 2, o); add('parish', c[3], g, [180], 20, .2, .35, .08, g === 'supporters' ? 2 : 3, o); };
    grp('supporters', {}, [0x2f5d8a, 0x1f4e79, 0x5a9bd5, 0x7aa6c9]); grp('opp_A', { until: () => 8 }, [0xc23b3b, 0x9b2d2d, 0xe06a6a, 0xa14a4a]); grp('opp_A2', { from: () => 8, sp: 1 }, [0x8e44ad, 0x6c3483, 0xb07cc6, 0x7d5a99]);
    cfg = { N: 14, unit: 'Year', lab: m => String(1986 + m), ev: { 6: '1992: General Synod votes to ordain women', 8: '1994: first women ordained. Opponents declare A changed; their invocation under A ends and a new one opens under their own A\u2032' }, miss: [], speed: 1.2, step: 1800, refM: 5, agents: true, opp: true, twoCones: true, opens: 8,
      groups: [{ key: 'supporters', name: 'SUPPORTERS (under A)', color: '#2f5d8a' }, { key: 'opp_A', name: 'OPPONENTS (under A)', color: '#c23b3b' }, { key: 'opp_A2', name: 'OPPONENTS (new invocation, A\u2032)', color: '#8e44ad', opens: 8 }],
      L2: [m => 0.7 + 0.03 * Math.sin(m), m => 0.72 + 0.2 * sm((m - 4) / 3), m => 0.75 + 0.02 * Math.sin(m)],
      at: (e, m) => { let f = e.f0 + 0.012 * Math.sin(m * 1.1 + e.p0); if (e.g === 'opp_A') f += (0.75 - e.f0) * sm((m - 4.5) / 3); else if (e.g === 'supporters') f += 0.1 * sm((m - 5) / 2) * (1 - sm((m - 9) / 3)); return { f: clampF(f), th: e.th0 }; } };
  } else if (base === 'church') {
    CH_ENT.forEach((e, i) => E.push({ id: e.id, type: e.type, color: 0, g: e.g === 'split' ? 'split' : 'core', th0: e.th, ph: e.ph, f0: e.f0, p0: e.p0, j: i, from: 1, until: undefined, sp: 0 }));
    const L2c = m => m < CH_SPLIT_AT ? 0.80 + 0.03 * Math.sin(m) + (m >= 10 && m <= 12 ? 0.04 : 0) : 0.70 + 0.02 * Math.sin(m);
    cfg = { N: 24, unit: 'Month', lab: m => 'Month ' + m, ev: { 10: 'new pastor arrives; sermons begin to drift', [CH_SPLIT_AT]: 'split: the group stops taking A as its reference (L1 = 0 for it)' }, miss: [], speed: 1.5, step: 1400, refM: 1, agents: true,
      groups: [{ key: 'core', name: 'CORE CONGREGATION (agent)', color: '#2f5d8a' }, { key: 'split', name: 'THE GROUP THAT SPLITS (agent)', color: '#e8741c' }], L2: [L2c, L2c], l1g: (gi, m) => !(gi === 1 && m >= CH_SPLIT_AT),
      extra: (live, m) => { const s = live.filter(q => q.e.type === 'sermon'); return 'sermon mean departure = ' + (s.reduce((a, q) => a + q.f * q.ph, 0) / Math.max(1, s.length)).toFixed(3) + '\nL2 here is supplied (attendance), never computed'; },
      at: (e, m) => ({ f: chF(CH_ENT[e.j], m), th: e.th0 }) };
  } else if (base === 'florence') {
    const T = FLO, toggle = br === '1', pad2 = n => String(n).padStart(2, '0'), ymd = (y, m, d) => y + '-' + pad2(m) + '-' + pad2(d), dim = (y, m) => new Date(Date.UTC(y, m, 0)).getUTCDate(), dayBefore = s => new Date(Date.parse(s + 'T00:00:00Z') - 864e5).toISOString().slice(0, 10);
    const W = []; for (let y = 1490; y <= 1493; y++) W.push([y + '-01-01', y + '-12-31', String(y)]); W.push(['1494-01-01', '1494-10-31', '1494-01..10']);
    for (let y = 1494, mo = 11; ;) { W.push([ymd(y, mo, 1), ymd(y, mo, dim(y, mo)), y + '-' + pad2(mo)]); if (y === 1498 && mo === 6) break; mo++; if (mo > 12) { mo = 1; y++; } }
    W.push(['1498-07-01', '1498-12-31', '1498-07..12']); for (let y = 1499; y <= 1530; y++) W.push([y + '-01-01', y + '-12-31', String(y)]);
    (toggle ? ['1497-06-18', '1498-05-23'] : []).forEach(cd => { const i = W.findIndex(w => w[0] < cd && cd <= w[1]); if (i >= 0) { const w = W[i], db = dayBefore(cd); W.splice(i, 1, [w[0], db, w[2] + ' (to ' + db.slice(5) + ')'], [cd, w[1], w[2] + ' (from ' + cd.slice(5) + ')']); } });
    const l1 = m => toggle ? !(W[m - 1][0] >= '1497-06-18' && W[m - 1][1] <= '1498-05-22') : true;
    const CT = { excommunication_interdict: [.9, 0, 'world'], fanciulli: [.78, 90, 'piagnoni'], procession: [.75, 90, 'piagnoni'], sermon: [.85, 90, 'piagnoni'], devotion_miracle: [.88, 180, 'world'], violence_execution: [.5, 90, 'world'], famine_grain: [.12, 270, 'world'], plague_disease: [.1, 270, 'world'], savonarola: [.7, 90, 'piagnoni'], compagnacci_arrabbiati: [.45, 180, 'arrabbiati'], piagnoni: [.8, 180, 'piagnoni'], french_king: [.35, 0, 'world'], pope: [.45, 0, 'world'], pisa_war: [.25, 0, 'world'], medici: [.4, 180, 'palleschi'], council_government: [.4, 180, 'world'], taxes: [.15, 180, 'world'] };
    const KT = { medici_expelled: [.4, 180, 'palleschi'], french_king: [.35, 0, 'world'], constitution: [.5, 180, 'world'], opposition: [.45, 180, 'arrabbiati'], procession: [.75, 90, 'piagnoni'], impruneta: [.9, 180, 'world'], famine: [.12, 270, 'world'], diarist_material: [.1, 180, 'piagnoni'], plague: [.1, 270, 'world'], excommunication: [.92, 0, 'world'], bonfire: [.8, 90, 'piagnoni'], ordeal: [.85, 90, 'piagnoni'], disconfirmation: [.9, 180, 'piagnoni'], execution: [.6, 90, 'world'], persistence: [.85, 180, 'piagnoni'], medici_return: [.4, 180, 'palleschi'], medici_pope: [.45, 0, 'palleschi'], sack_of_rome: [.5, 0, 'world'], republic_restored: [.45, 180, 'world'], marian_image: [.9, 180, 'world'], siege: [.25, 0, 'world'] };
    const PRI = Object.keys(CT), CRISIS = ['famine_grain', 'plague_disease', 'violence_execution', 'excommunication_interdict', 'pisa_war'], ATT = ['sermon', 'procession', 'fanciulli', 'savonarola'];
    const widx = d => W.findIndex(w => d >= w[0] && d <= w[1]), NT = W.map(() => 0), NC = W.map(() => 0), NA2 = W.map(() => 0), NU = W.map(() => 0), NM = W.map(() => 0);
    T.entries.forEach(e => { const wi = widx(e.date); if (wi < 0) return; NT[wi]++; if (e.tags.some(t => CRISIS.includes(t))) NC[wi]++; if (e.tags.some(t => ATT.includes(t))) NA2[wi]++; });
    const used = {}, KEYW = W.map(() => []);
    T.entries.forEach(e => { const wi = widx(e.date); if (wi < 0) return; const kr = T.key.find(k => k.date === e.date && String(k.page) === String(e.page) && !used[k.date + '|' + k.label]); let ray = null, ptag = null, klabel; if (kr && KT[kr.kind]) { used[kr.date + '|' + kr.label] = 1; ray = KT[kr.kind]; ptag = 'key_' + kr.kind; klabel = kr.label + ' (p.' + kr.page + ')'; KEYW[wi].push(e.date + ' ' + klabel); } else { ptag = PRI.find(t => e.tags.includes(t)); if (ptag) ray = CT[ptag]; }
      if (!ray) { NU[wi]++; return; } NM[wi]++; const crisis = NC[wi] / Math.max(1, NT[wi]), jit = (((e.idx * 2654435761) >>> 0) % 1000 / 1000 - .5) * .03, fq = Math.min(.92, Math.max(.03, .10 + .06 * Math.min(4, Math.max(0, e.tags.length - 1)) + .45 * crisis + jit));
      E.push({ id: 'e' + e.idx, type: ptag, color: 0, g: ray[2], th0: ray[1] * D, ph: ray[0], f0: fq, p0: 0, j: E.length, from: wi + 1, until: wi + 2, sp: 0, key: klabel, date: e.date, page: e.page }); });
    const L2all = m => { const wi = m - 1; return NT[wi] && NA2[wi] ? NA2[wi] / NT[wi] : null; };
    const ev = {}; T.key.forEach(k => { const wi = widx(k.date); if (wi >= 0) ev[wi + 1] = (ev[wi + 1] ? ev[wi + 1] + '; ' : '') + k.date + ' ' + k.label; }); if (toggle) { const ci = W.findIndex(w => w[0] === '1497-06-18') + 1; ev[ci] = (ev[ci] || '') + ' | A inoperative from here (toggle on)'; }
    const gr = w => T.grain.filter(q => q.kind === 'level' && !/PISA/i.test(q.grade_or_seller) && q.date >= w[0] && q.date <= w[1]).slice(0, 3).map(q => 'grain (' + q.grade_or_seller + ') ' + q.value_soldi_per_staio + ' soldi/staio [' + q.bound + '] p.' + q.page);
    cfg = { N: W.length, unit: 'Window', lab: m => W[m - 1][2], moment: m => W[m - 1][0] + ' to ' + W[m - 1][1], ev, miss: [], noCarry: true, minRec: 2, single: true, l1, L2all, speed: 5, step: 650, refM: 1, agents: true,
      refText: 'faint = agent\u2019s reference state: its contents at departure 0.15 (application choice); thin line = departure from it', legendExtra: [['#ffffff', 'big dot = a key event from key_events.csv; every dot carries its entry date and page (CSV, panel)'], ['#ffffff', 'height (application choice): low = grain, plague, taxes, war; high = sermons, prophecy, processions, the excommunication, the Virgin'], ['#ffffff', 'direction (application choice): global 0 = papacy, French king, war; output 90 = sermons, processions, executions, bonfire; local 180 = piazza, Council, parishes; input 270 = hunger, plague, grain'], ['#ffffff', 'departure (application choice) = 0.10 + 0.06 per extra tag + 0.45 x crisis share of the window']],
      refFn: e => { const rho = 1 - e.ph + 0.15 * e.ph; return [rho * Math.cos(e.th0), e.ph, rho * Math.sin(e.th0)]; },
      groups: [{ key: 'piagnoni', name: 'PIAGNONI (agent)', color: '#2f5d8a' }, { key: 'arrabbiati', name: 'ARRABBIATI / COMPAGNACCI (agent)', color: '#c23b3b' }, { key: 'palleschi', name: 'PALLESCHI (agent)', color: '#c9a227' }, { key: 'world', name: 'WORLD: papacy, French crown, grain, plague, war (not an agent)', color: '#7a7a7a', noRef: true }],
      L2: [0, 1, 2, 3].map(() => L2all),
      extra: (live, m) => { const wi = m - 1, w = W[wi], q = [W[wi][0] + ' to ' + W[wi][1] + (l1(m) ? '' : '   (A inoperative: toggle on)'), 'entries in window = ' + NT[wi] + '   drawn = ' + NM[wi] + '   untagged, not drawn = ' + NU[wi], 'L2 evidence = share of entries on sermons, processions, children, the Friar: ' + (NT[wi] ? (NA2[wi] / NT[wi]).toFixed(2) : 'n/a') + ' (diary mentions = the diarist\u2019s attention)']; KEYW[wi].forEach(k => q.push('KEY ' + k)); gr(w).forEach(x => q.push(x)); return q.join('\n'); },
      at: (e, m) => ({ f: e.f0, th: e.th0 }) };
  } else if (base === 'activation' || base === 'h1' || base === 'zero') {
    const T = base === 'zero' ? 4 * Math.PI : 30, NW = base === 'zero' ? 50 : 60, dw = T / NW, y = EX.map(e => Math.log(e.f0 / (1 - e.f0))), Y = [null], AL = [null], L2s = [null], AGC = ['#2f5d8a', '#e8741c', '#5aa07a', '#8e44ad'];
    const alAt = (t, i) => { const e = EX[i], dorm = base === 'activation' ? sm((t / 30 - .74) / .04) * (1 - sm((t / 30 - .88) / .04)) : 0, gate = base === 'activation' ? .5 + .5 * Math.sin(.35 * t + e.k * 1.3) : .8; return Math.max(0, gate * (base === 'activation' ? .55 + .45 * Math.sin(e.w * t + e.p0) : 1) * (1 - dorm)); };
    const uAt = (t, k) => base === 'h1' ? .35 : base === 'zero' ? Math.sin(.5 * t) : .7 * Math.sin(.2 * t + 1.3 * k) + .1;
    // L2 per group below is an equal-weight mean over a fixed NPE: a viewer choice. The theory receives L2 (S44); whether it may be computed from cells, and with what weights, is open (TC-020, D5).
    for (let m = 1; m <= NW; m++) { const t = (m - 1) * dw; Y[m] = y.slice(); AL[m] = EX.map((e, i) => alAt(t, i)); L2s[m] = [0, 1, 2, 3].map(k => EX.reduce((p, e, i) => p + (e.k === k ? AL[m][i] / NPE : 0), 0));
      // scenario dynamics: content below a = 0.04 does not move (this scenario's rule; unrelated to the presence gate, D13)
      const ns = 20, hh = dw / ns; for (let q = 0; q < ns; q++) { const tt = t + q * hh; EX.forEach((e, i) => { const a = alAt(tt, i); if (a > .04) y[i] += -TAU * a * uAt(tt, e.k) * hh; }); } }
    EX.forEach((e, i) => E.push({ id: 'x' + (i + 1), type: 'expression', color: 0, g: 'a' + (e.k + 1), th0: e.th, ph: e.ph, f0: e.f0, p0: e.p0, j: i, from: 1, until: undefined, sp: 0, on: m => !VC.gate || AL[m][i] > CJ.GATE_THRESHOLD }));
    cfg = { N: NW, unit: 'Window', lab: m => 't = ' + ((m - 1) * dw).toFixed(1) + ' s', ev: base === 'activation' ? { [Math.round(NW * .78)]: 'all activation falls to zero: the state is empty, L1 = 0' } : {}, miss: [], speed: 3, step: 450, refM: 1, agents: true,
      groups: [0, 1, 2, 3].map(k => ({ key: 'a' + (k + 1), name: 'AGENT ' + (k + 1), color: AGC[k] })), L2: [0, 1, 2, 3].map(k => m => L2s[m][k]),
      extra: (live, m) => 'cells present = ' + live.length + ' / ' + NE + '\npresence gate (activation > 0.04): ' + (VC.gate ? 'on' : 'off') + ' \u2014 undecided (D13), a viewer choice' + (base === 'h1' ? '\nu = 0.35 for everyone (my input)' : base === 'zero' ? '\nu = sin(0.5 t): departures return to their start each cycle' : '\nagent control u differs per agent'),
      at: (e, m) => ({ f: clampF(sig(Y[m][e.j])), th: e.th0, a: AL[m][e.j] }), colorOf: s => s.a > CJ.GATE_THRESHOLD ? null : '#b9bec4' };
  } else if (base === 'cells') {
    cfg = cellsCfg(br, E);
  } else if (base === 'corners') {
    const rr = mkR(7), P = []; for (let i = 0; i < 160; i++) { const pole = Math.floor(rr() * 4), w = rr(), ph = .08 + .84 * rr(), ctx = 1 - Math.abs(2 * w - 1), f = Math.min(.97, .06 + .9 * ctx * (.45 + .55 * rr())); P.push({ th0: (pole * 90 + 90 * w) * D, ph, f0: f }); }
    P.forEach((q, i) => E.push({ id: 'x' + (i + 1), type: 'expression', color: 0, g: 'corners', th0: q.th0, ph: q.ph, f0: q.f0, p0: 0, j: i, from: 1, until: undefined, sp: 0, on: m => i < Math.min(160, 4 * m) }));
    cfg = { N: 40, unit: 'Window', lab: m => 't = ' + m + ' s', ev: {}, miss: [], speed: 2, step: 500, refM: 1, agents: false, groups: [{ key: 'corners', name: 'EXPRESSIONS', color: '#2f5d8a' }], L2: [m => 0.6],
      extra: (live, m) => { const q = new Float32Array(16), c16 = new Float32Array(16); for (let i = 0; i < NA; i++) { const s = Math.round(i / NA * 16) % 16; for (let j = 1; j <= NH - 1; j++) { q[s] += Rg[i * (NH + 1) + j] / (1 - j * dh) - 1; c16[s]++; } } for (let s = 0; s < 16; s++) q[s] /= c16[s] || 1;
        const dg = [2, 6, 10, 14].reduce((a, i) => a + q[i], 0) / 4, pl = [0, 4, 8, 12].reduce((a, i) => a + q[i], 0) / 4; return 'expressions = ' + live.length + '\nmean D (envelope) at diagonals = ' + dg.toFixed(3) + '\nmean D (envelope) at poles = ' + pl.toFixed(3) + '\nratio = ' + (pl > 0 ? (dg / pl).toFixed(2) : 'n/a') + ' (diagonal peak > 1)\nL2 here is a constant I supply (0.6)\nshadow rule: cells with no expression stay at the ideal'; },
      at: (e, m) => ({ f: e.f0, th: e.th0 }) };
  } else if (base === 'cell') {
    const Sx = cellInit(), NW = 90, ST = [null], Y = [null], VAC = [null], L2c = [null], MM = [null];
    for (let m = 1; m <= NW; m++) { const T = Sx.t; ST[m] = Sx.C.map(c => c.st); Y[m] = Sx.C.map(c => c.y); VAC[m] = Sx.C.map(c => c.vac); MM[m] = Math.min(1, T / 18);
      L2c[m] = [0, 1, 2].map(k => Sx.C.reduce((p, c) => p + (c.k === k ? (c.vac >= 0 || c.st === 2 ? 0 : c.st === 1 ? .85 : .5 + .5 * Math.sin(c.w * T + c.p0)) / 14 : 0), 0));
      for (let q = 0; q < 20; q++) cellStep(Sx, .05); }
    Sx.C.forEach((c, i) => E.push({ id: 'x' + (i + 1), type: 'expression', color: 0, g: 'f' + (c.k + 1), th0: c.th, ph: c.ph, f0: .72, p0: c.p0, j: i, from: 1, until: undefined, sp: 0, on: m => VAC[m][i] < 0 }));
    cfg = { N: NW, unit: 'Window', lab: m => 't = ' + (m - 1) + ' s', ev: { 18: 'morphogen has reached its maximum' }, miss: [], speed: 3, step: 450, refM: 1, agents: true,
      groups: [['FATE 1', '#2f5d8a'], ['FATE 2', '#e8741c'], ['FATE 3', '#5aa07a']].map(([name, color], k) => ({ key: 'f' + (k + 1), name, color })), L2: [0, 1, 2].map(k => m => L2c[m][k]),
      legendExtra: [['#ffffff', 'thin ring = the commitment front moving down the cone']], ring: m => { const hf = 1 + Math.log(.35 / Math.max(MM[m], 1e-3)) / 3; return hf < .97 ? { name: 'application_choice_zone_ring_commitment_front', r: (1 - hf) * S * 1.04 + .02, y: hf * S } : null; },
      extra: (live, m) => { const n = [0, 0, 0, 0]; ST[m].forEach((s, i) => n[VAC[m][i] >= 0 ? 3 : s]++); return 'plastic ' + n[0] + '  committed ' + n[1] + '  senescent ' + n[2] + '  lost ' + n[3] + '\nmorphogen M = ' + MM[m].toFixed(2) + '   clearance ' + (0.1 * Math.exp(-(m - 1) / 30)).toFixed(3) + '/s   regen ' + (0.5 * Math.exp(-(m - 1) / 35)).toFixed(3) + '/s'; },
      at: (e, m) => ({ f: clampF(sig(Y[m][e.j])), th: e.th0 }) };
  } else if (base === 'society') {
    const Sx = socInit(), NW = 120, DEF = [], YH = [], REC = [null], ev = {}; let uid = 0;
    for (let m = 1; m <= NW; m++) { const T = Sx.t;
      Sx.E.forEach(e => { if (e.uid === undefined) { e.uid = uid++; DEF[e.uid] = { k: e.k, th: e.th, ph: e.ph, w: e.w, p0: e.p0, from: m, last: m }; YH[e.uid] = []; } DEF[e.uid].last = m; YH[e.uid][m] = e.y; });
      REC[m] = { N: Sx.E.length, A: Sx.E.filter(e => e.ph > EH).length, F: Sx.F, B: Sx.B, cost: Sx.cost, I: Sx.I, col: Sx.col, L2: [0, 1, 2, 3].map(k => { const ms = Sx.E.filter(e => e.k === k); return ms.length ? ms.reduce((p, e) => p + Sx.F * (.6 + .4 * Math.sin(e.w * T + e.p0)), 0) / ms.length : null; }) };
      if (m > 1 && REC[m].col > REC[m - 1].col) ev[m] = 'collapse: the system sheds expressions at once and the subsidy resets';
      for (let q = 0; q < 20; q++) socStep(Sx, .05); }
    DEF.forEach((d, i) => E.push({ id: 'x' + (i + 1), type: 'expression', color: 0, g: 'f' + (d.k + 1), th0: d.th, ph: d.ph, f0: .4, p0: d.p0, j: i, from: d.from, until: d.last + 1, sp: 0 }));
    cfg = { N: NW, unit: 'Window', lab: m => 't = ' + (m - 1) + ' s', ev, miss: [], speed: 3, step: 450, refM: 1, agents: false,
      groups: [['FACTION 1', '#2f5d8a'], ['FACTION 2', '#e8741c'], ['FACTION 3', '#5aa07a'], ['FACTION 4', '#8e44ad']].map(([name, color], k) => ({ key: 'f' + (k + 1), name, color })), L2: [0, 1, 2, 3].map(k => m => REC[m].L2[k]),
      legendExtra: [['#ffffff', 'thin ring = the elite level (height 0.75, 8 slots)']], ring: m => ({ name: 'application_choice_zone_ring_elite_capacity_level', r: (1 - EH) * S * 1.03 + .02, y: EH * S }),
      extra: (live, m) => { const q = REC[m]; return 'N = ' + q.N + '   aspirants above ring ' + q.A + ' / slots ' + ECAP + '\nfunded F = ' + q.F.toFixed(2) + ' (subsidy ' + q.B.toFixed(1) + ' / upkeep ' + q.cost.toFixed(1) + ')\ninstability I = ' + q.I.toFixed(2) + '   collapses ' + q.col; },
      at: (e, m) => ({ f: clampF(sig(YH[e.j][Math.max(DEF[e.j].from, Math.min(m, DEF[e.j].last))])), th: e.th0 }) };
  } else if (base === 'bees') {
    const Q = [1, 1, .6, .4, .3], TH = [80, 260, 150, 330, 15], NW = 288, X = [null], SGM = [null], DC = [null], SC = [null], wd = d => ((d + 540) % 360) - 180, sum = a => a.reduce((p, q) => p + q, 0);
    let x = [0, 0, 0, 0, 0];
    for (let m = 1; m <= NW; m++) { const t = (m - 1) / 6, sg = 0.05 + 2.95 * sm((t - 6) / 14); X[m] = x.slice(); SGM[m] = sg;
      for (let q = 0; q < 40; q++) { const tot = sum(x), u = Math.max(0, 1 - tot); x = x.map((xi, i) => Math.max(0, xi + ((0.04 * Q[i] * (i === 0 ? 1.02 : 1) + 1.2 * Q[i] * xi) * u - 0.3 / Q[i] * xi - sg * xi * (tot - xi)) / 240)); } }
    let consM = 0, breakM = 0; for (let m = 1; m <= NW; m++) { if (!consM && Math.max(...X[m]) > 0.75) consM = m; if (!breakM && Math.abs(X[m][0] - X[m][1]) > 0.15) breakM = m; }
    for (let m = 1; m <= NW; m++) { DC[m] = X[m].map(v => Math.round(14 * v)); SC[m] = X[m].map((v, s) => (consM && m >= consM + 12) ? 0 : Math.round(6 * Q[s] * Math.sqrt(Math.max(0, 1 - sum(X[m]))))); }
    for (let s = 0; s < 5; s++) { const gk = 's' + (s + 1); add('dance', 0, gk, [TH[s]], 6, .55, .7, .1, 14, { on: (m, i) => i < DC[m][s] }); add('scout', 0, gk, [TH[s] + wd(270 - TH[s]) * .35], 8, .3, .45, .12, 6, { on: (m, i) => i < SC[m][s] }); }
    const ev = { 37: 'stop signals begin to strengthen' }; if (breakM) ev[breakM] = 'deadlock between sites 1 and 2 breaks'; if (consM) ev[consM] = 'swarm gathered onto one site';
    cfg = { N: NW, unit: 'Window', lab: m => { const mn = 480 + (m - 1) * 10; return 'Day ' + (1 + Math.floor(mn / 1440)) + ', ' + String(Math.floor(mn / 60) % 24).padStart(2, '0') + ':' + String(mn % 60).padStart(2, '0'); }, ev, miss: [], speed: 40, step: 60, refM: 1, agents: false, opp: true,
      groups: [['SITE 1 (best, tied)', '#c23b3b'], ['SITE 2 (best, tied)', '#2f5d8a'], ['SITE 3', '#5aa07a'], ['SITE 4', '#8e44ad'], ['SITE 5', '#c9a227']].map(([name, color], s) => ({ key: 's' + (s + 1), name, color })),
      L2: [0, 1, 2, 3, 4].map(s => m => 0.1 + 0.85 * Math.min(1, X[m][s] / 0.5)),
      extra: (live, m) => 'stop-signal strength = ' + SGM[m].toFixed(2) + '\ncommitted fraction per site: ' + X[m].map(v => v.toFixed(2)).join(' / '),
      at: (e, m) => { const s = +e.g.slice(1) - 1, st = sum(X[m]) - X[m][s], p = sm(SGM[m] / 2); return { f: clampF(e.f0 + 0.85 * st * p + 0.01 * Math.sin(m * 0.7 + e.p0)), th: e.th0 }; } };
  } else if (base === 'ants') {
    const O = br === 'O', Acl = m => { let a = m < 240 ? 0 : 0.7 * (1 - Math.exp(-(m - 240) / 120)); if (O && m >= 480) a *= Math.exp(-(m - 480) / 30); return a; }, ud = i => O ? undefined : 620 + 7 * i;
    add('deposit', 0, 'column', [135], 18, .2, .35, .08, 14, { until: ud }); add('follow', 0, 'column', [270], 18, .4, .55, .08, 14, { until: ud });
    const ev = { 240: 'column breaks off the food trail; the loop begins to close' }; if (O) ev[480] = 'an obstacle breaks the loop'; else ev[620] = 'ants begin to die of exhaustion';
    cfg = { N: 720, unit: 'Minute', lab: m => 'Hour ' + (Math.floor((m - 1) / 60) + 1) + ', minute ' + ((m - 1) % 60), ev, miss: [], speed: 60, step: 25, refM: 100, agents: true, opp: false,
      groups: [{ key: 'column', name: 'THE COLUMN (one agent)', color: '#c23b3b' }], L2: [m => (O && m >= 480 ? 0.8 : 0.92) + 0.02 * Math.sin(m / 9)],
      extra: (live, m) => 'deposits ' + live.filter(s => s.e.type === 'deposit').length + ', trail-followers ' + live.filter(s => s.e.type === 'follow').length,
      at: (e, m) => ({ f: clampF(e.f0 + Acl(m) + 0.01 * Math.sin(m / 5 + e.p0)), th: e.th0 }) };
  } else if (base === 'locust') {
    const SW = []; for (let i = 0; i < 12; i++) SW.push(Math.round(11 + 5 * r())); const tipM = SW.slice().sort((a, b) => a - b)[6];
    add('avoidance', 0, 'locusts', [180], 70, .08, .22, .12, 6, { until: i => SW[i] }); add('foraging_alone', 0, 'locusts', [180], 70, .08, .22, .12, 6, { until: i => SW[6 + i] });
    add('marching', 0, 'locusts', [30], 6, .35, .5, .5, 6, { from: i => SW[i] }); add('migration', 0, 'locusts', [30], 6, .35, .5, .5, 6, { from: i => SW[6 + i] });
    cfg = { N: 26, unit: 'Week', lab: m => 'Week ' + m, ev: { [tipM]: 'tipping point: crowding passes the threshold and expressions jump to the swarming pattern' }, miss: [], speed: 2, step: 900, refM: 3, agents: false, opp: false,
      groups: [{ key: 'locusts', name: 'THE POPULATION', color: '#5aa07a' }], L2: [m => 0.3 + 0.55 * sm((m - 10) / 7)],
      extra: (live, m) => 'density index = ' + (0.08 * m).toFixed(2) + ' (threshold about 1.0)\nsolitary-pattern expressions ' + live.filter(s => /avoid|forag/.test(s.e.type)).length + ', swarming-pattern ' + live.filter(s => /march|migrat/.test(s.e.type)).length + '\nA is fixed: only the expressions move',
      at: (e, m) => ({ f: clampF(e.f0 + 0.012 * Math.sin(m * 1.3 + e.p0)), th: e.th0 }) };
  } else if (base === 'gut') {
    const CM = [['g1', 'return', 'doxycycline', '#2f5d8a'], ['g2', 'shifted', 'cefpodoxime', '#e8741c'], ['g3', 'never', 'azithromycin', '#8e44ad']];
    const Dd = (kind, m) => m < 6 ? 0 : m <= 7 ? sm((m - 5) / 2) : kind === 'return' ? Math.exp(-(m - 7) / 3) : kind === 'shifted' ? 0.3 + 0.7 * Math.exp(-(m - 7) / 3) : 1;
    CM.forEach(([gk, kind]) => { add('strain', 0, gk, [180], 20, .35, .6, .1, 8, { on: kind === 'return' ? (m, i) => i < 3 ? (m < 7 || m >= 12) : true : kind === 'shifted' ? (m, i) => i < 3 ? m < 7 : true : (m, i) => i < 5 ? m < 7 : true });
      if (kind === 'shifted') add('strain_new', 0, gk, [180], 40, .35, .6, .1, 3, { from: () => 13 }); add('metabolite', 0, gk, [90], 15, .15, .3, .1, 5); add('diet', 0, gk, [270], 15, .1, .25, .1, 5); });
    cfg = { N: 26, unit: 'Week', lab: m => 'Week ' + m, ev: { 6: 'antibiotic courses begin (weeks 6\u20137)', 10: 'no samples', 16: 'no samples', 17: 'no samples', 22: 'no samples' }, miss: [10, 16, 17, 22], speed: 2, step: 900, refM: 4, agents: true, opp: false,
      groups: CM.map(([key, , drug, color], i) => ({ key, name: 'COMMUNITY ' + (i + 1) + ' (' + drug + ')', color })), L2: CM.map(([, kind]) => m => 0.75 - 0.35 * Dd(kind, m)),
      extra: (live, m) => 'strains present: ' + CM.map(q => q[0] + ' = ' + live.filter(s => s.e.g === q[0] && /strain/.test(s.e.type)).length).join('   ') + '\nwhich course gets which outcome is my assignment',
      at: (e, m) => { const kind = CM.find(q => q[0] === e.g)[1], D = Dd(kind, m); return { f: clampF(e.f0 + 0.45 * D + 0.012 * Math.sin(m * 1.3 + e.p0)), th: e.th0 + (kind === 'shifted' ? 0.9 * D : kind === 'never' ? 0.5 * D * (e.j % 2 ? 1 : -1) : 0) }; } };
  } else if (base === 'reef') {
    const NY = 41, ST = [null], CV = [null]; let flipped = false, flipM = 0, cc = 0, inopM = 0;
    for (let m = 1; m <= NY; m++) { const s = m <= 23 ? .1 + .8 * (m - 1) / 22 : .9 - .8 * (m - 23) / 18; ST[m] = s; if (!flipped && s >= .7) { flipped = true; flipM = m; } if (flipped && s < .03) flipped = false;
      const tgt = flipped ? 0 : .9 - .2 * s; cc = m === 1 ? tgt : cc + (tgt - cc) * (1 - Math.exp(-1 / 1.5)); CV[m] = cc; if (!inopM && flipped && Math.round(12 * cc / .9) === 0) inopM = m; }
    const nC = m => Math.round(12 * CV[m] / .9), nA = m => Math.max(1, Math.round(10 * Math.min(1, (.9 - CV[m]) / .85)));
    add('grazing', 0, 'coral', [225], 15, .3, .45, .1, 6, { on: (m, i) => i < Math.ceil(nC(m) / 2) }); add('calcification', 0, 'coral', [90], 15, .1, .25, .1, 6, { on: (m, i) => i < Math.floor(nC(m) / 2) });
    add('nutrient_runoff', 0, 'algae', [315], 15, .2, .35, .1, 6, { from: () => flipM, sp: 1, on: (m, i) => i < Math.ceil(nA(m) * .6) }); add('algal_turf', 0, 'algae', [90], 15, .08, .2, .1, 4, { from: () => flipM, sp: 1, on: (m, i) => i < Math.floor(nA(m) * .4) });
    cfg = { N: NY, unit: 'Year', lab: m => String(1979 + m), ev: { [flipM]: 'stress reaches 0.70: the reef flips', [inopM]: 'coral A inoperative: no expression refers to it; algae are drawn in a second invocation (application choice)', 23: 'stress peaks at 0.90; lowering begins', 41: 'stress is back to 0.10, the 1980 level: coral has not returned' }, miss: [], speed: 1.3, step: 1500, refM: 3, agents: true, opp: false, twoCones: true, opens: flipM,
      groups: [{ key: 'coral', name: 'CORAL (agent)', color: '#e8741c' }, { key: 'algae', name: 'ALGAE (agent, new invocation A\u2032)', color: '#5aa07a', opens: flipM }],
      L2: [m => 0.1 + 0.75 * CV[m] / 0.9, m => 0.3 + 0.5 * (1 - CV[m] / 0.9)],
      extra: (live, m) => 'stress = ' + ST[m].toFixed(2) + (m > 23 ? ' (falling)' : ' (rising)') + '\ncoral cover = ' + CV[m].toFixed(2),
      at: (e, m) => ({ f: clampF(e.f0 + (e.g === 'coral' ? 0.6 * sm((ST[m] - .2) / .7) : 0.4 * sm(ST[m] / .9)) + 0.01 * Math.sin(m * 1.3 + e.p0)), th: e.th0 }) };
  } else if (base === 'field') {
    const bump = (m, c, w) => Math.exp(-(((m - c) / w) ** 2)), EXC = [[350, 100 * D], [700, 120 * D], [1000, 90 * D]], REV = 1500, rev = m => sm((m - (REV - 6)) / 12), wr = a => Math.atan2(Math.sin(a), Math.cos(a));
    add('site_direction', 0, 'field', [180], 40, .25, .5, .1, 6); add('dipole', 0, 'field', [0], 10, .55, .7, .1, 2); add('core_flow', 0, 'field', [270], 15, .35, .5, .1, 2); add('surface_field', 0, 'field', [90], 15, .1, .25, .1, 2);
    cfg = { N: 2000, inc: 4, unit: 'Window', lab: m => (m - 1) + ' kyr from start', ev: { 350: 'excursion 1: swings out and returns', 700: 'excursion 2: swings out and returns', 1000: 'excursion 3: swings out and returns', 1500: 'full reversal: settles at the opposite pole' }, miss: [], speed: 240, step: 10, refM: 100, agents: true, oppRef: true,
      groups: [{ key: 'field', name: 'THE FIELD (one agent)', color: '#2f5d8a' }], L2: [m => 0.8 - 0.3 * (bump(m, 350, 7) + bump(m, 700, 7) + bump(m, 1000, 7) + bump(m, 1500, 7)) + 0.01 * Math.sin(m)],
      extra: (live, m) => { const d = live.find(s => s.e.type === 'dipole'); return d ? 'dipole direction vs baseline = ' + (Math.abs(wr(d.th - d.e.th0)) * 180 / Math.PI).toFixed(0) + '\u00b0  (180\u00b0 = opposite pole)' : ''; },
      at: (e, m) => { let th = e.th0, f = e.f0 + 0.008 * Math.sin(m * 0.9 + e.p0); EXC.forEach(([c, a]) => { const b = bump(m, c, 7); th += a * b * (e.j % 2 ? 1 : 0.8); f += 0.45 * b; }); f += 0.4 * bump(m, REV, 5); th += Math.PI * rev(m); return { f: clampF(f), th }; } };
  } else if (base === 'filament') {
    const EJ = br !== 'F', U = i => EJ ? 140 + 3 * i : undefined;
    add('thread', 0, 'filament', [45], 15, .2, .35, .1, 8, { until: U }); add('barb', 0, 'filament', [135], 15, .25, .4, .1, 6, { until: U }); add('footpoint', 0, 'filament', [270], 15, .1, .2, .1, 4, { until: U });
    E.forEach(e => { e.rot = (50 + 80 * r()) * D; });
    const ev = { 90: 'instability threshold crossed: expressions rotate 50\u2013130\u00b0' }; if (EJ) ev[140] = 'ejection: expressions leave the state'; else ev[130] = 'stalls, then falls back';
    cfg = { N: 180, unit: 'Minute', lab: m => 'Minute ' + m, ev, miss: [], speed: 8, step: 250, refM: 10, agents: true,
      groups: [{ key: 'filament', name: 'THE FILAMENT (one agent)', color: '#e8741c' }], L2: [m => 0.9 + 0.02 * Math.sin(m / 6)],
      extra: (live, m) => { const q = live.filter(s => s.e.rot), a = q.reduce((p, s) => p + Math.abs(Math.atan2(Math.sin(s.th - s.e.th0), Math.cos(s.th - s.e.th0))), 0) / Math.max(1, q.length); return 'mean direction rotation = ' + (a * 180 / Math.PI).toFixed(0) + '\u00b0 (each expression rotates 50\u2013130\u00b0 past the threshold)\nexpressions present = ' + live.length; },
      at: (e, m) => { const rise = sm(m / 90); let ph = e.ph + 0.3 * (1 - e.ph) * rise, f = e.f0 + 0.35 * rise, th = e.th0; const ph1 = ph;
        if (m > 90) th += e.rot * sm((m - 90) / 20);
        if (EJ) { ph = ph1 + (0.93 - ph1) * 0.9 * sm((m - 90) / 45); f += 0.4 * sm((m - 90) / 40); } else { const back = sm((m - 130) / 35); ph = e.ph + (ph1 - e.ph) * (1 - back); f = e.f0 + 0.35 * rise * (1 - back); }
        return { f: clampF(f + 0.008 * Math.sin(m / 4 + e.p0)), th, ph: Math.min(0.93, ph) }; } };
  } else if (base === 'geyser') {
    const NM = 792, PHS = [[78, 192, 3, 2], [333, 360, 5, 2], [759, 787, 109, 29]], act = [], cnt = [], phi = [], I = [0.1, 0.2, 0.35];
    for (let m = 1; m <= NM; m++) { act[m] = false; cnt[m] = 0; phi[m] = -1; } PHS.forEach(([a, b, nu, de], k) => { for (let m = a; m <= b; m++) { act[m] = true; phi[m] = k; const kk = m - a; cnt[m] = Math.floor(nu * (kk + 1) / de) - Math.floor(nu * kk / de); } });
    add('eruption', 0, 'steamboat', [90], 15, .15, .35, .1, 12, { on: (m, i) => act[m] && i < cnt[m] }); add('recharge', 0, 'steamboat', [270], 15, .2, .4, .1, 4, { on: m => act[m] }); add('ground_swelling', 0, 'steamboat', [315], 10, .3, .5, .1, 4, { on: m => act[m] });
    const miss = []; for (let m = 788; m <= NM; m++) miss.push(m);
    cfg = { N: NM, inc: 3, unit: 'Month', lab: m => (1955 + Math.floor((m - 1) / 12)) + '-' + String(((m - 1) % 12) + 1).padStart(2, '0'), ev: { 78: '1961 awakening (application approximation)', 193: 'dormant again', 333: '1982 awakening (approximation)', 361: 'dormant until 2018', 759: '2018-03: awakening after 3.5 years of dormancy', 788: 'no data in the source after 2020-07' }, miss, speed: 180, step: 12, refM: 80, agents: false,
      groups: [{ key: 'steamboat', name: 'STEAMBOAT GEYSER', color: '#c23b3b' }], L2: [m => Math.min(0.95, 0.3 + 0.1 * cnt[m])],
      extra: (live, m) => act[m] ? ['1961 phase', '1982 phase', '2018 phase'][phi[m]] + ': eruptions this month = ' + cnt[m] + '\nphase mean interval = ' + (30.4 * PHS[phi[m]][3] / PHS[phi[m]][2]).toFixed(1) + ' days (rates other than 2018 are my approximations)' : 'dormant: no expression refers to A in this window',
      at: (e, m) => ({ f: clampF(e.f0 + (act[m] ? I[phi[m]] : 0) + 0.01 * Math.sin(m * 0.7 + e.p0)), th: e.th0 }) };
  } else if (base === 'river') {
    const NY = 40, side = m => m <= 3 ? .09 : .09 + .12 * (m - 3) / 37, wid = m => m <= 3 ? 0 : .53 * (m - 3) / 37;
    add('flow_share', 0, 'main', [90], 12, .3, .5, .1, 20, { on: (m, i) => i < Math.round(20 * (1 - side(m))) }); add('channel_width', 0, 'main', [180], 15, .2, .35, .1, 6); add('delta_growth', 0, 'main', [0], 15, .1, .25, .1, 6);
    add('flow_share', 0, 'side', [110], 12, .3, .5, .1, 20, { on: (m, i) => i < Math.round(20 * side(m)) }); add('channel_width', 0, 'side', [200], 15, .2, .35, .1, 6); add('delta_growth', 0, 'side', [20], 15, .1, .25, .1, 6);
    cfg = { N: NY, unit: 'Year', lab: m => String(1981 + m), ev: { 1: '1982: the side channel begins opening', 3: '1984: side-channel flow share 9%', 40: '2021: flow share 21%, width +53%' }, miss: [], speed: 1.5, step: 1300, refM: 3, agents: true,
      groups: [{ key: 'main', name: 'MAIN CHANNEL (agent)', color: '#2f5d8a' }, { key: 'side', name: 'SIDE CHANNEL (agent)', color: '#e8741c' }],
      L2: [m => 0.8 + 0.02 * Math.sin(m), m => 0.3 + 0.5 * (side(m) - 0.09) / 0.12],
      extra: (live, m) => 'side-channel flow share = ' + (side(m) * 100).toFixed(1) + '% (main ' + ((1 - side(m)) * 100).toFixed(1) + '%)   side width +' + (wid(m) * 100).toFixed(0) + '%\nNo new invocation (application choice): both channels refer to the same A',
      at: (e, m) => ({ f: clampF(e.f0 + (e.g === 'side' ? (e.type === 'channel_width' ? 0.4 * wid(m) / 0.53 : e.type === 'delta_growth' ? 0.3 * (side(m) - 0.09) / 0.12 : 0) : 0) + 0.008 * Math.sin(m * 1.1 + e.p0)), th: e.th0 }) };
  } else if (base === 'amoc') {
    const G2 = br === '2', NY = 151, nobs = m => G2 ? Math.round(3 + 21 * Math.pow((m - 1) / 150, 3)) : 12, per = m => Math.max(1, Math.round(nobs(m) / 3)), miss = [];
    for (let m = 1; m <= NY; m++) if (nobs(m) < 6) miss.push(m); const firstOk = miss.length ? miss[miss.length - 1] + 1 : 1;
    add('sst_proxy', 0, 'amoc', [270], 35, .35, .55, .1, 8, { on: (m, i) => i < per(m) }); add('salinity_proxy', 0, 'amoc', [270], 35, .3, .5, .1, 8, { on: (m, i) => i < per(m) }); add('heat_carried_north', 0, 'amoc', [90], 30, .2, .4, .1, 8, { on: (m, i) => i < per(m) });
    const ev = {}; if (G2) ev[firstOk] = 'enough observations (6+) to read'; ev[151] = 'last window (2020)';
    cfg = { N: NY, unit: 'Year', lab: m => String(1869 + m), ev, miss, speed: 5, step: 150, refM: 1, agents: false,
      groups: [{ key: 'amoc', name: 'AMOC RECORD', color: '#2f5d8a' }], L2: [m => 0.6],
      extra: (live, m) => { const A = CSS['amoc:' + br], rs = A ? A.rows.slice(Math.max(1, m - 19), m + 1).map(r => r.gs[0].gap).filter(v => v !== null) : [], n = rs.length; let v = 'n/a', ac = 'n/a'; if (n >= 8) { const mu = rs.reduce((p, q) => p + q, 0) / n, va = rs.reduce((p, q) => p + (q - mu) ** 2, 0) / n; v = va.toExponential(2); let nu = 0; for (let i = 1; i < n; i++) nu += (rs[i] - mu) * (rs[i - 1] - mu); ac = va > 0 ? (nu / n / va).toFixed(2) : 'n/a'; }
        return 'observations in this window = ' + nobs(m) + '\ntrue state unchanged by construction\nvariance of gap, last 20 windows = ' + v + '   lag-1 autocorrelation = ' + ac + '\n(application diagnostics on the raw gap, not theory)'; },
      at: (e, m) => ({ f: clampF(e.f0 + 0.012 * Math.sin(m * 1.1 + e.p0)), th: e.th0 }) };
  } else {
    add('diamond', 0xc9a227, 'core', [135], 15, .85, .92, .06, 4); add('dd', 0x1f4e79, 'core', [270], 15, .5, .7, .08, 4); add('hold', 0x2f5d8a, 'core', [90], 12, .45, .6, .08, 4);
    add('screenshot', 0x7a8a99, 'crowd', [180], 25, .06, .15, .35, 5); add('media', 0x44505c, 'crowd', [0], 25, .2, .35, .35, 4); add('research', 0x8e44ad, 'crowd', [270], 30, .25, .45, .3, 3); add('order', 0xe8741c, 'crowd', [90], 25, .15, .3, .35, 4);
    const cores = E.filter(e => e.g === 'core'); E.filter(e => e.g === 'crowd').forEach((e, i) => e.pt = cores[i % cores.length]);
    const pull = m => m <= 17 ? sm((m - 8) / 8) : 1 - 0.7 * sm((m - 17) / 4), wrap = a => Math.atan2(Math.sin(a), Math.cos(a)), MON = ['Jan', 'Feb', 'Mar', 'Apr', 'May', 'Jun', 'Jul', 'Aug', 'Sep', 'Oct', 'Nov', 'Dec'];
    cfg = { N: 25, unit: 'Week', lab: m => { const d = new Date(Date.UTC(2020, 9, 5 + 7 * (m - 1))); return 'Week of ' + MON[d.getUTCMonth()] + ' ' + d.getUTCDate(); },
      price: [3.01, 3.33, 3.75, 2.62, 2.96, 2.75, 3.18, 4.02, 4.22, 3.33, 3.91, 5.04, 4.71, 4.42, 8.88, 16.25, 81.25, 15.94, 13.10, 10.15, 25.43, 34.44, 66.13, 50.07, 48.62],
      ev: { 8: 'committed core starts pulling the crowd (application choice)', 17: 'squeeze week (GME close $81.25)', 21: 'Feb 24 second surge', 25: 'last window is a partial week' }, miss: [], speed: 2, step: 900, refM: 6, agents: true, opp: false,
      groups: [{ key: 'core', name: 'COMMITTED CORE (agent)', color: '#c9a227' }, { key: 'crowd', name: 'WIDER COMMUNITY', color: '#e8741c' }],
      extra: live => { const by = {}; live.forEach(s => by[s.e.id] = s); let d = 0, n = 0; live.forEach(s => { if (s.e.g === 'crowd' && by[s.e.pt.id]) { const p = cfg.upos(s), q = cfg.upos(by[s.e.pt.id]); d += Math.hypot(p[0] - q[0], p[1] - q[1], p[2] - q[2]); n++; } }); return 'crowd \u2192 core distance = ' + (d / Math.max(1, n)).toFixed(3); },
      L2: [m => 0.8 + 0.02 * Math.sin(m), m => m <= 17 ? 0.3 + 0.65 * sm((m - 3) / 14) : 0.95 - 0.3 * sm((m - 17) / 6)],
      at: (e, m) => { let f = e.f0 + 0.012 * Math.sin(m * 1.3 + e.p0), th = e.th0, ph = e.ph; if (e.g === 'crowd') { const w = pull(m), P = e.pt; th = e.th0 + wrap(P.th0 - e.th0) * 0.75 * w; ph = e.ph + (P.ph - e.ph) * 0.6 * w; f += (P.f0 - e.f0) * 0.8 * w; } return { f: clampF(f), th, ph }; } };
  }
  cfg.E = E; cfg.pres = (e, me) => me >= e.from && (e.until === undefined || me < e.until) && (!e.on || e.on(me)); cfg.eff = m => { if (cfg.noCarry) return m; while (m > 1 && cfg.miss.includes(m)) m--; return m; };
  cfg.mem = m => { const me = cfg.eff(m); return E.filter(e => cfg.pres(e, me)).map(e => { const a = cfg.at(e, me), ph = a.ph !== undefined ? a.ph : e.ph; return { e, th: a.th, f: a.f, ph, a: a.a, rho: 1 - ph + (a.d !== undefined ? a.d : a.f * ph) }; }); };
  cfg.upos = s => [s.rho * Math.cos(s.th), s.ph, s.rho * Math.sin(s.th)];
  cfg.opposed = (a, b) => a.rho * b.rho * Math.cos(a.th - b.th) + (1 - a.ph) * (1 - b.ph) < 0;
  { const DP = ['#ffb800', '#3dff3d', '#ff6a00', '#ffffff', '#ff3b3b']; let ci = 0; cfg.groups.forEach(x => { x.color = x.noRef ? '#dfe3ff' : DP[ci++ % DP.length]; }); }
  cfg.opp = true;
  return CSD[key] = cfg; }
// ---------- Cells tab (theory/changes/TC-020; tracker #7) ----------
// Labelled cells whose height, azimuth and distance from A move freely. Both candidate gaps (shadow, sector)
// and the interior share are computed on the same cells (cells.js); VC.rule picks the one drawn and read into L3.
// Viewer choices, labelled in the readout: the presence gate (D13 undecided), the supplied L2 = 0.6 (no
// aggregation of activation, D5 open), the demo paths and the free-edit presets.
const D2R = Math.PI / 180, CELL_L2 = 0.6;
const FREE = { sel: 'a', start: [{ label: 'a', height: 0.5, azimuth: 20 * D2R, departure: 0.3, activation: 0.9 }, { label: 'b', height: 0.3, azimuth: 140 * D2R, departure: 0.5, activation: 0.6 }, { label: 'c', height: 0.7, azimuth: 260 * D2R, departure: 0.15, activation: 0.3 }] };
FREE.now = FREE.start.map(c => ({ ...c }));
const ACT = {}; // per-cell activation set with the slider on the demo paths, by label
const actOf = c => ACT[c.label] !== undefined ? ACT[c.label] : c.activation;
const f4 = x => x === null || x === undefined || !isFinite(x) ? 'n/a' : x.toFixed(4);
function cellsCfg(br, E) {
  const TAB = br === 'A' ? CJ.pathA() : br === 'B' ? CJ.pathB() : br === 'M' ? CJ.moveP() : [FREE.start, FREE.now];
  const NW = TAB.length, labels = [...new Set(TAB.flatMap(w => w.map(c => c.label)))].sort();
  const cellAt = (lab, m) => TAB[m - 1].find(c => c.label === lab);
  const presentAt = m => CJ.present(TAB[m - 1].map(c => ({ ...c, activation: actOf(c) })), VC.gate);
  const memo = {}, info = m => memo[m] || (memo[m] = (cs => ({ cs, iota: CJ.interiorShare(cs).share, shadow: CJ.shadowGap(cs), sector: CJ.sectorGap(cs).gap, sweep: FJ.drawingGap(cs.map(cellPoint), 'sweep') }))(presentAt(m)));
  labels.forEach((lab, i) => { const c0 = TAB.map(w => w.find(c => c.label === lab)).find(Boolean); E.push({ id: lab, type: 'cell', color: 0, g: 'cells', th0: c0.azimuth, ph: c0.height, f0: 0, p0: 0, j: i, from: 1, until: undefined, sp: 0, on: m => { const c = cellAt(lab, m); return !!c && (!VC.gate || actOf(c) > CJ.GATE_THRESHOLD); } }); });
  const lab = m => br === 'F' ? (m === 1 ? 'Window 1: start' : 'Window 2: edited') : br === 'A' ? 's = ' + CJ.polarOf(TAB[m - 1][0]).distance.toFixed(2) + ' at tilt 70°' : br === 'B' ? 'tilt ' + (CJ.polarOf(TAB[m - 1][0]).tilt / D2R).toFixed(1) + '° at s = 0.90' : 'P → P′, step ' + (m - 1) + ' / ' + (NW - 1);
  const extra = (live, m) => {
    const I = info(m), prev = m > 1 ? info(m - 1).cs : null, rt = prev ? CJ.routes(prev, I.cs) : {}, t = [];
    t.push('cells present = ' + I.cs.length + ' / ' + TAB[m - 1].length + '   presence gate (activation > 0.04): ' + (VC.gate ? 'on' : 'off') + ' — undecided (D13), a viewer choice');
    t.push('drawn and read into L3: ' + (VC.rule === 'shadow' ? 'tent (shadow)' : VC.rule) + ' rule (tent, sector and sweep are candidates, tent the default selection for testing; D6 open; the hull is not an L3 candidate, D16)');
    t.push('interior share iota = ' + f4(I.iota) + '   (companion quantity, not a reading)');
    t.push('tent (shadow) gap = ' + f4(I.shadow) + ' (' + f4(I.shadow / CONE) + ' cone)   sector gap = ' + f4(I.sector) + ' (' + f4(I.sector / CONE) + ' cone)   sweep gap = ' + f4(I.sweep) + ' (' + f4(I.sweep / CONE) + ' cone)');
    if (I.cs.length === 1) { const c = I.cs[0], p = CJ.polarOf(c), sc = CJ.sectorGapOneCell(p.tanTilt, p.distance); t.push('one-cell closed forms: shadow ' + f4(CJ.shadowGapOneCell(c.height, p.tanTilt)) + '   sector ' + (sc === null ? 'n/a (s > √2)' : f4(sc)) + '   iota ' + f4(CJ.interiorShareOneCell(p.tanTilt))); }
    t.push('L2 = ' + CELL_L2 + ' supplied for every window by this demo; not computed from the activation sliders (D5 open)');
    t.push('label  h      az°   d      tilt°  s      act   since previous window');
    TAB[m - 1].forEach(c0 => { const c = { ...c0, activation: actOf(c0) }, p = CJ.polarOf(c), on = I.cs.some(x => x.label === c.label); t.push((c.label + '      ').slice(0, 6) + ' ' + c.height.toFixed(3) + '  ' + (CJ.wrap(c.azimuth) / D2R).toFixed(1).padStart(5) + '  ' + c.departure.toFixed(3) + '  ' + (p.tilt / D2R).toFixed(1).padStart(5) + '  ' + p.distance.toFixed(3) + '  ' + c.activation.toFixed(2) + '  ' + (!on ? 'below the gate: not in the geometry' : rt[c.label] ? CJ.routeWords(rt[c.label]) : m > 1 ? 'appeared' : '—')); });
    return t.join('\n'); };
  const plotFn = (A, mm, dm) => {
    const N = NW, X = m => 8 + (m - 1) / (N - 1) * 284, rows = Array.from({ length: N }, (_, k) => info(k + 1));
    plot.clearRect(0, 0, 300, 90);
    [['iota', '#2f5d8a'], ['shadow', '#d98f3a'], ['sector', '#8e44ad'], ['sweep', '#2f7d5a']].forEach(([k, colr]) => { const mx = Math.max(1e-9, ...rows.map(r => r[k])); plot.strokeStyle = colr; plot.beginPath(); rows.forEach((r, i) => { const y = 84 - r[k] / mx * 70; i ? plot.lineTo(X(i + 1), y) : plot.moveTo(X(i + 1), y); }); plot.stroke(); });
    plot.strokeStyle = '#1f2a36'; plot.beginPath(); plot.moveTo(X(dm), 10); plot.lineTo(X(dm), 88); plot.stroke();
    plot.fillStyle = '#1f2a36'; plot.font = '9px sans-serif'; plot.fillText('iota (blue), tent (orange), sector (purple), sweep (green); each / own max', 8, 9); };
  return { N: NW, unit: 'Window', lab, ev: {}, miss: [], speed: 3, step: br === 'F' ? 1e9 : 350, refM: 1, agents: false, single: true, shortArc: true, labels: true,
    groups: [{ key: 'cells', name: 'CELLS' }], L2: [() => CELL_L2], L2all: () => CELL_L2, extra, plotFn,
    at: (e, m) => { const c = cellAt(e.id, m) || cellAt(e.id, 1); return { th: c.azimuth, ph: c.height, d: c.departure, f: c.height > 0 ? c.departure / c.height : 0, a: actOf(c) }; },
    colorOf: s => '#' + new THREE.Color(0xb9bec4).lerp(new THREE.Color(0xff7a30), Math.max(0, Math.min(1, s.a ?? 1))).getHexString(),
    drawRule: () => VC.rule,
    gapOf: ms => { const cs = ms.map(s => CJ.fromMember(s)); return VC.rule === 'sector' ? CJ.sectorGap(cs).gap : VC.rule === 'sweep' ? FJ.drawingGap(cs.map(cellPoint), 'sweep') : CJ.shadowGap(cs); },
    legendExtra: [['#ff7a30', 'colour = supplied activation, grey (0) to orange (1); it never moves a cell'], ['#ffffff', 'white text = cell label (identity across windows)'], ['#8e44ad', 'envelope = the selected rule (tent, sector or sweep; tent the default selection for testing); all three gaps are in the readout'], ['transparent', 'drew in/out = departure fell/rose (Lean DrewIn/DrewOut); not FINDINGS \u00a711.4\u2019s A-dominance sense']] };
}
function refreshCells() {
  for (const key of Object.keys(CSD)) if (/^(cells|activation|h1|zero)\b/.test(key)) delete CSD[key];
  for (const key of Object.keys(CSS)) if (/^(cells|activation|h1|zero)\b/.test(key)) delete CSS[key];
  if (!/^(cells|activation|h1|zero)$/.test(mode) || !CSA) return;
  const old = CSA; CSA = csState(csKey(mode)); CSA.dm = Math.min(old.dm, CSA.cfg.N); CSA.target = Math.min(old.target, CSA.cfg.N); CSA.playing = old.playing; CSC.sl.max = CSA.cfg.N; setLegend(legendFor(mode));
}
const LBL = [];
function drawLabels(L) {
  while (LBL.length < L.length) { const cv = document.createElement('canvas'); cv.width = 128; cv.height = 48; const tx = new THREE.CanvasTexture(cv), sp = new THREE.Sprite(new THREE.SpriteMaterial({ map: tx, transparent: true, depthTest: false })); sp.name = 'cell_label_' + (LBL.length + 1); sp.scale.set(0.34, 0.13, 1); sp.renderOrder = 4; LBL.push({ sp, cv, tx, txt: '' }); }
  LBL.forEach((o, i) => { const s = L[i]; if (!s) { show(o.sp, false); return; } if (o.txt !== s.e.id) { const x = o.cv.getContext('2d'); x.clearRect(0, 0, 128, 48); x.font = '600 30px Helvetica,Arial,sans-serif'; x.fillStyle = '#ffffff'; x.fillText(s.e.id, 8, 34); o.tx.needsUpdate = true; o.txt = s.e.id; } o.sp.position.set(csX(s), S * s.ph + 0.13, csZ(s)); show(o.sp, true); });
}
// Controls for the viewer choices (#ctl): the presence gate on the activation-family tabs and the Cells tab;
// the rule selector, activation slider and (Free branch) cell editor on the Cells tab.
function renderChoices(k) {
  const el = document.getElementById('ctl'); el.textContent = '';
  if (!/^(cells|activation|h1|zero)$/.test(k)) { el.style.display = 'none'; return; }
  el.style.display = 'flex';
  const row = (...nodes) => { const d = document.createElement('div'); d.style.cssText = 'display:flex;gap:6px;align-items:center;flex:1 1 100%;flex-wrap:wrap'; d.append(...nodes); el.appendChild(d); return d; };
  const txt = t => { const s = document.createElement('span'); s.textContent = t; return s; };
  const gate = document.createElement('input'); gate.type = 'checkbox'; gate.id = 'presence-gate'; gate.checked = VC.gate; gate.onchange = () => { VC.gate = gate.checked; refreshCells(); };
  const gl = document.createElement('label'); gl.htmlFor = 'presence-gate'; gl.textContent = 'presence gate: activation ≤ 0.04 leaves the geometry — undecided (D13), viewer choice';
  row(gate, gl);
  if (k !== 'cells') return;
  const rs = document.createElement('select'); rs.id = 'drawing-rule'; [['shadow', 'tent (shadow) rule: default selection for testing'], ['sector', 'sector rule'], ['sweep', 'sweep rule']].forEach(([v, t]) => { const o = document.createElement('option'); o.value = v; o.textContent = t; rs.appendChild(o); }); rs.value = VC.rule; rs.onchange = () => { VC.rule = rs.value; refreshCells(); };
  row(txt('drawn and read into L3:'), rs, txt('(three candidates, D6 open; hull not an L3 candidate, D16)'));
  const br = BRS.cells.cur, cells = br === 'F' ? FREE.now : [{ label: 'x', activation: 1 }];
  const sel = br === 'F' ? FREE.sel : 'x', cur = () => cells.find(c => c.label === sel) || cells[0];
  const slider = (name, min, max, step, get, set) => { const i = document.createElement('input'); i.type = 'range'; i.min = min; i.max = max; i.step = step; i.value = get(); i.style.cssText = 'flex:1 1 120px'; const v = txt(Number(get()).toFixed(2)); i.oninput = () => { set(+i.value); v.textContent = (+i.value).toFixed(2); refreshCells(); }; row(txt(name), i, v); return i; };
  if (br === 'F') {
    const cs = document.createElement('select'); FREE.now.forEach(c => { const o = document.createElement('option'); o.value = c.label; o.textContent = 'cell ' + c.label; cs.appendChild(o); }); cs.value = sel; cs.onchange = () => { FREE.sel = cs.value; renderChoices('cells'); };
    const add = document.createElement('button'); add.textContent = '+ cell'; add.onclick = () => { const used = new Set(FREE.now.map(c => c.label)), nl = 'abcdefghijkl'.split('').find(l => !used.has(l)); if (!nl) return; FREE.now.push({ label: nl, height: 0.4, azimuth: (FREE.now.length * 97 % 360) * D2R, departure: 0.3, activation: 1 }); FREE.sel = nl; refreshCells(); renderChoices('cells'); };
    const rm = document.createElement('button'); rm.textContent = '− cell'; rm.onclick = () => { if (FREE.now.length < 2) return; FREE.now = FREE.now.filter(c => c.label !== FREE.sel); FREE.sel = FREE.now[0].label; refreshCells(); renderChoices('cells'); };
    const keep = document.createElement('button'); keep.textContent = 'start := edited'; keep.onclick = () => { FREE.start = FREE.now.map(c => ({ ...c })); refreshCells(); };
    row(cs, add, rm, keep);
    slider('height', 0, 0.98, 0.01, () => cur().height, v => { cur().height = v; });
    slider('azimuth°', 0, 359, 1, () => CJ.wrap(cur().azimuth) / D2R, v => { cur().azimuth = v * D2R; });
    slider('departure', 0, 2, 0.01, () => cur().departure, v => { cur().departure = v; });
    slider('activation', 0, 1, 0.01, () => cur().activation, v => { cur().activation = v; });
  } else slider('activation of x', 0, 1, 0.01, () => actOf({ label: 'x', activation: 1 }), v => { ACT.x = v; });
}
function csState(key) { if (CSS[key]) return CSS[key]; const cfg = csCfg(key), G = cfg.groups, N = cfg.N, rows = [null], ref = {}, refMem = cfg.mem(cfg.refM); refMem.forEach(s => ref[s.e.id] = cfg.upos(s)); if (cfg.refFn) cfg.E.forEach(e => { ref[e.id] = cfg.refFn(e); });
  for (let m = 1; m <= N; m++) { const rec = !cfg.miss.includes(m), mem = cfg.mem(m);
    const gs = G.map((gg, gi) => { const ms = mem.filter(s => s.e.g === gg.key), inop = cfg.l1g ? !cfg.l1g(gi, m) : ms.length === 0; let dist = 0; ms.forEach(s => { const p = cfg.upos(s), q = ref[s.e.id] || p; dist += Math.hypot(p[0] - q[0], p[1] - q[1], p[2] - q[2]) / ms.length; });
      return { n: ms.length, inop, pre: !!(gg.opens && m < gg.opens), L2: inop ? null : cfg.L2[gi](m), gap: (rec && !inop && !cfg.single) ? (cfg.gapOf ? cfg.gapOf(ms) : envelope(ms)) / CONE : null, dist, L3: null, V: null, why: '' }; });
    let opp = 0, pairs = 0; if (cfg.opp) { const L = mem; for (let i = 0; i < L.length; i++) for (let j = i + 1; j < L.length; j++) { if (!!L[i].e.sp !== !!L[j].e.sp) continue; pairs++; if (cfg.opposed(L[i], L[j])) opp++; } }
    let all = null; if (cfg.single) { const inopA = cfg.l1 ? !cfg.l1(m) : mem.length === 0; all = { n: mem.length, inop: inopA, pre: false, L2: inopA ? null : cfg.L2all(m), gap: (rec && !inopA && mem.length >= (cfg.minRec || 0)) ? (cfg.gapOf ? cfg.gapOf(mem) : envelope(mem)) / CONE : null, L3: null, V: null, why: '' }; }
    rows.push({ m, rec, gs, all, opp, pairs }); }
  for (let m = 1; m <= N; m++) rows[m].gs.forEach((q, gi) => { const p = m > 1 ? rows[m - 1].gs[gi] : null;
    if (q.pre) q.why = 'not yet opened'; else if (q.inop) q.why = 'Inoperative: no expression refers to A (L1 = 0)'; else if (!rows[m].rec) q.why = 'record missing this window'; else if (!p) q.why = 'no earlier record'; else if (p.n === 0) q.why = 'invocation opens this window: no earlier record'; else if (p.gap === null) q.why = 'earlier record missing'; else { q.L3 = Math.tanh((p.gap - q.gap) * CONE / G0); q.V = q.L2 * q.L3; } });
  if (cfg.single) for (let m = 1; m <= N; m++) { const q = rows[m].all, p = m > 1 ? rows[m - 1].all : null;
    if (q.inop) q.why = 'A not operative in this window (L1 = 0)'; else if (!rows[m].rec) q.why = 'record missing this window'; else if (q.gap === null) q.why = 'fewer than two readable records in this window'; else if (!p) q.why = 'no earlier record'; else if (p.inop) q.why = 'earlier window Inoperative: no state to compare'; else if (p.gap === null) q.why = 'earlier window has fewer than two readable records'; else { q.L3 = Math.tanh((p.gap - q.gap) * CONE / G0); if (q.L2 === null || q.L2 <= 0) q.why = 'L2 missing for this window'; else q.V = q.L2 * q.L3; } }
  for (let m = 1; m <= N; m++) {
    const current = cfg.single ? [rows[m].all] : rows[m].gs;
    const prior = m > 1 ? (cfg.single ? [rows[m-1].all] : rows[m-1].gs) : [];
    current.forEach((q,i) => {
      const p = prior[i];
      const r = assessReading({fixed:true,l1:q.inop||q.pre?0:1,l2:q.L2,start:p && !p.inop && !p.pre && p.gap!==null?p.gap*CONE:null,end:rows[m].rec && q.gap!==null?q.gap*CONE:null,scale:G0});
      q.L3=r.l3;q.V=r.v;q.status=r.status;
      if(r.status!=='reading' && !q.why)q.why=r.status==='contradictory'?'contradictory L1/L2 inputs':'L2 or endpoint evidence missing';
    });
  }
  return CSS[key] = { key, cfg, rows, ref, dm: 1, target: 1, playing: true, nextAt: 0, maxG: Math.max(0.01, ...rows.slice(1).flatMap(r => r.gs.map(q => q.gap || 0).concat(r.all ? [r.all.gap || 0] : []))) * 1.1 }; }
const csX = s => S * s.rho * Math.cos(s.th) + (s.e.sp ? OFF : 0), csZ = s => S * s.rho * Math.sin(s.th);
function csCsv(A) { const c = A.cfg, lab = m => c.lab ? c.lab(m) : m, L = [c.unit.toLowerCase() + ',label,id,type,group,date,page,recorded,theta_deg,height_unit,f,rho_unit,departure_rho_minus_c,x,y,z']; for (let m = 1; m <= c.N; m++) c.mem(m).forEach(s => L.push([m, '"' + lab(m) + '"', s.e.id, s.e.type, s.e.g, s.e.date || '', s.e.page || '', !c.miss.includes(m), (s.th * 180 / Math.PI).toFixed(1), s.ph.toFixed(4), s.f.toFixed(4), s.rho.toFixed(4), (s.e.type === 'cell' ? s.rho - (1 - s.ph) : s.f * s.ph).toFixed(4), csX(s).toFixed(4), (S * s.ph).toFixed(4), csZ(s).toFixed(4)].join(','))); return L.join('\n') + '\n# x,y,z in model coordinates (unit cone scaled by 2). Windows with no record carry the last recorded positions unless the tab says otherwise.\n'; }
function csLinks(c, A, live) { const L = live.filter(s => !s.e.sp), seenG = {}, opp = [], pull = c.groups.map(() => []), ghost = c.groups.map(() => []);
  if (c.opp) for (let i = 0; i < live.length; i++) for (let j = i + 1; j < live.length; j++) if (!!live[i].e.sp === !!live[j].e.sp && c.opposed(live[i], live[j])) opp.push(csX(live[i]), S * live[i].ph, csZ(live[i]), csX(live[j]), S * live[j].ph, csZ(live[j]));
  if (c.agents) L.forEach(s => { const gi = c.groups.findIndex(x => x.key === s.e.g), q = A.ref[s.e.id]; if (gi < 0 || !q) return; if (c.groups[gi].noRef) return; const gp = [S * q[0], S * q[1], S * q[2]], gk = gi + ':' + gp.map(v => v.toFixed(3)).join(','); if (!seenG[gk]) { seenG[gk] = 1; ghost[gi].push(gp); } pull[gi].push(csX(s), S * s.ph, csZ(s), gp[0], gp[1], gp[2]); if (c.oppRef) { const sx = s.rho * Math.cos(s.th), sz = s.rho * Math.sin(s.th); if (q[0] * sx + q[2] * sz + (q[1] - 1) * (s.ph - 1) < 0) opp.push(csX(s), S * s.ph, csZ(s), gp[0], gp[1], gp[2]); } });
  return { opp, pull, ghost }; }
function csRoot(A) { const c = A.cfg, root = new THREE.Group(), geo = new THREE.SphereGeometry(0.04, 10, 8), gg = new THREE.SphereGeometry(0.03, 10, 8), bm = {}; root.name = A.key.replace(':', '_') + '_windows';
  const mt = (nm, hex, o) => bm[nm] || (bm[nm] = mat(nm, new THREE.Color(hex).getHex(), 0.5, o || {})), lineOf = (nm, a, hex) => { const l = new THREE.LineSegments(new THREE.BufferGeometry(), new THREE.LineBasicMaterial({ color: hex })); l.material.name = nm; l.name = nm; l.geometry.setAttribute('position', new THREE.BufferAttribute(new Float32Array(a), 3)); return l; };
  if (c.agents) { const ref = new THREE.Group(); ref.name = 'application_choice_reference_state_all_agents'; const done = {}; c.groups.forEach((x, gi) => { const gr = new THREE.Group(); gr.name = 'application_choice_reference_state_agent_' + (gi + 1); c.mem(c.refM).filter(s => s.e.g === x.key).forEach(s => { const m = new THREE.Mesh(gg, mt('application_choice_reference_ghost_' + x.key, x.color, { transparent: true, opacity: 0.35 })); m.name = 'ref_' + s.e.id; m.position.set(S * s.rho * Math.cos(s.th), S * s.ph, S * s.rho * Math.sin(s.th)); gr.add(m); }); if (gr.children.length) ref.add(gr); }); root.add(ref); }
  for (let m = 1; m <= c.N; m++) { const pad = String(m).padStart(2, '0'), mg = new THREE.Group(), mem = c.mem(m); mg.name = c.unit.toLowerCase() + '_' + pad + (c.miss.includes(m) ? '_unrecorded_positions_carried' : '');
    mem.forEach(s => { const x = c.groups.find(q => q.key === s.e.g), mesh = new THREE.Mesh(geo, mt('agent_' + s.e.g, x ? x.color : '#888888')); mesh.name = 'w' + pad + '_' + s.e.id; mesh.position.set(csX(s), S * s.ph, csZ(s)); mg.add(mesh); });
    const LK = csLinks(c, A, mem); if (LK.opp.length) mg.add(lineOf('w' + pad + '_application_choice_opposition_all_pairs_negative_dot', LK.opp, 0xc23b3b)); LK.pull.forEach((a, gi) => { if (a.length) mg.add(lineOf('w' + pad + '_application_choice_reference_pull_agent_' + (gi + 1), a, new THREE.Color(c.groups[gi].color).getHex())); });
    root.add(mg); }
  root.updateMatrixWorld(true); return root; }
const rdg = q => ({ L1: (q.inop || q.pre) ? 0 : 1, L2: q.L2 === null ? 'missing' : q.L2.toFixed(3), L3: q.L3 === null ? 'n/a' : q.L3.toFixed(3), V: q.V === null ? 'n/a' : q.V.toFixed(3), status: q.status === 'contradictory' ? 'Contradictory inputs: no verdict' : q.V !== null ? 'illustrative reading' : q.pre ? 'not opened (no invocation yet)' : q.inop ? 'Inoperative: no number' : 'Unsigned: ' + (q.why || 'evidence missing') });
function hdrFields(c, row, label, moment) { const items = c.single ? [['', row.all]] : row.gs.map((q, i) => [c.groups[i].key, q]), fl = items.map(([k, q]) => Object.assign({ k }, rdg(q))), j = f => fl.map(x => (x.k && fl.length > 1 ? x.k + '=' : '') + x[f]).join('; '); return { window: label, moment, A: 'A_[Will fixes]', L1: j('L1'), L2: j('L2'), L3: j('L3'), V: j('V'), status: j('status') }; }
const hdrLine = f => '# window: ' + f.window + ' | moment: ' + f.moment + ' | A: ' + f.A + ' | L1: ' + f.L1 + ' | L2: ' + f.L2 + ' | L3: ' + f.L3 + ' | V: ' + f.V + ' | status: ' + f.status;
const DEFH = { window: 'n/a (this tab has no windows)', moment: 'n/a', A: 'A_[Will fixes]', L1: 'n/a', L2: 'n/a', L3: 'n/a', V: 'n/a', status: 'n/a' };
let HDRF = null, HDRR = null;
function csWinRoot(A, m) { const c = A.cfg, sc = new THREE.Scene(), mem = c.mem(m), mem0 = mem.filter(s => !s.e.sp), LK = csLinks(c, A, mem), bm = {}, sg = new THREE.SphereGeometry(0.04, 10, 8), gg = new THREE.SphereGeometry(0.03, 10, 8), lab = c.lab ? c.lab(m) : c.unit + ' ' + m;
  const mt = (nm, hex, o) => bm[nm] || (bm[nm] = mat(nm, new THREE.Color(hex).getHex(), 0.5, o || {})), lineOf = (nm, a, hex) => { const l = new THREE.LineSegments(new THREE.BufferGeometry(), new THREE.LineBasicMaterial({ color: hex })); l.material.name = nm; l.name = nm; l.geometry.setAttribute('position', new THREE.BufferAttribute(new Float32Array(a), 3)); return l; };
  sc.name = A.key.replace(':', '_') + '_window_' + String(m).padStart(String(c.N).length, '0');
  g.children.forEach(o => { if (/^(ideal_cone|apex_point|shared_floor|vertical_axis|axis_local_global|axis_input_output|pole_.*|application_choice_corner_marker_.*)$/.test(o.name)) { const copy=o.clone();copy.visible=true;sc.add(copy); } });
  mem.forEach((s, i) => { const x = c.groups.find(q => q.key === s.e.g), mesh = new THREE.Mesh(sg, mt('agent_' + s.e.g, x ? x.color : '#888888')); mesh.name = 'expressions_' + (i + 1); mesh.position.set(csX(s), S * s.ph, csZ(s)); sc.add(mesh); });
  const rule0 = c.drawRule ? c.drawRule() : 'shadow'; envelope(mem0, rule0); const eg = new THREE.BufferGeometry(); eg.setAttribute('position', new THREE.BufferAttribute(new Float32Array(pos), 3)); eg.setIndex(idx); const em = new THREE.Mesh(eg, scafM); em.name = 'drawing_candidate_' + rule0 + '_envelope'; sc.add(em);
  c.groups.forEach((x, gi) => { LK.ghost[gi].forEach(p => { const mesh = new THREE.Mesh(gg, mt('application_choice_reference_ghost_' + x.key, x.color, { transparent: true, opacity: 0.35 })); mesh.name = 'application_choice_reference_state_agent_' + (gi + 1); mesh.position.set(p[0], p[1], p[2]); sc.add(mesh); }); if (LK.pull[gi].length) sc.add(lineOf('application_choice_reference_pull_agent_' + (gi + 1), LK.pull[gi], new THREE.Color(x.color).getHex())); });
  if (LK.opp.length) sc.add(lineOf('application_choice_opposition_all_pairs_negative_dot', LK.opp, 0xc23b3b));
  sc.userData = Object.assign(hdrFields(c, A.rows[m], lab, c.moment ? c.moment(m) : lab), { angles: 'clockwise seen from above (+x to +z): application choice', interpretation:'illustrative configuration; A placeholder; not empirical validation', model_scale: S, coordinate_order:'X,Y,Z = 2*(x,height,y)', drawing_rule:'drawing_candidate_shadow_envelope', gap_method:'unpadded radial quadrature h=0..0.95; not mesh volume', normalization:'signed_tanh; scale=0.1*pi/3; application choice' }); sc.updateMatrixWorld(true); return sc; }
const CRCT = (() => { const t = new Uint32Array(256); for (let n = 0; n < 256; n++) { let c = n; for (let k = 0; k < 8; k++) c = c & 1 ? 0xEDB88320 ^ (c >>> 1) : c >>> 1; t[n] = c >>> 0; } return t; })();
const crc32 = u => { let c = 0xFFFFFFFF; for (let i = 0; i < u.length; i++) c = CRCT[(c ^ u[i]) & 255] ^ (c >>> 8); return (c ^ 0xFFFFFFFF) >>> 0; };
function makeZip(files) { const enc = new TextEncoder(), parts = [], cd = []; let off = 0;
  files.forEach(f => { const nm = enc.encode(f.name), crc = crc32(f.data), sz = f.data.length, hd = new DataView(new ArrayBuffer(30)); hd.setUint32(0, 0x04034b50, true); hd.setUint16(4, 20, true); hd.setUint16(6, 0x0800, true); hd.setUint16(12, 0x21, true); hd.setUint32(14, crc, true); hd.setUint32(18, sz, true); hd.setUint32(22, sz, true); hd.setUint16(26, nm.length, true); parts.push(new Uint8Array(hd.buffer), nm, f.data);
    const cr = new DataView(new ArrayBuffer(46)); cr.setUint32(0, 0x02014b50, true); cr.setUint16(4, 20, true); cr.setUint16(6, 20, true); cr.setUint16(8, 0x0800, true); cr.setUint16(14, 0x21, true); cr.setUint32(16, crc, true); cr.setUint32(20, sz, true); cr.setUint32(24, sz, true); cr.setUint16(28, nm.length, true); cr.setUint32(42, off, true); cd.push(new Uint8Array(cr.buffer), nm); off += 30 + nm.length + sz; });
  const cds = cd.reduce((a, p) => a + p.length, 0), ed = new DataView(new ArrayBuffer(22)); ed.setUint32(0, 0x06054b50, true); ed.setUint16(8, files.length, true); ed.setUint16(10, files.length, true); ed.setUint32(12, cds, true); ed.setUint32(16, off, true);
  return new Blob([...parts, ...cd, new Uint8Array(ed.buffer)], { type: 'application/zip' }); }
async function csZip(A, progress, windows = null) { const { OBJExporter } = await import('three/addons/exporters/OBJExporter.js'), { GLTFExporter } = await import('three/addons/exporters/GLTFExporter.js'), c = A.cfg, enc = new TextEncoder(), files = [], w = String(c.N).length, legend = document.getElementById('legend').innerText.split('\n').map(l => '# legend: ' + l).join('\n');
  for (const m of (windows || Array.from({length:c.N},(_,i)=>i+1))) { const sc = csWinRoot(A, m), base = csFile(A, 'w' + String(m).padStart(w, '0')), mats = {}; sc.traverse(o => { if (o.material && o.material.name) mats[o.material.name] = o.material; });
    let mtl = '# Exported by obelisk\n'; Object.values(mats).forEach(q => { const k = q.color || { r: 0.8, g: 0.8, b: 0.8 }, op = typeof q.opacity === 'number' ? q.opacity : 1; mtl += 'newmtl ' + q.name + '\nKd ' + k.r.toFixed(4) + ' ' + k.g.toFixed(4) + ' ' + k.b.toFixed(4) + '\nKs 0.2000 0.2000 0.2000\nNs 100\nd ' + op.toFixed(4) + '\n\n'; });
    const f = sc.userData, obj = 'mtllib ' + base + '.mtl\n' + hdrLine(f) + '\n# interpretation: ' + f.interpretation + '\n# model_scale: ' + f.model_scale + '\n# coordinate_order: ' + f.coordinate_order + '\n# gap_method: ' + f.gap_method + '\n# normalization: ' + f.normalization + '\n# tab: ' + modes[A.key.split(':')[0]].tab + '\n# A and any A-prime are yours to fix: A_[Will fixes]\n# angles run clockwise seen from above (+x to +z): application choice\n' + legend + '\n' + new OBJExporter().parse(sc);
    files.push({ name: base + '.obj', data: enc.encode(obj) }, { name: base + '.mtl', data: enc.encode(mtl) }); const glb = await new GLTFExporter().parseAsync(sc, { binary: true }); files.push({ name: base + '.glb', data: new Uint8Array(glb) });
    if (m % 4 === 0 || m === c.N) { progress(m / c.N); await new Promise(r => setTimeout(r)); } }
  return makeZip(files); }
function csJson(A) { const R = x => x === null ? null : +x.toFixed(4), c = A.cfg, one = q => ({ expressions: q.n, L1: (q.inop || q.pre) ? 0 : 1, L2_supplied: R(q.L2), gap_over_cone: q.pre ? 'Not opened' : q.inop ? 'Inoperative' : q.gap === null ? 'Unsigned' : R(q.gap), L3: q.L3 === null ? (q.pre ? 'Not opened' : q.inop ? 'Inoperative' : 'Unsigned: ' + q.why) : R(q.L3), V: q.V === null ? (q.pre ? 'Not opened' : q.inop ? 'Inoperative' : 'Unsigned' + (q.why ? ': ' + q.why : '')) : R(q.V) });
  const rowsOut = A.rows.slice(1).map(r => ({ window: r.m, label: c.lab ? c.lab(r.m) : undefined, moment: c.moment ? c.moment(r.m) : undefined, recorded: r.rec, opposed_pairs: c.opp ? r.opp : undefined, gme_weekly_close_separate_series: c.price ? c.price[r.m - 1] : undefined, reading: r.all ? one(r.all) : undefined, groups: r.gs.map((q, i) => Object.assign({ group: c.groups[i].key, distance_from_reference: R(q.dist) }, one(q))) }));
  return JSON.stringify(c.drawRule ? { viewer_choices: { drawing_rule_read_into_L3: VC.rule, rule_status: 'L3 candidate (D6 open); hull not an L3 candidate (D16)', presence_gate: VC.gate ? 'on: activation <= 0.04 leaves the geometry' : 'off: every cell present', presence_gate_status: 'undecided (D13), viewer choice', L2: 'supplied 0.6 per window, not computed from activation (D5 open)' }, windows: rowsOut } : rowsOut, null, 1); }
let CSC = null;
function csFile(A, ext) { return A.key.replace(':', '_') + (A.cfg.drawRule ? '_' + VC.rule + '-rule_gate-' + (VC.gate ? 'on' : 'off') : '') + '_' + ext; } // Cells tab: the file name carries the viewer choices behind its L3
const BST = 'padding:4px 8px;border:1px solid #9aa3ad;background:#fff;font:inherit;font-size:11px;cursor:pointer';
function styleBr(k) { CSC.brs.forEach(x => { const on = BRS[k] && x.dataset.b === BRS[k].cur; x.classList.toggle('on', !!on); }); }
function setBranch(k, b) { const old = CSA; BRS[k].cur = b; CSA = csState(csKey(k)); CSA.dm = Math.min(old.dm, CSA.cfg.N); CSA.target = Math.min(old.target, CSA.cfg.N); CSA.playing = old.playing; CSA.nextAt = old.nextAt; styleBr(k); CSC.sl.max = CSA.cfg.N; setLegend(legendFor(k)); renderChoices(k); }
function caseInit(k) { CSA = csState(csKey(k)); const ctl = document.getElementById('ctl2');
  if (!CSC) { const EXP = document.getElementById('exports'), mkb = (t, fn, par) => { const b = document.createElement('button'); b.textContent = t; b.style.cssText = BST; b.onclick = fn; (par || ctl).appendChild(b); return b; };
    const pb = mkb('Pause', () => { CSA.playing = !CSA.playing; pb.textContent = CSA.playing ? 'Pause' : 'Play'; CSA.nextAt = performance.now() + 1500; });
    const sl = document.createElement('input'); sl.type = 'range'; sl.min = 1; sl.step = 'any'; sl.style.cssText = 'flex:1 1 100%;min-width:90px;height:22px;margin:2px 0;cursor:ew-resize'; sl.oninput = () => { CSA.playing = false; pb.textContent = 'Play'; CSA.dm = CSA.target = +sl.value; }; sl.onpointerdown = () => { CSC.drag = true; }; sl.onpointerup = sl.onpointercancel = () => { CSC.drag = false; }; ctl.appendChild(sl);
    const csv = mkb('CSV', () => dl(csFile(CSA, 'expressions.csv'), csCsv(CSA), 'text/csv'), EXP);
    const zb = mkb('ZIP: every window (OBJ+MTL+GLB)', async () => { const t0 = 'ZIP: every window (OBJ+MTL+GLB)'; zb.textContent = 'ZIP 0%'; try { dl(csFile(CSA, 'all_windows.zip'), await csZip(CSA, p => { zb.textContent = 'ZIP ' + Math.round(p * 100) + '%'; }), 'application/zip'); } catch (err) { console.error(err); } zb.textContent = t0; }, EXP);

    mkb('JSON', () => dl(csFile(CSA, 'readings.json'), csJson(CSA), 'application/json'), EXP); CSC = { pb, sl, csv, brs: [] }; }
  CSC.brs.forEach(b => b.remove()); CSC.brs = [];
  if (BRS[k]) BRS[k].o.forEach(([v, t]) => { const b = document.createElement('button'); b.textContent = t; b.dataset.b = v; b.style.cssText = BST; b.onclick = () => setBranch(k, v); ctl.appendChild(b); CSC.brs.push(b); });
  styleBr(k); CSC.sl.max = CSA.cfg.N; CSC.sl.value = Math.round(CSA.dm); CSC.pb.textContent = CSA.playing ? 'Pause' : 'Play'; }
function ensureCone2() { if (CONE2) return; CONE2 = new THREE.Group(); CONE2.name = 'second_invocation_A_prime'; CONE2.position.x = OFF;
  const ic = new THREE.Mesh(new THREE.ConeGeometry(S, S, 128, 1, false), idealM); ic.name = 'second_invocation_ideal_cone'; ic.position.y = S / 2; ic.renderOrder = 2;
  const fl = new THREE.Mesh(new THREE.CylinderGeometry(S, S, 0.01, 128), floorM); fl.name = 'second_invocation_floor'; fl.position.y = 0.005; fl.renderOrder = 2;
  const ap = new THREE.Mesh(new THREE.SphereGeometry(0.05, 24, 16), mat('A_prime_apex', 0x333333, 0.5)); ap.name = 'second_invocation_apex_A_prime_Will_fixes'; ap.position.y = S;
  envelope([]); pos2 = new Float32Array(pos.length); pos2.set(pos); geo2 = new THREE.BufferGeometry(); geo2.setAttribute('position', new THREE.BufferAttribute(pos2, 3)); geo2.setIndex(idx);
  const sf = new THREE.Mesh(geo2, scafM); sf.name = 'second_invocation_drawing_candidate_shadow_envelope'; sf.frustumCulled = false; sf.renderOrder = 2;
  CONE2.add(ic, fl, ap, sf); }
function wideCam(on) { if (on === CAMW || !CAM0) return; CAMW = on; const cam = stage._camera, ct = stage._controls; if (!cam || !ct) return;
  if (on) { const t = CAM0.t.clone(); t.x += OFF / 2; ct.target.copy(t); cam.position.copy(t).add(CAM0.p.clone().sub(CAM0.t).multiplyScalar(1.75)); } else { ct.target.copy(CAM0.t); cam.position.copy(CAM0.p); } ct.update(); }
function caseFrame(dt) {
  const A = CSA, c = A.cfg, N = c.N, now = performance.now(), G = c.groups, lab = m => c.lab ? c.lab(m) : c.unit + ' ' + m;
  if (A.playing && now > A.nextAt) { A.target = A.target >= N ? 1 : Math.min(N, A.target + (c.inc || 1)); A.nextAt = now + (A.target === N ? 4500 : c.step); if (A.target === 1) A.dm = 1; }
  A.dm += Math.sign(A.target - A.dm) * Math.min(Math.abs(A.target - A.dm), dt * c.speed); if (!CSC.drag) CSC.sl.value = A.dm;
  const dm = A.dm, m0 = Math.max(1, Math.floor(dm)), tt = dm - Math.floor(dm), mm = Math.max(1, Math.min(N, Math.round(dm))), row = A.rows[mm], me = c.eff(mm), a = c.eff(m0), b = c.eff(Math.min(N, m0 + 1)), live = [];
  c.E.forEach(e => { if (!c.pres(e, me)) return; const x = c.at(e, a), y = c.at(e, b), f = x.f * (1 - tt) + y.f * tt, th = c.shortArc ? x.th + CJ.azDiff(x.th, y.th) * tt : x.th * (1 - tt) + y.th * tt, ph = (x.ph !== undefined ? x.ph : e.ph) * (1 - tt) + (y.ph !== undefined ? y.ph : e.ph) * tt, d = x.d !== undefined ? x.d * (1 - tt) + y.d * tt : f * ph; live.push({ e, th, f, ph, a: tt < 0.5 ? x.a : y.a, rho: 1 - ph + d }); });
  ptMesh.count = live.length; exMesh.count = 0;
  live.forEach((s, i) => { dummy.position.set(csX(s), S * s.ph, csZ(s)); dummy.scale.setScalar(s.e.key ? 3.8 : 2.1); dummy.updateMatrix(); ptMesh.setMatrixAt(i, dummy.matrix); col.set((c.colorOf && c.colorOf(s)) || G.find(x => x.key === s.e.g).color); ptMesh.setColorAt(i, col); });
  dummy.scale.setScalar(1);
  const live0 = live.filter(s => !s.e.sp), live1 = live.filter(s => s.e.sp);
  if (c.twoCones) { ensureCone2(); const on2 = mm >= c.opens; show(CONE2, on2); if (on2) { envelope(live1); pos2.set(pos); geo2.attributes.position.needsUpdate = true; geo2.computeVertexNormals(); geo2.computeBoundingSphere(); } } else if (CONE2) show(CONE2, false);
  envelope(live0, c.drawRule ? c.drawRule() : 'shadow'); drawLabels(c.labels ? live0 : []);
  const rg = c.ring && c.ring(mm); if (rg) { ring.name = rg.name; ring.scale.setScalar(rg.r); ring.position.y = rg.y; ring.visible = true; } else ringDefault();
  const LK = csLinks(c, A, live); setSegs(oppL, LK.opp);
  ghostPools.forEach((gp, gi) => { const gg = G[gi]; if (!gg || !LK.ghost[gi].length) { gp.count = 0; setSegs(pullL[gi], []); return; }
    LK.ghost[gi].forEach((p, n) => { dummy.position.set(p[0], p[1], p[2]); dummy.scale.setScalar(1); dummy.updateMatrix(); gp.setMatrixAt(n, dummy.matrix); col.set(gg.color); gp.setColorAt(n, col); });
    gp.count = LK.ghost[gi].length; pullL[gi].material.color.set(gg.color); setSegs(pullL[gi], LK.pull[gi]); });
  const f3 = x => x === null ? 'n/a' : x.toFixed(3);
  let t = lab(mm) + '  (' + mm + ' / ' + N + ')' + (c.ev[mm] ? '\n' + c.ev[mm] : '') + (row.rec ? '' : '\nUNRECORDED: no gap record; positions carried forward');
  if (c.extra) t += '\n' + c.extra(live, mm);
  if (c.opp) t += '\nopposed pairs = ' + row.opp + ' / ' + row.pairs + ' (every pair in the same invocation, negative dot product from A)';
  if (c.price) t += '\nGME weekly close = $' + c.price[mm - 1].toFixed(2) + ' (separate series; not L3)';
  if (c.single) { const q = row.all, f3b = x => x === null ? 'n/a' : x.toFixed(3); t += '\n\nWINDOW READING (whole state)\n expressions drawn = ' + q.n + '\n L1 = ' + (q.inop ? 0 : 1) + '   L2 supplied = ' + (q.L2 === null ? 'missing' : q.L2.toFixed(3)) + '\n ' + (q.gap === null ? 'gap: none (' + q.why + ')' : 'gap g/cone = ' + q.gap.toFixed(3)) + '\n L3 = ' + (q.L3 === null ? 'Unsigned: ' + q.why : f3b(q.L3)) + '\n ' + (q.V === null ? (q.inop ? 'Inoperative: no number' : 'V: Unsigned' + (q.L3 !== null ? ' (' + q.why + ')' : '')) : 'V = L2 \u00b7 L3 = ' + f3b(q.V)); t += '\n\nby agent: ' + row.gs.map((g2, i) => G[i].name.split(' (')[0] + ' ' + g2.n).join('  |  '); }
  if (!c.single) row.gs.forEach((q, gi) => { t += '\n\n' + G[gi].name + ' (' + q.n + ' expressions)'; if (q.pre) { t += '\n Not yet opened: no invocation under A\u2032 until ' + lab(G[gi].opens); return; } if (q.inop) { t += '\n Inoperative window: no number\n L1 = 0 in this window: no expression here refers to A'; return; }
    t += '\n L2 supplied = ' + (q.L2 === null ? 'missing' : q.L2.toFixed(2)) + '\n ' + (q.gap === null ? 'gap: Unsigned (no record)' : 'gap g/cone = ' + q.gap.toFixed(3)) + '\n L3 = ' + (q.L3 === null ? 'Unsigned: ' + q.why : f3(q.L3)) + '\n ' + (q.V === null ? 'V: Unsigned' : 'V = L2 \u00b7 L3 = ' + f3(q.V)); if (c.agents) t += '\n distance from own reference = ' + q.dist.toFixed(3); });
  CS_TXT = t; HDRF = hdrFields(c, row, lab(mm), c.moment ? c.moment(mm) : lab(mm)); HDRR = c.single ? null : row.gs.map((q, i) => Object.assign({ name: G[i].name.split(' (')[0], color: G[i].color }, rdg(q)));
  plot.clearRect(0, 0, 300, 90); const X = m => 8 + (m - 1) / (N - 1) * 284; plot.strokeStyle = '#c23b3b'; plot.setLineDash([2, 2]); Object.keys(c.ev).forEach(m => { if (!c.miss.includes(+m)) { plot.beginPath(); plot.moveTo(X(+m), 12); plot.lineTo(X(+m), 86); plot.stroke(); } }); plot.setLineDash([]);
  c.miss.forEach(m => { plot.fillStyle = '#d9d4c8'; plot.fillRect(X(m) - 1.5, 12, 3, 74); });
  if (c.price) { plot.strokeStyle = '#1f2a36'; plot.setLineDash([1, 2]); plot.beginPath(); c.price.forEach((p, i) => { const y = 86 - (Math.log10(p) - Math.log10(2)) / (Math.log10(90) - Math.log10(2)) * 34; i ? plot.lineTo(X(i + 1), y) : plot.moveTo(X(i + 1), y); }); plot.stroke(); plot.setLineDash([]); }
  (c.single ? [{ color: '#c9a227', all: 1 }] : G).forEach((gg, gi) => { plot.strokeStyle = gg.color; plot.beginPath(); let s1 = false; A.rows.slice(1).forEach(r => { const q = gg.all ? r.all : r.gs[gi]; if (q.gap === null) { s1 = false; return; } const y = 86 - q.gap / A.maxG * 34; s1 ? plot.lineTo(X(r.m), y) : plot.moveTo(X(r.m), y); s1 = true; }); plot.stroke();
    plot.beginPath(); plot.setLineDash([3, 1]); s1 = false; A.rows.slice(1).forEach(r => { const q = gg.all ? r.all : r.gs[gi]; if (q.V === null) { s1 = false; return; } const y = 30 - q.V * 16; s1 ? plot.lineTo(X(r.m), y) : plot.moveTo(X(r.m), y); s1 = true; }); plot.stroke(); plot.setLineDash([]); });
  plot.strokeStyle = '#1f2a36'; plot.beginPath(); plot.moveTo(X(dm), 10); plot.lineTo(X(dm), 88); plot.stroke(); plot.fillStyle = '#1f2a36'; plot.font = '9px sans-serif'; plot.fillText('V (dashed, 0 at middle), gap/cone (solid)' + (c.price ? '; dotted black = GME (not L3)' : '; grey = unrecorded'), 8, 9);
  agc.clearRect(0, 0, 300, 70); const bw = 284 / N; A.rows.slice(1).forEach(r => (c.single ? [r.all] : r.gs).forEach((q, gi) => { if (q.L2 === null) return; const hh = q.L2 * 50, w = bw / (c.single ? 1 : G.length); agc.fillStyle = r.m === mm ? '#1f2a36' : G[gi].color; agc.fillRect(8 + (r.m - 1) * bw + gi * w, 60 - hh, Math.max(1.5, w - 0.8), hh); }));
  agc.fillStyle = '#1f2a36'; agc.font = '9px sans-serif'; agc.fillText('L2 supplied per window (none when Inoperative)', 8, 69);
  if (c.plotFn) c.plotFn(A, mm, dm);
}
function addPoint() { // corners generator: two adjacent poles mixed with weight w; context peaks at w=1/2
  const pole = Math.floor(rnd() * 4), w = rnd(), th = (pole * 90 + 90 * w) * Math.PI / 180, ph = 0.08 + 0.84 * rnd(), ctx = 1 - Math.abs(2 * w - 1);
  const f = Math.min(0.97, 0.06 + 0.9 * ctx * (0.45 + 0.55 * rnd())); pts.push({ th, ph, f, rho: 1 - ph + f * ph });
}
function frame() {
  const now = performance.now(), dt = Math.min(0.1, (now - lastNow) / 1000); lastNow = now;
  let el = (now - t0) / 1000; if (el * ((mode === 'cell' || mode === 'society') ? 2 : 1) > modes[mode].period) { setMode(mode); el = 0; }
  const t = el; let txt = '', vSeries = null;
  if (isCase(mode)) { caseFrame(dt); txt = CS_TXT; } else if (mode === 'cell' || mode === 'society') {
    const isC = mode === 'cell', nsub = Math.max(1, Math.ceil(dt * SPD / 0.05));
    for (let q = 0; q < nsub; q++) (isC ? cellStep : socStep)(SIM, dt * SPD / nsub);
    const T = SIM.t, state = [], f2 = x => isFinite(x) ? x.toFixed(3) : 'n/a'; let L2 = 0, extra = '';
    agc.clearRect(0, 0, 300, 70); agc.font = '9px sans-serif';
    if (isC) {
      const sc = [0, 0, 0], cnt = [[0, 0, 0, 0], [0, 0, 0, 0], [0, 0, 0, 0]], CCol = [0x4aa3df, 0x1f2a36, 0x8e44ad];
      SIM.C.forEach(c => { const a = c.vac >= 0 || c.st === 2 ? 0 : c.st === 1 ? 0.85 : 0.5 + 0.5 * Math.sin(c.w * T + c.p0); sc[c.k] += a / 14; cnt[c.k][c.vac >= 0 ? 3 : c.st]++;
        if (c.vac < 0) { const f = sig(c.y); state.push({ th: c.th, ph: c.ph, rho: 1 - c.ph + f * c.ph, color: CCol[c.st], size: 1.3, gi: c.k, g0: 1 - c.ph + sig(FP) * c.ph }); } });
      L2 = sc.reduce((a, b) => a + b, 0) / 3;
      const cs = ['#4aa3df', '#1f2a36', '#8e44ad', '#d5d5d5'];
      cnt.forEach((cn, k) => { let y0 = 60; cn.forEach((n, s) => { const bh = n / 14 * 50; agc.fillStyle = cs[s]; agc.fillRect(20 + k * 90, y0 - bh, 60, bh); y0 -= bh; }); agc.fillStyle = '#1f2a36'; agc.fillText('fate ' + (k + 1), 20 + k * 90, 69); });
      const hf = 1 + Math.log(0.35 / Math.max(SIM.M, 1e-3)) / 3; if (hf < 0.97) { ring.name = 'application_choice_zone_ring_commitment_front'; ring.scale.setScalar((1 - hf) * S * 1.04 + 0.02); ring.position.y = hf * S; } else ringDefault();
      const tot = [0, 1, 2, 3].map(s => cnt.reduce((a, cn) => a + cn[s], 0));
      extra = 'plastic ' + tot[0] + '  committed ' + tot[1] + '  senescent ' + tot[2] + '  lost ' + tot[3] + '\nmorphogen M = ' + SIM.M.toFixed(2) + '   clearance ' + (0.1 * Math.exp(-T / 30)).toFixed(3) + '/s   regen ' + (0.5 * Math.exp(-T / 35)).toFixed(3) + '/s';
    } else {
      const sc = [0, 0, 0, 0], n4 = [0, 0, 0, 0], e4 = [0, 0, 0, 0];
      SIM.E.forEach(e => { const f = sig(e.y), a = SIM.F * (0.6 + 0.4 * Math.sin(e.w * T + e.p0)), el2 = e.ph > EH; sc[e.k] += a; n4[e.k]++; if (el2) e4[e.k]++;
        state.push({ th: e.th, ph: e.ph, rho: 1 - e.ph + f * e.ph, color: el2 ? 0xc9a227 : 0x1f2a36, size: 0.7 + a }); });
      L2 = sc.reduce((a, v, k) => a + (n4[k] ? v / n4[k] : 0), 0) / 4;
      n4.forEach((n, k) => { const bh = n / 28 * 50, eh = e4[k] / 28 * 50; agc.fillStyle = '#1f2a36'; agc.fillRect(20 + k * 70, 60 - bh, 50, bh - eh); agc.fillStyle = '#c9a227'; agc.fillRect(20 + k * 70, 60 - bh + (bh - eh) * 0 , 50, 0); agc.fillStyle = '#c9a227'; agc.fillRect(20 + k * 70, 60 - bh, 50, eh); agc.fillStyle = '#1f2a36'; agc.fillText('faction ' + (k + 1) + ' (' + n + ')', 20 + k * 70, 69); });
      ring.name = 'application_choice_zone_ring_elite_capacity_level'; ring.scale.setScalar((1 - EH) * S * 1.03 + 0.02); ring.position.y = EH * S;
      extra = 'N = ' + SIM.E.length + '   aspirants above ring ' + SIM.A + ' / slots ' + ECAP + '\nfunded F = ' + SIM.F.toFixed(2) + '  (subsidy ' + SIM.B.toFixed(1) + ' / upkeep ' + SIM.cost.toFixed(1) + ')\nreturn rate u = ' + SIM.u.toFixed(2) + '   instability I = ' + SIM.I.toFixed(2) + '   collapses ' + SIM.col;
    }
    ptMesh.count = state.length; exMesh.count = 0;
    state.forEach((p, k) => { const r = p.rho * S; dummy.position.set(r * Math.cos(p.th), p.ph * S, r * Math.sin(p.th)); dummy.scale.setScalar(p.size); dummy.updateMatrix(); ptMesh.setMatrixAt(k, dummy.matrix); col.set(p.color); ptMesh.setColorAt(k, col); });
    dummy.scale.setScalar(1); ptMesh.instanceMatrix.needsUpdate = true; if (ptMesh.instanceColor) ptMesh.instanceColor.needsUpdate = true;
    drawOpp(state); if (isC) drawRef(state.map(p => ({ gi: p.gi, cur: [S * p.rho * Math.cos(p.th), S * p.ph, S * p.rho * Math.sin(p.th)], gh: [S * p.g0 * Math.cos(p.th), S * p.ph, S * p.g0 * Math.sin(p.th)] })), ['#7a8a99', '#7a8a99', '#7a8a99']); else drawRef([], []);
    const gap = envelope(state), iota = interiorShare(state), m = readLaws(T, gap, L2);
    SIM.gmax = Math.max(SIM.gmax || 0.5, gap / CONE);
    txt = extra + '\ngap g/cone = ' + (gap / CONE).toFixed(3) + '   iota = ' + iota.toFixed(3) + '\nL1 = ' + m.L1 + '   L2(W) = ' + m.L2w.toFixed(3) + '\nL3 = ' + f2(m.L3) + '\n' + (!m.ready ? 'Unsigned (fewer than 2 endpoint records)' : m.L1 ? 'V = L2 \u00b7 L3 = ' + f2(m.V) : 'Inoperative: no reading');
    plotSeries(hist.map(r => [r.t / modes[mode].period, r.gap / CONE]), hist.map(r => r.V ?? null), false, SIM.gmax * 1.1);
  } else if (mode !== 'corners') {
    const u = k => mode === 'h1' ? 0.35 : mode === 'zero' ? Math.sin(0.5 * t) : 0.7 * Math.sin(0.2 * t + 1.3 * k) + 0.1;
    const dorm = mode === 'activation' ? sm((t / 30 - 0.74) / 0.04) * (1 - sm((t / 30 - 0.88) / 0.04)) : 0;
    const gate = k => mode === 'activation' ? 0.5 + 0.5 * Math.sin(0.35 * t + k * 1.3) : 0.8;
    const al = EX.map(e => Math.max(0, gate(e.k) * (mode === 'activation' ? 0.55 + 0.45 * Math.sin(e.w * t + e.p0) : 1) * (1 - dorm)));
    const sc = [0, 0, 0, 0]; EX.forEach((e, i) => { sc[e.k] += al[i] / NPE; if (al[i] > 0.04) yv[i] += -TAU * al[i] * u(e.k) * dt; });
    const L2i = sc.reduce((a, b) => a + b, 0) / NAG;
    const state = []; EX.forEach((e, i) => { if (al[i] > 0.04) { const f = sig(yv[i]); state.push({ th: e.th, ph: e.ph, rho: 1 - e.ph + f * e.ph }); } });
    drawOpp(state); drawRef(EX.map((e, i) => { if (al[i] <= 0.04) return null; const r1 = 1 - e.ph + sig(yv[i]) * e.ph, r0 = 1 - e.ph + e.f0 * e.ph; return { gi: e.k, cur: [S * r1 * Math.cos(e.th), S * e.ph, S * r1 * Math.sin(e.th)], gh: [S * r0 * Math.cos(e.th), S * e.ph, S * r0 * Math.sin(e.th)] }; }).filter(Boolean), ['#2f5d8a', '#e8741c', '#5aa07a', '#8e44ad']);
    const gap = envelope(state), iota = interiorShare(state);
    hist.push({ t, gap, L2: L2i }); if (gap0 === null) gap0 = gap;
    // measurement over window W=(t-WIN, t]: endpoint records only
    const ws = hist.find(r => r.t >= t - WIN), inW = hist.filter(r => r.t >= t - WIN);
    let L1 = inW.every(r => r.L2 > 0.005) ? 1 : 0, L2w = inW.reduce((a, r) => a + r.L2, 0) / inW.length, ready = t >= WIN && ws;
    const dg = ready ? ws.gap - gap : NaN, L3 = ready ? Math.tanh(dg / G0) : NaN, V = ready && L1 ? L2w * L3 : NaN;
    // draw cells (this non-case branch is unused: every tab now runs through the case engine)
    ptMesh.count = 0; exMeshUpdate(al);
    agc.clearRect(0, 0, 300, 70);
    sc.forEach((v, k) => { agc.fillStyle = '#2f5d8a'; agc.fillRect(10 + k * 72, 62 - v * 52, 56, v * 52); agc.fillStyle = '#1f2a36'; agc.font = '9px sans-serif'; agc.fillText('agent ' + (k + 1) + '  ' + v.toFixed(2), 10 + k * 72, 69); });
    const f2 = x => isFinite(x) ? x.toFixed(3) : 'n/a';
    txt = 'expressed (in state) = ' + state.length + ' / ' + NE + '\ngap g/cone = ' + (gap / CONE).toExponential(2) + '   iota = ' + iota.toFixed(3) + ' (not a reading)\nwindow W = ' + WIN + ' s   L1 = ' + L1 + '\nL2(W) = mean agent score = ' + L2w.toFixed(3) + '\n\u0394g = g_start - g_end = ' + (ready ? (dg / CONE).toExponential(2) + ' cone' : 'n/a') + '\nL3 = tanh(\u0394g / ' + (G0 / CONE).toFixed(2) + ' cone) = ' + f2(L3) + '\n' + (!ready ? 'Unsigned (fewer than 2 endpoint records)' : L1 ? 'V = L2 \u00b7 L3 = ' + f2(V) : 'Inoperative: no reading') + (mode === 'zero' ? '\ngap now / gap at start = ' + (gap / gap0).toFixed(3) : '');
    vSeries = hist.map(r => [r.t / modes[mode].period, r.gap / CONE]);
    plotSeries(vSeries, hist.map((r, i) => { const w2 = hist.find(q => q.t >= r.t - WIN); return r.t >= WIN && w2 ? r.L2 * Math.tanh((w2.gap - r.gap) / G0) : null; }), mode !== 'zero');
  } else {
    const want = Math.min(MAXP, Math.floor(el * 4)); let added = false;
    while (pts.length < want) { addPoint(); added = true; }
    if (added || !cache) { const gap = envelope(pts); cache = { gap, iota: interiorShare(pts) }; }
    exMesh.count = 0; ptMesh.count = pts.length;
    pts.forEach((p, k) => { const r = p.rho * S; dummy.position.set(r * Math.cos(p.th), p.ph * S, r * Math.sin(p.th)); dummy.scale.setScalar(1); dummy.updateMatrix(); ptMesh.setMatrixAt(k, dummy.matrix); col.set(0x1f2a36); ptMesh.setColorAt(k, col); });
    ptMesh.instanceMatrix.needsUpdate = true; if (ptMesh.instanceColor) ptMesh.instanceColor.needsUpdate = true;
    drawOpp(pts);
    // residual by angle measured from the ENVELOPE: mean relative departure R/c - 1 over heights, 16 sectors (poles centre sectors 0,4,8,12)
    const m = new Float32Array(16), c16 = new Float32Array(16);
    for (let i = 0; i < NA; i++) { const s = Math.round(i / NA * 16) % 16; for (let j = 1; j <= NH - 1; j++) { m[s] += Rg[i * (NH + 1) + j] / (1 - j * dh) - 1; c16[s]++; } }
    for (let s = 0; s < 16; s++) m[s] /= c16[s] || 1;
    const dg = [2, 6, 10, 14].reduce((a, i) => a + m[i], 0) / 4, pl = [0, 4, 8, 12].reduce((a, i) => a + m[i], 0) / 4;
    agc.clearRect(0, 0, 300, 70);
    txt = 'expressions = ' + pts.length + '\ngap g/cone = ' + (cache.gap / CONE).toFixed(3) + '   iota = ' + cache.iota.toFixed(3) + '\nmean D (envelope) at diagonals = ' + dg.toFixed(3) + '\nmean D (envelope) at poles     = ' + pl.toFixed(3) + '\nratio = ' + (pl > 0 ? (dg / pl).toFixed(2) : 'n/a') + '  (diagonal peak > 1)\nshadow rule: cells with no expression stay at the ideal';
    plot.clearRect(0, 0, 300, 90); const mx = Math.max(...m, 1e-6); m.forEach((v, i) => { const bh = v / mx * 76; plot.fillStyle = [2, 6, 10, 14].includes(i) ? '#c23b3b' : '#2f5d8a'; plot.fillRect(8 + i * 18, 84 - bh, 14, bh); }); plot.fillStyle = '#1f2a36'; plot.font = '9px sans-serif'; plot.fillText('residual by angle (red = diagonals)', 8, 9);
  }
  read.textContent = txt + OPTXT; OPTXT = ''; g.userData = { tab: modes[mode].tab, A: 'A_[Will fixes]', angles: 'clockwise seen from above (+x to +z), application choice', reading: read.textContent }; updateStat(); workbench?.applyLayers(); requestAnimationFrame(frame);
}
function exMeshUpdate(al) {
  exMesh.count = NE;
  EX.forEach((e, i) => { const a = al[i], on = a > 0.04, f = sig(yv[i]), r = (1 - e.ph + f * e.ph) * S;
    dummy.position.set(r * Math.cos(e.th), e.ph * S, r * Math.sin(e.th)); dummy.scale.setScalar(on ? 0.6 + 1.6 * a : 0.35); dummy.updateMatrix(); exMesh.setMatrixAt(i, dummy.matrix); exMesh.nameAt(i, (on ? 'expressions_activation_' : 'below_presence_gate_') + (i + 1));
    col.set(on ? 0x1f2a36 : 0xb9bec4).lerp(new THREE.Color(0xe8741c), on ? a : 0); exMesh.setColorAt(i, col); });
  exMesh.instanceMatrix.needsUpdate = true; if (exMesh.instanceColor) exMesh.instanceColor.needsUpdate = true;
}
function plotSeries(gapS, vS, lg, hi2) {
  plot.clearRect(0, 0, 300, 90);
  const lo = lg ? -4 : 0, hi = lg ? 0.3 : (hi2 || 0.7), Y = x => 84 - Math.min(1, Math.max(0, ((lg ? Math.log10(Math.max(x, 1e-6)) : x) - lo) / (hi - lo))) * 74;
  plot.strokeStyle = '#d98f3a'; plot.beginPath(); gapS.forEach((p, i) => { const x = 8 + p[0] * 284; i ? plot.lineTo(x, Y(p[1])) : plot.moveTo(x, Y(p[1])); }); plot.stroke();
  plot.strokeStyle = '#2f5d8a'; plot.beginPath(); let st = false; vS.forEach((v, i) => { if (v === null) return; const x = 8 + gapS[i][0] * 284, y = 46 - v * 36; st ? plot.lineTo(x, y) : plot.moveTo(x, y); st = true; }); plot.stroke();
  plot.fillStyle = '#1f2a36'; plot.font = '9px sans-serif'; plot.fillText((lg ? 'log10 gap/cone (orange)' : 'gap/cone (orange)') + ', measured V (blue)', 8, 9);
}
window.__t = { run(kind, T) { const Sx = kind === 'cell' ? cellInit() : socInit(), out = []; hist = [];
  for (let i = 0; i * 0.05 < T; i++) { (kind === 'cell' ? cellStep : socStep)(Sx, 0.05);
    if (i % 100 === 0) { const st = kind === 'cell' ? Sx.C.filter(c => c.vac < 0).map(c => ({ th: c.th, ph: c.ph, rho: 1 - c.ph + sig(c.y) * c.ph })) : Sx.E.map(e => ({ th: e.th, ph: e.ph, rho: 1 - e.ph + sig(e.y) * e.ph })), gp = +(envelope(st) / CONE).toFixed(3);
      out.push(kind === 'cell' ? [Sx.t | 0, ...[0, 1, 2].map(s => Sx.C.filter(c => c.vac < 0 && c.st === s).length), Sx.C.filter(c => c.vac >= 0).length, gp] : [Sx.t | 0, Sx.E.length, Sx.A, +Sx.I.toFixed(2), +Sx.F.toFixed(2), Sx.col, gp]); } }
  hist = []; return out; } };
window.__chk = { csWinRoot, csRoot, csCfg, csState, CH_ENT, chF, chPt, churchInit, getCH: () => CH, caseText: () => { caseFrame(0); return CS_TXT; }, choices: VC, renderChoices, refreshCells };
stage.exportHeader = () => { const f = HDRF && isCase(mode) ? HDRF : DEFH, rest = ['Obelisk export', 'tab: ' + modes[mode].tab, 'A: A_[Will fixes] (placeholder; A and any A-prime are yours to fix)', 'angles run clockwise seen from above (+x to +z): application choice', 'legend:'].concat(document.getElementById('legend').innerText.split('\n').map(l => '  ' + l), ['reading at export time:'], read.textContent.split('\n')).map(l => '# ' + l).join('\n'); return hdrLine(f) + '\n' + rest + '\n'; };
stage.exportExtras = () => Object.assign({}, HDRF && isCase(mode) ? HDRF : DEFH, { angles: 'clockwise seen from above (+x to +z): application choice', tab: modes[mode].tab });
export const viewer = {
  cases: () => TABGROUPS.flatMap(([,keys]) => keys.flatMap(k => BRS[k] ? BRS[k].o.map(([b])=>k+':'+b) : [k])),
  windows: key => csCfg(key).N,
  key: () => csKey(mode),
  window: () => Math.round(CSA.dm),
  select: key => { if(!viewer.cases().includes(key))throw new Error('Unknown scenario'); const [k,b]=key.split(':');if(b)BRS[k].cur=b;setMode(k);CSA.playing=false;CSC.pb.textContent='Play';caseFrame(0);workbench?.applyLayers(); },
  seek: m => { if(!Number.isInteger(m)||m<1||m>CSA.cfg.N)throw new Error('Invalid window');CSA.playing=false;CSA.dm=CSA.target=m;CSC.pb.textContent='Play';caseFrame(0);workbench?.applyLayers(); },
  expressions: () => CSA.cfg.mem(Math.round(CSA.dm)).map(s=>({id:s.e.id,type:s.e.type,group:s.e.g,height:s.ph,theta:s.th,departure:s.f*s.ph,unit_position:CSA.cfg.upos(s),provenance:'synthetic scenario; application-selected placement'})),
  config: csCfg,
  state: csState,
  scene: (key,m) => csWinRoot(csState(key),m),
  csv: key => csCsv(csState(key)),
  readings: key => csJson(csState(key)),
  zip: key => csZip(csState(key),()=>{}),
  zipWindow: (key,m) => {if(!Number.isInteger(m)||m<1||m>csCfg(key).N)throw new Error('Invalid window');return csZip(csState(key),()=>{},[m]);},
  regressMissingL2: () => {const c=csCfg('church'),f=c.L2[0];try{c.L2[0]=()=>null;delete CSS.church;const q=csState('church').rows[2].gs[0];return {v:q.V,status:q.status};}finally{c.L2[0]=f;delete CSS.church;}},
  save: () => workbench.save(),load: value => workbench.load(value),inspect: i => workbench.inspect(i)
};
stage.exportScene = () => csWinRoot(CSA,Math.round(CSA.dm));
stage.exportHeader = scene => Object.entries(scene.userData).map(([k,v])=>'# '+k+': '+v).join('\n')+'\n';
setMode('church');
workbench=mountWorkbench(viewer,THREE,stage,g);
viewer.seek(1);
frame();
