"""T8: the bargain's rest state as the field is scaled down to zero (alpha * PhiA).
Agent-written (package p08). Run: PYTHONDONTWRITEBYTECODE=1 <venv python> t8_scan.py
Reuses the geometry of t7_frame.py by import of its top part (no side effects beyond printing)."""
import numpy as np, runpy, io, contextlib
with contextlib.redirect_stdout(io.StringIO()):
    g = runpy.run_path("t7_frame.py")
K, PhiA, n, T = g["K"], g["PhiA"], g["n"], g["T"]
Q1 = K @ np.diag(PhiA) @ K.T
c = 2.0 * np.linalg.eigvalsh(Q1).max()
for alpha in (1.0, 0.5, 0.25, 0.1, 0.0):
    Q = alpha * Q1
    u = np.full(n, 0.3)
    for _ in range(40000):
        u = np.maximum(u - 0.02 * (c * u - Q @ u + T * (np.log(u) + 1.0)), 1e-300)
    marg = Q @ u   # lowering of the marginal cost dF/du_i by the shared cast
    print(f"alpha={alpha:4.2f}: rest max/min = {u.max()/u.min():.4f}; "
          f"marginal-cost lowering (Q u)_i ranges {marg.min():.2e}..{marg.max():.2e}; "
          f"corr(u, Qu) = {np.corrcoef(u, marg)[0,1] if alpha>0 else float('nan'):.3f}")
