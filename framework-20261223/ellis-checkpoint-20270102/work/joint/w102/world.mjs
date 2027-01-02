// The world of cells of run 101 (closure/nearby/near.mjs), with one thing more: what hangs together. N cells, each with three ways (two bits: 1 x, 2 y, 3 z). A settled world: N sums, silent to each other. Who meets whom is blind: no net. Node, fixed seed.
// meet: two cells drawn blindly, a blind turn of both together (acts of sums of their ways). read: one cell drawn blindly, one of its ways becomes sure.
// r: readings for each meeting, seen from one cell. near: a least group of others that holds all three ways of an open cell (run 100).
const oth = (a, b) => ((a >> 1 & b) ^ (a & b >> 1)) & 1; // two ways of one cell: other?
export const rng = s => () => { s |= 0; s = s + 0x6D2B79F5 | 0; let t = Math.imul(s ^ s >>> 15, 1 | s); t = t + Math.imul(t ^ t >>> 7, 61 | t) ^ t; return ((t ^ t >>> 14) >>> 0) / 4294967296 };
export class World {
  constructor(N, rnd) { this.N = N; this.rnd = rnd; this.G = Array.from({ length: N }, (_, i) => { const g = new Uint8Array(N); g[i] = 1; return g }); this.id = [...Array(N).keys()]; this.up = [...Array(N).keys()] }
  root(i) { while (this.up[i] !== i) i = this.up[i] = this.up[this.up[i]]; return i }
  act(i, j, a, b) { for (const g of this.G) if (oth(a, g[i]) ^ oth(b, g[j])) { g[i] ^= a; g[j] ^= b } }
  meet(i, j) { for (let k = 0; k < 12; k++) { const u = 1 + Math.floor(this.rnd() * 15); this.act(i, j, u & 3, u >> 2) } this.up[this.root(this.id[i])] = this.root(this.id[j]) }
  read(i, p) { const k = this.G.findIndex(g => oth(p, g[i])); this.id[i] = this.up.length; this.up.push(this.id[i]); if (k < 0) return; const s = this.G[k]; for (const g of this.G) if (g !== s && oth(p, g[i])) for (let c = 0; c < this.N; c++) g[c] ^= s[c]; const n = new Uint8Array(this.N); n[i] = p; this.G[k] = n }
  pair() { const i = Math.floor(this.rnd() * this.N); let j = Math.floor(this.rnd() * (this.N - 1)); if (j >= i) j++; return [i, j] }
  tick(r) { if (this.rnd() < 1 / (1 + 2 * r)) { const [i, j] = this.pair(); this.meet(i, j); return [i, j] } const i = Math.floor(this.rnd() * this.N); this.read(i, 1 + Math.floor(this.rnd() * 3)); return [i] } // for each meeting, of two cells, 2 r readings, of one cell each
  // the group that holds cell c: take the others one by one, blindly, and leave each out if the rest still holds all three ways. null: a way of c is sure
  near(c) { const both = R => { let s = 0; for (const g of R) if (g[c]) { if (s && s !== g[c]) return true; s = g[c] } return false }; let R = this.G.map(g => g.slice()); if (!both(R)) return null; const o = [...Array(this.N).keys()].filter(i => i !== c); for (let i = o.length - 1; i > 0; i--) { const j = Math.floor(this.rnd() * (i + 1)); [o[i], o[j]] = [o[j], o[i]] } const keep = []; for (const d of o) { let Q = R; for (const bit of [1, 2]) { const s = Q.find(g => g[d] & bit); if (s) Q = Q.filter(g => g !== s).map(g => g[d] & bit ? g.map((v, e) => v ^ s[e]) : g) } if (both(Q)) R = Q; else keep.push(d) } return keep }
  // the finest way to part the world: cells that hang together by something sure
  groups() { const R = this.G.map(g => g.slice()), N = this.N, up = [...Array(N).keys()], root = i => { while (up[i] !== i) i = up[i]; return i }; let row = 0; for (let c = 0; c < N && row < N; c++) for (const bit of [1, 2]) { const k = R.findIndex((g, i) => i >= row && g[c] & bit); if (k < 0) continue; const s = R[k]; R[k] = R[row]; R[row] = s; for (let i = 0; i < N; i++) if (i !== row && R[i][c] & bit) for (let d = 0; d < N; d++) R[i][d] ^= s[d]; row++ } for (const g of R) { let f = -1; for (let c = 0; c < N; c++) if (g[c]) { if (f < 0) f = c; else up[root(c)] = root(f) } } return up.map((_, i) => root(i)) }
  chains() { return this.id.map(i => this.root(i)) } // cells joined by meetings with no reading on the way
}
