"""Section 52 (numerical, floating-point HiGHS): which counts, adjacent pairs and pairs every exact non-negative F18 selector
must use (must-hit), m = 4..12.  A block B is must-hit iff no exact selector avoids it; by Farkas, iff some level function y
has E_m[y(J_t)] >= 0 for every t outside B and E_tau[y] < 0.  Floating point: tiny weights (about 1e-6 at small counts)
can be misjudged, so the lists are evidence, not exact certificates."""
import sys, math
import numpy as np, highspy
sys.path.insert(0, '/home/user/obelisk-everything/beal-pickup-20261223')
from f18_process import laws_int
def setup(m):
    T = 2 * m; L = laws_int(m, T)
    P = np.array([[L[t][j] / 2 ** ((m + 1) * t) for t in range(T + 1)] for j in range(m + 1)])
    tau = np.array([1 / math.prod(2 ** i - 1 for i in range(1, j + 1)) for j in range(m + 1)]); tau /= tau.sum()
    return P / tau[:, None]
def feasible_avoiding(A, B):
    nr, nc = A.shape
    h = highspy.Highs(); h.setOptionValue("output_flag", False)
    lb = np.zeros(nc); ub = np.array([0.0 if t in B else highspy.kHighsInf for t in range(nc)])
    h.addVars(nc, lb, ub)
    for j in range(nr):
        idx = np.nonzero(A[j])[0].astype(np.int32)
        h.addRow(1.0, 1.0, len(idx), idx, A[j][idx])
    h.run(); return h.getModelStatus() == highspy.HighsModelStatus.kOptimal
for m in range(4, 13):
    A = setup(m); T = 2 * m
    forced = [t for t in range(T + 1) if not feasible_avoiding(A, {t})]
    pairs = [(a, a + 1) for a in range(T) if a not in forced and a + 1 not in forced and not feasible_avoiding(A, {a, a + 1})]
    print(f"m={m}: forced counts: {forced}; must-hit adjacent pairs (neither forced): {pairs}", flush=True)
print("--- all pairs ---")
import itertools
for m in range(5, 11):
    A = setup(m); T = 2 * m
    forced = [t for t in range(T + 1) if not feasible_avoiding(A, {t})]
    mp = [(a, b) for a, b in itertools.combinations(range(T + 1), 2) if a not in forced and b not in forced and not feasible_avoiding(A, {a, b})]
    print(f"m={m}: forced {forced}; must-hit pairs without a forced count: {len(mp)} of {len(list(itertools.combinations(range(T + 1 - len(forced)), 2)))}: {mp[:12]}", flush=True)
