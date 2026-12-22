// Cells (theory/changes/TC-020, Will 2026-10-22) for the viewer: conversions, the sector
// and shadow gaps, the interior share, one-cell closed forms and route bookkeeping.
// No Three.js here, so node tests can import it. A port of ../src/obelisk/polar.py and
// ../src/obelisk/cells.py; tests/cells.test.mjs checks parity with them.
//
// A cell: {label, height in [0,1), azimuth (rad), departure >= 0, activation in [0,1]}.
// Polar view at A: tilt alpha with tan(alpha) = r/(1-h), r = (1-h)+d; distance s = hypot(r, 1-h).
// Activation is a supplied degree. It colours a point; it never moves it and it is never
// aggregated to L2 here (D5 open). Whether a cell at activation 0 is present is open (D13):
// `present` makes the viewer's 0.04 gate an explicit, switchable choice.
// Nothing here selects a drawing rule (D6 open); the hull is not an L3 candidate (D16) and is
// not computed by the viewer.

const TAU = 2 * Math.PI, Q = Math.PI / 4, SQRT2 = Math.SQRT2;
export const GATE_THRESHOLD = 0.04;
export const SECTOR_CLOSED_FORM_MAX = SQRT2;

export function wrap(a) { let v = a % TAU; if (v < 0) v += TAU; return v; }
export function azDiff(a, b) { const v = wrap(b - a); return v > Math.PI ? v - TAU : v; }

export function polarOf(c) {
  const depth = 1 - c.height, r = depth + c.departure;
  return { tilt: Math.atan2(r, depth), azimuth: c.azimuth, distance: Math.hypot(r, depth), tanTilt: depth > 0 ? r / depth : Infinity, r, depth };
}
export function cellFromPolar(label, tilt, azimuth, distance, activation = 1) {
  if (!(tilt >= Q - 1e-15 && tilt < Math.PI / 2)) throw new Error('tilt must lie in [45, 90) degrees');
  if (!(distance > 0)) throw new Error('distance from A must be positive');
  const depth = distance * Math.cos(tilt); if (depth > 1 + 1e-15) throw new Error('below the base plane');
  const r = distance * Math.sin(tilt);
  return { label, height: Math.max(0, 1 - depth), azimuth: wrap(azimuth), departure: Math.max(0, r - depth), activation };
}
export function checkCell(c) {
  if (!(c.height >= 0 && c.height < 1)) throw new Error('cell height must lie in [0, 1) (TC-020)');
  if (!(c.departure >= 0)) throw new Error('cell departure must be >= 0 (TC-020)');
  return c;
}
// The viewer's case engine stores members as {th, ph, rho}: azimuth, height, axis distance.
export function fromMember(s, label) { return { label: label ?? s.e?.id, height: s.ph, azimuth: s.th, departure: Math.max(0, s.rho - (1 - s.ph)), activation: s.a ?? 1 }; }
export function present(cells, gateOn, threshold = GATE_THRESHOLD) { return gateOn ? cells.filter(c => c.activation > threshold) : cells.slice(); }

// ---- quadrature: Gauss-Legendre nodes, composite between breakpoints ----
function gaussLegendre(n) {
  const out = [];
  for (let i = 1; i <= n; i++) {
    let x = Math.cos(Math.PI * (i - 0.25) / (n + 0.5)), dp = 1;
    for (let it = 0; it < 100; it++) {
      let p0 = 1, p1 = x; for (let k = 2; k <= n; k++) { const p2 = ((2 * k - 1) * x * p1 - (k - 1) * p0) / k; p0 = p1; p1 = p2; }
      dp = n * (x * p1 - p0) / (x * x - 1); const step = p1 / dp; x -= step; if (Math.abs(step) < 1e-16) break;
    }
    out.push([x, 2 / ((1 - x * x) * dp * dp)]);
  }
  return out;
}
const GL = gaussLegendre(8);
function azimuthIntegral(f, breakpoints, nSub) {
  const cuts = [...new Set(breakpoints.map(wrap).concat([0]))].sort((a, b) => a - b); cuts.push(TAU);
  let total = 0;
  for (let k = 0; k + 1 < cuts.length; k++) {
    const a = cuts[k], b = cuts[k + 1]; if (b - a <= 0) continue; const h = (b - a) / nSub;
    for (let j = 0; j < nSub; j++) { const mid = a + (j + 0.5) * h, half = 0.5 * h; for (const [x, w] of GL) total += half * w * f(mid + half * x); }
  }
  return total;
}
function rays(cells) {
  return cells.map(polarOf).filter(p => p.tanTilt > 1).map(p => ({ R: p.tanTilt, theta: p.azimuth, s: p.distance, phi: Number.isFinite(p.tanTilt) ? Math.acos(1 / p.tanTilt) : Math.PI / 2 }));
}
function absWrapped(d) { const v = Math.abs(d) % TAU; return v > Math.PI ? TAU - v : v; }
function fanTilt(ray, psi) { const d = absWrapped(psi - ray.theta); return d >= ray.phi ? null : Math.atan(1 / Math.cos(ray.phi - d)); }

// ---- sector rule (FINDINGS 11.2): exact tilt integral per azimuth ----
function tiltAntiderivative(s, g) {
  if (s <= 1) return -(s ** 3) * Math.cos(g) / 3;
  const gs = Math.acos(1 / s);
  if (g <= gs) return 1 / (6 * Math.cos(g) ** 2);
  return s * s / 6 + s ** 3 * (1 / s - Math.cos(g)) / 3;
}
function sectorDensity(rs, psi) {
  const reach = []; for (const r of rs) { const g = fanTilt(r, psi); if (g !== null && g > Q) reach.push([g, r.s]); }
  if (!reach.length) return 0; reach.sort((a, b) => b[0] - a[0]);
  let total = 0, sMax = 0;
  reach.forEach(([gHi, s], k) => { sMax = Math.max(sMax, s); const gLo = k + 1 < reach.length ? reach[k + 1][0] : Q; if (gHi > gLo) total += tiltAntiderivative(sMax, gHi) - tiltAntiderivative(sMax, gLo); });
  return total;
}
export function sectorGap(cells, nSub = 24) {
  const rs = rays(cells); if (!rs.length) return { gap: 0, error: 0 };
  const cuts = rs.flatMap(r => [r.theta, r.theta - r.phi, r.theta + r.phi]), f = psi => sectorDensity(rs, psi);
  for (const r of rs) if (r.s > SQRT2) { const delta = r.phi - Math.acos(Math.min(1, 1 / Math.sqrt(r.s * r.s - 1))); if (delta > 0 && delta < r.phi) cuts.push(r.theta - delta, r.theta + delta); } // curvature jump where the extent switches from base plane to ball
  const fine = azimuthIntegral(f, cuts, nSub), coarse = azimuthIntegral(f, cuts, Math.max(1, nSub >> 1));
  return { gap: fine, error: Math.abs(fine - coarse) };
}
// Radial extent of the sector space in the grid direction (phi, height): used to draw its mesh.
export function sectorRadius(cells, phi, h) {
  const t = 1 - h; let R = t;
  for (const r of rays(cells)) { const g = fanTilt(r, phi); if (g === null) continue; const cut = r.s * r.s - t * t; if (cut <= 0) continue; R = Math.max(R, Math.min(t * Math.tan(g), Math.sqrt(cut))); }
  return R;
}

// ---- interior share: cone directions opposed by some cell ----
export function interiorShare(cells, nSub = 24) {
  const rs = rays(cells); if (!rs.length) return { share: 0, error: 0 };
  const cuts = rs.flatMap(r => [r.theta + Math.PI, r.theta + Math.PI - r.phi, r.theta + Math.PI + r.phi]);
  const f = psi => { let T = Infinity; for (const r of rs) { const c = Math.cos(psi - r.theta); if (c < 0) T = Math.min(T, Number.isFinite(r.R) ? 1 / (r.R * -c) : 0); } return T < 1 ? 1 - T * T : 0; };
  const fine = azimuthIntegral(f, cuts, nSub) / TAU, coarse = azimuthIntegral(f, cuts, Math.max(1, nSub >> 1)) / TAU;
  return { share: fine, error: Math.abs(fine - coarse) };
}

// ---- shadow rule: union of conv({p} u C), slice-and-grid quadrature (as obelisk.drawing) ----
export function shadowGap(cells, nz = 96, nphi = 192, nmu = 48) {
  const pts = cells.map(c => { const r = 1 - c.height + c.departure; return [r * Math.cos(c.azimuth), r * Math.sin(c.azimuth), c.height]; });
  if (!pts.length) return 0;
  const dphi = TAU / nphi; let gap = 0;
  for (let iz = 0; iz < nz; iz++) {
    const z = (iz + 0.5) / nz, r0 = 1 - z;
    for (let ip = 0; ip < nphi; ip++) {
      const phi = (ip + 0.5) * dphi, ux = Math.cos(phi), uy = Math.sin(phi); let rho = r0;
      for (const [px, py, ph] of pts) {
        let lamMax = Math.min(1, (1 - z) / (1 - ph)); if (ph > 0) lamMax = Math.min(lamMax, z / ph); lamMax = Math.max(0, Math.min(1, lamMax));
        const cdu = ux * px + uy * py, perp2 = px * px + py * py - cdu * cdu;
        for (let k = 0; k < nmu; k++) { const mu = lamMax * k / (nmu - 1), rad = r0 - mu * (1 - ph); if (rad < 0) continue; const disc = rad * rad - mu * mu * perp2; if (disc < 0) continue; const e = mu * cdu + Math.sqrt(disc); if (e > rho) rho = e; }
      }
      gap += 0.5 * (rho * rho - r0 * r0) * dphi / nz;
    }
  }
  return Math.max(0, gap);
}

// ---- one-cell closed forms (references) ----
export function tentSolidAngle(R) { if (R <= 1) return 0; return SQRT2 * Math.acos(1 / R) + 2 * Math.asin(Math.sqrt(1 + R * R) / (SQRT2 * R)) - Math.PI; }
export function sectorGapOneCell(R, s) { if (!(s > 0 && s <= SECTOR_CLOSED_FORM_MAX)) return null; return s ** 3 / 3 * tentSolidAngle(R); }
export function shadowGapOneCell(h, R) { return (1 - h) * (Math.sqrt(Math.max(0, R * R - 1)) - Math.acos(Math.min(1, 1 / R))) / 3; }
export function interiorShareOneCell(R) { const a = 1 / R; return (Math.acos(a) - a * Math.sqrt(Math.max(0, 1 - a * a))) / Math.PI; }

// ---- route bookkeeping by label (names as theory/proofs/lean/Obelisk/Cells.lean) ----
export function routes(before, after, tol = 1e-9) {
  const A = new Map(before.map(c => [c.label, c])), B = new Map(after.map(c => [c.label, c])), out = {};
  for (const k of new Set([...A.keys(), ...B.keys()])) {
    const a = A.get(k), b = B.get(k);
    if (!a) { out[k] = { appeared: true }; continue; } if (!b) { out[k] = { ceased: true }; continue; }
    const pa = polarOf(a), pb = polarOf(b), dd = b.departure - a.departure, dt = pb.tanTilt - pa.tanTilt, da = azDiff(a.azimuth, b.azimuth), ds = pb.distance - pa.distance;
    out[k] = { drewOut: dd > tol, drewIn: dd < -tol, tiltRose: dt > tol, tiltFell: dt < -tol, turned: Math.abs(da) > tol, fartherFromA: ds > tol, nearerToA: ds < -tol, alongARay: Math.abs(dt) <= tol && Math.abs(da) <= tol && Math.abs(ds) > tol };
  }
  return out;
}
export function routeWords(r) {
  if (r.appeared) return 'appeared'; if (r.ceased) return 'ceased';
  const w = []; if (r.drewOut) w.push('drew out'); if (r.drewIn) w.push('drew in'); if (r.tiltRose) w.push('tilt rose'); if (r.tiltFell) w.push('tilt fell'); if (r.turned) w.push('turned'); if (r.alongARay) w.push('along its A-ray');
  return w.length ? w.join(', ') : 'held';
}

// ---- demo paths (FINDINGS 8 and 11.8) and the FINDINGS 5 move ----
export function pathA(n = 41) { const a = 70 * Math.PI / 180; return Array.from({ length: n }, (_, m) => [cellFromPolar('x', a, 0, 0.3 + 0.9 * m / (n - 1))]); }
export function pathB(n = 41) { return Array.from({ length: n }, (_, m) => [cellFromPolar('x', (50 + 35 * m / (n - 1)) * Math.PI / 180, 0, 0.9)]); }
export function moveP(n = 21) { return Array.from({ length: n }, (_, m) => { const t = m / (n - 1), r = 3 + (0.5 - 3) * t, h = 0.9 * t; return [{ label: 'x', height: h, azimuth: 0, departure: r - (1 - h), activation: 1 }]; }); }
