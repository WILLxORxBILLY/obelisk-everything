"""T01: Theorem 1 and the GM2 definition, against state vectors (own code). Random pure Gaussian states, several partitions.
Also: replica contraction written out vs realignment; party symmetry over all six orders; the U form of the task."""
import numpy as np, sys
sys.path.insert(0, '.')
from fg import *
rng = np.random.default_rng(20270102)
parts = [(1,1,1),(1,1,2),(1,2,1),(2,1,1),(1,2,2),(2,2,1),(2,2,2),(1,2,3),(3,2,1),(2,3,2),(1,1,4),(2,2,3),(3,3,1),(1,3,3),(3,3,2)]
worst = dict(thm1=0, U=0, rep=0, sym=0, cov=0)
count = 0
for p in parts:
    nA, nB, nC = p; N = sum(p)
    reps = 6 if N <= 7 else 3
    for t in range(reps):
        G = rand_pure(N, rng)
        if t % 3 == 1:   # a number-conserving state: U(N) inside O(2N)
            Uc = np.linalg.qr(rng.standard_normal((N, N)) + 1j * rng.standard_normal((N, N)))[0]
            Rr = np.zeros((2*N, 2*N))
            for j in range(N):
                for k in range(N):
                    Rr[2*j:2*j+2, 2*k:2*k+2] = np.array([[Uc[j,k].real, -Uc[j,k].imag],[Uc[j,k].imag, Uc[j,k].real]])
            occ = vac(N).copy()
            for j in range(N):
                if rng.random() < 0.5: occ[2*j:2*j+2, 2*j:2*j+2] *= -1
            G = Rr @ occ @ Rr.T
        psi, e0, e1 = state_from_cov(G)
        Gback = cov_from_state(psi, N)
        worst['cov'] = max(worst['cov'], np.abs(Gback - G).max())
        sv = gm2_statevector(psi, nA, nB, nC, check_einsum=(N <= 6))
        Gab = G[:2*(nA+nB), :2*(nA+nB)]
        g1 = -0.5*np.log(ratio_thm1(Gab, nA)); g2 = -0.5*np.log(ratio_U(Gab, nA))
        worst['thm1'] = max(worst['thm1'], abs(g1 - sv['gm2']))
        worst['U'] = max(worst['U'], abs(g2 - sv['gm2']))
        if 'Z_replica' in sv: worst['rep'] = max(worst['rep'], abs(sv['Z_replica'] - sv['Z']) / sv['Z'])
        allo = gm2_all_orders(G, list(p))
        worst['sym'] = max(worst['sym'], allo.max() - allo.min())
        count += 1
        print(p, t, 'gap %.3f' % (e1 - e0), 'GM2 sv %.12f thm1 %.12f Uform %.12f  orders spread %.1e' % (sv['gm2'], g1, g2, allo.max() - allo.min()))
print('states', count, 'worst', {k: '%.2e' % v for k, v in worst.items()})
