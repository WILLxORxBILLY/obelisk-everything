# tracker #183. Agent-written (session e13cf057, 2026-11-12). A check run before the brief was written.
# Cheap test (session e13cf057): the flat-slice cone with stores at an even split (C-058's system, scale 1/n).
# By "one profile used twice" with half cells on the surface, a resting state is fixed by one surface profile B:
#   B_k = SB( (1/(2n)) * sum_l g( (B_k + B_l)/2 ) ),  SB(I) = kap I^2/(kap I + lam),  g(b) = gam b/(1+b).
# (1) check that reduction against the full place system; (2) search for resting states that are not level.
import random, math
def g(b, gam): return gam * b / (1 + b)
def SB(I, kap, lam): return kap * I * I / (kap * I + lam)
def surf(B, gam, kap, lam):
    n = len(B)
    return [SB(sum(g((B[k] + B[l]) / 2, gam) for l in range(n)) / (2 * n), kap, lam) for k in range(n)]
def full_send(n, gam, kap, lam, e):   # the place system of C-058, places (i,j), j<=i, half weight on the diagonal
    pl = [(i, j) for i in range(n) for j in range(i + 1)]
    arr = [0.0] * n
    for x, (i, j) in enumerate(pl):
        t = (1.0 if j < i else 0.5) * e[x] / n; arr[i] += 0.5 * t; arr[j] += 0.5 * t
    back = [SB(a, kap, lam) for a in arr]
    return [g(0.5 * back[i] + 0.5 * back[j], gam) for (i, j) in pl], back, pl
# (1) reduction check
random.seed(5); n = 5; gam, kap, lam = 6.0, 1.0, 0.25
e = [random.uniform(0, gam) for _ in range(n * (n + 1) // 2)]
e1, back, pl = full_send(n, gam, kap, lam, e)          # after one application e1 = g of a one-profile-twice field
e2, back2, _ = full_send(n, gam, kap, lam, e1)
B2 = surf(back, gam, kap, lam)
print("reduction: surface map of the profile equals the profile of the next send, worst gap", max(abs(a - b) for a, b in zip(B2, back2)))
# (2) Newton search for non-level fixed points of the surface map
def newton(B, gam, kap, lam, iters=60):
    n = len(B)
    for _ in range(iters):
        F = [a - b for a, b in zip(surf(B, gam, kap, lam), B)]
        if max(abs(x) for x in F) < 1e-12: return B, True
        J = []
        h = 1e-7
        for c in range(n):
            Bp = B[:]; Bp[c] += h
            Fp = [a - b for a, b in zip(surf(Bp, gam, kap, lam), Bp)]
            J.append([(Fp[r] - F[r]) / h for r in range(n)])
        # solve J^T d = -F  (J stored by columns)
        A = [[J[c][r] for c in range(n)] + [-F[r]] for r in range(n)]
        try:
            for c in range(n):
                p = max(range(c, n), key=lambda r: abs(A[r][c])); A[c], A[p] = A[p], A[c]
                if abs(A[c][c]) < 1e-14: raise ZeroDivisionError
                for r in range(n):
                    if r != c:
                        f = A[r][c] / A[c][c]; A[r] = [x - f * y for x, y in zip(A[r], A[c])]
            d = [A[r][n] / A[r][r] for r in range(n)]
        except ZeroDivisionError: return B, False
        B = [max(0.0, b + x) for b, x in zip(B, d)]
    return B, max(abs(a - b) for a, b in zip(surf(B, gam, kap, lam), B)) < 1e-10
for kap, lam in ((1.0, 0.05), (1.0, 0.25), (1.0, 1.0)):
    fold = 2 + 4 * math.sqrt(lam / kap)
    for gam in (3.5, 4.0, 5.0, 6.0, 10.0, 30.0, 100.0, 1000.0):
        if gam <= fold: continue
        found = set(); nonlevel = 0; worst = None
        for n in (2, 3, 4, 6):
            for trial in range(400):
                top = SB(gam / 2, kap, lam)
                B0 = [random.choice([random.uniform(0, 0.2 * top), random.uniform(0, top)]) for _ in range(n)]
                B, ok = newton(B0, gam, kap, lam)
                if not ok: continue
                spread = max(B) - min(B)
                if spread > 1e-6:
                    nonlevel += 1; worst = (n, [round(b, 5) for b in B])
                else: found.add(round(B[0], 5))
        print(f" uptake {kap} loss {lam} (fold {fold:.3f}) gain {gam}: level states found {sorted(found)}; resting states that are not level: {nonlevel}" + (f"  e.g. {worst}" if worst else ""))
