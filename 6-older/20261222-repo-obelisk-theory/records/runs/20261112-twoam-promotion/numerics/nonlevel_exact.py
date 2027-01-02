# tracker #183. Agent-written (session e13cf057, 2026-11-12). A check run before the brief was written.
# Exact rational example of a resting state that is not level, for the flat-slice cone with stores at an even split
# (C-058's coneSys with scale 1/n; family patch: share = store, store rests at kap I/(kap I + lam); answer gam b/(1+b)).
from fractions import Fraction as F
import math
def g1(b): return b / (1 + b)
def build(n, m, L, H):
    M = (L + H) / 2
    cL = F(1, 2 * n) * ((n - m) * g1(L) + m * g1(M)); cH = F(1, 2 * n) * ((n - m) * g1(M) + m * g1(H))
    den = cL * cL / L - cH * cH / H
    if den == 0: return None
    gam = (cL - cH) / den
    if gam <= 0: return None
    lam = gam * cL * (gam * cL - L) / L          # with kap = 1
    if lam <= 0: return None
    return gam, lam
def check_full(n, m, L, H, gam, lam):
    # full place system: places (i,j), j<=i, half weight on the diagonal; patches 0..n-m-1 at L, the rest at H
    B = [L] * (n - m) + [H] * m
    pl = [(i, j) for i in range(n) for j in range(i + 1)]
    e = [gam * g1((B[i] + B[j]) / 2) for (i, j) in pl]                 # sending = answer to what returns
    arr = [F(0)] * n
    for x, (i, j) in enumerate(pl):
        t = (F(1) if j < i else F(1, 2)) * e[x] / n; arr[i] += t / 2; arr[j] += t / 2
    store = [a / (a + lam) for a in arr]                               # resting store, kap = 1
    back = [s * a for s, a in zip(store, arr)]
    e2 = [gam * g1((back[i] + back[j]) / 2) for (i, j) in pl]
    return e == e2, back == B, e, store
for (n, m, L, H) in ((3, 1, F(1, 10), F(1, 2)), (3, 1, F(1, 20), F(1, 4)), (4, 1, F(1, 10), F(1, 2)), (3, 1, F(1, 4), F(1)), (2, 1, F(1, 10), F(1, 2)), (3, 2, F(1, 10), F(1, 2))):
    r = build(n, m, L, H)
    if r is None: print(f"n={n} m={m} L={L} H={H}: no positive gain and loss"); continue
    gam, lam = r
    ok_e, ok_B, e, store = check_full(n, m, L, H, gam, lam)
    fold = 2 + 4 * math.sqrt(float(lam))
    print(f"n={n} m={m} L={L} H={H}: gain={gam} (~{float(gam):.3f}), loss={lam} (~{float(lam):.4f}), uptake 1; fold ~{fold:.3f}; above fold: {float(gam) > fold}; resting state of the full place system exactly: {ok_e and ok_B}; sendings range {float(min(e)):.4f} to {float(max(e)):.4f}; stores {[str(s) for s in store]}")
