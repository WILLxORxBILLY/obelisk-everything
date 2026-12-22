import sys, math
from trunk2 import Trunk
from fold_check import least
lam = float(sys.argv[1]); rule = sys.argv[2]; ns = [int(v) for v in sys.argv[3].split(",")]
for n in ns:
    T = Trunk(n, rule, 1.0, lam)
    lo, hi = least(T, 1.0, 1 + 4*math.sqrt(2*lam) + 6.0)
    print(f"loss/uptake {lam:g} rule {rule} n={n:3d}: least gain {0.5*(lo+hi):.4f}  (two-point bracket: {1+2*math.sqrt(2*lam/n):.4f} to {1+2*math.sqrt(2*lam):.4f})", flush=True)
