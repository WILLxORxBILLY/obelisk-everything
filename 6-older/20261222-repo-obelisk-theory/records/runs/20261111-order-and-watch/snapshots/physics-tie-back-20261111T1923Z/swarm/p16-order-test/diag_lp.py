# Diagnostic: link prediction with true coordinates (oracle) vs LMDS coordinates.
import math, numpy as np
import ordertest as O
rng=np.random.default_rng(7)
for rep in range(3):
    R,ts,P=O.sprinkle_cone(1500,3,rng); P=np.vstack([P,[[0,0,0]]]); R,ts=O.add_top(R,ts); ts[-1]=0.0
    C=O.interval_sizes(R)
    a,b=O.pick_intervals(C,300,420,1,rng)[0]
    idx=np.concatenate([[a],O.interval_members(R,a,b),[b]])
    Rs=R[np.ix_(idx,idx)]; tss=ts[idx]; Ps=P[idx]
    # LMDS-based
    lp=O.link_prediction(Rs,tss,np.random.default_rng(rep))
    # oracle: replace embed by truth
    orig=O.embed
    O.embed=lambda R_,ts_,d=2: (None,None,None)
    tr_order=np.argsort(tss)
    O.embed=orig
    # quick oracle using true coords: monkeypatch
    def emb_true(Rt,tst,d=2):
        # map back via timestamps (unique)
        k=np.searchsorted(np.sort(tss),tst); ii=np.argsort(tss)[k]
        return Ps[ii,0],Ps[ii,1:],None
    O.embed=emb_true
    lpo=O.link_prediction(Rs,tss,np.random.default_rng(rep))
    O.embed=orig
    print(rep, {k:round(float(v),3) for k,v in lp.items()}, "ORACLE", {k:round(float(v),3) for k,v in lpo.items()})
