"""Verifier: key rows of the package's T2 table and split table, recomputed with the verifier's own
place-enumeration surface operator (v4_nodes.Gsurf) at n=120 (package used N=200)."""
import numpy as np, scipy.linalg as sl
from v4_nodes import Gsurf, wb
n=120; t=(np.arange(n)+0.5)/n
prof={'rho=t':t,'rho=1-t':1-t,'step 0.2/1':np.where(t<0.5,0.2,1.0),'band 0.4-0.6 zero':np.where((t>0.4)&(t<0.6),0.0,1.0),'zero below 0.3':np.where(t<0.3,0.0,1.0)}
def top(G,q,k=2):
    S=np.sqrt(q)[:,None]*G*np.sqrt(q)[None,:]; return np.sort(sl.eigvalsh(S))[::-1][:k]
for kind in ['uniform','area','atten','footprint']:
    G=Gsurf(n,kind); w=wb(n,kind); l0=top(G,w)[0]
    print(kind, "  ".join(f"{k}:{top(G,w*p)[0]/l0:.3f}" for k,p in prof.items()))
    print("   gap by band width:", "  ".join(f"{d}:{(lambda v:1-v[1]/v[0])(top(G,w*np.where(np.abs(t-0.5)<d/2,0.0,1.0))):.3f}" for d in [0.1,0.5,0.9]))
