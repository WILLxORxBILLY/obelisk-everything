// Core math for the one-qubit emulator. Plain functions on Bloch vectors [x, y, z].
// The same text is inlined into the page; node tests import this file.

export const PHI = (1 + Math.sqrt(5)) / 2;
export const Q = 1 / PHI;                              // golden contraction
export const GOLDEN_ANGLE = (2 * Math.PI) / (PHI * PHI); // 137.5 degrees

// t-th symbol (t = 1, 2, ...) of the Fibonacci word 0100101001001...
export function fibSymbol(t) {
  return 2 + Math.floor(t * PHI) - Math.floor((t + 1) * PHI);
}

// The Fibonacci word built the slow way, W(j+1) = W(j) W(j-1), W0 = "1", W1 = "0".
export function fibWordByConcat(minLength) {
  let a = "1", b = "0";
  while (b.length < minLength) { const c = b + a; a = b; b = c; }
  return b;
}

export const FIB = [1, 1, 2, 3, 5, 8, 13, 21, 34, 55, 89, 144, 233, 377, 610, 987];

// Small seeded generator, so the coin-flip order repeats exactly for a given seed.
export function mulberry32(seed) {
  let a = seed >>> 0;
  return function () {
    a = (a + 0x6d2b79f5) >>> 0;
    let t = a;
    t = Math.imul(t ^ (t >>> 15), t | 1);
    t ^= t + Math.imul(t ^ (t >>> 7), t | 61);
    return ((t ^ (t >>> 14)) >>> 0) / 4294967296;
  };
}

// Symbol source for an order. kind: "fib" | "closed" | "coin".
// period: for "closed", repeat the first `period` symbols of the Fibonacci word.
export function makeOrder(kind, period, seed) {
  if (kind === "fib") return (t) => fibSymbol(t);
  if (kind === "closed") return (t) => fibSymbol(((t - 1) % period) + 1);
  const rnd = mulberry32(seed);
  const cache = [];
  return (t) => { while (cache.length < t) cache.push(rnd() < 0.5 ? 0 : 1); return cache[t - 1]; };
}

export function axis(tiltDeg, azimDeg) {
  const t = (tiltDeg * Math.PI) / 180, a = (azimDeg * Math.PI) / 180;
  return [Math.sin(t) * Math.cos(a), Math.sin(t) * Math.sin(a), Math.cos(t)];
}

// Rotate v about unit axis n by angle a (radians). Rodrigues' formula.
export function rotate(v, n, a) {
  const c = Math.cos(a), s = Math.sin(a);
  const d = n[0] * v[0] + n[1] * v[1] + n[2] * v[2];
  return [
    v[0] * c + (n[1] * v[2] - n[2] * v[1]) * s + n[0] * d * (1 - c),
    v[1] * c + (n[2] * v[0] - n[0] * v[2]) * s + n[1] * d * (1 - c),
    v[2] * c + (n[0] * v[1] - n[1] * v[0]) * s + n[2] * d * (1 - c),
  ];
}

// The golden step: keep 1/phi of the vector and turn by the golden angle about z.
export function goldenStep(v) {
  const c = Math.cos(GOLDEN_ANGLE), s = Math.sin(GOLDEN_ANGLE);
  return [Q * (c * v[0] - s * v[1]), Q * (s * v[0] + c * v[1]), Q * v[2]];
}

export const len = (v) => Math.hypot(v[0], v[1], v[2]);

export function h2(p) {
  if (p <= 0 || p >= 1) return 0;
  return -(p * Math.log2(p) + (1 - p) * Math.log2(1 - p));
}

// Entropy in bits of the state with Bloch vector v (eigenvalues (1 +- |v|)/2).
export const entropyBits = (v) => h2((1 + Math.min(1, len(v))) / 2);

// Chart: Bloch vector -> cell (r, theta, h). r = |v|, h = 1 - z. z > 0 is the charted sheet.
export function toCell(v) {
  const r = len(v), D = v[2];
  return { r, theta: Math.atan2(v[1], v[0]), h: 1 - D, D, departure: r - Math.abs(D), charted: D > 0 };
}

export function fromCell(r, theta, h) {
  const D = 1 - h, t = Math.sqrt(Math.max(0, r * r - D * D));
  return [t * Math.cos(theta), t * Math.sin(theta), D];
}

// Running statistics of a path: mean vector and second-moment matrix.
export function makeStats() {
  return { n: 0, s: [0, 0, 0], m: [0, 0, 0, 0, 0, 0] }; // m: xx, yy, zz, xy, xz, yz
}
export function pushStats(st, v) {
  st.n++;
  st.s[0] += v[0]; st.s[1] += v[1]; st.s[2] += v[2];
  st.m[0] += v[0] * v[0]; st.m[1] += v[1] * v[1]; st.m[2] += v[2] * v[2];
  st.m[3] += v[0] * v[1]; st.m[4] += v[0] * v[2]; st.m[5] += v[1] * v[2];
}
export const meanVec = (st) => (st.n ? [st.s[0] / st.n, st.s[1] / st.n, st.s[2] / st.n] : [0, 0, 0]);
// Distance of the second moments from those of an even spread over the sphere (identity / 3).
export function spreadError(st) {
  if (!st.n) return 0;
  const a = st.m.map((x) => x / st.n);
  const d = [a[0] - 1 / 3, a[1] - 1 / 3, a[2] - 1 / 3, a[3], a[4], a[5]];
  return Math.sqrt(d[0] * d[0] + d[1] * d[1] + d[2] * d[2] + 2 * (d[3] * d[3] + d[4] * d[4] + d[5] * d[5]));
}

// Trace distance between the two-copy record of the path and an even spread over the sphere.
// For a qubit this is half the sum of |eigenvalues| of the 3x3 Hermitian matrix
//   (1/2) [ -(M - I/3) + i [mean]_x ],   M = second moments, [m]_x w = m x w.
export function unevenness(st) {
  if (!st.n) return 0;
  const n = st.n, m = [st.s[0] / n, st.s[1] / n, st.s[2] / n];
  const a = st.m.map((x) => x / n);
  // real symmetric part S = -(M - I/3)/2, imaginary antisymmetric part A = [m]_x / 2
  const S = [[-(a[0] - 1 / 3) / 2, -a[3] / 2, -a[4] / 2], [-a[3] / 2, -(a[1] - 1 / 3) / 2, -a[5] / 2], [-a[4] / 2, -a[5] / 2, -(a[2] - 1 / 3) / 2]];
  const A = [[0, -m[2] / 2, m[1] / 2], [m[2] / 2, 0, -m[0] / 2], [-m[1] / 2, m[0] / 2, 0]];
  // H = S + iA is Hermitian and traceless. p = tr(H^2)/2 ; q = det(H), both real.
  let trH2 = 0;
  for (let i = 0; i < 3; i++) for (let j = 0; j < 3; j++) trH2 += S[i][j] * S[i][j] + A[i][j] * A[i][j];
  const detS = S[0][0] * (S[1][1] * S[2][2] - S[1][2] * S[2][1]) - S[0][1] * (S[1][0] * S[2][2] - S[1][2] * S[2][0]) + S[0][2] * (S[1][0] * S[2][1] - S[1][1] * S[2][0]);
  // det(S + iA) for symmetric S and antisymmetric A = det S - a^T S a, with a the axial vector of A.
  const ax = [m[0] / 2, m[1] / 2, m[2] / 2];
  let aSa = 0;
  for (let i = 0; i < 3; i++) for (let j = 0; j < 3; j++) aSa += ax[i] * S[i][j] * ax[j];
  const q = detS - aSa, p = trH2 / 2;
  if (p < 1e-300) return 0;
  const k = Math.sqrt(p / 3);
  let c = q / (2 * k * k * k);
  c = Math.max(-1, Math.min(1, c));
  const th = Math.acos(c) / 3;
  let sum = 0;
  for (let j = 0; j < 3; j++) sum += Math.abs(2 * k * Math.cos(th - (2 * Math.PI * j) / 3));
  return sum / 2;
}
