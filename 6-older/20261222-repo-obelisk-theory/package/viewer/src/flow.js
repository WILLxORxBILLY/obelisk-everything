// The three drawings (tent, sector, sweep) and the flow, for the viewer (tracker #21).
// A port of ../src/obelisk/regions.py and ../src/obelisk/flow.py; tests/flow.test.mjs checks
// parity with them. No Three.js here, so node tests can import it.
//
// THE LAW OF MOTION IS A DECLARED SYNTHETIC LAW FOR TEST WORLDS ONLY: steepest shrinking of the
// drawn region (archive/records/runs/20261023-where-cells-go, #20), adopted only as that (Will, W-030,
// 2026-10-24); it is not a claim about real systems. LAW_STATUS is obelisk.flow.LAW_STATUS
// verbatim (tracker #34; package/tests/test_flow.py checks it). Nothing here selects a drawing rule (D6 / #8 open): the tent is the
// default selection for testing (Will, 2026-10-23: "Run the tests with tent as default"),
// and every view reports all three drawings.
//
// A point here is {x, y, h} (h = height); a cell outside the cone has hypot(x, y) > 1 - h.

import { sectorGap } from './cells.js';

const TAU = 2 * Math.PI, SQRT2 = Math.SQRT2;
export const DRAWINGS = ['tent', 'sector', 'sweep'];
export const DEFAULT_DRAWING = 'tent';
export const LAW_STATUS = 'a declared synthetic law for test worlds only (Will, W-030, 2026-10-24); not a claim about real systems; the speed law and whether activation enters are unmade choices; activation off by default';
export const SPEED_LAWS = ['gradient', 'gradient_x_departure']; // 'gradient' is the default for testing, not a selection (an unmade choice, W-030)
// Activation does not enter the law unless opts.activation === 'speed_factor', a declared choice Will has not made (W-030: off unless Will says otherwise).
export const ACTIVATION_MODES = ['ignored', 'speed_factor'];
export const H_MAX = 0.999, LAND_TOL = 1e-9;

const rOf = p => Math.hypot(p.x, p.y);
export const departureOf = p => rOf(p) - (1 - p.h);

// ---- one-cell closed forms (#17 F5) ----
const E = R => Math.sqrt(R * R - 1) - Math.acos(1 / R);
function tentSolidAngle(R) { return R <= 1 ? 0 : SQRT2 * Math.acos(1 / R) + 2 * Math.asin(Math.sqrt(1 + R * R) / (SQRT2 * R)) - Math.PI; }
export function gapOneCell(r, h, drawing) {
  const t = 1 - h; if (r <= t) return 0; const R = r / t;
  if (drawing === 'tent') return t * E(R) / 3;
  if (drawing === 'sweep') return t * E(R) * (3 - 3 * t + t * t) / 3;
  const s = Math.hypot(r, t);
  if (s <= SQRT2) return s ** 3 * tentSolidAngle(R) / 3;
  return sectorGap([{ height: h, azimuth: 0, departure: r - t }]).gap;
}

// ---- membership (for covered cells) ----
function golden(g, hi) {
  const k = (Math.sqrt(5) - 1) / 2; let lo = 0, a = hi - k * hi, b = k * hi, ga = g(a), gb = g(b);
  for (let i = 0; i < 90; i++) { if (ga < gb) { lo = a; a = b; ga = gb; b = lo + k * (hi - lo); gb = g(b); } else { hi = b; b = a; gb = ga; a = hi - k * (hi - lo); ga = g(a); } }
  return Math.max(ga, gb, g(0), g(hi));
}
function inCone(q) { return q.h >= 0 && q.h <= 1 && rOf(q) <= 1 - q.h + 1e-12; }
export function inRegion(q, p, drawing, tol = 1e-10) {
  if (!(q.h >= 0 && q.h <= 1)) return false; if (inCone(q)) return true;
  if (drawing === 'sector') {
    const s = Math.hypot(rOf(p), 1 - p.h), vq = Math.hypot(rOf(q), 1 - q.h); if (vq > s * (1 + 1e-12)) return false;
    const tanG = rOf(q) / (1 - q.h); if (!(1 - q.h > 0)) return false; if (tanG <= 1) return true;
    const R = rOf(p) / (1 - p.h), phi = R > 1 ? Math.acos(1 / R) : 0, d0 = Math.abs(Math.atan2(q.y, q.x) - Math.atan2(p.y, p.x)) % TAU, d = d0 > Math.PI ? TAU - d0 : d0;
    if (d >= phi) return false; return tanG <= (1 / Math.cos(phi - d)) * (1 + 1e-12);
  }
  let muMax = 1;
  if (drawing === 'tent') { if (p.h > 0) muMax = Math.min(muMax, q.h / p.h); if (p.h < 1) muMax = Math.min(muMax, (1 - q.h) / (1 - p.h)); if (muMax < 0) return false; }
  return golden(mu => (1 - q.h) - mu * (1 - p.h) - Math.hypot(q.x - mu * p.x, q.y - mu * p.y), muMax) >= -tol;
}
export function essential(points, drawing) {
  const keep = [];
  points.forEach((p, i) => {
    if (rOf(p) <= 1 - p.h) return;
    // mutual coverage (identical or near-identical cells): keep exactly one, the first
    const covered = points.some((o, j) => i !== j && inRegion(p, o, drawing) && !(j > i && inRegion(o, p, drawing)));
    if (!covered) keep.push(p);
  });
  return keep;
}
export function wedgeHalfWidth(p) { const t = 1 - p.h, r = rOf(p); return r <= t ? 0 : Math.acos(t / r); }
export function components(points, margin = 0) {
  const n = points.length, parent = [...Array(n).keys()], find = i => { while (parent[i] !== i) { parent[i] = parent[parent[i]]; i = parent[i]; } return i; };
  const half = points.map(p => wedgeHalfWidth(p) + margin), az = points.map(p => Math.atan2(p.y, p.x));
  for (let i = 0; i < n; i++) for (let j = i + 1; j < n; j++) { const d = Math.abs(((az[i] - az[j] + Math.PI) % TAU + TAU) % TAU - Math.PI); if (d < half[i] + half[j]) parent[find(i)] = find(j); }
  const g = new Map(); for (let i = 0; i < n; i++) { const k = find(i); if (!g.has(k)) g.set(k, []); g.get(k).push(i); }
  return [...g.values()];
}

// ---- sections: hull of disc(0, a) and disc(c, b), integrated in closed form per branch ----
function section(a, cx, cy, b) {
  const d = Math.hypot(cx, cy), phi = Math.atan2(cy, cx), beta = Math.acos(Math.max(-1, Math.min(1, (a - b) / d)));
  const ux = cx / d, uy = cy / d, segs = [], cuts = [phi - beta, phi + beta];
  for (const sg of [1, -1]) {
    const cb = Math.cos(beta), sb = sg * Math.sin(beta), nx = ux * cb - uy * sb, ny = ux * sb + uy * cb;
    const p1 = [a * nx, a * ny], p2 = [cx + b * nx, cy + b * ny];
    segs.push({ p1, e: [p2[0] - p1[0], p2[1] - p1[1]], phiN: Math.atan2(ny, nx) }); cuts.push(Math.atan2(p2[1], p2[0]));
  }
  return { a, b, cx, cy, d, beta, lo: phi - beta, segs, cuts };
}
const inWindow = (s, th) => (((th - s.lo) % TAU) + TAU) % TAU < 2 * s.beta;
function rhoBranch(s, ux, uy) {
  let best = s.a, br = 0; const cu = s.cx * ux + s.cy * uy, disc = s.b * s.b - (s.d * s.d - cu * cu);
  if (disc >= 0) { const far = cu + Math.sqrt(disc); if (far > best) { best = far; br = 1; } }
  s.segs.forEach((g, k) => { const cr = ux * g.e[1] - uy * g.e[0]; if (cr === 0) return; const t = -(ux * g.p1[1] - uy * g.p1[0]) / cr; if (t >= -1e-12 && t <= 1 + 1e-12) { const rho = (g.p1[0] + t * g.e[0]) * ux + (g.p1[1] + t * g.e[1]) * uy; if (rho > best) { best = rho; br = 2 + k; } } });
  return [best, br];
}
function excessIntegral(s, br, lo, hi) {
  const a = s.a; if (br === 0) return 0;
  if (br >= 2) { const f = s.segs[br - 2].phiN; return 0.5 * a * a * ((Math.tan(hi - f) - Math.tan(lo - f)) - (hi - lo)); }
  const psi = th => { const ux = Math.cos(th), uy = Math.sin(th), r = rhoBranch(s, ux, uy)[0]; return Math.atan2(r * uy - s.cy, r * ux - s.cx); };
  const p0 = psi(lo), dp = ((psi(hi) - p0 + Math.PI) % TAU + TAU) % TAU - Math.PI, p1 = p0 + dp;
  const prim = p => 0.5 * (s.b * s.b * p + s.b * (s.cx * Math.sin(p) - s.cy * Math.cos(p)));
  return prim(p1) - prim(p0) - 0.5 * a * a * (hi - lo);
}
function winner(secs, th) {
  const ux = Math.cos(th), uy = Math.sin(th); let best = secs[0].a, who = [-1, 0];
  secs.forEach((s, k) => { if (!inWindow(s, th)) return; const [r, br] = rhoBranch(s, ux, uy); if (br && r > best) { best = r; who = [k, br]; } });
  return who;
}
const same = (u, v) => u[0] === v[0] && u[1] === v[1];
function piece(secs, lo, hi, probes, depth) {
  const ts = Array.from({ length: probes }, (_, j) => lo + (hi - lo) * (j + 0.5) / probes), ws = ts.map(t => winner(secs, t)), first = ws[0];
  if (ws.every(w => same(w, first)) || depth <= 0 || hi - lo < 1e-13) return first[0] < 0 ? 0 : excessIntegral(secs[first[0]], first[1], lo, hi);
  const j = ws.findIndex(w => !same(w, first)); let a = ts[j - 1], b = ts[j];
  for (let i = 0; i < 64; i++) { const m = 0.5 * (a + b); if (same(winner(secs, m), first)) a = m; else b = m; }
  const cut = 0.5 * (a + b); return piece(secs, lo, cut, probes, depth - 1) + piece(secs, cut, hi, probes, depth - 1);
}
function muMax(p, z, drawing) { let mu = Math.min(1, (1 - z) / (1 - p.h)); if (drawing === 'tent' && p.h > 0) mu = Math.min(mu, z / p.h); return Math.max(0, mu); }
export function sectionsAt(points, z, drawing) {
  const a = 1 - z, out = [];
  for (const p of points) { const mu = muMax(p, z, drawing); if (mu <= 0) continue; const cx = mu * p.x, cy = mu * p.y, b = a - mu * (1 - p.h); if (Math.hypot(cx, cy) + b <= a * (1 + 1e-15) || b < -1e-15) continue; out.push(section(a, cx, cy, Math.max(0, b))); }
  return out;
}
export function sliceExcess(secs, probes = 32) {
  if (!secs.length) return 0;
  const cuts = [...new Set([0, ...secs.flatMap(s => s.cuts.map(c => ((c % TAU) + TAU) % TAU))])].sort((a, b) => a - b); cuts.push(TAU);
  let total = 0;
  for (let k = 0; k + 1 < cuts.length; k++) { const lo = cuts[k], hi = cuts[k + 1]; if (hi - lo <= 1e-15) continue; const mid = 0.5 * (lo + hi); if (!secs.some(s => inWindow(s, mid))) continue; total += piece(secs, lo, hi, probes, 40); }
  return total;
}
// Radial extent of a drawing's section at height z in direction phi (for meshes): max over cells, at least the cone's.
export function sectionRadius(points, phi, z, drawing) {
  const ux = Math.cos(phi), uy = Math.sin(phi); let best = 1 - z;
  for (const s of sectionsAt(points, z, drawing)) if (inWindow(s, phi)) best = Math.max(best, rhoBranch(s, ux, uy)[0]);
  return best;
}
function gaussLegendre(n) {
  const out = [];
  for (let i = 1; i <= n; i++) { let x = Math.cos(Math.PI * (i - 0.25) / (n + 0.5)), dp = 1; for (let it = 0; it < 100; it++) { let p0 = 1, p1 = x; for (let k = 2; k <= n; k++) { const p2 = ((2 * k - 1) * x * p1 - (k - 1) * p0) / k; p0 = p1; p1 = p2; } dp = n * (x * p1 - p0) / (x * x - 1); const st = p1 / dp; x -= st; if (Math.abs(st) < 1e-16) break; } out.push([x, 2 / ((1 - x * x) * dp * dp)]); }
  return out;
}
const GL8 = gaussLegendre(8);
export function sectionGap(points, drawing, zSub = 6, probes = 32) {
  const cells = essential(points, drawing); if (!cells.length) return 0;
  const cuts = [...new Set([0, 1, ...cells.map(p => p.h).filter(h => h > 0 && h < 1)])].sort((a, b) => a - b);
  let total = 0;
  for (let k = 0; k + 1 < cuts.length; k++) { const lo = cuts[k], hi = cuts[k + 1], h = (hi - lo) / zSub; for (let j = 0; j < zSub; j++) { const m = lo + (j + 0.5) * h, half = 0.5 * h; for (const [x, w] of GL8) total += half * w * sliceExcess(sectionsAt(cells, m + half * x, drawing), probes); } }
  return Math.max(0, total);
}
const toCell = p => ({ height: p.h, azimuth: Math.atan2(p.y, p.x), departure: Math.max(0, departureOf(p)) });
export function drawingGap(points, drawing = DEFAULT_DRAWING) {
  const cells = essential(points, drawing); let total = 0;
  for (const g of components(cells)) {
    if (g.length === 1) { const p = cells[g[0]]; total += gapOneCell(rOf(p), p.h, drawing); }
    else total += drawing === 'sector' ? sectorGap(g.map(i => toCell(cells[i]))).gap : sectionGap(g.map(i => cells[i]), drawing);
  }
  return total;
}

// ---- the flow (LAW_STATUS) ----
function ontoDomain(x, y, h) { h = Math.min(H_MAX, Math.max(0, h)); const r = Math.hypot(x, y); if (r < 1 - h) { if (r === 0) return [1 - h, 0, h]; const f = (1 - h) / r; x *= f; y *= f; } return [x, y, h]; }
function groupOf(points, i) { for (const g of components(points)) if (g.includes(i)) return g; return [i]; }
export function gradient(points, drawing, which) {
  const out = points.map(() => [0, 0, 0]);
  for (const i of which ?? points.keys()) {
    const c = points[i], base = groupOf(points, i);
    const single = essential(base.map(k => points[k]), drawing).length <= 1, step = single ? 1e-6 : 1e-4;
    if (base.length === 1 && rOf(c) > 0) {
      const r = rOf(c), h = c.h, hHi = Math.min(H_MAX, h + step), hLo = Math.max(0, h - step), rLo = Math.max(r - step, 1 - h);
      const gr = (gapOneCell(r + step, h, drawing) - gapOneCell(rLo, h, drawing)) / (r + step - rLo);
      const gh = hHi > hLo ? (gapOneCell(Math.max(r, 1 - hHi), hHi, drawing) - gapOneCell(r, hLo, drawing)) / (hHi - hLo) : 0;
      out[i] = [gr * c.x / r, gr * c.y / r, gh]; continue;
    }
    const g = [];
    for (let k = 0; k < 3; k++) {
      const ends = [1, -1].map(sg => { const xs = [c.x, c.y, c.h]; xs[k] += sg * step; const [x, y, h] = ontoDomain(...xs); return [[x, y, h], points.map((p, j) => j === i ? { x, y, h } : p)]; });
      const span = ends[0][0][k] - ends[1][0][k]; if (span <= 0) { g.push(0); continue; }
      const local = [...new Set([...groupOf(ends[0][1], i), ...groupOf(ends[1][1], i)])].sort((a, b) => a - b);
      g.push((drawingGap(local.map(j => ends[0][1][j]), drawing) - drawingGap(local.map(j => ends[1][1][j]), drawing)) / span);
    }
    out[i] = g;
  }
  return out;
}
export function velocity(cells, opts) {
  const useAct = opts.activation === 'speed_factor';
  const moving = cells.map((c, i) => (!c.landed && (!useAct || c.activation > 0)) ? i : -1).filter(i => i >= 0);
  const grads = gradient(cells, opts.drawing, moving), out = cells.map(() => [0, 0, 0]);
  for (const i of moving) { const c = cells[i], sp = (useAct ? c.activation : 1) * (opts.speedLaw === 'gradient_x_departure' ? Math.max(0, departureOf(c)) : 1); let [vx, vy, vh] = grads[i].map(g => -sp * g); if (c.h <= 0 && vh < 0) vh = 0; if (c.h >= H_MAX && vh > 0) vh = 0; out[i] = [vx, vy, vh]; }
  return out;
}
// Integrate the declared synthetic law. cells: [{label, x, y, h, activation}]. Returns per-label paths [[t, x, y, h, d], ...].
export function run(start, opts = {}) {
  const o = { drawing: DEFAULT_DRAWING, speedLaw: 'gradient', activation: 'ignored', maxStep: 0.005, surfaceFraction: 0.1, maxTime: Infinity, maxSteps: 20000, ...opts };
  let cells = start.map(c => ({ activation: 1, ...c, landed: departureOf(c) <= LAND_TOL }));
  const paths = Object.fromEntries(cells.map(c => [c.label, [[0, c.x, c.y, c.h, departureOf(c)]]])), landed = Object.fromEntries(cells.map(c => [c.label, c.landed ? 0 : null]));
  const advance = (cs, v, dt) => cs.map((c, i) => (c.landed || (v[i][0] === 0 && v[i][1] === 0 && v[i][2] === 0)) ? { ...c } : { ...c, x: c.x + dt * v[i][0], y: c.y + dt * v[i][1], h: Math.min(H_MAX, Math.max(0, c.h + dt * v[i][2])) });
  let time = 0, steps = 0, status = 'steps';
  while (steps < o.maxSteps) {
    const v0 = velocity(cells, o); let dt = Infinity;
    cells.forEach((c, i) => { const sp = Math.hypot(...v0[i]); if (c.landed || sp === 0) return; dt = Math.min(dt, Math.min(o.maxStep, Math.max(o.surfaceFraction * departureOf(c), LAND_TOL)) / sp); });
    if (!Number.isFinite(dt)) { const act = cells.filter(c => o.activation !== 'speed_factor' || c.activation > 0); status = act.length && act.every(c => c.landed) ? 'landed' : 'still'; break; }
    if (time + dt > o.maxTime) { dt = o.maxTime - time; if (dt <= 0) { status = 'time'; break; } }
    const mid = advance(cells, v0, 0.5 * dt), v1 = mid.some((m, i) => departureOf(m) <= 0 && !cells[i].landed) ? v0 : velocity(mid, o);
    const next = advance(cells, v1, dt); steps++;
    next.forEach((n, k) => { const c = cells[k]; if (c.landed || departureOf(n) > LAND_TOL) return; const d0 = departureOf(c), d1 = departureOf(n), f = d0 - d1 <= 0 ? 1 : Math.min(1, Math.max(0, d0 / (d0 - d1))); let [x, y, h] = ontoDomain(c.x + f * (n.x - c.x), c.y + f * (n.y - c.y), c.h + f * (n.h - c.h)); const r = Math.hypot(x, y); if (r > 0) { x *= (1 - h) / r; y *= (1 - h) / r; } next[k] = { ...n, x, y, h, landed: true, landedAt: time + f * dt }; landed[c.label] = time + f * dt; });
    cells = next; time += dt;
    for (const c of cells) { const last = paths[c.label][paths[c.label].length - 1]; if (c.landed && last[1] === c.x && last[2] === c.y && last[3] === c.h) continue; paths[c.label].push([c.landed && c.landedAt > last[0] ? c.landedAt : time, c.x, c.y, c.h, Math.max(0, departureOf(c))]); }
    if (time >= o.maxTime) { status = 'time'; break; }
  }
  return { paths, landed, time, steps, status, lawStatus: LAW_STATUS, drawing: o.drawing, speedLaw: o.speedLaw, activation: o.activation };
}
export function oneCellLanding(r, h, opts = {}) {
  const out = run([{ label: 'x', x: r, y: 0, h }], opts), p = out.paths.x, e = p[p.length - 1];
  return { status: out.landed.x !== null ? 'landed' : out.status, r: Math.hypot(e[1], e[2]), height: e[3], time: out.landed.x ?? out.time, path: p };
}
