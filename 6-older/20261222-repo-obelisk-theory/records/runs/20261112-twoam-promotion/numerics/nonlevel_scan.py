# tracker #183. Agent-written (session e13cf057, 2026-11-12). A check run before the brief was written.
from fractions import Fraction as F
import math, sys
sys.argv = ['x']
src = open('nonlevel_exact.py').read().split("for (n, m, L, H) in")[0]
exec(src)
hits = []
for n in (2, 3, 4):
    for m in range(1, n):
        for Ld in (2, 4, 10, 20, 50, 100, 1000):
            for num in (11, 12, 13, 15, 20, 30, 40, 60):
                L = F(1, Ld); H = L * F(num, 10)
                r = build(n, m, L, H)
                if r is None: continue
                gam, lam = r
                ok_e, ok_B, e, store = check_full(n, m, L, H, gam, lam)
                hits.append((n, m, L, H, gam, lam, ok_e and ok_B))
print(len(hits), "exact non-level resting states found on the grid")
hits.sort(key=lambda h: (h[0], len(str(h[4])) + len(str(h[5]))))
seen = set()
for (n, m, L, H, gam, lam, ok) in hits:
    if (n, m) in seen: continue
    seen.add((n, m))
    fold = 2 + 4 * math.sqrt(float(lam))
    print(f" n={n} m={m} L={L} H={H}: gain={gam} (~{float(gam):.2f}), loss={lam} (~{float(lam):.5f}), uptake 1, fold ~{fold:.3f}; exact resting state of the full place system: {ok}")
print("smallest gain among hits per n:", {n: round(min(float(h[4]) for h in hits if h[0] == n), 3) for n in set(h[0] for h in hits)})
