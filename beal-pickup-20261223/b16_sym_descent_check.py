"""Independent check of the step used by the 3-adic descent (section 45): at length m, if every entry of A lies in one
class mod 3, then every entry of B lies in that class too.  Fresh raw-residue model, no centring, solved with HiGHS
(section 22 used CP-SAT on a centred model).  Translate so that A lies in 3Z.  For residues mod 3^N the power b^j mod 3^N
is fixed by b mod 3^N, and the equations 7 * S_j(B) = m * S_j(A) (j = 1..6) hold over Z, so they hold mod 3^N.
Unknowns: counts of A's residues (in 3Z) and B's residues (by class) mod 3^N; B's class counts are one of the splits that
the first-order cube-root law allows with A in one class (b16_local3c.splits).  INFEASIBLE for every such split => B lies
in 3Z as well."""
import sys, numpy as np, highspy
from b16_local3c import splits
def feasible(m, bsplit, N):
    q = 3 ** N; A_res = [r for r in range(q) if r % 3 == 0]
    B_res = {c: [r for r in range(q) if r % 3 == c] for c in range(3)}
    names = [("A", r) for r in A_res] + [("B", c, r) for c in range(3) for r in B_res[c]] + [("k", j) for j in range(1, 7)]
    idx = {v: i for i, v in enumerate(names)}; nv = len(names)
    h = highspy.Highs(); h.setOptionValue("output_flag", False); h.setOptionValue("time_limit", 600.0)
    lb = [0.0] * nv; ub = [float(m)] * nv
    for j in range(1, 7): lb[idx[("k", j)]] = -1e9; ub[idx[("k", j)]] = 1e9
    h.addVars(nv, np.array(lb), np.array(ub))
    h.changeColsIntegrality(nv, np.arange(nv, dtype=np.int32), np.array([highspy.HighsVarType.kInteger] * nv))
    def row(coef, lo, hi):
        ks = list(coef); h.addRow(lo, hi, len(ks), np.array([idx[k] for k in ks], dtype=np.int32), np.array([float(coef[k]) for k in ks]))
    row({("A", r): 1 for r in A_res}, 7, 7)
    for c in range(3): row({("B", c, r): 1 for r in B_res[c]}, bsplit[c], bsplit[c])
    for j in range(1, 7):                      # 7 S_j(B) - m S_j(A) = q * k_j
        coef = {("B", c, r): 7 * pow(r, j, q) for c in range(3) for r in B_res[c]}
        for r in A_res: coef[("A", r)] = -m * pow(r, j, q)
        coef[("k", j)] = -q; row(coef, 0, 0)
    h.run(); return h.modelStatusToString(h.getModelStatus())
if __name__ == "__main__":
    for m in map(int, sys.argv[1:]):
        sp = [b for a, b in splits(m, 7) if a == (7, 0, 0)]
        for b in sp:
            for N in (3, 4, 5):
                st = feasible(m, b, N); print(f"m={m} A in one class, B split {b}: mod 3^{N}: {st}", flush=True)
                if st == "Infeasible": break
        if not sp: print(f"m={m}: the first-order law already forces B into A's class", flush=True)
