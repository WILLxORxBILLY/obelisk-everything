// How special must a start be to keep a record that can be read and stays? Starts drawn blindly: each two start things are other or silent, one as likely as the other; kept if the net hangs together. Node, fixed seed.
// Test: has one made thing three sides (three things, silent to each other, told apart, all other to it)? All made things of a linked net are tried, for some nets have more than one kind.
import { world, sides } from './share.mjs';
let a32 = 940102; const rnd = () => { a32 |= 0; a32 = a32 + 0x6D2B79F5 | 0; let t = Math.imul(a32 ^ a32 >>> 15, 1 | a32); t = t + Math.imul(t ^ t >>> 7, 61 | t) ^ t; return ((t ^ t >>> 14) >>> 0) / 4294967296 };
const par = x => { let c = 0; while (x) { c ^= 1; x &= x - 1 } return c };
const three = W => { const { K, rep } = W; for (const c of K) { const N = K.filter(k => par(k & rep.get(c))); for (let i = 0; i < N.length; i++) { const Z = []; for (let j = i + 1; j < N.length; j++) if (!par(N[j] & rep.get(N[i]))) Z.push(N[j]); for (let j = 0; j < Z.length; j++) for (let k = j + 1; k < Z.length; k++) if (!par(Z[k] & rep.get(Z[j]))) return true } } return false };
const linked = A => { let s = 1, q = [0]; while (q.length) { const i = q.pop(); for (let j = 0; j < A.length; j++) if (A[i] >> j & 1 && !(s >> j & 1)) { s |= 1 << j; q.push(j) } } return s === (1 << A.length) - 1 };
const log2 = Math.log2;
for (let n = 5; n <= 12; n++) { let hit = 0, N = n < 10 ? 2000 : 400, got = 0; while (got < N) { const A = Array(n).fill(0); for (let i = 0; i < n; i++) for (let j = 0; j < i; j++) if (rnd() < .5) { A[i] |= 1 << j; A[j] |= 1 << i } if (!linked(A)) continue; got++; if (three(world(A))) hit++ } console.log(`${n} start things: ${hit} of ${N} blind starts keep records, ${(100 * hit / N).toFixed(1)} %`) }
// Any size, by blocks: all 2^15 starts of six things, one by one. If a start holds six things that keep a record by themselves, it keeps one too. Cut n things into blocks of six; blind blocks know nothing of each other.
let p6 = 0; for (let g = 0; g < 32768; g++) { const A = Array(6).fill(0); let b = 0; for (let i = 0; i < 6; i++) for (let j = 0; j < i; j++) if (g >> b++ & 1) { A[i] |= 1 << j; A[j] |= 1 << i } if (linked(A) && three(world(A))) p6++ }
console.log(`all 32768 starts of six things: ${p6} keep a record`);
for (const n of [60, 120, 600]) console.log(`${n} start things, by blocks: fewer than one blind start in ${Math.floor((1 - p6 / 32768) ** -Math.floor(n / 6)).toPrecision(3)} keeps none`);
// A sharper bound, by counting. n links use at most 2 n points, so there are at most (n (2 n - 1))^n starts that compare like links, of 2^(n (n - 1) / 2) in all.
for (const n of [24, 30, 40, 100]) console.log(`${n} start things: of all starts, those that compare like links are fewer than one in 10^${Math.floor((n * (n - 1) / 2 - n * log2(n * (2 * n - 1))) * Math.log10(2))}`);
