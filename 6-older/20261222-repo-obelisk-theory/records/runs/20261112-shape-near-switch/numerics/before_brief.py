# tracker #177. Agent-written (session e13cf057, 2026-11-12). The check run before the brief was written.
# Cheap test: does the lit state's shape tend to the leading pattern's as the switch is approached?
import sys
sys.path.insert(0, '.')
from lit import setup, top, apply
def lit2(pl, a, w, p, n, gam, e0, iters=400000, tol=1e-15):
    e = e0
    for _ in range(iters):
        b, D = apply(pl, a, w, p, e, n)
        e2 = [gam * x / (1 + x) for x in b]
        d = max(abs(u - v) for u, v in zip(e, e2)); e = e2
        if d < tol * max(e2): break
    return e, D
for axis, p, n in ((False, 0.7, 12), (True, 0.5, 10), (True, 0.5, 20)):
    pl, a, w, area = setup(n, p, axis); lam, v = top(pl, a, w, p, n, iters=6000)
    out = []
    for mult in (1.5, 1.2, 1.1, 1.05, 1.02, 1.01, 1.005):
        eps = mult - 1
        e, D = lit2(pl, a, w, p, n, mult / lam, [eps * x for x in v])
        r = [x / y for x, y in zip(e, v)]
        out.append(f"{mult}: {max(r)/min(r) - 1:.5f}")
    print(("axis" if axis else "flat"), f"p={p} n={n}: spread of (lit state / leading pattern) minus one, by gain over switch ->", "; ".join(out))
