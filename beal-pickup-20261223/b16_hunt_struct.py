"""Structured B-only search (section 42): the lattice-form HiGHS model of b16_hunt_fixedA.py, strengthened by the
necessary class laws as linear constraints:
  - mod 7 (A translated into class 0): B's counts c_r in the nonzero classes satisfy r*c_r = kappa (mod 7) for one
    kappa (section 39a); encoded with 7 selector binaries and integer slacks;
  - mod 3: B's class counts must be one of the splits the cube-root law allows for A's class counts (b16_local3c.splits);
    encoded with selector binaries.
These are implied by the integer equations, so they cut no solution; they tighten the relaxation."""
import sys, time, json
import numpy as np, highspy
from fractions import Fraction as Fr
from b16_hunt_fixedA import kernel_B, check
from b16_local3c import splits as split3
def mod7_law_holds(A, B):
    assert all(a % 7 == A[0] % 7 for a in A)
    c = [sum(1 for x in B if (x - A[0]) % 7 == r) for r in range(7)]
    return len({(r * c[r]) % 7 for r in range(1, 7)}) == 1
def solve_B_struct(A, m, lo, hi, secs, threads=1):
    kf = kernel_B(A, m, lo, hi)
    if kf is None: return "no integral target", None
    xs, x0, ker = kf; n = len(xs); r2 = len(ker)
    base = A[0] % 7
    a3 = tuple(sum(1 for x in A if x % 3 == r) for r in range(3))
    opts3 = [bb for aa, bb in split3(m, 7) if aa == a3]
    if not opts3: return "Infeasible", None
    h = highspy.Highs(); h.setOptionValue("output_flag", False); h.setOptionValue("time_limit", float(secs)); h.setOptionValue("threads", threads)
    inf = highspy.kHighsInf
    # variables: lambda (r2) | kappa selectors (7) | mod-7 slacks y_r (6) | mod-3 selectors (len opts3)
    nk, ny, n3 = 7, 6, len(opts3)
    lb = [-1e5] * r2 + [0] * nk + [0] * ny + [0] * n3
    ub = [1e5] * r2 + [1] * nk + [m] * ny + [1] * n3
    nv = len(lb)
    h.addVars(nv, np.array(lb, dtype=float), np.array(ub, dtype=float))
    h.changeColsIntegrality(nv, np.arange(nv, dtype=np.int32), np.array([highspy.HighsVarType.kInteger] * nv))
    K0, Y0, T0 = r2, r2 + nk, r2 + nk + ny
    for i in range(n):                                     # 0 <= c_i <= m
        idx = [t for t in range(r2) if ker[t][i]]
        h.addRow(float(-x0[i]), float(m - x0[i]), len(idx), np.array(idx, dtype=np.int32), np.array([float(ker[t][i]) for t in idx]))
    def class_sum(pred):                                   # sum of c_i over a class, as (const, {var: coef})
        const = 0; coef = {}
        for i, x in enumerate(xs):
            if pred(x):
                const += x0[i]
                for t in range(r2):
                    if ker[t][i]: coef[t] = coef.get(t, 0) + ker[t][i]
        return const, coef
    h.addRow(1.0, 1.0, nk, np.arange(K0, K0 + nk, dtype=np.int32), np.ones(nk))
    for r in range(1, 7):
        const, coef = class_sum(lambda x, r=r: (x - base) % 7 == r)
        rinv = pow(r, -1, 7)
        # sum_r c = sum_kappa z_kappa * (kappa * rinv mod 7) + 7 y_r
        idx = list(coef) + [K0 + k for k in range(nk)] + [Y0 + r - 1]
        val = [float(coef[t]) for t in coef] + [-float((k * rinv) % 7) for k in range(nk)] + [-7.0]
        h.addRow(float(-const), float(-const), len(idx), np.array(idx, dtype=np.int32), np.array(val))
    h.addRow(1.0, 1.0, n3, np.arange(T0, T0 + n3, dtype=np.int32), np.ones(n3))
    for cl in range(3):
        const, coef = class_sum(lambda x, cl=cl: x % 3 == cl)
        idx = list(coef) + [T0 + o for o in range(n3)]
        val = [float(coef[t]) for t in coef] + [-float(opts3[o][cl]) for o in range(n3)]
        h.addRow(float(-const), float(-const), len(idx), np.array(idx, dtype=np.int32), np.array(val))
    h.run()
    if h.getInfo().primal_solution_status == 2:
        sol = h.getSolution().col_value
        lam = [round(v) for v in sol[:r2]]
        X = [x0[i] + sum(ker[t][i] * lam[t] for t in range(r2)) for i in range(n)]
        if min(X) >= 0:
            return "found", [x for x, c in zip(xs, X) for _ in range(c)]
    return h.modelStatusToString(h.getModelStatus()), None
if __name__ == "__main__":
    from b16_hunt_fixedA import solve_B
    known = json.load(open('b16_highs_found.json')) + [json.load(open('b16_hunt_found_m40.json')), json.load(open('b16_hunt_found_m47.json'))]
    print("mod-7 law on every known partner:", all(mod7_law_holds(k['A'], k['B']) for k in known))
    for k in known[:9]:
        A, m = k['A'], k['m']
        t0 = time.time(); st, B = solve_B_struct(A, m, min(A) - 16, max(A) + 16, 300); t1 = time.time() - t0
        print(f"known m={m} A={A}: structured {st} in {t1:.1f}s; exact check {check(A, B) if B else '-'}", flush=True)
