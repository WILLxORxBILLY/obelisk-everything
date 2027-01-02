s/if \(process\.argv\[1\]\.endsWith\('alike\.mjs'\)\) \{.*\z//s or die 1;
$_ .= <<'E';
// newcomers of up to k acts that the past is not silent to, and that it did not make. double: looks like something it made, and some start thing tells the two apart. same: looks like something it made, and nothing tells them apart. shown: looks like nothing that it made
export const meet = (A, K, N) => { const like = new Map([...made(A, K)].map(m => [answer(A, m) & K, m])), c = { all: 0, double: 0, same: 0, shown: 0, inside: 0 }; for (const t of N) { if (!(t & ~K)) continue; const f = answer(A, t) & K; if (!f) continue; c.all++; if (!like.has(f)) { c.shown++; continue } const rest = answer(A, t ^ like.get(f)); if (!rest) c.same++; else { c.double++; if (rest & K) c.inside++ } } return { ...c, told: like.size } };
const ones = x => { let c = 0; while (x) { c++; x &= x - 1 } return c };
let seed = 20270102; const rnd = () => { seed = seed + 0x6D2B79F5 | 0; let t = Math.imul(seed ^ seed >>> 15, 1 | seed); t = t + Math.imul(t ^ t >>> 7, 61 | t) ^ t; return ((t ^ t >>> 14) >>> 0) / 4294967296 };
// a linked piece of the start, grown by chance to n things
const piece = (A, n) => { let K = 1 << Math.floor(rnd() * A.length); while (ones(K) < n) { let b = 0; for (let i = 0; i < A.length; i++) if (K >> i & 1) b |= A[i]; b &= ~K; const l = []; for (let i = 0; i < A.length; i++) if (b >> i & 1) l.push(i); K |= 1 << l[Math.floor(rnd() * l.length)] } return K };
if (process.argv[1].endsWith('alike.mjs')) {
  const p = (a, b) => (100 * a / b).toFixed(0);
  for (const [name, G, size] of [['places', places(6, 5), '6 x 5'], ['links', links(4, 4), '4 x 4 points']]) { const N = near(G.A, 3); for (const n of [2, 4, 6, 8, 10, 12]) { const s = { all: 0, double: 0, same: 0, shown: 0, inside: 0 }; let none = 0, M = 150, five = 0; for (let t = 0; t < M; t++) { const c = meet(G.A, piece(G.A, n), N); for (const k in s) s[k] += c[k]; if (!c.double) none++; five += c.told >= 10 } console.log(`a start of ${name} (${size}), the past knows ${n} start things, ${M} pieces by chance: newcomers that are doubles ${p(s.double, s.all)} %, the same thing by another way ${p(s.same, s.all)} %, that show as new ${p(s.shown, s.all)} %. Pieces that no double can come to: ${none} of ${M}; pieces that know five points' worth or more: ${five}. Doubles told by something the past itself knows: ${s.inside}`) } }
}
E
