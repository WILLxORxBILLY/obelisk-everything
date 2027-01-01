"""CP-SAT version of the B-only search (exact integers): multiplicities c_v >= 0 on [lo, hi] with
sum_v c_v C(v - lo, j) = (m/7) sum_A C(a - lo, j), j = 0..6."""
import sys, json, time
from math import comb
from fractions import Fraction as Fr
from ortools.sat.python import cp_model
from b16_hunt_fixedA import check
def solve_B_cpsat(A, m, lo, hi, secs, workers=2):
    xs = list(range(lo, hi + 1)); M = cp_model.CpModel()
    c = [M.NewIntVar(0, m, f"c{x}") for x in xs]
    for j in range(7):
        t = Fr(m, 7) * sum(comb(a - lo, j) for a in A)
        if t.denominator != 1: return "no integral target", None
        M.Add(sum(comb(x - lo, j) * cv for x, cv in zip(xs, c)) == int(t))
    S = cp_model.CpSolver(); S.parameters.max_time_in_seconds = secs; S.parameters.num_workers = workers
    st = S.Solve(M)
    if st in (cp_model.OPTIMAL, cp_model.FEASIBLE):
        return "found", [x for x, cv in zip(xs, c) for _ in range(S.Value(cv))]
    return S.StatusName(st), None
if __name__ == "__main__":
    for line in open(sys.argv[1]).read().splitlines()[:int(sys.argv[3])]:
        d = json.loads(line); A = d["A"]; m = int(sys.argv[2])
        t0 = time.time(); st, B = solve_B_cpsat(A, m, min(A) - 12, max(A) + 12, int(sys.argv[4]))
        print(f"m={m} A={A}: CP-SAT {st} ({time.time()-t0:.0f}s)" + (f" B={B} check {check(A, B)}" if B else ""), flush=True)
