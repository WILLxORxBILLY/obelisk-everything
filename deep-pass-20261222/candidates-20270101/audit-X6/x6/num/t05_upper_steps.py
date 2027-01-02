"""T05: the chain of Theorem 3 on random pure states (own code): (7), Hadamard, (8) for each eigenvector, (9), (10), (11)."""
import numpy as np, sys
sys.path.insert(0, '.')
from fg import *
from fgx import logratio
rng = np.random.default_rng(5)
parts = [(1,1,1),(1,2,2),(2,1,2),(2,2,1),(2,2,2),(1,3,3),(2,3,4),(3,3,3),(3,4,4),(4,4,4),(2,5,3)]
bound11 = lambda e: 25*(1+3*e)*(7+26*e-21*e**2)/(24*(5+31*e+39*e**2+9*e**3))
worst = {}
def rec(k, v): worst[k] = min(worst.get(k, np.inf), v)
cnt = 0
for p in parts:
    nA, nB, nC = p; N = sum(p); a = 2*nA; n2 = 2*(nA+nB)
    for t in range(300):
        G = rand_pure(N, rng)
        if t % 3 == 1:
            G = purify(G[:n2, :n2] * rng.uniform(0.05, 1))
        Gab = G[:n2, :n2]
        h = -1j * Gab; y = np.eye(n2) - Gab; yinv = np.linalg.inv(y); O = 2*yinv - np.eye(n2)
        T = O[:a, :a]; D = np.eye(a) + T @ T.T
        L = np.linalg.inv(D) @ (np.eye(a) + T) @ (np.eye(a) + T).T @ np.linalg.inv(D)
        hA = h[:a, :a]
        lr = logratio(G, nA, nB)                       # log(EEE/Z)
        lhs7 = np.log(np.linalg.det(np.eye(a) + hA @ hA).real) + np.linalg.slogdet(L)[1]
        rec('(7) identity', -abs(2*lr - lhs7))
        eta, Xv = np.linalg.eigh(hA)
        had = sum(np.log((Xv[:, l].conj() @ L @ Xv[:, l]).real) for l in range(a))
        rec('Hadamard', had - np.linalg.slogdet(L)[1])
        for l in range(a):
            x = Xv[:, l]; e = eta[l]
            g = np.linalg.solve(D, x); pv = g + T.T @ g; mv = g - T.T @ g
            rec('(9)', -abs(np.vdot(x, pv + mv) - (np.vdot(pv, pv) + np.vdot(mv, mv))))
            u = 2 * np.linalg.solve(np.eye(n2) + 1j*h, np.concatenate([g, np.zeros(n2 - a)]))
            rec('u_A = p', -np.abs(u[:a] - pv).max())
            sgn = 1 if e >= 0 else -1
            bb = (np.vdot(pv, pv) + ((1 + sgn*1j) * np.vdot(pv, mv))).real
            lhs10 = abs(np.vdot(x, pv + sgn*1j*mv))**2
            rec('(10)', (1 - abs(e))*bb - lhs10)
            P2 = np.vdot(pv, pv).real
            rec('(11)', bound11(abs(e)) - P2)
            rec('(8)', 125/81 - (1 + e**2)*P2)
        rec('GM2 <= k/2 log(125/81) using A', nA*np.log(125/81) - lr)
        cnt += 1
print('covariances:', cnt)
for k, v in worst.items(): print('%-34s min slack %.3e' % (k, v))
