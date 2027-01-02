"""The two slow weights again, with a larger cut-off and the same Q: is the difference real, not the cut-off?"""
import numpy as np, itertools
from carry import W_e8, W_d16, KE, idx
rng=np.random.default_rng(5); Qs=[]
for r in range(12):
    B=rng.standard_normal((3,3)); Qs.append(B@B.T/3+0.6*np.eye(3))
def psi(h,N):
    z=np.array(list(itertools.product(range(-N,N+1),repeat=3))); par=[idx(v) for v in z%2]
    return np.array([np.bincount(par,weights=h(np.einsum('ij,jk,ik->i',z,Q,z)/2),minlength=8) for Q in Qs])
for nm,h in (('(1+t)^-8',lambda t:(1+t)**-8.),('exp(-4 sqrt t)',lambda t:np.exp(-4*np.sqrt(t))),('exp(-3 t^2)',lambda t:np.exp(-3*t*t))):
    out=[]
    for N in (9,14,20):
        p=psi(h,N); a=W_e8(p,KE[3])**2; b=W_d16(p,3); out.append((a-b)/b)
    print('%-16s relative difference at cut-off 9, 14, 20 (first 3 Q):'%nm,np.round(np.array(out)[:,:3].T,10).tolist(),' change 14->20, largest: %.1e'%np.abs(out[2]-out[1]).max())
