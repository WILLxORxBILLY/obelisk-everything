"""Exact p-adic search for length-m partners of a fixed short list A (power basis).
Unknowns: m entries mod p^E; constraints sum x_i^j = n_j mod p^E (j = 1..6), n_j = (m/7) S_j(A).
Optional core: six given entries fixed (for the Hensel certificate).  p = 2: native bit-vectors of
width E; p odd: width W with explicit remainders."""
import z3, sys, time, math
from fractions import Fraction as Fr
def targets(A, m, mod):
    out = []
    for j in range(1, 7):
        t = Fr(m, 7) * sum(a**j for a in A)
        out.append(int(t.numerator * pow(t.denominator, -1, mod)) % mod)
    return out
def search(A, m, p, E, core=None, secs=600, seed=0, sym_break=True):
    mod = p**E
    n = targets(A, m, mod)
    s = z3.SolverFor("QF_BV"); s.set("timeout", secs * 1000); s.set("random_seed", seed)
    if p == 2:
        W = E
        X = [z3.BitVec(f"x{i}", W) for i in range(m)]
        def red(e): return e
    else:
        W = 2 * (mod.bit_length()) + 2
        X = [z3.BitVec(f"x{i}", W) for i in range(m)]
        M = z3.BitVecVal(mod, W)
        for x in X: s.add(z3.ULT(x, M))
        def red(e): return z3.URem(e, M)
    fixed = list(core or [])
    for i, c in enumerate(fixed): s.add(X[i] == z3.BitVecVal(c % mod, W))
    free = X[len(fixed):]
    if sym_break:
        for a, b in zip(free, free[1:]): s.add(z3.ULE(a, b))
    pw = [X]
    for j in range(2, 7):
        pw.append([red(a * b) for a, b in zip(pw[-1], X)])
    for j in range(1, 7):
        tot = z3.BitVecVal(0, W)
        for t in pw[j - 1]: tot = red(tot + t)
        s.add(tot == z3.BitVecVal(n[j - 1], W))
    t0 = time.time(); r = s.check(); dt = time.time() - t0
    if r == z3.sat:
        mdl = s.model(); sol = [mdl.eval(x).as_long() for x in X]
        ok = all(sum(x**j for x in sol) % mod == n[j - 1] for j in range(1, 7))
        return "sat", sol, ok, dt
    return str(r), None, None, dt
if __name__ == "__main__":
    A = [7 * u for u in (0, 0, 1, 1, 2, 3, 4)]
    for p, E in ((2, 7), (2, 10), (3, 3), (3, 4)):
        r, sol, ok, dt = search(A, 47, p, E, secs=300)
        print(p, E, r, ok, f"{dt:.0f}s", sol if sol and len(sol) < 60 else "", flush=True)
    Ac = [7 * u for u in (-3, -2, -1, 0, 1, 2, 3)]
    r, sol, ok, dt = search(Ac, 47, 3, 3, secs=300)
    print("A_c control at 3^3 (known infeasible):", r, f"{dt:.0f}s")
