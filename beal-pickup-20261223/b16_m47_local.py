"""Section 39: local solutions for length 47 at p = 7 (the hypotheses of Wooley's Theorem 1.1).
Short list A_c = 7*{0,+-1,+-2,+-3}; long list B_c = {0} u {+-y_1..+-y_23} (symmetric, 47 entries).
Odd power sums vanish on both sides; the even ones need, for e = 1, 2, 3,
     F_e(y) = sum_i y_i^(2e) - T_e = 0,     T_e = 47 * 7^(2e-1) * P_e,  P_e = 1 + 2^(2e) + 3^(2e).
p-adic part: a solution of F = 0 modulo p^(2d+1), where d = v_p of the 3x3 Jacobian minor on the
core y = 1, 2, 3, lifts by Hensel's lemma to an exact p-adic solution (d = 8 at 2, 3 at 3, 1 at 5,
0 at every p >= 7).  Found as multiplicities k_y of small y by CP-SAT, then checked exactly here."""
from fractions import Fraction as Fr
from ortools.sat.python import cp_model
import json, math

P = [1 + 2**(2*e) + 3**(2*e) for e in (1, 2, 3)]
T = [47 * 7**(2*e - 1) * P[e - 1] for e in (1, 2, 3)]
def vp(n, p):
    n = abs(n); v = 0
    if n == 0: return 10**9
    while n % p == 0: n //= p; v += 1
    return v
core = [1, 2, 3]
def minor(ys):           # det [2e * y^(2e-1)]_{e=1..3, y in ys}
    M = [[2*e * y**(2*e - 1) for y in ys] for e in (1, 2, 3)]
    a, b, c = M
    return (a[0]*(b[1]*c[2]-b[2]*c[1]) - a[1]*(b[0]*c[2]-b[2]*c[0]) + a[2]*(b[0]*c[1]-b[1]*c[0]))
D = minor(core)
primes = [p for p in range(2, 80) if all(p % q for q in range(2, int(p**.5) + 1))]
out = {}
for p in primes:
    if p == 79: break
    d = vp(D, p); E = 2*d + 1; mod = p**E
    Y = 40
    m = cp_model.CpModel()
    k = [m.NewIntVar(0, 23, f"k{y}") for y in range(Y + 1)]
    m.Add(sum(k) == 23)
    for y in core: m.Add(k[y] >= 1)
    for e in (1, 2, 3):
        w = m.NewIntVar(-10**12 // mod - 1, 10**12 // mod + 1, f"w{e}")
        m.Add(sum(k[y] * y**(2*e) for y in range(Y + 1)) == T[e - 1] + mod * w)
    s = cp_model.CpSolver(); s.parameters.max_time_in_seconds = 120; s.parameters.num_workers = 8
    st = s.Solve(m)
    if st not in (cp_model.OPTIMAL, cp_model.FEASIBLE):
        out[p] = None; print(f"p={p}: NOT FOUND ({s.StatusName(st)})"); continue
    ys = [y for y in range(Y + 1) for _ in range(s.Value(k[y]))]
    assert len(ys) == 23 and all(c in ys for c in core)
    resid = [sum(y**(2*e) for y in ys) - T[e - 1] for e in (1, 2, 3)]
    ok = all(r % mod == 0 for r in resid) and vp(D, p) == d
    out[p] = {"d": d, "mod": f"{p}^{E}", "y": ys, "check": ok}
    print(f"p={p:2d}: minor valuation d={d}, solution mod {p}^{E}: {ok}  y = {ys}")
json.dump(out, open("b16_m47_local.json", "w"))
print("targets T_e =", T, " core minor =", D, "=", {q: vp(D, q) for q in (2, 3, 5, 7)})
# Weil range: for p >= 79 the full 47-variable system has a point mod p with 6 distinct coordinates
ok_weil = all(47*math.log(5) + math.log(p**23.5 + p**5) < 41*math.log(p) for p in range(79, 100000))
print("p >= 79: p^41 > 5^47 (p^23.5 + p^5) for 79 <= p < 10^5 (and the gap only widens):", ok_weil)
