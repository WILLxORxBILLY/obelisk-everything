# X3-t34 (auditor). Exact rational arithmetic. Steps 2-4 of the proof are polynomial identities in an
# ARBITRARY real antisymmetric Gamma (no purity, no contraction bound): tested on random integer
# antisymmetric matrices (entries in [-5,5]) with Fractions, so agreement is exact, not to rounding.
#  (a) ||C C^T||_F^2 = det K'     (C[S_A,S_B] = Pf(Gamma_{S_A u S_B}))
#  (b) det K' = det Q
#  (c) det K' = det K''  (A,B roles swapped)
#  (d) P[S,S'] = (-1)^{nB} (-1)^{|S'|(|S'|-1)/2} Pf(K_chichi) Pf(M_{S u S'})   exactly, every entry
import random, itertools
from fractions import Fraction
from flib import pf_exact, det_exact, inv_exact, matmul_exact, subsets
random.seed(34)
def rand_antisym(n, r=5):
    G = [[Fraction(0)] * n for _ in range(n)]
    for i in range(n):
        for j in range(i + 1, n):
            v = Fraction(random.randint(-r, r)); G[i][j] = v; G[j][i] = -v
    return G
def sub(G, idx): return [[G[r][c] for c in idx] for r in idx]
ok = {'a': 0, 'b': 0, 'c': 0, 'd': 0}; tot = 0
for (nA, nB) in [(1, 1), (2, 1), (1, 2), (2, 2)]:
    a = 2 * nA; b = 2 * nB; N = a + b
    for trial in range(3 if (nA, nB) != (2, 2) else 2):
        G = rand_antisym(N)
        SA = list(subsets(range(a))); SB = list(subsets(range(a, N)))
        C = [[pf_exact(sub(G, list(s) + list(u))) for u in SB] for s in SA]
        P = [[sum(C[i][k] * C[j][k] for k in range(len(SB))) for j in range(len(SA))] for i in range(len(SA))]
        fro = sum(x * x for row in P for x in row)
        PA = [[Fraction(int(i == j and i < a)) for j in range(N)] for i in range(N)]
        PB = [[Fraction(int(i == j and i >= a)) for j in range(N)] for i in range(N)]
        I = [[Fraction(int(i == j)) for j in range(N)] for i in range(N)]
        def blk(A11, A12, A21, A22): return [A11[i] + A12[i] for i in range(N)] + [A21[i] + A22[i] for i in range(N)]
        add = lambda X, Y, s=1: [[X[i][j] + s * Y[i][j] for j in range(N)] for i in range(N)]
        neg = lambda X: [[-x for x in row] for row in X]
        Kp = blk(add(PA, G), PB, neg(PB), add(PA, G, -1))
        Kpp = blk(add(PB, G), PA, neg(PA), add(PB, G, -1))
        PAG = matmul_exact(PA, G); PBG = matmul_exact(PB, G)
        Q = blk(add(I, PAG, -1), neg(PBG), neg(PBG), add(I, PAG))
        dK = det_exact(Kp)
        ok['a'] += (fro == dK); ok['b'] += (det_exact(Q) == dK); ok['c'] += (det_exact(Kpp) == dK)
        # (d) Schur complement onto Theta = (theta_A, eta_A); K = [[G, PB], [-PB, -G]]
        K = blk(G, PB, neg(PB), neg(G))
        th = list(range(a)) + list(range(N, N + a)); bb = list(range(a, N)) + list(range(N + a, 2 * N))
        Kcc = sub(K, bb); Kti = [[K[r][c] for c in bb] for r in th]; Kit = [[K[r][c] for c in th] for r in bb]
        Mth = [[K[th[i]][th[j]] - x for j, x in enumerate(row)] for i, row in enumerate(matmul_exact(matmul_exact(Kti, inv_exact(Kcc)), Kit))]
        pfc = pf_exact(Kcc); good = True
        for i, s in enumerate(SA):
            for j, s2 in enumerate(SA):
                idx = list(s) + [a + k for k in s2]
                rhs = (-1) ** nB * (-1) ** (len(s2) * (len(s2) - 1) // 2) * pfc * pf_exact(sub(Mth, idx))
                good &= (rhs == P[i][j])
        ok['d'] += good; tot += 1
        print('(nA,nB)=(%d,%d) trial %d: ||CC^T||^2 = %s, det K\' = %s' % (nA, nB, trial, fro, dK))
print('exact identities over %d random integer antisymmetric matrices (not states): (a) %d/%d, (b) %d/%d, (c) %d/%d, (d) %d/%d'
      % (tot, ok['a'], tot, ok['b'], tot, ok['c'], tot, ok['d'], tot))
