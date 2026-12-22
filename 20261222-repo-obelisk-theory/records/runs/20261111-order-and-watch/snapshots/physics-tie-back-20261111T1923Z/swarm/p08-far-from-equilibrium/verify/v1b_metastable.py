"""Verifier: is 'c < q1 => no rest state at all' (T7-a iv) general? Search for a local minimum of F
at c = 0.5 q1 for larger T, same geometry as v1_frame.py (imported by runpy, output silenced)."""
import numpy as np, runpy, io, contextlib
from scipy.optimize import root
with contextlib.redirect_stdout(io.StringIO()):
    g = runpy.run_path("v1_frame.py")
K, Q, q1, n = g["K"], g["Q"], g["q1"], g["n"]
c = 0.5*q1
for T in (2.0, 3.0, 5.0, 10.0):
    gr = lambda v: c*np.exp(v) - Q@np.exp(v) + T*(v+1)
    best = None
    for s0 in (1e-3, 1e-2, 0.05, 0.1, 0.3):
        sol = root(gr, np.log(np.full(n, s0)), tol=1e-13)
        u = np.exp(sol.x)
        if np.linalg.norm(gr(sol.x)) < 1e-9:
            H = c*np.eye(n) - Q + T*np.diag(1/u)
            best = (u.max(), np.linalg.eigvalsh(H).min()); break
    # also check: gradient flow from the rest point perturbed stays
    print(f"T={T}: rest point {'found' if best else 'not found'}" + (f", max u={best[0]:.4f}, min Hess eig={best[1]:.4f} ({'local min: metastable rest' if best[1]>0 else 'saddle'})" if best else ""))
