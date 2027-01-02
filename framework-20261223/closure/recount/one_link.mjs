// My own count: two places of five (each five mutually other), one link c other to m1 things of place 1 and m2 of place 2.
import { net, world, complete, share } from '../judge/judge.mjs';
const [m1, m2] = process.argv.slice(2).map(Number);
const E = []; for (let i = 0; i < 5; i++) for (let j = 0; j < i; j++) { E.push([i, j]); E.push([i + 5, j + 5]) }
for (let i = 0; i < m1; i++) E.push([10, i]); for (let i = 0; i < m2; i++) E.push([10, 5 + i]);
const A = net(11, E), W = world(A), ans = x => { let r = 0; for (let k = 0; k < 11; k++) if (x >> k & 1) r ^= A[k]; return r };
const i1 = 0b11111, i2 = 0b11111 << 5, agree = ans(i1 ^ i2) === 0, one = ans(i1) === 0 && ans(i2) === 0, sh = share(W), comp = complete(W);
const pass = agree && sh >= 3 && !comp;
console.log(`(${m1}, ${m2})\tagree ${agree ? (one ? 'yes, one meaning' : 'yes') : 'no'}\t${comp ? 'complete' : 'not complete'} (${W.K.length} of ${2 ** W.rank - 1})\tmost that share ${sh}\t${pass ? 'PASSES all three' : ''}`);
