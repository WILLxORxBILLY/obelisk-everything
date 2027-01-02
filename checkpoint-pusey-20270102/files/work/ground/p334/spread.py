import sys, math; sys.dont_write_bytecode=True
import numpy as np, LineScan as Q, BehindScan as H
def spread(st0,ns,L=4):
    """number of rings round a link, from the law, for each pair of meanings of its two ends: spread over mean, lowest and highest over mean"""
    nm,J,st,B,X,K,ix,A,T,I,start=H.setup(st0); P,ln=H.depths(start,T,40); W={k:H.split(P[k],A,I,K) for k in range(41)}; l2=math.log(2); out=[]
    pr=[(a,b) for a in range(K) for b in range(a+1,K) if A[a][b]]
    for n in ns:
        r=P[min(n,40)].copy(); best=None
        for i in range(1,n):
            r=r@W[min(n-i,40)]; d=n-i
            if d>40 or ln[d-1]>n*l2: continue
            c=ln[d]+np.log(np.maximum(P[d],1e-300)); v=np.log(np.maximum(r,1e-300))+i*l2; x=np.exp(np.clip(v-c,-700,6)); q=np.where((r>0)&(P[d]>0),-2*np.expm1(-x)*np.exp(-x),0.)
            if not q.any(): continue
            M=A*(q/q.max())[I]; D=P[d-1][:,None]*M*K; t=np.array([np.trace(np.linalg.matrix_power(D[np.ix_(C,C)],L)) for C in (np.nonzero(A[a]*A[b])[0] for a,b in pr)]); s=L*(ln[d-1]+math.log(q.max()))+(math.log(t.mean()) if t.mean()>0 else -1e9)
            if best is None or s>best[0]: best=(s,d,t/t.mean(),P[d-1].min()*K,P[d-1].max()*K)
        w=best[2]; out.append((n,best[1],round(float(w.std()),3),round(float(w.min()),3),round(float(w.max()),3),'places',round(best[3],3),round(best[4],3)))
    return nm,out
for a in Q.STARTS[1:]:
    nm,o=spread(a,(14,16,20,25,30,35,40,50,60,70,80,90,100,150,200)); print(nm); [print('   ',*x) for x in o]
