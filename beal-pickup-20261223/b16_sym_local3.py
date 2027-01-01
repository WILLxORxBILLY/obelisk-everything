"""Section 45: the centred 3-adic test of section 22 (b16_local3c.test_split), strengthened for symmetric short lists.
A = c0 + 7*{0, +-a1, +-a2, +-a3}; translate so that c0 = 0 (mod 3) and centre there: the mean of A is c0, the deviations of
A are d = 0, +-7a_i.  Added, exactly:
  - A's deviation residues come in pairs r, -r, plus the centre 0 (so the count at residue 0 of the zero class is odd);
  - sum over B of (b - c0)^j = (m/7) * sum over A of d^j = 0 for odd j, so for odd j the congruence on B holds at B's own
    precision, not the lower one that A's side allows.
Deviation class vector of A: (1 + 2k, 3 - k, 3 - k), k = number of a_i divisible by 3; B's class vector: any split that
b16_local3c.splits allows with it, lowest form (not all of A and B in one class).  INFEASIBLE for every pair and every k
=> no symmetric partner at length m.  Usage: b16_sym_local3.py m K [K ...]"""
import sys
from ortools.sat.python import cp_model
from b16_local3c import splits, v3
def test_sym(m, n, a, b, K, secs):
    J = n - 1; q = 3 ** K
    def prec(cnt, j): return K + v3(j) if cnt[1] + cnt[2] > 0 else K + j
    P = [min(prec(b, j), prec(a, j) - 1 + v3(m)) for j in range(1, J + 1)]
    M = cp_model.CpModel()
    def part(cnt, name):
        nzv = {r: M.NewIntVar(0, max(cnt[r % 3], 0), f"{name}n{r}") for r in range(q) if r % 3}
        zv = {r: M.NewIntVar(0, cnt[0], f"{name}z{r}") for r in range(q)}
        for c in (1, 2): M.Add(sum(v for r, v in nzv.items() if r % 3 == c) == cnt[c])
        M.Add(sum(zv.values()) == cnt[0]); return nzv, zv
    Bn, Bz = part(b, "B"); An, Az = part(a, "A")
    for r in An: M.Add(An[r] == An[(q - r) % q])                       # +-d pairs (unit deviations)
    for r in Az: M.Add(Az[r] == Az[(q - r) % q])                       # +-d pairs (deviations 3y)
    h = M.NewIntVar(0, n, "half"); M.Add(Az[0] == 2 * h + 1)           # the centre
    for j in range(1, J + 1):
        if j % 2:                                                       # B's odd sums vanish exactly
            Qm = 3 ** prec(b, j)
            lhs = sum(pow(r, j, Qm) * v for r, v in Bn.items()) + sum(pow(3 * r, j, Qm) * v for r, v in Bz.items())
            k = M.NewIntVar(-10 ** 12, 10 ** 12, f"k{j}"); M.Add(lhs == Qm * k); continue
        Qm = 3 ** P[j - 1]; inv = pow(n, -1, Qm)
        lhs = sum(pow(r, j, Qm) * v for r, v in Bn.items()) + sum(pow(3 * r, j, Qm) * v for r, v in Bz.items())
        rhs = sum((m * inv * pow(r, j, Qm)) % Qm * v for r, v in An.items()) + sum((m * inv * pow(3 * r, j, Qm)) % Qm * v for r, v in Az.items())
        k = M.NewIntVar(-10 ** 12, 10 ** 12, f"k{j}"); M.Add(lhs - rhs == Qm * k)
    S = cp_model.CpSolver(); S.parameters.max_time_in_seconds = secs; S.parameters.num_workers = 2
    return S.StatusName(S.Solve(M))
if __name__ == "__main__":
    m = int(sys.argv[1])
    for kk in (0, 1, 2, 3):
        a = (1 + 2 * kk, 3 - kk, 3 - kk)
        sp = [bb for aa, bb in splits(m, 7) if aa == a]
        for K in map(int, sys.argv[2:]):
            res = {bb: test_sym(m, 7, a, bb, K, 900) for bb in sp}
            alive = [bb for bb, st in res.items() if st != "INFEASIBLE"]
            print(f"m={m} A deviation classes {a}: {len(sp)} B splits; mod 3^{K}: {len(sp) - len(alive)} infeasible, alive {alive[:4]}{' ...' if len(alive) > 4 else ''}", flush=True)
            if not alive: break
            sp = alive
