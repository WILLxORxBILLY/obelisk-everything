"""Section 53, failed route 3: does the lowest order in c of the symmetric expansion dominate the rest?
Answer: no, in about 20% of sets, worst ratio growing with m.  Usage: f18_symmetric_leading.py MMAX"""
# For each S: group terms of the symmetric expansion by the power of c; compare the lowest non-zero order to the rest.
import itertools, sys, math, collections
from fractions import Fraction as Fr
from f18_symmetric_expansion import det
def run(m):
    L = [Fr(1, 2**s) - Fr(2**s - 1, 2**(m + 1)) for s in range(m + 1)]
    c = Fr(1, 2**(m + 1)); z = [l - c for l in L]
    def A(xv):
        tot = Fr(0)
        for i in range(m + 1):
            pr = Fr(1)
            for s in range(i): pr *= (xv - L[m - s])
            tot += 2**(i * (i + 3) // 2) * pr
        return tot
    A1 = A(Fr(1)); mu = [A(l) / A1 for l in L]
    Gc = {}
    def G(K):
        if K not in Gc: Gc[K] = det([[mu[s]] + [z[s]**k for k in K] for s in range(m + 1)])
        return Gc[K]
    worst = None; fails = 0; n = 0; ratios = []
    for S in itertools.combinations(range(2 * m + 1), m):
        byord = collections.defaultdict(Fr)
        def gen(i, lo, cur):
            if i == m: yield tuple(cur); return
            for k in range(lo, S[i] + 1):
                cur.append(k); yield from gen(i + 1, k + 1, cur); cur.pop()
        for K in gen(0, 0, []):
            g = G(K)
            if g == 0: continue
            D = det([[math.comb(t, k) for t in S] for k in K])
            if D: byord[sum(S) - sum(K)] += c**(sum(S) - sum(K)) * D * g
        ords = sorted(e for e, v in byord.items() if v != 0)
        lead = byord[ords[0]]; rest = sum(abs(byord[e]) for e in ords[1:])
        r = float(rest / abs(lead)); n += 1; ratios.append(r)
        if r >= 1: fails += 1
        if worst is None or r > worst[0]: worst = (r, S, ords[0])
    ratios.sort()
    return n, fails, worst, ratios[len(ratios) // 2]
for m in range(2, int(sys.argv[1]) + 1):
    n, fails, worst, med = run(m)
    print(f"m={m}: {n} sets; sets where |rest| >= |lowest order|: {fails}; worst ratio {worst[0]:.3g} at S={worst[1]} (lowest order {worst[2]}); median ratio {med:.3g}", flush=True)
