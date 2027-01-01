import numpy as np
from fractions import Fraction as Fr
from itertools import product
from fermi import ratio_thmA
rng = np.random.default_rng(8)
def rand_contraction(N, r=None):
    A = rng.normal(size=(N,N)); A = A - A.T; return A/np.linalg.norm(A,2)*(rng.uniform(0.2,0.98) if r is None else r)
# (1) paper's Theorem 1 second display (main.tex:46-49) vs Theorem A
w1 = 0
for t in range(300):
    mA, mB = rng.integers(1,4), rng.integers(1,4); a, b = 2*mA, 2*mB; G = rand_contraction(a+b)
    X, Y, W = G[:a,:a], G[:a,a:], G[a:,a:]; I = np.eye(b)
    Kp = Y.T @ np.linalg.solve(np.eye(a) + X, Y)
    num = np.linalg.det(np.block([[I, -W - Kp], [-W + Kp.T, I]])); den = np.linalg.det(I + W)*np.linalg.det(I + W + Kp)
    w1 = max(w1, abs(np.log(num/den) - np.log(ratio_thmA(G, mA, mB))))
print('(1) paper Thm 1 Schur ratio (main.tex:46-49) vs Theorem A: max |log difference| over 300 = %.2e' % w1)
# (2) second-order positivity for arbitrary X, W: GM2(X, eY, W) = (e^2/2) tr(Y^T (I-X)^-1 Y (I+W)^-1) + O(e^4)
w2 = 0; minq = np.inf
for t in range(300):
    mA, mB = rng.integers(1,4), rng.integers(1,4); a, b = 2*mA, 2*mB
    X = rand_contraction(a, rng.uniform(0, 0.99)); W = rand_contraction(b, rng.uniform(0, 0.99)); Y = rng.normal(size=(a,b))
    q = 0.5*np.trace(Y.T @ np.linalg.solve(np.eye(a) - X, Y) @ np.linalg.inv(np.eye(b) + W))
    minq = min(minq, q/np.sum(Y**2))
    for e in (1e-3,):
        G = np.block([[X, e*Y], [-(e*Y).T, W]])
        if np.linalg.norm(G, 2) >= 1: continue
        gm = -0.5*np.log(ratio_thmA(G, mA, mB)); w2 = max(w2, abs(gm - e*e*q)/(e*e*q))
print('(2) second-order formula relative error at eps=1e-3: %.2e; min of quadratic form / ||Y||_F^2 over samples = %.3e (>= 0 expected)' % (w2, minq))
# (3) Proposition B stratum: W = Y^T X (I - X^2)^-1 Y makes U symmetric; check GM2 >= 0 there
cnt = 0; mn = np.inf; w3 = 0
for t in range(3000):
    mA, mB = rng.integers(1,4), rng.integers(1,4); a, b = 2*mA, 2*mB
    X = rand_contraction(a, rng.uniform(0, 0.9)); Y = rng.normal(size=(a,b))*rng.uniform(0.05, 0.7)/np.sqrt(a*b)
    W = Y.T @ X @ np.linalg.inv(np.eye(a) - X@X) @ Y
    G = np.block([[X, Y], [-Y.T, W]])
    if np.linalg.norm(G, 2) > 1: continue
    K = Y.T @ np.linalg.solve(np.eye(a) - X, Y); U = W - K
    w3 = max(w3, np.abs(U - U.T).max()); mn = min(mn, -0.5*np.log(ratio_thmA(G, mA, mB))); cnt += 1
print('(3) Prop B stratum: %d valid contractions; max |U - U^T| = %.1e; min GM2 = %.3e' % (cnt, w3, mn))
# (4) exact check of paper 03 Thm 5a witness on (2,1,1) (contiguous JW, parity-definite)
amp = {(0,0,0,0): 2, (0,1,1,0): 1, (1,0,0,1): 1, (1,1,1,1): -1}   # modes (A1 A2 | B | C), norm^2 = 7
psi = {((k[0],k[1]), k[2], k[3]): Fr(v) for k, v in amp.items()}   # unnormalised integer amplitudes
def Zc(psi):
    keys = list(psi); tot = Fr(0)
    gA = {0:1,1:0,2:3,3:2}; gB = {0:2,1:3,2:0,3:1}
    for combo in product(keys, repeat=4):
        term = Fr(1)
        for r in range(4):
            a, b, c = combo[r]; term *= psi[combo[r]]
            bra = (combo[gA[r]][0], combo[gB[r]][1], c)
            if bra not in psi: term = Fr(0); break
            term *= psi[bra]
        tot += term
    return tot
def pur(psi, party):
    red = {}
    for k1, v1 in psi.items():
        for k2, v2 in psi.items():
            if all(k1[i] == k2[i] for i in range(3) if i != party):
                key = (k1[party], k2[party]); red[key] = red.get(key, Fr(0)) + v1*v2
    return sum(v*red.get((j, i), Fr(0)) for (i, j), v in red.items())
n2 = Fr(7)
Z = Zc(psi)/n2**4; E = [pur(psi, i)/n2**2 for i in range(3)]
print('(4) witness: Z = %s, purities %s, ratio %s' % (Z, [str(e) for e in E], Z/(E[0]*E[1]*E[2])))
