# Along random directions inside the second-order-flat span (combinations of different two-party block unions),
# how do GM2 and the non-decomposability defect T behave?  GM2 ~ c*theta^4 with c > 0 and T ~ theta^2 supports E*;
# GM2 = 0 with T > 0 would refute E*; GM2 < 0 would refute E.
import numpy as np
from scipy.linalg import expm
from x2lib import *
rng = np.random.default_rng(12)
exec(open('t24_hessian_kernel.py').read().split('for name, m, bl in')[0].split('rng = np.random.default_rng(5)')[1])  # reuse build_decomp, so_basis
def union_generators(N, Oloc, blist, parts):
    party_of = {q: pi for pi, p in enumerate(parts) for q in p}
    gens = []
    for i1 in range(len(blist)):
        for i2 in range(i1 + 1, len(blist)):
            U = blist[i1] + blist[i2]
            if len(set(party_of[q] for q in U)) <= 2:
                # generators mixing the two blocks only (the new directions)
                for a in blist[i1]:
                    for b in blist[i2]:
                        X = np.zeros((N, N)); X[a, b] = 1; X[b, a] = -1; gens.append(Oloc @ X @ Oloc.T)
    return gens
for name, m, bl in [('AB(2,2) + BC(2,2) + A,C local', (2, 2, 2), [(2, 2, 0), (0, 2, 2), (2, 0, 0), (0, 0, 2)]),
                    ('two triangles', (2, 2, 2), [(1, 1, 0), (0, 1, 1), (1, 0, 1), (1, 1, 0), (0, 1, 1), (1, 0, 1)]),
                    ('triangle + AB(2,2) + C local', (2, 2, 2), [(1, 1, 0), (0, 1, 1), (1, 0, 1), (2, 2, 0), (0, 0, 2)])]:
    M = sum(m); N = 2 * M
    G0, Oloc, blist, parts = build_decomp(m, bl, rng)
    gens = union_generators(N, Oloc, blist, parts)
    worst_ratio = np.inf; neg = 0; zero_withT = 0; exps = []
    for k in range(200):
        c = rng.normal(size=len(gens)); H = sum(ci * g for ci, g in zip(c, gens)); H /= np.linalg.norm(H)
        vals = []; Ts = []
        for th in (0.05, 0.1, 0.2):
            O = expm(th * H); G = O @ G0 @ O.T
            vals.append(gm2_formula(G, m[0], m[1])); Ts.append(defect_T(G, m))
        vals = np.array(vals); Ts = np.array(Ts)
        if vals.min() < -1e-14: neg += 1
        if Ts[1] > 1e-6 and vals[1] < 1e-14: zero_withT += 1
        if Ts[1] > 1e-8: worst_ratio = min(worst_ratio, vals[1] / Ts[1]**2)
        if vals[0] > 1e-15: exps.append(np.log(vals[1] / vals[0]) / np.log(2))
    print('%-32s 200 random mixed directions: GM2<0: %d; GM2=0 with T>0: %d; min GM2/T^2 at theta=0.1: %.3e; median scaling exponent of GM2: %.2f' %
          (name, neg, zero_withT, worst_ratio, np.median(exps)), flush=True)
