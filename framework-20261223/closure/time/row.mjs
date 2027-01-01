// While there is room, does news grow if each layer is made by itself? Starts in a row, each other to the next. A meaning of a row is a stretch from i to j: all starts in it, each once.
// Two rows that share just one of their two end points are other to each other. Node. News: the sum of all changes of shares, in units of the first. Three kinds of small news in the starts.
for (const n of [16, 32, 64]) {
  const V = []; for (let i = 0; i < n; i++) for (let j = i + 1; j <= n; j++) V.push([i, j]); const id = Array.from({ length: n + 1 }, () => new Int32Array(n + 1)); V.forEach(([i, j], k) => id[i][j] = id[j][i] = k);
  const N = V.length, act = V.map(([a, b]) => { const r = new Int32Array(N); V.forEach(([c, d], w) => { const s = x => x === a ? b : x === b ? a : x; r[w] = id[s(c)][s(d)] }); return r });   // an act swaps its two end points
  const next = p => { const r = new Float64Array(N); for (let v = 0; v < N; v++) if (p[v]) { const A = act[v], x = p[v]; for (let w = 0; w < N; w++) r[w] += x * p[A[w]] } return r }, news = (p, q) => { let s = 0; for (let v = 0; v < N; v++) s += Math.abs(p[v] - q[v]); return s }, start = f => { const p = new Float64Array(N); let s = 0; for (let i = 0; i < n; i++) s += f(i); for (let i = 0; i < n; i++) p[id[i][i + 1]] = f(i) / s; return p };
  const touched = p => { let m = 0; for (let v = 0; v < N; v++) if (p[v]) { let s = 0; for (let w = 0; w < N; w++) if (act[v][w] !== w) s += p[w]; m = Math.max(m, s) } return m };
  const e = 1e-7, kinds = [['one start', i => 1 + (i === n >> 1 ? e : 0)], ['a slow wave', i => 1 + e * Math.cos(2 * Math.PI * (i + .5) / n)], ['every other one', i => 1 + e * (i % 2 ? 1 : -1)]];
  let p = start(() => 1), k0 = touched(p), T = Math.floor(Math.log2(1 / k0)) - 1, qs = kinds.map(k => start(k[1])), first = qs.map(q => news(p, q)), line = kinds.map(() => []), k = k0, ks = [], tr = [];
  for (let t = 0; t <= T + 3; t++) { qs.forEach((q, i) => line[i].push((news(p, q) / first[i]).toFixed(2))); ks.push(k.toFixed(2)); tr.push(touched(p).toFixed(2)); k = 2 * k * (1 + k); p = next(p); qs = qs.map(next) }
  console.log(`${n} starts in a row, one start touches ${k0.toFixed(3)} of them. There is room by the theorem up to depth ${T}. Depths 0 to ${T + 3}:`);
  kinds.forEach((x, i) => console.log(`   news, ${x[0]}: ${line[i].join(' ')}`)); console.log(`   most that one thing touches: ${tr.join(' ')} (bound: ${ks.join(' ')})`);
}
console.log(`the bound of the theorem while there is room: ${Math.exp(2).toFixed(2)} in all`);
