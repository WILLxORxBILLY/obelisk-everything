import { net, answer, made, keep } from './keep.mjs';
const arm = p => { const E = []; for (let i = 0; i + 1 < p; i++) E.push([i, i + 1]); return E };
for (const n of [6, 7, 8, 9, 10, 11]) { const A = net(n, [...arm(n - 1), [2, n - 1]]), M = made(A), R = new Map(M.map(v => [answer(A, v), v])), s = new Set([1, M[M.length >> 1], M[M.length - 1]].map(J => { const r = keep(A, M, J); return `${r.kinds} = ${Math.sqrt(r.kinds + 1)}^2 - 1` })); console.log(`${n} things: ${R.size} kinds; for one who keeps a thing: ${[...s].join(' / ')}`) }
