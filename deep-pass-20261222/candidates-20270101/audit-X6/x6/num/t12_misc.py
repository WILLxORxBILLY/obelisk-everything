"""T12: (i) Theorem 1's third form 4^-n det(J - 1 (x) Gamma) vs the state vector; (ii) upper bound when the smallest party is C or B
(uses the party symmetry); (iii) Theorem 7, inequality (16), on random normal matrices with eigenvalues in the sector |arg z| <= pi/4,
and the failure just outside. Own code."""
import numpy as np, sys
sys.path.insert(0, '.')
from fg import *
from fgx import *
from scipy.optimize import minimize
rng = np.random.default_rng(37)
# (i)
worst = 0
for p in [(1,1,1),(1,2,2),(2,2,2),(2,1,3),(1,3,2)]:
    nA, nB, nC = p; N = sum(p); n = nA + nB
    for t in range(4):
        G = rand_pure(N, rng); psi, e0, e1 = state_from_cov(G); sv = gm2_statevector(psi, nA, nB, nC)
        Gab = G[:2*n, :2*n]; PA = np.diag([1.]*(2*nA) + [0.]*(2*nB)); PB = np.eye(2*n) - PA
        sz = np.diag([1., -1.]); sx = np.array([[0., 1.], [1., 0.]])
        Jm = np.kron(sz, PA) + np.kron(sx, PB)
        Z3 = 4.0**(-n) * np.linalg.det(Jm - np.kron(np.eye(2), Gab))
        worst = max(worst, abs(Z3 - sv['Z']) / sv['Z'])
print('(i) third form of Theorem 1 vs state vector: max relative difference %.2e' % worst)
# (ii)
c = 0.5*np.log(125/81)
for p in [(3,3,1),(3,1,2),(2,3,1),(4,2,1),(3,2,2)]:
    nA, nB, nC = p; N = sum(p); n = 2*N; dim = n*(n-1)//2; k = min(p); best = -1
    for r in range(4):
        res = minimize(lambda v: -0.5*logratio(cov_from_vec(v, N), nA, nB), rng.standard_normal(dim), method='L-BFGS-B', options=dict(maxiter=400))
        best = max(best, -res.fun)
    print('(ii)', p, 'k = %d (party %s)  max GM2/(k c) = %.10f' % (k, 'ABC'[int(np.argmin(p))], best/(k*c)), flush=True)
# (iii)
def normal_in_sector(d, ang):
    U = np.linalg.qr(rng.standard_normal((d, d)) + 1j*rng.standard_normal((d, d)))[0]
    th = rng.uniform(-ang, ang, d); r = np.exp(rng.uniform(-2, 2, d))
    return U @ np.diag(r*np.exp(1j*th)) @ U.conj().T
def gap16(y, a):
    O = y.conj().T @ np.linalg.inv(y); OA = O[:a, :a]
    lhs = abs(np.linalg.det(y)) * np.linalg.det(0.5*(np.eye(a) + OA @ OA.conj().T)).real
    rhs = abs(np.linalg.det(y[:a, :a]) * np.linalg.det(y[a:, a:]))
    return np.log(rhs) - np.log(lhs)
mn = np.inf
for t in range(20000):
    d = rng.integers(2, 7); a = rng.integers(1, d)
    mn = min(mn, gap16(normal_in_sector(d, np.pi/4), a))
print('(iii) Theorem 7 inside the sector: min log(rhs/lhs) over 20000 normal matrices = %.3e' % mn)
ph = np.pi/4 + 0.05
y = np.array([[np.cos(ph), -np.sin(ph)], [np.sin(ph), np.cos(ph)]])   # rotation by phi: eigenvalues e^{+-i phi}
print('(iii) rotation by pi/4 + 0.05, A = first coordinate: log(rhs/lhs) = %.4f (negative = (16) fails, as the note says)' % gap16(y.astype(complex), 1))
