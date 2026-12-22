# Sample-size study for the two dimension estimators: per-interval mean and sd of
# Myrheim-Meyer and midpoint dimension, by interval interior size bin, for the 2+1 cone
# and three rivals. 8 worlds per family, up to 20 intervals per bin per world.
import numpy as np, run_worlds as W, ordertest as O
bins=[(40,60),(80,120),(120,180),(250,350)]
for fam in ("C3","CUBE3","M2","M4"):
    acc={b:([],[]) for b in bins}
    for s in range(3000,3008):
        rng=np.random.default_rng(s); R,ts=W.make(fam,rng); C=O.interval_sizes(R)
        for b in bins:
            for a,c in O.pick_intervals(C,b[0],b[1],20,rng):
                inner=O.interval_members(R,a,c)
                acc[b][0].append(O.mm_dimension(R[np.ix_(inner,inner)]))
                acc[b][1].append(O.midpoint_dimension(R,ts,a,c))
    for b in bins:
        mm,md=np.array(acc[b][0]),np.array(acc[b][1])
        if len(mm)==0: print(fam,b,"no intervals"); continue
        print(f"{fam:6s} n_int in {b}: count={len(mm):3d}  MM {mm.mean():.3f} sd {mm.std():.3f} | mid {np.nanmean(md):.3f} sd {np.nanstd(md):.3f}",flush=True)
