"""Check the closed form of the footprint surface kernel: for t<t', integral over a<t, b>t' of (b-a)^-2
 = ln( t'(1-t)/(t'-t) ).  Compares with G_surface at large N (scaled by 1/N^2... bins of width 1/N)."""
import numpy as np
from surfaceG import G_surface
N=1600; G=G_surface(N,'footprint')/N**2
for (k,l) in [(100,900),(400,1200),(800,1000),(50,1550)]:
    t=(k+0.5)/N; tp=(l+0.5)/N   # bin centres; G sums over places covering bins k and l
    print(k,l,f"lattice {G[k,l]:.4f}  closed form {np.log(tp*(1-t)/(tp-t)):.4f}")
