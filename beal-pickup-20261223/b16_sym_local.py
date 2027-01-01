"""Local test for symmetric short lists (section 45).  Centre A at its middle entry: A = 7*{0, +-a1, +-a2, +-a3}, B any
m integers.  Equal means 1..6 over Z give 7*S_j(B) = m*S_j(A), with S_j(A) = 0 for odd j and 2*sum (7 a_i)^j for even j.
Mod p^N both sides are fixed by the residues of the a_i and of the entries of B mod p^N.  Lowest form at p (p = 2, 3, 5):
if every a_i and every entry of B is divisible by p, then ((A)/p, B/p) is again a symmetric partner of the same length
(A/p = 7*{0, +-a_i/p}), so a counterexample can be taken in lowest form at each p separately.
Unknowns: one residue per a_i (binaries), counts of B's residues; HiGHS.  INFEASIBLE for some p, N => no symmetric
partner at length m.  Usage: b16_sym_local.py m p N [N ...]"""
import sys, numpy as np, highspy
def test(m, p, N, secs=1200):
    q = p ** N; R = range(q)
    nx = 3 * q; ny = q; nk = 6; nz = 1; nv = nx + ny + nk + nz
    X = lambda i, r: i * q + r; Y = lambda r: nx + r; K = lambda j: nx + ny + j - 1; Zv = nx + ny + nk
    lb = [0.0] * nx + [0.0] * ny + [-1e9] * nk + [0.0]; ub = [1.0] * nx + [float(m)] * ny + [1e9] * nk + [1.0]
    h = highspy.Highs(); h.setOptionValue("output_flag", False); h.setOptionValue("time_limit", float(secs))
    h.addVars(nv, np.array(lb), np.array(ub))
    h.changeColsIntegrality(nv, np.arange(nv, dtype=np.int32), np.array([highspy.HighsVarType.kInteger] * nv))
    def row(d, lo, hi): h.addRow(lo, hi, len(d), np.array(list(d), dtype=np.int32), np.array([float(v) for v in d.values()]))
    for i in range(3): row({X(i, r): 1 for r in R}, 1, 1)
    row({Y(r): 1 for r in R}, m, m)
    for j in range(1, 7):
        d = {Y(r): (7 * pow(r, j, q)) % q for r in R}
        if j % 2 == 0:
            for i in range(3):
                for r in R: d[X(i, r)] = (-m * 2 * pow(7 * r, j, q)) % q
        d[K(j)] = -q; d = {k: v for k, v in d.items() if v}; row(d, 0, 0)
    # lowest form at p: some a_i not divisible by p (z = 1) or some entry of B not divisible by p (z = 0)
    row({**{X(i, r): 1 for i in range(3) for r in R if r % p}, Zv: -1}, 0, 1e9)
    row({**{Y(r): 1 for r in R if r % p}, Zv: 1}, 1, 1e9)
    h.run(); return h.modelStatusToString(h.getModelStatus())
if __name__ == "__main__":
    m, p = int(sys.argv[1]), int(sys.argv[2])
    for N in map(int, sys.argv[3:]):
        st = test(m, p, N); print(f"m={m} p={p} mod {p}^{N}: {st}", flush=True)
        if st == "Infeasible": break
