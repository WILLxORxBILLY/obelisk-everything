// Readers as shares, layer by layer. Starts in a row, each other to the next. Meanings as bits. Node.
// 1. each layer made by itself: do the shares settle, and what do the readers then say about how far two starts are from each other?
// 2. each layer made by the starts: the same question.   3. news: the starts' shares are changed a little. How does the news on links grow?
const world = n => { const nb = [...Array(n)].map((_, i) => (i ? 1 << i - 1 : 0) | (i < n - 1 ? 1 << i + 1 : 0)), par = x => { let c = 0; while (x) { c ^= 1; x &= x - 1 } return c }, row = x => { let r = 0; for (let i = 0; i < n; i++) if (x >> i & 1) r ^= nb[i]; return r };
  const V = []; for (let i = 0; i < n; i++) for (let j = i; j < n; j++) V.push((1 << j + 1) - (1 << i)); const at = new Map(V.map((v, i) => [v, i])), R = V.map(row), act = V.map((v, i) => V.map(w => at.get(par(R[i] & w) ? w ^ v : w))), start = [...Array(n)].map((_, i) => at.get(1 << i));
  const layer = (s, p) => V.map((_, w) => s.reduce((t, x, v) => x ? t + x * p[act[v][w]] : t, 0)), gap = (p, x, y) => p.reduce((t, q, r) => t + (par(R[r] & (V[x] ^ V[y])) ? q : 0), 0); return { V, start, layer, gap, first: V.map((_, i) => start.includes(i) ? 1 / n : 0) } };
const n = 16, W = world(n), f = x => (100 * x).toFixed(1).padStart(5), far = [1, 2, 3, 4, 6, 8, 12, 15];
const show = (p, t) => console.log(`${String(t).padStart(4)}: shares from ${f(Math.min(...p))} to ${f(Math.max(...p))} %; told apart by % of the readers, ends 1 and 1 + k, k = ${far.join(', ')}: ${far.map(k => f(W.gap(p, W.start[0], W.start[k]))).join(' ')}`);
console.log(`1. ${n} starts in a row, ${W.V.length} meanings, each layer made by itself. Even would be ${f(1 / W.V.length)} %`);
let p = W.first; for (let t = 0; t <= 12; t++) { if (t < 7 || t % 3 === 0) show(p, t); p = W.layer(p, p) }
console.log('2. each layer made by the starts'); p = W.first; for (let t = 0; t <= 1024; t++) { if ([0, 1, 4, 16, 64, 256, 1024].includes(t)) show(p, t); p = W.layer(W.first, p) }
console.log('3. news: one start has a share larger by a part in a million, the others less. Largest news on a link between two starts, in units of the first');
const e = 1e-6, q0 = W.V.map((_, i) => i === W.start[7] ? 1 / n + e : W.start.includes(i) ? 1 / n - e / (n - 1) : 0), big = (a, b) => { let m = 0; for (const x of W.start) for (const y of W.start) m = Math.max(m, Math.abs(W.gap(a, x, y) - W.gap(b, x, y))); return m / e };
let a = W.first, b = q0, l1 = [], c = W.first, d = q0, l2 = []; for (let t = 0; t <= 256; t++) { if ([0, 1, 2, 4, 8, 16, 32, 64, 128, 256].includes(t)) l1.push(`${t}: ${big(a, b).toFixed(2)}`); if (t <= 12) l2.push(big(c, d).toFixed(2)); a = W.layer(W.first, a); b = W.layer(q0, b); if (t < 12) { c = W.layer(c, c); d = W.layer(d, d) } }
console.log(`   layers made by the starts: ${l1.join(', ')} (the bound: layers + 1, times ${(2).toFixed(0)})`); console.log(`   layers made by themselves, depth 0 to 12: ${l2.join(' ')} (the bound doubles each time)`);
