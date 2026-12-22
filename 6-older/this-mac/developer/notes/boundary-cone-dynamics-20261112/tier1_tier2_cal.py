"""Quick calibrated check on Tier 1 + Tier 2:
1. Check S2 narrow-vs-broad bridging under thresholded nodes when th matches E scale.
2. Check U4c/U4d/U6 wave behavior across Du values and verify S2c bootstrap deficit."""
import numpy as np
import sys
sys.path.insert(0, "/Users/wrm/.gemini/antigravity/brain/92d163e7-c010-4aeb-b847-30c09a3da5d1/scratch")
import tier1_tier2_check as t

if __name__ == "__main__":
    # When w=0.4, a=1.0, at full cone E~8 and rho~0.9, ret ~ 0.9*(1 + 3.2) ~ 3.8, at half ~ 2.0
    cal = dict(a=1.0, w=0.5, th=1.2, kb=0.0, B=True, T=18.0)
    print("--- Calibrated Broad-Tent (thresholded nodes, no C1/C2) ---")
    for name, kw in [
        ("C-S2a narrow built (cell)", dict(seed_mode="narrow_base", s0=2.0, lattice="cell", **cal)),
        ("C-S2b broad built (cell)", dict(seed_mode="broad_band", s0=2.0, lattice="cell", **cal)),
        ("C-S2c broad unworked (cell)", dict(seed_mode="broad_band", s0=0.0, lattice="cell", **cal)),
        ("C-S2d broad built (space)", dict(seed_mode="broad_band", s0=2.0, lattice="space", **cal)),
        ("C-S2e broad unworked (space)", dict(seed_mode="broad_band", s0=0.0, lattice="space", **cal)),
    ]:
        print(f"{name:34s} ->", t.run_unified(**kw))

    print("\n--- Du wave-coupling sweep on rotating broad-tent cone (space) ---")
    for Du in (0.0, 0.05, 0.15, 0.3, 0.6):
        res = t.run_unified(B=True, gc=2.0, grad_mode="azimuthal", bc=1.0, kb=0.6, Du=Du, lattice="space", T=35.0)
        print(f"Du={Du:4.2f} -> M_mean={res['M_mean']} amp_sec={res['amp_sec']} amp_ap={res['amp_apex']} amp_ba={res['amp_base']} ripple_db={res['ripple_db']} T={res['period']} leads={res['leads_0_90_180_270']}")

    print("\n--- Compare calibrated unified cone: B=True + C1 az + C2 + kb (w=0.5, a=1.0) ---")
    for name, kw in [
        ("Cal U4c: az, space", dict(B=True, gc=2.0, grad_mode="azimuthal", bc=1.0, kb=0.6, a=1.0, w=0.5, th=1.2, lattice="space", T=35.0)),
        ("Cal U4d: full2d, space", dict(B=True, gc=2.0, grad_mode="full2d", bc=1.0, kb=0.6, a=1.0, w=0.5, th=1.2, lattice="space", T=35.0)),
        ("Cal U5: no C1, space", dict(B=True, gc=np.inf, bc=1.0, kb=0.6, a=1.0, w=0.5, th=1.2, lattice="space", T=35.0)),
    ]:
        print(f"{name:28s} ->", t.run_unified(**kw))
