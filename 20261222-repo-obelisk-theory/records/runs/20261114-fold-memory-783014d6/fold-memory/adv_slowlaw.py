"""Adversary test for Theorem 3 item 2: L_s = Gbar + PBQ(-QAQ)^{-1}QBR/gamma + O(gamma^-2).
Which lift R?  Lattice cone with column-dependent vertical rates (so the stationary law of G,
restricted to a column, is not A's column equilibrium).  Agent-written, adversary pass, 2026-11-14."""
import numpy as np
from scipy.linalg import null_space

rng = np.random.default_rng(3)
Mlev = 2
cells = [(i, j) for i in range(-Mlev, Mlev + 1) for j in range(abs(i), Mlev + 1)]
idx = {c: k for k, c in enumerate(cells)}
n, m = len(cells), 2 * Mlev + 1
P = np.zeros((m, n)); P[[i + Mlev for (i, j) in cells], np.arange(n)] = 1
A = np.zeros((n, n)); B = np.zeros((n, n))


def rate(X, s, t, r):
    X[idx[t], idx[s]] += r; X[idx[s], idx[s]] -= r


up = {(i, j): rng.uniform(0.3, 3) for (i, j) in cells}
dn = {(i, j): rng.uniform(0.3, 3) for (i, j) in cells}
for (i, j) in cells:
    if (i, j + 1) in idx:
        rate(A, (i, j), (i, j + 1), up[i, j]); rate(A, (i, j + 1), (i, j), dn[i, j])
    if (i + 1, j) in idx:
        rate(B, (i, j), (i + 1, j), 1.0); rate(B, (i + 1, j), (i, j), 1.0)


def lift_from(prof):
    return (prof[:, None] * P.T) / (P @ prof)[None, :]


# A's column equilibria
nuA = np.zeros(n)
for i in range(-Mlev, Mlev + 1):
    ks = [idx[c] for c in cells if c[0] == i]
    sub = A[np.ix_(ks, ks)]
    v = null_space(sub)[:, 0]; nuA[ks] = v / v.sum()
RA = lift_from(nuA)

print("gamma   |Ls-Gbar-C1| lift R_A   |Ls-Gbar-C1| lift R_pi   |R_pi - R_A|")
gs = np.array([20, 40, 80, 160, 320.0])
eA, eP = [], []
for g in gs:
    G = g * A + B
    w, V = np.linalg.eig(G)
    order = np.argsort(-w.real)
    Vs = V[:, order[:m]]
    Ls = (P @ G @ Vs @ np.linalg.inv(P @ Vs)).real
    pi = null_space(G)[:, 0].real; pi /= pi.sum()
    out = []
    for R in (RA, lift_from(pi)):
        Q = np.eye(n) - R @ P
        K0 = null_space(P)
        # (-QAQ)^{-1} on ker P (QAQ maps ker P to itself)
        T = K0.T @ np.linalg.pinv(K0) .T if False else None
        Qk = np.linalg.pinv(K0) @ (Q @ (g * A) @ Q) @ K0
        Hinv = K0 @ np.linalg.solve(-Qk, np.linalg.pinv(K0))
        C1 = P @ B @ Q @ Hinv @ Q @ B @ R
        out.append(abs(Ls - P @ G @ R - C1).max())
    eA.append(out[0]); eP.append(out[1])
    print(f"{g:6.0f}   {out[0]:.3e}                {out[1]:.3e}                 {abs(lift_from(pi) - RA).max():.2e}")
print("slopes: lift R_A", round(np.polyfit(np.log(gs), np.log(eA), 1)[0], 2),
      "| lift R_pi", round(np.polyfit(np.log(gs), np.log(eP), 1)[0], 2))
