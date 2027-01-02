import os
for v in ('OPENBLAS_NUM_THREADS','OMP_NUM_THREADS'): os.environ.setdefault(v,'1')
import numpy as np, sys
from multiprocessing import Pool
B=1<<12; enc=lambda c:(c[:,0]*B+c[:,1])*B+c[:,2]
def dec(k):
    z=((k+B//2)%B)-B//2; k=(k-z)//B; y=((k+B//2)%B)-B//2; x=(k-y)//B; return np.stack([x,y,z],1)
def odd(k): u,n=np.unique(k,return_counts=True); return u[n&1==1]
NB=enc(np.array([(s*(i==0),s*(i==1),s*(i==2)) for i in range(3) for s in (1,-1)]))
# a thing: meaning S, start things L, its name, and what was acted on in its past: name -> places, and for each what acted and from where
def run(a):
    agree,P,D,seed=a; r=np.random.default_rng(seed); names={}; keys={}; look=lambda S:odd((S[:,None]+NB).ravel())
    start=(np.array([0]),np.array([0]),0,{}); pool=[start]*P; N=1.; out=[]
    def shifts(x,y,Oy):
        t=odd((x[0][:,None]-Oy).ravel())
        if not agree or not len(t): return t
        bad=[]
        for k,(p,w) in x[3].items():
            if k in y[3]:
                q,v=y[3][k]; d=p[:,None]-q; bad.append(d[w[:,None]!=v])
        if x[2] in y[3]: bad.append(-y[3][x[2]][0])
        return np.setdiff1d(t,np.concatenate(bad),assume_unique=False) if bad else t
    for n in range(D+1):
        m=np.mean([len(x[1]) for x in pool]); u=np.mean([len(np.unique(x[1])) for x in pool]); g=np.sqrt(np.mean([dec(x[1]).var(0).sum() for x in pool])); out.append((m,u,g,np.log10(N)))
        if n==D: break
        O=[look(x[0]) for x in pool]; cs=[len(shifts(pool[i],pool[j],O[j])) for i,j in r.integers(P,size=(60,2))]; mean=np.mean(cs); cmax=max(max(cs),1)*1.5; N2=1+N*N*mean if N<1e140 else 1e280; ps=1/N2; new=[]
        while len(new)<P:
            if r.random()<ps: new.append(start); continue
            while True:
                i,j=r.integers(P,size=2); t=shifts(pool[i],pool[j],O[j]); cmax=max(cmax,len(t))
                if len(t) and r.random()*cmax<len(t): break
            t=int(t[r.integers(len(t))]); x,y=pool[i],pool[j]; A={k:v for k,v in x[3].items()}
            for k,(p,w) in y[3].items(): A[k]=(np.concatenate([A[k][0],p+t]),np.concatenate([A[k][1],w])) if k in A else (p+t,w)
            w=keys.setdefault((y[2],t),len(keys)); p,v=A.get(x[2],(np.zeros(0,int),np.zeros(0,int))); A[x[2]]=(np.append(p,0),np.append(v,w))
            new.append((odd(np.concatenate([x[0],y[0]+t])),np.concatenate([x[1],y[1]+t]),names.setdefault((x[2],y[2],t),len(names)+1),A if agree else {}))
        pool=new; N=N2
    return agree,out
if __name__=='__main__':
    P,D=int(sys.argv[1]),int(sys.argv[2])
    with Pool(4) as p: R=p.map(run,[(True,P,D,s) for s in range(4)]+[(False,P,D,s) for s in range(4)],chunksize=1)
    for k in (True,False):
        o=np.mean([x for a,x in R if a==k],0); print('pasts that agree' if k else 'all pasts')
        for n,(m,u,g,N) in enumerate(o): print('   %2d : %.1f , %.1f , %.2f'%(n,m,u,g),'' if n<3 else ', %.2f'%(np.log(m/o[n-1][0])/np.log(g/o[n-1][2])),'  log10 N %.1f'%N)
