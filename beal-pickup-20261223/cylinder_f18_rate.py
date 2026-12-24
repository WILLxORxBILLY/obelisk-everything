"""How fast can the cylinder tick be and still be an average of F18 turns?

Bound (proved in the text): one F18 turn moves exactly half of the cases (the half with
B(a, x) = 1); the neutral actor moves none.  So an average of turns moves at most half the
mass per step:  tau * E_pi[out rate] <= 1/2.  For the matched cylinder E_pi[out rate]
= 4(n-1)/n (radial 2(n-1)/n plus vertical 2(n-1)/n), so tau <= n / (8(n-1)).
This file: (1) the bound against the cylinder from hosts.py; (2) for n = 4, the least total
jump rate over every partition of each part (exact linear programs, minimum objective);
(3) a guess for n = 8 (blocks of consecutive cases).
"""
from fractions import Fraction as Fr
from itertools import combinations
import numpy as np, io, contextlib, importlib.util, time
from f18_mixture import simplex
spec = importlib.util.spec_from_file_location("ctm", "cylinder_two_mirror.py"); mod = importlib.util.module_from_spec(spec)
with contextlib.redirect_stdout(io.StringIO()): spec.loader.exec_module(mod)
spec2 = importlib.util.spec_from_file_location("fac", "cylinder_f18_factors.py"); fac = importlib.util.module_from_spec(spec2)
spec2.loader.exec_module(fac)

print("== 1. the half-mass bound")
for n in (2, 3, 4, 5, 6, 8):
    sites, idx, pi, W, Wo, Ro = mod.cylinder(n)
    L = 4 * (W - np.eye(n * n)); Eout = float(pi @ (-np.diag(L)))
    print(f" n={n}: E_pi[out rate] = {Eout:.6f} (formula 4(n-1)/n = {4*(n-1)/n:.6f}); share moved by the tick tau=1/4: "
          f"{Eout/4:.6f}; largest tau an average of turns can have: {1/(2*Eout):.6f} = n/(8(n-1))")
print(" so the cylinder's own tick (tau = 1/4) is an average of F18 turns only when n = 2.")
print(" and block sizes proportional to the stationary law on 4^m equal cases need n^3 | 4^m: n a power of 2.")

def min_rate(m, sizes, target, label, stop_after=None):
    """least sum of rates mu_a with sum mu_a N_a(i) = target_i (exact), over all partitions."""
    N, Bf, T, pairs, G = fac.setup(m); n = len(sizes)
    best = None; checked = 0; t0 = time.time()
    for z in range(n):
        reps0 = fac.orbit_reps(list(combinations(range(1, N), sizes[z] - 1)), G)
        for mates in reps0:
            first = frozenset((0,) + mates)
            stab = [g for g in G if frozenset(g[x] for x in first) == first]
            order = [b for b in range(n) if b != z]; rest = [x for x in range(N) if x not in first]
            for S1 in fac.orbit_reps(list(combinations(rest, sizes[order[0]])), stab):
                rest2 = [x for x in rest if x not in S1]
                def go(k, pool, blk):
                    nonlocal best, checked
                    if k == len(order):
                        checked += 1
                        cols, who = [], []
                        for v, ps in pairs.items():
                            cnt = [0] * (n - 1); ok = True
                            for x, y in ps:
                                a, b = blk[x], blk[y]
                                if a != b:
                                    if abs(a - b) != 1: ok = False; break
                                    cnt[min(a, b)] += 1
                            if ok and any(cnt): cols.append(cnt); who.append(v)
                        if not cols or any(all(c[i] == 0 for c in cols) for i in range(n - 1)): return
                        A = [[Fr(c[i]) for c in cols] for i in range(n - 1)]
                        r = simplex(A, list(target), [Fr(1)] * len(cols))
                        if r[0] == 'optimal' and (best is None or r[2] < best[0]):
                            best = (r[2], dict(blk), [(who[i], r[1][i]) for i in range(len(who)) if r[1][i]])
                        return
                    b = order[k]
                    for S in combinations(pool, sizes[b]):
                        for x in S: blk[x] = b
                        go(k + 1, [x for x in pool if x not in S], blk)
                blk = {x: z for x in first}
                for x in S1: blk[x] = order[0]
                go(1, rest2, blk)
    print(f" {label}: {checked} partitions [{time.time()-t0:.0f}s]; least total rate {best[0] if best else None}")
    if best: print("   law:", [(v, str(w)) for v, w in best[2]])
    return best

print("\n== 2. n = 4: least total rate for each part (target = block size x cylinder rate)")
# radial: block sizes 1,3,5,7; rate i -> i+1 is 2(i+1)/(2i+1); target_i = size_i * rate = 2(i+1)
br = min_rate(2, [1, 3, 5, 7], [Fr(2), Fr(4), Fr(6)], "radial n=4")
# vertical: block sizes 4 each; rate 1 per link; target_i = 4
bv = min_rate(2, [4, 4, 4, 4], [Fr(4), Fr(4), Fr(4)], "vertical n=4")
tot = br[0] + bv[0]
print(f" total least rate {tot}: an average of turns for every tau <= 1/{tot}; half-mass bound: tau <= 1/6")

def show(best, m, label):
    blk = best[1]; n = max(blk.values()) + 1
    fmt = lambda x: format(x, f'0{2*m}b')
    print(f" {label} blocks:", {b: [fmt(x) for x in sorted(x for x in blk if blk[x] == b)] for b in range(n)})
    N, Bf, T, pairs, G = fac.setup(m)
    for v, w in best[2]:
        moves = {}
        for x, y in pairs[v]:
            k = tuple(sorted((blk[x], blk[y]))); moves[k] = moves.get(k, 0) + 1
        print(f"   actor {fmt(v)} rate {w}: swaps by block pair {moves}")
print("\n== 3. the optimal n = 4 parts")
show(br, 2, "radial"); show(bv, 2, "vertical")
