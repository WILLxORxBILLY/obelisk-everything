"""T08: (i) states built from pairs (odd Majorana splits allowed, random local rotations) have GM2 = 0, from state vectors;
(ii) S and GM2 near the zero set; (iii) the maximizers of Theorem 3(b): k copies of (|011>+|101>+|110>)/sqrt3 plus a pure block without A
reach k/2 log(125/81), from state vectors; (iv) perturbing a maximizer lowers GM2. Own code."""
import numpy as np, sys
sys.path.insert(0, '.')
from fg import *
from pairs import pairs_base
rng = np.random.default_rng(17)
c = 0.5*np.log(125/81)
print('(i) built from pairs, state vectors')
worst = 0; odd = 0
for p in [(1,1,1),(1,1,2),(1,2,2),(2,2,2),(1,2,3),(2,2,3),(2,3,3),(3,3,2)]:
    for t in range(8):
        G = pairs_base(p, rng)
        psi, e0, e1 = state_from_cov(G)
        sv = gm2_statevector(psi, *p)
        S = rhs_S(G, *p)
        worst = max(worst, abs(sv['gm2']))
        print(p, 'GM2(sv) %+.2e  GM2(thm1) %+.2e  S %.2e' % (sv['gm2'], gm2_cov(G, p[0], p[1]), S))
print('worst |GM2| on built-from-pairs states: %.2e' % worst)
print('\n(iii) maximizers: k copies of W\' (one mode per party) + a random pure block on the other modes of B and C, random local rotations')
def wprime_cov():
    psi = np.zeros(8, complex); psi[[3,5,6]] = 1/np.sqrt(3)
    return cov_from_state(psi, 3)
W3 = wprime_cov()
for (k, extraB, extraC) in [(1,0,0),(1,1,1),(1,2,0),(2,0,0),(2,1,1),(2,0,2),(3,0,0)]:
    nA, nB, nC = k, k + extraB, k + extraC; N = nA + nB + nC; n = 2*N
    G = np.zeros((n, n))
    Aidx = lambda i: [2*i, 2*i+1]; Bidx = lambda i: [2*nA+2*i, 2*nA+2*i+1]; Cidx = lambda i: [2*(nA+nB)+2*i, 2*(nA+nB)+2*i+1]
    for i in range(k):
        m = Aidx(i) + Bidx(i) + Cidx(i)
        G[np.ix_(m, m)] = W3
    rest = sum([Bidx(i) for i in range(k, nB)], []) + sum([Cidx(i) for i in range(k, nC)], [])
    if rest:
        Q = haar_orth(len(rest), rng); G[np.ix_(rest, rest)] = Q @ vac(len(rest)//2) @ Q.T
    R = np.zeros((n, n))
    for sl in [list(range(0, 2*nA)), list(range(2*nA, 2*(nA+nB))), list(range(2*(nA+nB), n))]:
        R[np.ix_(sl, sl)] = haar_orth(len(sl), rng)
    G = R @ G @ R.T
    gm = gm2_cov(G, nA, nB)
    line = '(%d,%d,%d) k=%d  GM2(thm1)/(k c) = %.15f' % (nA, nB, nC, k, gm/(k*c))
    if N <= 8:
        psi, e0, e1 = state_from_cov(G); line += '   GM2(sv)/(k c) = %.15f' % (gm2_statevector(psi, nA, nB, nC)['gm2']/(k*c))
    # (iv) random small perturbations lower it
    drops = []
    for t in range(200):
        Aa = rng.standard_normal((n, n)) * 1e-3; Aa = Aa - Aa.T
        from scipy.linalg import expm
        Qp = expm(Aa); Gp = Qp @ G @ Qp.T
        drops.append(k*c - gm2_cov(Gp, nA, nB))
    print(line, '  min drop under 200 perturbations %.2e' % min(drops))
print('\n(ii) near the zero set: GM2 and S/16 for pairs-built states perturbed by t')
for p in [(2,2,2),(2,3,3)]:
    G0 = pairs_base(p, rng); n = G0.shape[0]
    Aa = rng.standard_normal((n, n)); Aa = Aa - Aa.T
    from scipy.linalg import expm
    for t in [1e-1, 1e-2, 1e-3]:
        Qp = expm(t*Aa); Gp = Qp @ G0 @ Qp.T
        print(p, 't=%.0e  GM2 %.4e  S/16 %.4e  ratio %.6f' % (t, gm2_cov(Gp, p[0], p[1]), rhs_S(Gp, *p)/16, 16*gm2_cov(Gp, p[0], p[1])/rhs_S(Gp, *p)))
