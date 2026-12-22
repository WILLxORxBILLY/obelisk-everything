import * as C from "./core.mjs";
// check the closed formula for det against a brute-force complex determinant, and the single-rotation floor
{
  const st = C.makeStats(); let v = [0.3, -0.5, Math.sqrt(1 - 0.09 - 0.25)];
  const n = C.axis(40, 20);
  for (let t = 0; t < 200000; t++) { C.pushStats(st, v); v = C.rotate(v, n, 1.234567); }
  const c = 0.3 * n[0] - 0.5 * n[1] + Math.sqrt(0.66) * n[2];
  const a = c * c - 1 / 3;
  const exact = 0.5 * (0.5 * Math.abs(a) + Math.abs(a / 4 + c / 2) + Math.abs(a / 4 - c / 2));
  console.log("single fixed rotation: measured", C.unevenness(st).toFixed(6), "closed form", exact.toFixed(6), "paper floor B(2) =", (1 / 3 - 1 / Math.sqrt(12)).toFixed(6));
}
function run(kind, T, o) {
  const nA = C.axis(o.tiltA ?? 90, 0), nB = C.axis(o.tiltB ?? 0, 0);
  const sym = C.makeOrder(kind, o.period ?? 2, o.seed ?? 7);
  let v = (o.start ?? [0, 0, 1]).slice();
  const st = C.makeStats(); const out = [];
  let next = 100;
  for (let t = 1; t <= T; t++) {
    C.pushStats(st, v);
    v = sym(t) === 0 ? C.rotate(v, nA, o.angA) : C.rotate(v, nB, o.angB);
    if (t === next) { out.push(C.unevenness(st)); next *= 10; }
  }
  return out;
}
const f = (a) => a.map((x) => x.toExponential(1)).join("  ");
const P = Math.PI;
const setups = {
  "paper i   (0.13pi,0.39pi)": { angA: 2 * 0.13 * P, angB: 2 * 0.39 * P },
  "paper ii  (0.26pi,0.39pi)": { angA: 2 * 0.26 * P, angB: 2 * 0.39 * P },
  "paper iii (0.39pi,0.39pi)": { angA: 2 * 0.39 * P, angB: 2 * 0.39 * P },
  "mine 60deg 2.2/0.9": { tiltA: 0, tiltB: 60, angA: 2.2, angB: 0.9 },
  "mine 90deg 1.0/1.7": { tiltA: 0, tiltB: 90, angA: 1.0, angB: 1.7 },
};
const T = Number(process.argv[2] || 1e7);
console.log("columns: T = 1e2, 1e3, ... up to", T.toExponential(0));
for (const [name, o] of Object.entries(setups)) {
  console.log("\n" + name);
  console.log("  fibonacci  ", f(run("fib", T, o)));
  console.log("  coin flips ", f(run("coin", T, o)));
  for (const p of [1, 2, 3, 5, 8, 13, 21, 34, 55, 89, 144, 233]) console.log("  closed " + String(p).padStart(3) + " ", f(run("closed", Math.min(T, 1e6), { ...o, period: p })));
}
