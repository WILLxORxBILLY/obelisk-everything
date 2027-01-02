// Registry ceiling `arc-harmonic-nullspace`: averaging over a fixed arc of half-width a multiplies angular harmonic m by sin(m a)/(m a),
// which is zero when m a is a multiple of pi. How badly conditioned is each choice of width over harmonics 1..M?
// Compare half-widths a = pi * x for several x. The quantity that matters is min over m of |sin(m a)|, and m * that minimum.
const PHI = (1 + Math.sqrt(5)) / 2;
const widths = { "golden 1/phi": 1 / PHI, "sqrt2 - 1": Math.SQRT2 - 1, "1/e": 1 / Math.E, "1/pi": 1 / Math.PI, "sqrt3 - 1": Math.sqrt(3) - 1, "rational 3/8": 3 / 8, "rational 13/21": 13 / 21, "0.6 (rational)": 0.6, "cube root 2 - 1": Math.cbrt(2) - 1, "pi - 3": Math.PI - 3 };
const dist = (y) => Math.abs(y - Math.round(y));
for (const M of [100, 1000, 10000, 100000]) {
  console.log("\nharmonics 1.." + M + "   (worst |sin(m a)|, and worst m*||m x|| where ||.|| is distance to nearest integer)");
  const rows = [];
  for (const [name, x] of Object.entries(widths)) {
    let worstSin = 1, worstScaled = Infinity, at = 0;
    for (let m = 1; m <= M; m++) { const d = dist(m * x), s = Math.abs(Math.sin(Math.PI * m * x)); if (s < worstSin) { worstSin = s; at = m; } if (m * d < worstScaled) worstScaled = m * d; }
    rows.push([name, worstSin, at, worstScaled]);
  }
  rows.sort((a, b) => b[3] - a[3]);
  for (const r of rows) console.log("  " + r[0].padEnd(18) + " worst |sin| " + r[1].toExponential(2) + " at m=" + String(r[2]).padEnd(7) + " worst m*dist " + r[3].toFixed(4));
}
console.log("\nHurwitz constant 1/sqrt(5) = " + (1 / Math.sqrt(5)).toFixed(4) + " ; next best class (sqrt 2 type) 1/sqrt(8) = " + (1 / Math.sqrt(8)).toFixed(4));
// Sweep: is any x in (0,1) better than the golden family at M = 2000? sample a fine grid plus quadratic irrationals.
let best = [], M = 2000;
for (let k = 1; k < 20000; k++) { const x = k / 20000 + 1e-9 * Math.SQRT2; let w = Infinity; for (let m = 1; m <= M; m++) { const v = m * dist(m * x); if (v < w) { w = v; if (w < 0.3) break; } } if (w >= 0.3) best.push([x, w]); }
best.sort((a, b) => b[1] - a[1]);
console.log("grid sweep, M=2000: best worst m*dist found = " + (best[0] ? best[0][1].toFixed(4) + " at x=" + best[0][0].toFixed(5) : "none >= 0.3") + " ; golden values: 1/phi=" + (1 / PHI).toFixed(5) + ", 1/phi^2=" + (1 / PHI / PHI).toFixed(5) + " ; count of grid points >= 0.3: " + best.length);
console.log("top few:", best.slice(0, 6).map((b) => b[0].toFixed(5) + ":" + b[1].toFixed(4)).join("  "));
