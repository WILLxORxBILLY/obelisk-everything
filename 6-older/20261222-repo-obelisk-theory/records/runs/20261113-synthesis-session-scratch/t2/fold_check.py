"""Least gain with a lit rest state, by the slow sure way: come down from the top state by repeated substitution (the map keeps order,
so this lands on the greatest rest state) and bisect on the gain. Scratch."""
import sys, math
from trunk2 import Trunk
def lit(T, gam, itmax=200000, tol=1e-12):
    x = T.top(gam)
    for it in range(itmax):
        xn = T.fmap(x, gam)
        d = max(abs(a-b) for a, b in zip(x, xn)); x = xn
        if max(x) < 1e-9: return False, x
        if d <= tol*max(x): return True, x
    return max(x) > 1e-6, x
def least(T, lo=1.0, hi=8.0, tol=2e-4):
    assert lit(T, hi)[0]
    while hi - lo > tol:
        mid = 0.5*(lo+hi)
        if lit(T, mid)[0]: hi = mid
        else: lo = mid
    return lo, hi
if __name__ == "__main__":
    rules = sys.argv[1]; ns = [int(v) for v in sys.argv[2].split(",")]
    for rule in rules:
        for n in ns:
            T = Trunk(n, rule)
            lo, hi = least(T)
            ok1, x1 = lit(T, 1.0)
            print(f"rule {rule} n={n:3d}: least gain between {lo:.4f} and {hi:.4f}; at gain 1 the run from the top ends {'lit' if ok1 else 'silent'}", flush=True)
