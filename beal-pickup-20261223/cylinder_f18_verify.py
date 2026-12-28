"""Exact verification: the matched cylinder (n = 2 and n = 4) as an average of F18 turns.
Cases = GF(2)^(2m_r) (+) GF(2)^(2m_v), with the orthogonal-sum comparison; actors from each
part act on their own part (an actor (a, 0) turns only the radial part).  Record = the
product partition (radial block, vertical block) = the cylinder site.
Checks, in exact fractions:
  1. every actor's turn is an F18 turn of the whole space (T_(a,0) = T_a (+) identity);
  2. the compressed generator sum_a rate_a (T_a - I) equals the cylinder generator from hosts.py;
  3. the largest time step for which I + tau L is an average of turns (with the neutral actor);
     whether the cylinder's own tick, tau = 1/4, fits.
"""
from fractions import Fraction as Fr
import numpy as np, io, contextlib, importlib.util
spec = importlib.util.spec_from_file_location("ctm", "cylinder_two_mirror.py"); mod = importlib.util.module_from_spec(spec)
with contextlib.redirect_stdout(io.StringIO()): spec.loader.exec_module(mod)

def Bf(x, y, m):
    s = 0
    for i in range(m): s ^= ((x >> 2*i) & 1) & ((y >> (2*i+1)) & 1) ^ ((x >> (2*i+1)) & 1) & ((y >> 2*i) & 1)
    return s

def run(n, mr, blk_r, law_r, mv, blk_v, law_v):
    Nr, Nv = 1 << (2*mr), 1 << (2*mv); m = mr + mv; N = Nr * Nv
    case = lambda xr, xv: xr | (xv << (2*mr))                 # orthogonal sum: radial pairs first
    site_of = {}
    for xr in range(Nr):
        for xv in range(Nv): site_of[case(xr, xv)] = (blk_r[xr], blk_v[xv])
    size = {}
    for c, s in site_of.items(): size[s] = size.get(s, 0) + 1
    # 1. turns of the whole space
    def turn(a, x): return x ^ (a if Bf(a, x, m) else 0)
    ok1 = all(turn(case(a, 0), case(xr, xv)) == case(xr ^ (a if Bf(a, xr, mr) else 0), xv)
              for a, _ in law_r for xr in range(Nr) for xv in range(Nv))
    ok1 &= all(turn(case(0, b), case(xr, xv)) == case(xr, xv ^ (b if Bf(b, xv, mv) else 0))
               for b, _ in law_v for xr in range(Nr) for xv in range(Nv))
    # 2. compressed generator, exact, rates to be scaled per part
    sites, idx, pi, W, Wo, Ro = mod.cylinder(n)
    L_cyl = 4 * (W - np.eye(n * n))
    def gen(actors):
        G = [[Fr(0)] * (n*n) for _ in range(n*n)]
        for a, w in actors:
            for x in range(N):
                s, t = site_of[x], site_of[turn(a, x)]
                if s != t:
                    G[idx[t]][idx[s]] += w / size[s]; G[idx[s]][idx[s]] -= w / size[s]
        return G
    Gr = gen([(case(a, 0), w) for a, w in law_r]); Gv = gen([(case(0, b), w) for b, w in law_v])
    # one scale per part: match a radial and a vertical entry of the cylinder generator
    i_r = (idx[(0, 0)], idx[(1, 0)]); i_v = (idx[(0, 0)], idx[(0, 1)])
    lam_r = Fr(L_cyl[i_r[1], i_r[0]]).limit_denominator(10**6) / Gr[i_r[1]][i_r[0]]
    lam_v = Fr(L_cyl[i_v[1], i_v[0]]).limit_denominator(10**6) / Gv[i_v[1]][i_v[0]]
    G = np.array([[float(lam_r * Gr[i][j] + lam_v * Gv[i][j]) for j in range(n*n)] for i in range(n*n)])
    err = np.abs(G - L_cyl).max()
    rates = [(case(a, 0), lam_r * w) for a, w in law_r] + [(case(0, b), lam_v * w) for b, w in law_v]
    total = sum(w for _, w in rates)
    print(f" n = {n}: cases GF(2)^{2*m} ({N}); every actor turn is an F18 turn of the whole space: {ok1}")
    print(f"   compressed  sum rate_a (T_a - I)  equals the cylinder generator from hosts.py: max error {err:.1e}")
    print(f"   rates: {[(f'{a:0{2*m}b}', str(w)) for a, w in rates]}; total jump rate {total}")
    print(f"   largest time step that is an average of turns (rest = neutral actor): tau = 1/{total}; "
          f"the cylinder tick tau = 1/4 fits: {Fr(1, 4) * total <= 1}")
    if Fr(1, 4) * total <= 1:
        print(f"   so W = I + L/4 = {1 - Fr(1,4)*total} * (neutral) + " +
              " + ".join(f"{Fr(1,4)*w} * T_{a}" for a, w in rates))
    return err, ok1

print("== n = 2 (product form)")
run(2, 1, {3: 0, 0: 1, 1: 1, 2: 1}, [(1, Fr(1))], 1, {0: 0, 1: 0, 2: 1, 3: 1}, [(2, Fr(1))])
print("== n = 4")
blk_r = {3: 0, 0: 1, 1: 1, 2: 1, **{x: 2 for x in (4, 5, 6, 7, 8)}, **{x: 3 for x in range(9, 16)}}
blk_v = {x: x // 4 for x in range(16)}
run(4, 2, blk_r, [(1, Fr(1)), (4, Fr(2)), (7, Fr(1))], 2, blk_v, [(5, Fr(1, 2)), (12, Fr(1, 4))])
print("== n = 4, the fastest representation (least total rate, from cylinder_f18_rate.py)")
radial_blocks = {0: ['0101'], 1: ['0000', '0001', '0010'], 2: ['0110', '1000', '1011', '1101', '1110'],
                 3: ['0011', '0100', '0111', '1001', '1010', '1100', '1111']}
blk_r2 = {int(s, 2): b for b, ss in radial_blocks.items() for s in ss}
run(4, 2, blk_r2, [(7, Fr(2)), (15, Fr(1))], 2, blk_v, [(5, Fr(2)), (12, Fr(1))])
