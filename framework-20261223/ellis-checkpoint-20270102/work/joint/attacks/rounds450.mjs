// Attack on step 450: s and m things that mean w, w other to s. All of it, in rounds: each ordered pair of others makes one thing, once. Node, whole numbers.
// Count with sign, by meaning. (a) all that is made. (b) only what becomes of s: s and what is made from it as the one acted on, [a, x] with x on the line of s.
// Words: x^2 = -1, others change sign. A thing: meaning (bit 1: s, bit 2: w), sign.
const beta = (u, v) => { let c = 0, t = u & v; while (t) { c ^= 1; t &= t - 1 } return c ^ ((u >> 1 & 1) & (v & 1)) }, other = (u, v) => ((u & 1) * (v >> 1 & 1) + (u >> 1 & 1) * (v & 1)) % 2, name = ['', 's', 'w', 's w'];
for (const m of [1, 2, 3]) { let T = [{ u: 1, g: 0, line: true, d: 0 }]; for (let i = 0; i < m; i++) T.push({ u: 2, g: 0, line: false, d: 0 });
  for (let r = 1; r <= 2; r++) { const N = []; for (const a of T) for (const x of T) if (other(a.u, x.u) && Math.max(a.d, x.d) === r - 1) N.push({ u: a.u ^ x.u, g: a.g ^ x.g ^ beta(a.u, x.u), line: x.line, d: r }); T = T.concat(N);
    const sum = f => [1, 2, 3].map(u => `${name[u]}: ${T.filter(t => t.u === u && f(t)).reduce((s, t) => s + (t.g ? -1 : 1), 0)}`).join(', '); console.log(`m = ${m}, after round ${r}. All things, with sign: ${sum(() => true)}. Only the line of s: ${sum(t => t.line)}`) } }
