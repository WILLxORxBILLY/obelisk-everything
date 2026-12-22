import os
for key in ['OPENBLAS_NUM_THREADS','VECLIB_MAXIMUM_THREADS','OMP_NUM_THREADS','MKL_NUM_THREADS','BLIS_NUM_THREADS','NUMEXPR_NUM_THREADS']: os.environ[key]='1'
from pathlib import Path
import numpy as np
from scipy.optimize import minimize
from functools import lru_cache
import json
D=Path(__file__).resolve().parent
rng=np.random.default_rng(313377)
def unpack(x):return (x[:8]+1j*x[8:16]).reshape(4,2),np.r_[0,x[16:]]
def pack(q,g):return np.r_[q.real.ravel(),q.imag.ravel(),g[1:]]
dq,dg=map(np.array,zip(*[unpack(x) for x in np.eye(19)])); adj=lambda q:q.conj().swapaxes(-1,-2)
sgn=np.array([1,-1]); diff=lambda g:g[..., :,None]-g[...,None,:]
@lru_cache(maxsize=1)
def ev(key):
 q,g=unpack(np.array(key));qh=adj(q);A=(q*sgn)@qh;P=q@qh;C=1/(1+1j*diff(g));X=C*A;s,U=np.linalg.eigh(X);k=np.argmax(abs(s));v=U[:,k];l=s[k];dot=lambda x,y:np.sum(x.conj()*y,axis=(-1,-2)).real;y=dot(X,X);a=dot(P,X);den=y*y+a*a;R=4*l*l/den
 dt=(dq*sgn)@qh;dt=dt+adj(dt);dp=dq@qh;dp=dp+adj(dp);dx=C*dt-1j*(X*C)*diff(dg);dr=R*(2*dot(v[:,None]@v.conj()[None,:],dx)/l-2*(y*2*dot(X,dx)+a*(dot(P,dx)+dot(X,dp)))/den)
 Q=qh@q-np.eye(2);dQ=qh@dq+adj(dq)@q
 eq=lambda M:np.array([M[...,0,0].real,M[...,1,1].real,M[...,0,1].real,M[...,0,1].imag]);w=P.diagonal().real;dw=dp.diagonal(axis1=1,axis2=2).real
 return -R,-dr,eq(Q),eq(dQ),np.r_[w,np.diff(g),3-g[-1]],np.vstack((dw.T,np.diff(dg).T,-dg[:,-1]))
def fe(x):return ev(tuple(x))
def init(j):
 z=rng.normal(size=(4,2))+1j*rng.normal(size=(4,2));g=np.r_[0,np.sort(rng.uniform(.15,2.85,2)),3.]
 if j%2:
  T=np.load(D/'seed.npz')['T'];u=np.linalg.eigh(T)[1][:,[2,0]];i=rng.integers(1,3);v=np.insert(u,i,0,axis=0);z=v+rng.uniform(.05,.45)*z;g[3-i]=1.5;g.sort()
 return pack(np.linalg.qr(z)[0],g)
if __name__=='__main__':
 starts=[init(j) for j in range(64)];jitter=1e-8
 for name,m,h,n in [('active',.001,.15,64),('floating',0,0,64),('strong',.01,.30,32)]:
  target=np.r_[np.full(4,m+(jitter if m else 0)),np.full(3,h+(jitter if h else 0)),0];best=-1
  for j,x in enumerate(starts[:n]):
   cs=[dict(type='eq',fun=lambda x:fe(x)[2],jac=lambda x:fe(x)[3]),dict(type='ineq',fun=lambda x:fe(x)[4]-target,jac=lambda x:fe(x)[5])]
   r=minimize(lambda x:fe(x)[:2],x,jac=True,constraints=cs,method='SLSQP',options={'ftol':2e-13,'maxiter':400});q,g=unpack(r.x);q=np.linalg.qr(q)[0];g=np.sort(np.clip(g,0,3));f,_,eq,_,w,_=fe(pack(q,g));ok=(w>=np.r_[np.full(4,m),np.full(3,h),0]-1e-12).all();val=-f
   print(json.dumps(dict(group=name,j=j,success=bool(r.success),feasible=bool(ok),score=val,it=r.nit)),flush=True)
   if ok and val>best:
    best=val;np.savez(D/(name+'.npz'),q=q,g=g,score=val)
