"""T10: Proposition 4(b) (A maximally mixed: GM2 <= k log((1+sqrt2)/2), reached at W=0, Y=(sqrt2-1)^(1/2)) and Theorem 6 (Slater states:
Z = det(M)^2, E_A = det(a^2+(1-a)^2), S = 32 tau) against state vectors / covariances. Own code."""
import numpy as np, sys
sys.path.insert(0, '.')
from fg import *
from scipy.optimize import minimize
rng = np.random.default_rng(29)
cP = np.log((1+np.sqrt(2))/2)
# Prop 4(b): the extremal point
for k in [1, 2]:
    a = 2*k; Ym = np.sqrt(np.sqrt(2)-1)*np.eye(a)
    G = np.block([[np.zeros((a, a)), Ym], [-Ym.T, np.zeros((a, a))]])
    print('Prop 4(b) extremal, k=%d: GM2/(k log((1+r2)/2)) = %.15f' % (k, -0.5*np.log(ratio_thm1(G, k))/(k*cP)))
# Prop 4(b): maximize over X = 0 contractions
def build(v, nA, nB):
    a, b = 2*nA, 2*nB; Ym = v[:a*b].reshape(a, b)
    Wm = np.zeros((b, b)); iu = np.triu_indices(b, 1); Wm[iu] = v[a*b:]; Wm = Wm - Wm.T
    G = np.block([[np.zeros((a, a)), Ym], [-Ym.T, Wm]]); s = np.linalg.norm(G, 2)
    return G / s if s > 1 else G
for (nA, nB) in [(1,1),(1,2),(2,2),(2,3)]:
    a, b = 2*nA, 2*nB; dim = a*b + b*(b-1)//2; best = -1
    for r in range(40):
        v0 = rng.standard_normal(dim) * rng.uniform(0.1, 1.5)
        res = minimize(lambda v: 0.5*np.log(ratio_thm1(build(v, nA, nB), nA)), v0, method='L-BFGS-B')
        best = max(best, -res.fun)
    print('Prop 4(b) search (%d,%d): max GM2/(nA log((1+r2)/2)) = %.10f' % (nA, nB, best/(nA*cP)))
# Theorem 6: random Slater determinants (Npart particles in nA+nB+nC modes), against state vectors
worst = dict(Z=0, EA=0, S32=0)
for (nA, nB, nC, Np) in [(1,1,1,1),(1,1,2,2),(1,2,2,2),(2,2,2,3),(1,2,3,3),(2,2,3,2)]:
    Nm = nA + nB + nC
    for t in range(5):
        V = np.linalg.qr(rng.standard_normal((Nm, Np)) + 1j*rng.standard_normal((Nm, Np)))[0]   # orbitals
        al, be, ga = V[:nA], V[nA:nA+nB], V[nA+nB:]
        am, bm, cm = al.conj().T @ al, be.conj().T @ be, ga.conj().T @ ga
        sx = np.array([[0,1],[1,0]]); sy = np.array([[0,-1j],[1j,0]]); sz = np.diag([1,-1])
        M = np.kron(am, sx) + np.kron(bm, sy) + np.kron(cm, sz)
        # covariance of the Slater state: <a_i^* a_j> = (V V^*)_{ji}; Majorana covariance from it
        Cm = (V @ V.conj().T).T     # C[i,j] = <a_i^* a_j>
        G = np.zeros((2*Nm, 2*Nm))
        for i in range(Nm):
            for j in range(Nm):
                # c_{2i}=a+a^*, c_{2i+1}=-i(a-a^*) (0-based here); <c_p c_q> from <a^* a> with <a a> = 0
                cij = Cm[i, j]; d = 1.0 if i == j else 0.0
                # <(a_i+a_i^*)(a_j+a_j^*)> = <a_i a_j^*> + <a_i^* a_j> = d - C[j,i] + C[i,j]
                m11 = d - Cm[j, i] + cij
                m12 = -1j*(-(d - Cm[j, i]) + cij)      # <(a_i+a_i^*)(-i)(a_j-a_j^*)>
                m21 = -1j*((d - Cm[j, i]) - cij)       # <(-i)(a_i-a_i^*)(a_j+a_j^*)>
                m22 = (d - Cm[j, i]) + cij             # <(-i)^2 (a_i-a_i^*)(a_j-a_j^*)>
                for (p, q, val) in [(2*i, 2*j, m11), (2*i, 2*j+1, m12), (2*i+1, 2*j, m21), (2*i+1, 2*j+1, m22)]:
                    if p != q: G[p, q] = (-1j*val).real
        G = (G - G.T)/2
        worst['orth'] = max(worst.get('orth', 0), np.abs(G @ G + np.eye(2*Nm)).max())
        psi, e0, e1 = state_from_cov(G)
        sv = gm2_statevector(psi, nA, nB, nC)
        worst['Z'] = max(worst['Z'], abs(sv['Z'] - abs(np.linalg.det(M))**2))
        worst['EA'] = max(worst['EA'], abs(sv['EA'] - np.linalg.det(am @ am + (np.eye(Np)-am) @ (np.eye(Np)-am)).real))
        tau = np.trace(am@bm@cm@bm + bm@cm@am@cm + cm@am@bm@am).real
        worst['S32'] = max(worst['S32'], abs(rhs_S(G, nA, nB, nC) - 32*tau))
print('Theorem 6 (a),(c) on Slater states vs state vectors: worst', {k: '%.1e' % v for k, v in worst.items()})
