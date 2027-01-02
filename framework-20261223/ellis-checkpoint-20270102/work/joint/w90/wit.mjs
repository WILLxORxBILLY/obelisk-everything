import fs from 'node:fs'; const src = fs.readFileSync('kinds.mjs', 'utf8').split('const perms')[0]; fs.writeFileSync('k0.mjs', src + '\nexport { par, made, row, links };');
const { par, made, row, links } = await import('./k0.mjs');
const n = 6, A = Array.from({ length: n }, (_, i) => 63 ^ 1 << i); for (const [i, j] of [[0, 1], [0, 2]]) { A[i] ^= 1 << j; A[j] ^= 1 << i }
const M = made(A), nm = x => [...Array(n).keys()].filter(i => x >> i & 1).map(i => i + 1).join('+'); let c = 0;
for (let i0 = 0; i0 < n; i0++) { const Y = M.filter(y => par(y & A[i0])); let best = null; for (const a of Y) for (const b of Y) if (b > a && !par(b & row(A, a))) for (const d of Y) if (d > b && !par(d & row(A, a)) && !par(d & row(A, b))) { const s = nm(a).length + nm(b).length + nm(d).length; if (!best || s < best[0]) best = [s, nm(a), nm(b), nm(d)] } console.log('middle', i0 + 1, best) }
