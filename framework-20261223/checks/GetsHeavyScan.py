"""When light things get heavy by themselves (CHAIN step 658). Agent-written, Jan 2, 2027. Proof: GetsHeavy.lean.
Full runs of light as in steps 586 and 590, on a closed net of 6 places in each of four directions: the light of names of two alike, and the light of one angle. In each state put things with no mass: steps of 1/2 with the signs of a winning ring, and a minus once round each direction (step 594). They do not act back on the light.
1. All waves of the things. The smallest E, and the share of waves with E below 0.4, 0.2 and 0.1. With no light at all the smallest is 1.
2. The mark of a mass, the mean of m / (E^2 + m^2), for m = 0.2, 0.1, 0.05 and 0.025. Does it stay as m gets small, or does it go as m?
The lots are fixed, but a processor of another kind may round otherwise and then draw others. The numbers then differ by about what is given as stray."""
import math, os, sys
for x in ('OPENBLAS_NUM_THREADS','OMP_NUM_THREADS','MKL_NUM_THREADS'): os.environ[x]='1' # four workers side by side
sys.dont_write_bytecode=True; sys.path.insert(0,os.path.dirname(os.path.abspath(__file__)))
from multiprocessing import Pool
import numpy as np
import NoFreeScan as F
L=6; F.L=L; F.par=np.indices((L,)*4).sum(0)%2==0
X=np.indices((L,)*4); V=L**4; ix=np.arange(V).reshape((L,)*4); up=[np.roll(ix,-1,d).ravel() for d in range(4)]; sg=[((-1.)**X[:d].sum(0)*np.where(X[d]==L-1,-1,1)).ravel() for d in range(4)]; par=(X.sum(0)%2).ravel(); no=np.empty(V,int)
for q in (0,1): w=np.where(par==q)[0]; no[w]=np.arange(len(w))
def waves(T): # T[d]: a small table for the link from each place in direction d, c by c. All E, from the steps that lead from the odd places to the even ones
    c=T.shape[-1]; B=np.zeros((V//2,c,V//2,c),complex)
    for d in range(4):
        for x in range(V):
            y=up[d][x]
            if par[x]==0: B[no[x],:,no[y],:]+=sg[d][x]/2*T[d][x]
            else: B[no[y],:,no[x],:]-=sg[d][x]/2*T[d][x].conj().T
    return np.linalg.svd(B.reshape(V//2*c,V//2*c),compute_uv=False)
def table(a): return np.moveaxis(np.array([[a[0]-1j*a[3],-a[2]-1j*a[1]],[a[2]-1j*a[1],a[0]+1j*a[3]]]),(0,1),(-2,-1)) # four numbers as a small table, so that one after the other is the product of the tables
def names(k,seed,n):
    rng=np.random.default_rng(seed); U=np.zeros((4,4)+(L,)*4); U[:,0]=1; out=[]
    for t in range(60+25*n):
        F.sweep(U,4*k,rng,True); F.sweep(U,4*k,rng,False)
        if t>=60 and t%25==0: out.append(waves(np.array([table(U[d].reshape(4,V)) for d in range(4)])))
    return out
def angle(k,seed,n):
    rng=np.random.default_rng(seed); A=np.zeros((4,)+(L,)*4); rl=lambda p,d,s=1: np.roll(p,-s,d); w=1.2/math.sqrt(k); out=[]
    def close(d): return sum(np.exp(1j*(rl(A[e],d)-rl(A[d],e)-A[e]))+np.exp(1j*(-rl(rl(A[e],e,-1),d)-rl(A[d],e,-1)+rl(A[e],e,-1))) for e in range(4) if e!=d)
    for t in range(100+40*n):
        for d in range(4):
            for m in (F.par,~F.par):
                S=close(d); s=np.angle(S); h=abs(S)
                for _ in range(3): B=A[d]+w*(2*rng.random(A[d].shape)-1); ok=m&(rng.random(A[d].shape)<np.exp(np.minimum(0,k*h*(np.cos(B+s)-np.cos(A[d]+s))))); A[d]=np.where(ok,B,A[d])
                A[d]=np.where(m,-2*s-A[d],A[d])
        if t>=100 and t%40==0: out.append(waves(np.exp(1j*A).reshape(4,V,1,1)))
    return out
def job(x): return (names if x[0]=='names' else angle)(*x[1:])
if __name__=='__main__':
    n=int(sys.argv[1]) if len(sys.argv)>1 else 4; free=waves(np.ones((4,V,1,1))); J=[('names',k,90+i,n) for i,k in enumerate((.45,.55,.6,1.5))]+[('angle',k,95+i,3*n) for i,k in enumerate((.8,.95,1.1,1.5))]
    with Pool(4) as p: R=p.map(job,J,chunksize=1)
    f=lambda E,m: float((m/(E**2+m*m)).mean()); q=np.random.default_rng(1).normal(size=(2,4)); print('one after the other is the product of the tables',bool(np.allclose(table(F.mul(q[0],q[1])),table(q[0])@table(q[1]))))
    print('no light : smallest E',round(float(free.min()),3),'; mark of a mass for m = 0.2, 0.1, 0.05, 0.025',[round(f(free,m),3) for m in (.2,.1,.05,.025)])
    for (nm,k,_,_),r in zip(J,R): E=np.concatenate(r); v=np.array([[f(x,m) for m in (.2,.1,.05,.025)] for x in r]); print(nm,', count k =',k,': smallest E, on the mean',round(float(np.mean([x.min() for x in r])),3),'; share below 0.4, 0.2, 0.1',[round(float((E<w).mean()),4) for w in (.4,.2,.1)],'; mark of a mass',[round(float(x),3) for x in v.mean(0)],'give or take',[round(float(x),3) for x in v.std(0)/math.sqrt(len(r)-1)])
