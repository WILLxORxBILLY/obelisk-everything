import sys
from concurrent.futures import ThreadPoolExecutor
import thr
n = int(sys.argv[1]); ell = float(sys.argv[2])
jobs = [("A+ strong", lambda: thr.lit_gain(n, ell, 0, dict(e0=-1, q0=5), tol=4e-3)), ("C+ faint", lambda: thr.lit_gain(n, ell, 2, dict(e0=0.01, q0=0.01), tol=4e-3)),
        ("A- tip", lambda: thr.tip_gain(n, ell, 1, tol=4e-3)), ("C- faint", lambda: thr.lit_gain(n, ell, 3, dict(e0=0.01, q0=0.01), tol=4e-3)),
        ("C- strong, inside full", lambda: thr.lit_gain(n, ell, 3, dict(e0=-1, q0=5), tol=4e-3))]
with ThreadPoolExecutor(max_workers=5) as ex:
    for (name, f), val in zip(jobs, ex.map(lambda j: j[1](), jobs)): print(f"n={n} reach {ell:g}: {name}: {val:.3f}", flush=True)
