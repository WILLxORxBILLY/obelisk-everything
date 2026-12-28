import numpy as np
from overlap import *
np.set_printoptions(precision=4,suppress=True)
kinds=['uniform','area','atten','footprint','ringplace']
print("== N=23 (276 places), full 276x276 eigenproblem ==")
for kd in kinds:
    v,V,P,a,b,M=spectrum_full(23,kd)
    vs,_=spectrum_surface(23,kd)
    h=b; mid=(a+b)/2
    v1=V[:,0]*np.sign(V[:,0].sum()); v2=V[:,1]
    # descriptors: sign structure of pattern 1, centre height of pattern 1 (on surface midpoint of strips),
    # pattern 2: correlation with place height h
    frac_pos=np.mean(v1>0)
    centre=np.sum(v1**2*mid)/np.sum(v1**2)
    c2=np.corrcoef(v2,mid)[0,1]
    print(f"{kd:10s} n={len(P)} lam1={v[0]:.4f} lam2={v[1]:.4f} lam3={v[2]:.4f} ratio21={v[1]/v[0]:.4f} ratio31={v[2]/v[0]:.4f}"
          f" | surface-check lam1={vs[0]:.4f} | p1 positive frac={frac_pos:.3f} centre(mid-strip)={centre:.3f} | corr(p2, strip-mid)={c2:+.3f}")
