"""Adversary: the recheck table. (a) R1b compares only systems 3 and 4 with system 1: is the swapped system
2 different in its three-time law too? (b) R3c samples 2000 random lifts: how small can the defect be made
by optimisation? (c) R3a says 'random cones': are the rates random?"""
import numpy as np
from scipy.optimize import minimize

src = open("/private/tmp/claude-501/-Users-will-Developer-obelisk/783014d6-035d-4b31-a5ed-c10adf3bc009/"
           "scratchpad/fold-geometry/recheck_corrections.py").read()
ns = {}
exec(src[:src.index("nu, la, lb, kap")], ns)
column, pair, joint, cone = ns["column"], ns["pair"], ns["joint"], ns["cone"]

nu, la, lb, kap = 0.55, 0.8, 3.1, 1.2
S1 = pair(column(nu, [la]), column(nu, [lb]), kap)
S2 = pair(column(nu, [lb]), column(nu, [la]), kap)
S3 = pair(column(nu, [la, lb]), column(nu, [la, lb]), kap)
S4 = pair(column(nu, [la, lb], (1 - nu) * np.array([.3, .7])), column(nu, [la, lb], (1 - nu) * np.array([.7, .3])), kap)
J = [joint(G, P, pi, 0.45, 3) for (G, P, pi, R) in (S1, S2, S3, S4)]
print("(a) three-time law differences: |S1-S2| %.2e  |S1-S3| %.2e  |S1-S4| %.2e  |S3-S4| %.2e  |S2-S3| %.2e"
      % (abs(J[0] - J[1]).max(), abs(J[0] - J[2]).max(), abs(J[0] - J[3]).max(), abs(J[2] - J[3]).max(),
         abs(J[1] - J[2]).max()))

# (b) R3c: minimise max|G R - R (P G R)| over non-negative column-supported lifts (softmax per column)
G, P, cells, idx = cone(3, 0.9, 1.4)
cols = [[k for (i, j), k in idx.items() if i == c] for c in range(-3, 4)]


def lift(theta):
    R = np.zeros((len(cells), 7))
    pos = 0
    for c, ks in enumerate(cols):
        z = theta[pos:pos + len(ks)]; pos += len(ks)
        e = np.exp(z - z.max()); R[ks, c] = e / e.sum()
    return R


def defect(theta, p=8):
    R = lift(theta)
    D = G @ R - R @ (P @ G @ R)
    return (np.abs(D) ** p).sum() ** (1 / p)


rng = np.random.default_rng(3)
best = np.inf
for trial in range(40):
    th0 = rng.normal(0, 3, len(cells))
    res = minimize(defect, th0, method="BFGS", options={"maxiter": 3000})
    R = lift(res.x)
    best = min(best, abs(G @ R - R @ (P @ G @ R)).max())
print(f"(b) R3c: smallest max-defect found by optimisation over lifts: {best:.3f} (R3c's random sampling: 0.414)")

# (c) R3a
i0 = src.index("# (a) the two structural facts"); i1 = src.index("# (b) the counterexample")
blk = src[i0:i1]
print("(c) R3a block draws a random generator and passes it to cone():",
      "rng" in blk and "rng." in blk.replace("rng = np.random.default_rng", ""))
