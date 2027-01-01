import numpy as np, itertools
from fermi import *
rng = np.random.default_rng(7)
def fermionic_permute(psi, M, newpos):
    # newpos[j] = new position of old mode j; returns U psi with U c_j U^dag = c_{newpos[j]}
    out = np.zeros_like(psi)
    for x in range(2**M):
        occ = [j for j in range(M) if (x >> (M-1-j)) & 1]
        if psi[x] == 0: continue
        newocc = [newpos[j] for j in occ]           # creation operators in old order, relabelled
        inv = sum(1 for i in range(len(newocc)) for k in range(i+1, len(newocc)) if newocc[i] > newocc[k])
        y = sum(1 << (M-1-p) for p in newocc)
        out[y] += (-1)**inv * psi[x]
    return out
def qubit_gm2_grouped(psi, M, groups):
    # naive qubit GM2 with arbitrary qubit grouping (reorder tensor factors, no fermionic signs)
    order = [j for g in groups for j in g]
    T = psi.reshape([2]*M).transpose(order).reshape(-1)
    dA, dB, dC = (2**len(g) for g in groups)
    Zx = np.real(Z_explicit(T, dA, dB, dC)); E = purities(T, dA, dB, dC)
    return -0.5*np.log(Zx/(E[0]*E[1]*E[2]))
worst_f = 0; max_naive_gap = 0; cnt = 0
for M in (4, 5):
    for trial in range(40):
        labels = rng.permutation([0,1,2] + list(rng.integers(0,3,size=M-3)))
        groups = [[j for j in range(M) if labels[j]==p] for p in range(3)]
        if any(len(g)==0 for g in groups): continue
        psi = gaussian_ground(M, rng, parity=trial%2)
        G = covariance(psi, M)
        order = [j for g in groups for j in g]               # new position k holds old mode order[k]
        newpos = {old: k for k, old in enumerate(order)}
        psi2 = fermionic_permute(psi, M, newpos)
        mA, mB, mC = (len(g) for g in groups)
        Zx = np.real(Z_explicit(psi2, 2**mA, 2**mB, 2**mC)); E = purities(psi2, 2**mA, 2**mB, 2**mC)
        gm_ferm = -0.5*np.log(Zx/(E[0]*E[1]*E[2]))
        # formula on covariance with Majorana rows regrouped by party (no signs needed)
        mj = [2*j+s for j in order for s in (0,1)]
        Gp = G[np.ix_(mj, mj)]
        N = 2*(mA+mB)
        gm_formula = -0.5*np.log(ratio_thmA(Gp[:N,:N], mA, mB))
        gm_naive = qubit_gm2_grouped(psi, M, groups)
        worst_f = max(worst_f, abs(gm_ferm - gm_formula)); max_naive_gap = max(max_naive_gap, abs(gm_naive - gm_formula)); cnt += 1
print('non-contiguous partitions: %d states; max|fermionic (fSWAP-reordered) GM2 - Theorem A on regrouped Gamma| = %.2e; max|naive qubit GM2 - Theorem A| = %.3f' % (cnt, worst_f, max_naive_gap))
