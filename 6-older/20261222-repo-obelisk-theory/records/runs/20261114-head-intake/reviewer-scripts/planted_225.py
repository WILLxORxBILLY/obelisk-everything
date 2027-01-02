import sys, math, os
sys.path.insert(0, os.getcwd())
from vb_common import Formulas, Recorder
import vb_stage1, vb_stage3, vb_bridge
import numpy as np
def run(mod, mutate, label):
    F = Formulas(); mod.install(F)
    if mod is vb_bridge:
        pass
    mutate(F)
    r = Recorder(quiet=True)
    try:
        mod.run(F, r)
        failed = sorted(r.ids_failed())
    except Exception as e:
        failed = ["RAISED " + repr(e)[:80]]
    print(("CAUGHT " if failed else "MISSED ") + label, failed[:5])
def ctrl(F): pass
# controls
run(vb_stage1, ctrl, "control stage1")
run(vb_stage3, ctrl, "control stage3")
run(vb_bridge, ctrl, "control bridge")
# R1: sheet share using cos instead of sin (equal at 45 deg)
def m1(F): F.sheet_share = lambda half: 1/(1+math.cos(half)); F.level_bits = lambda half: vb_bridge.h2(F.sheet_share(half))
run(vb_bridge, m1, "sheet share cos for sin")
# R2: fold coordinate off by 2e-4
def m2(F):
    g = F.lam_of_pe; F.lam_of_pe = lambda Pe: g(Pe) + 2e-4
run(vb_stage3, m2, "fold coordinate +2e-4")
# R3: fold threshold 6.05
def m3(F): F.fold_threshold = lambda: 6.05
run(vb_stage3, m3, "fold threshold 6.05")
# R4: least value outside off by sign of h
def m4(F): F.least_value_outside = lambda h, r: -(r - (1 + h)) / 2
run(vb_stage1, m4, "least value with 1+h")
# R5: level-to-level laying constant 1/6 -> 1/6.1
def m5(F): F.sigma_ea = lambda rb, R: R*rb/6.1
run(vb_stage3, m5, "sigma_ea 1/6.1")
# R6: blur bound loosened
def m6(F): F.blur_ok = lambda l1, l3, tol=0.0: abs(l1)+abs(l3) <= 1.01 + tol
run(vb_bridge, m6, "blur bound 1.01")
