import numpy as np
from fermi import *
rng = np.random.default_rng(11)
def matching_gamma(n2, rng):
    perm = rng.permutation(n2); G = np.zeros((n2,n2))
    for k in range(0, n2, 2):
        a, b = perm[k], perm[k+1]; s = rng.choice([-1,1]); G[a,b] = s; G[b,a] = -s
    return G
worst = 0; cnt = 0; trip = {}
for M in range(3, 13):
    for t in range(300):
        labels = rng.integers(0,3,size=M)
        if len(set(labels)) < 3: continue
        G = matching_gamma(2*M, rng)
        groups = [[j for j in range(M) if labels[j]==p] for p in range(3)]
        order = [j for g in groups for j in g]; mj = [2*j+s for j in order for s in (0,1)]
        Gp = G[np.ix_(mj,mj)]; mA, mB = len(groups[0]), len(groups[1]); N = 2*(mA+mB)
        r = ratio_thmA(Gp[:N,:N], mA, mB)
        worst = max(worst, abs(np.log(r))); cnt += 1
print('Majorana-pairing states, random non-contiguous tripartitions, M=3..12: %d cases, max |GM2| = %.2e' % (cnt, worst/2))
# state-vector version for M=4,5 using projectors onto i g_a g_b = s

