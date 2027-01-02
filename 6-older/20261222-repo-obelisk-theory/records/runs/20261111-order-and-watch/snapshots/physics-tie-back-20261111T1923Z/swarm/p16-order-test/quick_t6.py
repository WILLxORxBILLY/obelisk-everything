# Quick check of T6 (round 2+1 cone vs 3-faceted product cone) on 2 worlds each.
import numpy as np, run_worlds as W, ordertest as O
for fam in ("C3","CUBE3"):
    for s in (5,6):
        rng=np.random.default_rng(s); R,ts=W.make(fam,rng); r=O.world_statistics(R,ts,rng)
        print(fam, s, round(r["lp_auc_geom"],3), round(r["lp_auc_prod"],3), round(r["T6_round"],3))
