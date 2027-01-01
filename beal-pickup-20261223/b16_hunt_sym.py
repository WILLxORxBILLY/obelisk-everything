"""Section 42, symmetric mode: A = 7*{0, +-a1, +-a2, +-a3} and B symmetric about 0 (pairs +-y, plus z zeros).
Odd power means vanish on both; the rest is 4 linear equations in the pair counts c_y (y = 1..Y):
  sum c_y = (m - z)/2,   sum c_y y^(2k) = m * 7^(2k-1) * sum_i a_i^(2k)   (k = 1, 2, 3).
The zero count z is one more unknown (z + 2 sum c_y = m). Solved exactly in lattice form (LLL kernel) with HiGHS.
Short lists failing the class laws at 2, 3 or 5 are skipped (necessary conditions).
Usage: b16_hunt_sym.py m Kfrom Kto e secs     (a3 = K is the largest half-value; all a1 <= a2 <= K)"""
import sys, time, json, itertools
import numpy as np, highspy
from fpylll import IntegerMatrix, LLL
from fractions import Fraction as Fr
from b16_hunt_fixedA import check

def kernel(rows, rhs):
    n = len(rows[0]); r = len(rows); N = 10 ** 40; N1 = 10 ** 6
    Bm = IntegerMatrix(n + 1, n + 1 + r)
    for i in range(n):
        Bm[i, i] = 1
        for q in range(r): Bm[i, n + 1 + q] = N * rows[q][i]
    Bm[n, n] = N1
    for q in range(r): Bm[n, n + 1 + q] = -N * rhs[q]
    LLL.reduction(Bm)
    vecs = [[Bm[i, j] for j in range(n + 1 + r)] for i in range(n + 1)]
    ker = [v[:n] for v in vecs if v[n] == 0 and all(x == 0 for x in v[n + 1:])]
    part = [v for v in vecs if abs(v[n]) == N1 and all(x == 0 for x in v[n + 1:])]
    if not part: return None
    t = part[0][n] // N1
    return [t * x for x in part[0][:n]], ker

def solve_sym(a, m, Y, secs):
    """unknowns: z = number of zeros in B (index 0) and the pair counts c_y, y = 1..Y"""
    S = [m * 7 ** (2 * k - 1) * sum(x ** (2 * k) for x in a) for k in (1, 2, 3)]
    ys = list(range(0, Y + 1))
    rows = [[1] + [2] * Y] + [[0] + [y ** (2 * k) for y in ys[1:]] for k in (1, 2, 3)]
    kf = kernel(rows, [m] + S)
    if kf is None: return "Infeasible", None
    x0, ker = kf; r2 = len(ker); n = Y + 1
    h = highspy.Highs(); h.setOptionValue("output_flag", False); h.setOptionValue("time_limit", float(secs)); h.setOptionValue("threads", 1)
    h.addVars(r2, np.array([-1e6] * r2, dtype=float), np.array([1e6] * r2, dtype=float))
    h.changeColsIntegrality(r2, np.arange(r2, dtype=np.int32), np.array([highspy.HighsVarType.kInteger] * r2))
    for i in range(n):
        idx = [t for t in range(r2) if ker[t][i]]
        ub = m if i == 0 else m // 2
        h.addRow(float(-x0[i]), float(ub - x0[i]), len(idx), np.array(idx, dtype=np.int32), np.array([float(ker[t][i]) for t in idx]))
    h.run()
    if h.getInfo().primal_solution_status == 2:
        lam = [round(v) for v in h.getSolution().col_value[:r2]]
        c = [x0[i] + sum(ker[t][i] * lam[t] for t in range(r2)) for i in range(n)]
        if min(c) >= 0:
            B = [0] * c[0] + [sgn * y for y, cy in zip(ys[1:], c[1:]) for sgn in (1, -1) for _ in range(cy)]
            return "found", sorted(B)
    return h.modelStatusToString(h.getModelStatus()), None

if __name__ == "__main__":
    if sys.argv[1] == "test":
        for A, m in (([-14, -7, -7, 0, 7, 7, 14], 39), ([-21, -7, -7, 0, 7, 7, 21], 71)):
            a = sorted(abs(x) // 7 for x in A if x > 0)
            t0 = time.time(); st, B = solve_sym(a, m, 7 * max(a) + 12, 120)
            print(f"known symmetric A={A} m={m}: {st} ({time.time()-t0:.1f}s); exact check {check(A, B) if B else '-'}", flush=True)
        sys.exit()
    m, K0, K1, e, secs = map(int, sys.argv[1:6])
    # class laws at 3 (cube root), 2 (mod 64) and 5 (fifth root): necessary conditions on A's class counts
    from b16_local3c import splits as split3
    from b16_open_local import digits5
    SPL3 = {}
    for aa, bb in split3(m, 7): SPL3.setdefault(aa, []).append(bb)
    def comps(n, k):
        if k == 1: yield (n,); return
        for i in range(n + 1):
            for rest in comps(n - i, k - 1): yield (i,) + rest
    B5 = set(digits5([7 * x for x in b]) for b in comps(m, 5))
    def cls(A, p): return tuple(sum(1 for x in A if x % p == r) for r in range(p))
    def class_ok(A):
        a2 = cls(A, 2)[0]
        ok2 = (1 <= a2 <= 6) and any((m * a2 - 7 * be) % 64 == 0 for be in range(m + 1))
        return ok2 and cls(A, 3) in SPL3 and digits5([m * x for x in cls(A, 5)]) in B5
    log = open(f"b16_hunt_sym_m{m}_K{K0}-{K1}.out", "w")
    def say(s): print(s, flush=True); log.write(s + "\n"); log.flush()
    t0 = time.time(); tally = {}; n = 0
    for K in range(K0, K1 + 1):
        for a1, a2 in itertools.combinations_with_replacement(range(0, K + 1), 2):
            a = [a1, a2, K]; A = sorted([0] + [7 * x for x in a] + [-7 * x for x in a])
            if not class_ok(A):
                tally["class laws fail"] = tally.get("class laws fail", 0) + 1; continue
            st, B = solve_sym(a, m, 7 * K + e, secs); n += 1
            tally[st] = tally.get(st, 0) + 1
            if B and check(A, B):
                say(f"FOUND m={m}: A={A} B={B}"); json.dump({"m": m, "A": A, "B": B}, open(f"b16_hunt_found_m{m}.json", "w")); sys.exit()
            if st != "Infeasible":
                with open(f"b16_hunt_undecided_m{m}.jsonl", "a") as fu: fu.write(json.dumps({"K": K, "A": A, "status": st, "mode": "symmetric"}) + "\n")
        say(f"m={m} symmetric, half-values up to K={K}: {n} short lists searched so far, outcomes {tally} ({time.time()-t0:.0f}s)")
    say(f"m={m} symmetric K={K0}..{K1}: none; outcomes {tally} ({time.time()-t0:.0f}s)")
