"""Is the cylinder tick an average of F18 turns over a hidden actor?

Part 1 (law, any average of mirrors): if W = E_v[M_v] with every M_v a mirror (or any
unitary), then for every unit vector u
        1 - |W u|^2 = E_v |M_v u - W u|^2 :
what one tick erases is exactly the spread over the hidden actor.  Kept actor: nothing erased.
Checked on the B05 random F18 process (uniform actor) for m = 1, 2, 3.

Part 2 (search): n = 2 cylinder.  Sites A=(0,0), B=(0,1), C=(1,0), D=(1,1), weights 1:1:3:3.
Cases = GF(2)^4 with uniform weight (16 cases); record = a partition into blocks of sizes
2, 2, 6, 6.  Question: is there an actor law mu with
        sum_v mu_v T_v  compressed to the blocks  =  cylinder tick
 (a) for the tick W = I + L/4 itself, and (b) for some tick I + tau L (any tau > 0)?
Exact.  The symplectic group (720 elements) is used to fix the first block up to symmetry.
"""
from fractions import Fraction as Fr
from itertools import combinations, product
import numpy as np, sys, time
sys.setrecursionlimit(10000)
from f18_mixture import simplex

def Bf(x, y, m):
    s = 0
    for i in range(m): s ^= ((x >> 2*i) & 1) & ((y >> (2*i+1)) & 1) ^ ((x >> (2*i+1)) & 1) & ((y >> 2*i) & 1)
    return s

print("== 1. erased share = spread over the hidden actor (B05 process)")
rng = np.random.default_rng(2)
for m in (1, 2, 3):
    N = 1 << (2 * m)
    Ms = []
    for v in range(N):
        M = np.zeros((N, N))
        for x in range(N): M[x ^ (v if Bf(v, x, m) else 0), x] = 1
        Ms.append(M)
    W = sum(Ms) / N
    worst = 0
    for _ in range(50):
        u = rng.standard_normal(N); u /= np.linalg.norm(u)
        lhs = 1 - np.linalg.norm(W @ u) ** 2
        rhs = np.mean([np.linalg.norm(M @ u - W @ u) ** 2 for M in Ms])
        worst = max(worst, abs(lhs - rhs))
    print(f" m={m}: every turn is a mirror: {all(np.allclose(M @ M, np.eye(N)) for M in Ms)}; "
          f"1 - |W u|^2 = mean over actors of |T_v u - W u|^2 on 50 random u: error {worst:.1e}")

print("\n== 2. the n = 2 cylinder as an average of F18 turns")
m = 2; N = 16
T = [[x ^ (v if Bf(v, x, m) else 0) for x in range(N)] for v in range(N)]
# cylinder n=2: coupling (mass moved per tick between sites), from hosts.py, tick I + L/4
# links: A-C, B-D radial conductance 1/2; A-B vertical r_0 = 1/4; C-D vertical r_1 = 3/4; total volume 2
# mass moved per tick between linked sites = conductance/4 / total volume; in units of one case (1/16):
need = {("A", "C"): Fr(1), ("B", "D"): Fr(1), ("A", "B"): Fr(1, 2), ("C", "D"): Fr(3, 2)}
links = set(need) | {(b, a) for a, b in need}
sizes = {"A": 2, "B": 2, "C": 6, "D": 6}
# check the coupling numbers against the generator directly
vol = {"A": Fr(1, 4), "B": Fr(1, 4), "C": Fr(3, 4), "D": Fr(3, 4)}
cond = {("A", "C"): Fr(1, 2), ("B", "D"): Fr(1, 2), ("A", "B"): Fr(1, 4), ("C", "D"): Fr(3, 4)}
assert all(cond[k] / 4 / 2 * 16 == need[k] for k in need)
pairs_order = list(need)

def actor_counts(blk):
    """for each actor: None if it moves a case between unlinked sites, else the counts per link
    and the number of moves inside a block."""
    out = []
    for v in range(1, N):
        c = {k: 0 for k in pairs_order}; inside = 0; ok = True
        for x in range(N):
            y = T[v][x]
            if y == x: continue
            a, b = blk[x], blk[y]
            if a == b: inside += 1; continue
            if (a, b) not in links: ok = False; break
            k = (a, b) if (a, b) in need else (b, a)
            c[k] += Fr(1, 2)              # each unordered move counted once (x and y both visited)
        out.append((v, c, inside) if ok else None)
    return out

def lp_feasible(cands, strict):
    """strict: sum mu_v counts = need exactly, no inside moves, sum mu = 1.
       free tau: sum mu_v counts = need (scale absorbed), inside moves allowed."""
    cs = [c for c in cands if c is not None and (not strict or c[2] == 0)]
    if not cs: return None
    A = [[c[1][k] for c in cs] for k in pairs_order]
    b = [need[k] for k in pairs_order]
    if strict:
        A.append([Fr(1)] * len(cs)); b.append(Fr(1))
    r = simplex(A, b)
    if r[0] == 'optimal':
        return [(cs[i][0], r[1][i]) for i in range(len(cs)) if r[1][i]]
    return None

reps = [(0, 1), (1, 2), (1, 4)]          # the three orbits of pairs under Sp(4,2)
assert Bf(1, 2, m) == 1 and Bf(1, 4, m) == 0
t0 = time.time(); checked = 0; found_strict = []; found_free = []
for Aset in reps:
    rest = [x for x in range(N) if x not in Aset]
    for Bset in combinations(rest, 2):
        rest2 = [x for x in rest if x not in Bset]
        for Cset in combinations(rest2, 6):
            blk = {}
            for x in Aset: blk[x] = "A"
            for x in Bset: blk[x] = "B"
            for x in Cset: blk[x] = "C"
            for x in rest2:
                if x not in Cset: blk[x] = "D"
            checked += 1
            cands = actor_counts(blk)
            if not found_strict:
                s = lp_feasible(cands, True)
                if s: found_strict.append((dict(blk), s))
            if not found_free:
                f = lp_feasible(cands, False)
                if f: found_free.append((dict(blk), f))
print(f" partitions checked (up to symmetry of the first block): {checked} [{time.time()-t0:.0f}s]")
for name, found in (("(a) the tick I + L/4 itself", found_strict), ("(b) some tick I + tau L", found_free)):
    if not found:
        print(f" {name}: NO partition and actor law works")
        continue
    blk, sol = found[0]
    print(f" {name}: found. blocks:", {s: [x for x in range(N) if blk[x] == s] for s in "ABCD"})
    print(f"    actor law: {[(v, str(w)) for v, w in sol]}")
    # independent recheck: build the averaged operator and compress it to the sites
    W = np.zeros((N, N)); tot = sum(w for _, w in sol)
    for v, w in sol:
        for x in range(N): W[T[v][x], x] += float(w)
    if name.startswith("(b)"):
        tau_scale = 1.0                      # sum of weights is the jump rate; add the identity
        W = W + (1 - float(tot)) * np.eye(N) if tot <= 1 else W / float(tot)
    else:
        W = W + (1 - float(tot)) * np.eye(N)
    S = "ABCD"; Wsite = np.zeros((4, 4))
    for x in range(N):
        for y in range(N):
            Wsite[S.index(blk[y]), S.index(blk[x])] += W[y, x] / sizes[blk[x]]
    print("    compressed to the sites (columns = from A, B, C, D):")
    print(np.round(Wsite, 6))
