// node numerics.mjs  — checks before anything is shown.
import * as C from "./core.mjs";

const ok = (name, cond, detail = "") => console.log((cond ? "PASS " : "FAIL ") + name + (detail ? "  " + detail : ""));

// 1. Fibonacci word: closed form equals the concatenation rule; subword counts are n + 1.
const W = C.fibWordByConcat(5000);
let same = true;
for (let t = 1; t <= 5000; t++) if (String(C.fibSymbol(t)) !== W[t - 1]) { same = false; break; }
ok("closed form = concatenation for 5000 symbols", same, W.slice(0, 13));
for (const n of [1, 2, 3, 5, 8, 13]) {
  const seen = new Set();
  for (let i = 0; i + n <= W.length; i++) seen.add(W.slice(i, i + n));
  ok(`distinct pieces of length ${n} = ${n + 1}`, seen.size === n + 1, `found ${seen.size}; a coin-flip order has ${2 ** n}`);
}

// 2. Chart identities at a sample cell: purity, coherence, setpoints, equal arms.
{
  const r = 0.8, th = 0.7, h = 0.55, v = C.fromCell(r, th, h), D = 1 - h;
  ok("|v| = r", Math.abs(C.len(v) - r) < 1e-12);
  ok("z = D = 1 - h", Math.abs(v[2] - D) < 1e-12);
  ok("transverse^2 = (r - D)(r + D)", Math.abs(v[0] ** 2 + v[1] ** 2 - (r - D) * (r + D)) < 1e-12);
  const c = C.toCell(v);
  ok("round trip", Math.abs(c.r - r) < 1e-12 && Math.abs(c.h - h) < 1e-12 && Math.abs(c.theta - th) < 1e-12);
  ok("both arms equal the departure", Math.abs((r - (1 - h)) - (h - (1 - r))) < 1e-12 && Math.abs(c.departure - (r + h - 1)) < 1e-12);
}

// 3. Golden step: purity excess r^2 keeps 1/phi^2 and loses 1/phi each step, exactly.
{
  let v = C.fromCell(1, 0.3, 0.4), r0 = C.len(v);
  v = C.goldenStep(v);
  const r1 = C.len(v);
  ok("reach keeps 1/phi", Math.abs(r1 / r0 - C.Q) < 1e-12);
  ok("purity excess closes by exactly 1/phi", Math.abs((r0 * r0 - r1 * r1) / (r0 * r0) - C.Q) < 1e-12, `closed ${((r0 * r0 - r1 * r1) / (r0 * r0)).toFixed(6)} = 1/phi ${C.Q.toFixed(6)}`);
  ok("1/phi + 1/phi^2 = 1", Math.abs(C.Q + C.Q * C.Q - 1) < 1e-15);
}

// 4. Drives. Two fixed moves; the order is the only thing that changes.
function run(kind, T, { period = 2, seed = 7, tiltB = 90, angA = 1.0, angB = 1.7, start = [0, 0, 1] } = {}) {
  const nA = C.axis(0, 0), nB = C.axis(tiltB, 0);
  const sym = C.makeOrder(kind, period, seed);
  let v = start.slice();
  const st = C.makeStats();
  const marks = {};
  for (let t = 1; t <= T; t++) {
    C.pushStats(st, v);
    v = sym(t) === 0 ? C.rotate(v, nA, angA) : C.rotate(v, nB, angB);
    if (t === 100 || t === 1000 || t === 10000 || t === 100000 || t === 1000000) marks[t] = [C.len(C.meanVec(st)), C.spreadError(st)];
  }
  return marks;
}
const fmt = (m) => Object.entries(m).map(([t, [a, b]]) => `T=${t}: mean ${a.toExponential(2)} spread ${b.toExponential(2)}`).join(" | ");

for (const setup of [{ tiltB: 90, angA: 1.0, angB: 1.7 }, { tiltB: 60, angA: 2.2, angB: 0.9 }, { tiltB: 35, angA: 0.6, angB: 2.9 }]) {
  console.log("\nsetup", JSON.stringify(setup));
  console.log("  fibonacci   ", fmt(run("fib", 1e6, setup)));
  console.log("  coin flips  ", fmt(run("coin", 1e6, setup)));
  for (const p of [2, 3, 5, 8, 13, 21, 34, 55, 89, 144]) console.log(`  closed at ${String(p).padStart(3)}`, fmt(run("closed", 1e6, { ...setup, period: p })));
}

// 5. Entropy of the running average for the default setup.
{
  const nA = C.axis(0, 0), nB = C.axis(90, 0);
  for (const [kind, period] of [["fib", 0], ["closed", 2], ["closed", 13], ["closed", 89], ["coin", 0]]) {
    const sym = C.makeOrder(kind, period, 7);
    let v = [0, 0, 1];
    const st = C.makeStats();
    for (let t = 1; t <= 200000; t++) { C.pushStats(st, v); v = sym(t) === 0 ? C.rotate(v, nA, 1.0) : C.rotate(v, nB, 1.7); }
    console.log(`entropy of the average after 200000 steps, ${kind}${period ? " " + period : ""}: ${C.entropyBits(C.meanVec(st)).toFixed(6)} bits`);
  }
}
