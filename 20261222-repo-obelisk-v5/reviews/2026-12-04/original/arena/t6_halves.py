import sys
from fractions import Fraction as F
from pathlib import Path
W = str(Path(__file__).resolve().parents[4])
sys.path.insert(0, W+"/arena")
import hosts as H, evaluate as EV
for n in (4, 8):
    c = H.Cone3D(n)
    for k in range(n):
        c.vol[("E", k, k)] = F(3*k+2, 6*n); c.vol[("I", k, k)] = F(3*k+1, 6*n)
        c.seed[("E", k, k)] = c.vol[("E", k, k)]; c.seed[("I", k, k)] = c.vol[("I", k, k)]
    r = EV.run(c, F(0)); print(n, "Cone3D with geometrically exact surface halves, sealed:", r["verdict"], r.get("first_order"), r.get("first_coefficient"), "float %.10f" % r["float_gap_t1"])
    r0 = EV.run(H.Cone3D(n), F(0)); print(n, "Cone3D as committed:                                 ", r0["verdict"], r0.get("first_order"), r0.get("first_coefficient"), "float %.10f" % r0["float_gap_t1"])
