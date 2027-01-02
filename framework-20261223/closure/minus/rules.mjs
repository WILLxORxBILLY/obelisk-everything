// Which rules for rounds are there, if acts may make no difference, but for the names plus and minus? World: a row of five and a sixth at its middle, 36 things, 135 rounds. Node, whole numbers, all of it solved exactly.
import { net, answer, world, rounds, solve, sign } from './rounds.mjs';
const A = net(6, [[0, 1], [1, 2], [2, 3], [3, 4], [2, 5]]), W = world(A), { R, B, ix } = rounds(W), N = 36, M = R.length, key = r => r.reduce((t, x) => t * 64 + x, 0), at = new Map(R.map((r, i) => [key(r), i]));
const turn = A.map(row => { const s = ix.get(row); return W.keys.map((l, i) => B[s][i] ? ix.get(l ^ row) : i) }), on = turn.map(t => R.map(r => at.get(key(r.map(x => t[x]).sort((a, b) => a - b)))));
// unknown: s(round), and for each act g names f_g(thing): s(g round) + s(round) = sum of f_g over the round
const V = M + 6 * N, piv = new Map(); const put = v => { while (v) { const j = (v & -v).toString(2).length - 1; const p = piv.get(j); if (p === undefined) { piv.set(j, v); return } v ^= p } };
on.forEach((g, a) => R.forEach((r, i) => { let v = 0n; v ^= 1n << BigInt(i); v ^= 1n << BigInt(g[i]); for (const t of r) v ^= 1n << BigInt(M + a * N + t); put(v) }));
const names = (() => { const q = new Map(); let k = 0; for (let t = 0; t < N; t++) { let v = 0n; R.forEach((r, i) => { if (r.includes(t)) v |= 1n << BigInt(i) }); while (v) { const j = (v & -v).toString(2).length - 1, p = q.get(j); if (p === undefined) { q.set(j, v); k++; break } v ^= p } } return k })();
const free = V - piv.size, silentNames = 6 * (N - names), classes = free - silentNames - names;
console.log(`unknowns ${V}, solutions 2^${free}. Names change rounds in 2^${names} ways. Rules that no act changes, up to names: 2^${classes}`);
// name them
const words = R.map(r => sign(A, r.map(i => W.rep.get(W.keys[i])))[0]), rule = { 'always plus': R.map(() => 0), 'always minus': R.map(() => 1), 'the words': words, 'the words turned over': words.map(x => x ^ 1) };
const keeps = s => on.every(g => solve(N, R, s.map((x, i) => x ^ s[g[i]])).ok), nm = Object.keys(rule); for (const k of nm) console.log(`${k}: no act changes it, up to names: ${keeps(rule[k])}; has a table: ${solve(N, R, rule[k]).ok}; the same as another by names: ${nm.filter(l => l !== k && solve(N, R, rule[k].map((x, i) => x ^ rule[l][i])).ok).join(', ') || 'none'}`);
// closed stars: five rounds, each thing in just two of them. What does a star multiply to, by each rule?
const of = W.keys.map((_, t) => R.map((r, i) => r.includes(t) ? i : -1).filter(i => i >= 0)), share = (i, j) => R[i].filter(t => R[j].includes(t)).length, near = R.map((_, i) => R.map((_, j) => j).filter(j => j > i && share(i, j) === 1)), set = near.map(l => new Set(l)); let stars = 0; const sum = Object.fromEntries(nm.map(k => [k, [0, 0]]));
for (let a = 0; a < M; a++) for (const b of near[a]) for (const c of near[a]) if (c > b && set[b].has(c)) for (const d of near[a]) if (d > c && set[b].has(d) && set[c].has(d)) for (const e of near[a]) if (e > d && set[b].has(e) && set[c].has(e) && set[d].has(e)) { const u = new Set([a, b, c, d, e].flatMap(i => R[i])); if (u.size !== 10) continue; stars++; for (const k of nm) sum[k][[a, b, c, d, e].reduce((t, i) => t ^ rule[k][i], 0)]++ }
console.log(`stars of five rounds: ${stars}. They multiply to plus / minus: ${nm.map(k => `${k} ${sum[k][0]} / ${sum[k][1]}`).join('; ')}`);
// can silent things be asked together? eight silent things that are all sums of an odd number of four: 14 rounds
const E = []; for (let i = 1; i < 16; i++) { let c = 0; for (let j = 0; j < 4; j++) c += i >> j & 1; if (c % 2) E.push(i) } const P = []; for (let a = 0; a < 8; a++) for (let b = a + 1; b < 8; b++) for (let c = b + 1; c < 8; c++) { const d = E.indexOf(E[a] ^ E[b] ^ E[c]); if (d > c) P.push([a, b, c, d]) }
console.log(`eight silent things asked together, ${P.length} rounds: always plus can be answered: ${solve(8, P, P.map(() => 0)).ok}; always minus: ${solve(8, P, P.map(() => 1)).ok}`);
