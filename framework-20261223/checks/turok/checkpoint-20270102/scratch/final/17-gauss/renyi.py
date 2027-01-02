"""Which entropy, maximised at fixed spread, gives a weight that ties three vectors?
On whole numbers m (3 at a time), with spread E[m.Qm] fixed, the weight of greatest Renyi entropy of order a is
   a = 1 : exp(-c t)               (Shannon: the Gaussian)
   a > 1 : (1 - c t)_+ ^ (1/(a-1))  (collision entropy is a = 2)
   a < 1 : (1 + c t) ^ (-1/(1-a))
with t = m.Qm (Lagrange; c is fixed by the spread).  Then D_3 = W(e8 e8) - W(d16) at that weight."""
import numpy as np, itertools, sys
sys.path.insert(0,'../16-carry'); from carry import W_e8, W_d16, KE, idx
rng=np.random.default_rng(3); Qs=[]
for r in range(10):
    B=rng.standard_normal((3,3)); Qs.append(B@B.T/3+0.6*np.eye(3))
def weight(a,c):
    if a==1: return lambda t:np.exp(-c*t)
    if a>1: return lambda t:np.clip(1-c*t,0,None)**(1/(a-1))
    return lambda t:(1+c*t)**(-1/(1-a))
def psi(h,N):
    z=np.array(list(itertools.product(range(-N,N+1),repeat=3))); par=[idx(v) for v in z%2]; out=[]
    for Q in Qs:
        t=np.einsum('ij,jk,ik->i',z,Q,z); w=h(t); out.append((np.bincount(par,weights=w,minlength=8),(w*t).sum()/w.sum()))
    return np.array([o[0] for o in out]),np.array([o[1] for o in out])
def at_spread(a,s0,N,Q):
    z=np.array(list(itertools.product(range(-N,N+1),repeat=3))); t=np.einsum('ij,jk,ik->i',z,Q,z); par=[idx(v) for v in z%2]
    sp=lambda c:(lambda w:(w*t).sum()/w.sum())(weight(a,c)(t)); lo,hi=1e-6,50.
    for _ in range(80):
        m=(lo*hi)**.5; lo,hi=(m,hi) if sp(m)>s0 else (lo,m)
    w=weight(a,m)(t); return np.bincount(par,weights=w,minlength=8),sp(m)
print('Every weight is set to the same spread E[t] for every Q.  Relative difference D_3/W, largest over 10 Q, at cut-off 14 and 20.')
print('order a   spread 0.5             spread 1.5')
for a in (0.8,0.9,0.97,1,1.03,1.1,1.5,2,3):
    row=[]
    for s0 in (0.5,1.5):
        r=[]
        for N in (14,20):
            P=[at_spread(a,s0,N,Q) for Q in Qs]; p=np.array([x[0] for x in P]); assert all(abs(x[1]-s0)<1e-9 for x in P); A=W_e8(p,KE[3])**2; B=W_d16(p,3); r.append((np.abs(A-B)/np.abs(B)).max())
        row.append('%.1e %.1e'%tuple(r))
    print('%-8s  %-21s  %s'%(a,row[0],row[1]),flush=True)
print("\nHow many of the 8 parity classes does each weight reach (smallest over the 10 Q, cut-off 14)?")
for a in (2,3):
    for s0 in (0.5,1.5): print('   order %s spread %s: %d'%(a,s0,min(int((at_spread(a,s0,14,Q)[0]>0).sum()) for Q in Qs)))
