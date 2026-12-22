# tracker #226 proof review scratch: Prop 9 at n=3, Theorem 4 flat-count remark
import numpy as np
from scipy.linalg import expm, null_space
from solver import places, moves
def fam_rates(n,p,q,th,w=0.5):
    def r(s,t):
        (i,j),(a,b)=s,t
        if i==j:
            if (a,b)==(i+1,j): return p[i]/w
            if (a,b)==(i,j-1): return q[j]/(1-w)
        if (a,b)==(i+1,j): return p[i]
        if (a,b)==(i,j-1): return q[j]
        if i>=j+2:
            if (a,b)==(i-1,j): return q[i]
            if (a,b)==(i,j+1): return p[j]
        if i==j+1:
            if (a,b)==(j,j): return q[j+1]+(1-w)*th[j]
            if (a,b)==(j+1,j+1): return p[j]+w*th[j]
        raise Exception((s,t))
    return r
def Qf(n,r):
    pl=places(n); ix={x:k for k,x in enumerate(pl)}; Q=np.zeros((len(pl),)*2)
    for (s,t) in moves(n):
        v=r(s,t); Q[ix[t],ix[s]]+=v; Q[ix[s],ix[s]]-=v
    return Q,pl,ix
def unfold(e,n,pl):
    E=np.zeros((n,n))
    for v,(i,j) in zip(e,pl):
        if i==j: E[i,i]=v
        else: E[i,j]=E[j,i]=v/2
    return E
rng=np.random.default_rng(1); n=3
for sign in [+1,-1]:
  for trial in range(5):
    p=list(rng.uniform(.5,2,n-1))+[0.]; q=[0.]+list(rng.uniform(.5,2,n-1))
    th=list(sign*rng.uniform(.1,.4,n-1))
    Q,pl,ix=Qf(n,fam_rates(n,p,q,th)); u=rng.uniform(.5,2,n)
    e0=np.array([u[i]**2 if i==j else 2*u[i]*u[j] for (i,j) in pl])
    out=[]
    for t in [1e-4,1e-3,1e-2,1e-1,1,10]:
        ev=np.linalg.eigvalsh(unfold(expm(t*Q)@e0,n,pl)); out.append((t,int((ev>1e-12).sum()),int((ev<-1e-12).sum())))
    print('sign',sign,out)
# Theorem 4 remark: flat count rho=1, t in {1/2,1}: linear space of (p,q,theta) with Q pi=0
for n in [3,4,5]:
  for tt in [0.5,1.0]:
    m=3*(n-1); cols=[]
    pl=places(n); pi=np.array([tt if i==j else 1. for (i,j) in pl])
    for k in range(m):
        v=np.zeros(m); v[k]=1
        p=list(v[:n-1])+[0.]; q=[0.]+list(v[n-1:2*(n-1)]); th=list(v[2*(n-1):])
        Q,_,_=Qf(n,fam_rates(n,p,q,th)); cols.append(Q@pi)
    A=np.array(cols).T; N=null_space(A)
    print('flat count n',n,'t',tt,'dim at rest (signed)',N.shape[1])
