# tracker #182. Agent-written (session e13cf057, 2026-11-12). A check run for the mapping.
# Cheap test (session e13cf057): a reply shared out among the places that fed the patch. Largest value of the round trip.
import sys
sys.path.insert(0, '.')
from lit import setup, top
for axis in (False, True):
    for p in (0.5, 0.7, 0.2):
        out = []
        for n in (6, 12, 24):
            pl, a, w, area = setup(n, p, axis)
            feed = [0.0] * n
            for x, (i, j) in enumerate(pl):
                feed[i] += p * a[x]; feed[j] += (1 - p) * a[x]
            wc = [1.0 / f for f in feed]
            lam, v = top(pl, a, wc, p, n, iters=20000)
            lam0, _ = top(pl, a, w, p, n, iters=3000)
            out.append(f"n={n}: shared out {lam:.6f} (per unit of surface {lam0:.4f})")
        print(("round the axis" if axis else "flat slice"), f"split {p}:", "; ".join(out))
