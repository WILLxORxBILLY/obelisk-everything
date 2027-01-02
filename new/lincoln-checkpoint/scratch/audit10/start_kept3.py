# directed search, vectorised: small whole-number starts on the 10- and 15-member families, growth of worst(s) from round 1 on (all present)
import numpy as np, itertools
from fractions import Fraction as F
from start_kept import *
rng=np.random.default_rng(0)
for n,E in ((4,[(0,1),(1,2),(2,3)]),(4,[(0,1),(1,2),(2,3),(0,2),(1,3)]),(5,[(0,1),(1,2),(2,3),(3,4),(0,4)])):
    S,B,cnt=meanings(n,E); S=[s for s in S if s]; N=len(S); ix={s:i for i,s in enumerate(S)}
    A=np.array([[B(a,b) for b in S] for a in S]); T=[(i,j,ix[S[i]^S[j]]) for i in range(N) for j in range(N) if A[i,j]]
    ti=np.array(T); found=0; tot=0; bestg=0
    for rep in range(12):
        K=20000; x0=rng.choice([0,0,1,1,2,3,7],size=(K,N)).astype(float) if rep%2 else (rng.random((K,N))<rng.random((K,1)))*1.0
        def M(x):
            out=np.zeros_like(x)
            for w in range(N):
                sel=ti[ti[:,2]==w]; out[:,w]=(x[:,sel[:,0]]*x[:,sel[:,1]]).sum(1)
            return out
        x=x0+M(x0)
        for t in range(1,4):
            y=x0+M(x); ok=(x.min(1)>0)
            for s in range(N):
                ws=[(i,ix[S[i]^S[s]]) for i in range(N) if A[i,s]]
                a=np.max([x[:,i]/np.where(x[:,j]>0,x[:,j],np.nan) for i,j in ws],axis=0); b=np.max([y[:,i]/np.where(y[:,j]>0,y[:,j],np.nan) for i,j in ws],axis=0)
                g=ok&(b>a*(1+1e-12)); found+=g.sum(); 
                if g.any():
                    k=np.argmax(np.where(g,b/a,0)); 
                    if b[k]/a[k]>bestg: bestg=b[k]/a[k]; ex=(x0[k].astype(int).tolist(),t,s,x[k].astype(int).tolist(),y[k].astype(int).tolist(),a[k],b[k])
            tot+=ok.sum(); x=y
    print(N,'members: (start,round) pairs',tot,'growths',found, ex if found else '')
