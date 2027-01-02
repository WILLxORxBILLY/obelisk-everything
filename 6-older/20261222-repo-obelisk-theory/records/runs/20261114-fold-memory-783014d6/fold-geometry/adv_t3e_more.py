"""Adversary: T3e continued. Exact zero-frequency memory ratio at larger M (12 columns, as T3e), 6 draws."""
import numpy as np
from scipy.linalg import null_space

_src = open("/private/tmp/claude-501/-Users-will-Developer-obelisk/783014d6-035d-4b31-a5ed-c10adf3bc009/"
            "scratchpad/fold-geometry/adv_t3e.py").read()
exec(_src[_src.index("def graph"):_src.index("def measures")])   # the same graph builder, without its run loop

print("== larger M, 12 columns, 6 draws")
for M in (24, 48, 96, 144):
    out = []
    for d in range(6):
        G, A, B, P = graph(12, M, 7000 * M + d)
        R = P.T / M
        K0 = null_space(P)
        v = np.cos(2 * np.pi * np.arange(12) / 12)
        Nq, Mq = P @ B @ K0, K0.T @ B @ R
        c1 = v @ Nq @ np.linalg.solve(-(K0.T @ A @ K0), Mq) @ v
        kf = v @ Nq @ np.linalg.solve(-(K0.T @ G @ K0), Mq) @ v
        g = v @ P @ G @ R @ v
        out.append((c1 / g, kf / g))
    o = np.array(out)
    print(f"M={M:4d}: first-order {o[:,0].mean():+.3e} (sd {o[:,0].std():.1e}) | exact zero-freq {o[:,1].mean():+.3e} (sd {o[:,1].std():.1e})")
