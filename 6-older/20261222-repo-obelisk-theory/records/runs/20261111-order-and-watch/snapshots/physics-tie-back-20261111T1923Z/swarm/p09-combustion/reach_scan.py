"""p09 reach_scan: how high does a burn lit at the base reach in the cone, against the local (quasi-1D) quench height?

Uses cone2d.run (same model). Varies the surface loss beta for two diffusivities, and the release ratio Lambda.
Also a control: the same run with release switched off above the predicted local quench height
(Q -> 0 there) shows whether the top is reached by its own release or by heat carried up from the burned base.
Run: cd <this folder>; PYTHONDONTWRITEBYTECODE=1 <venv python> reach_scan.py [N]
"""
import sys
import numpy as np
import cone2d
from transverse import h_quench

N = int(sys.argv[1]) if len(sys.argv) > 1 and sys.argv[1].isdigit() else 100


def reach(D, k, Lam, beta, N, T=None):
    cone2d.SETS["X"] = (D, k, Lam, beta)
    o = cone2d.run("X", N, T=T)
    lit = o["lit"]; inside = o["inside"]; h = o["h"]; vol = o["vol"]; sig = o["sig"]
    top = o["front"][-1]
    burned_frac = np.sum(vol * (1 - sig) * inside) / np.sum(vol * inside)
    return top, burned_frac, o


print(f"grid N={N}")
print("D | k | Lambda | beta | local quench h_q (Bessel slice) | (surface-to-volume) | reached height | burned volume fraction")
for D in ([0.01, 0.1] if "--skip" not in sys.argv else []):
    for Lam in [4.0]:
        for beta in [0.0707, 0.15, 0.3, 0.6, 1.2, 2.4]:
            hq = h_quench(D, 1.0, Lam, beta)
            hw = h_quench(D, 1.0, Lam, beta, wellmixed=True)
            top, bf, _ = reach(D, 1.0, Lam, beta, N)
            print(f"{D} | 1 | {Lam} | {beta} | {hq if hq is None else round(hq,3)} | "
                  f"{hw if hw is None else round(hw,3)} | {top:.3f} | {bf:.3f}")

print()
print("control: release switched off above the local quench height h_q (Bessel). If the reach is unchanged,")
print("the top was reached by heat carried up from the burned wide end, not by a burn running there.")
for D, beta in [(0.01, 0.0707), (0.01, 0.6), (0.1, 0.0707), (0.1, 0.3)]:
    hq = h_quench(D, 1.0, 4.0, beta)
    cone2d.SETS["X"] = (D, 1.0, 4.0, beta)
    o_full = cone2d.run("X", N)
    o_cut = cone2d.run("X", N, qcut=hq)
    print(f"D={D} beta={beta}: h_q={hq:.3f}  reach with release everywhere {o_full['front'][-1]:.3f}  "
          f"reach with no release above h_q {o_cut['front'][-1]:.3f}")
