"""Each way once, and as many rings for each link (CHAIN step 334). Needs LineScan.py and BehindScan.py beside it. Agent-written, Jan 1, 2027.
Ellis's run 81 supplies two lines: a gap is a count of alike pieces, as many for each link; and each way counts once. Here the pieces are the rings round a link (run 82), held by one thing (step 330).
1. Exact. Two linked pairs, all 3,568 things of round 3. Links of depth 1 (4) and of depth 2 (36). For every set of one to three links of one depth that some thing holds with one twin each: are all ways to give the signs equally often among these things?
2. From the law of step 330: the number of rings round a link, for each pair of meanings of its two ends, at the links that give most: depth of these links, spread over the mean, lowest and highest over the mean. Both makers are taken from the round before.
3. The same for rings of six, and how many of them there are for one ring of four. On Ellis's cut net a link along an edge has rings of four and a link across a face has rings of six."""
import os, sys, math, itertools, numpy as np
from collections import Counter, defaultdict
sys.dont_write_bytecode=True; sys.path.insert(0,os.path.dirname(os.path.abspath(__file__)))
import LineScan as Q, BehindScan as H
def exact():
    nm,J,st,B,X,K,ix,A,T,I,start=H.setup(Q.STARTS[1]); mean=list(st); mk=[None]*5; size=[1]*5; ends=[0,5]
    for r in range(1,4):
        k=len(mean); o=ends[-2]
        for i in range(k):
            for j in range(k):
                if (i>=o or j>=o) and B[mean[i]][mean[j]]: mean.append(int(mean[i]^mean[j])); mk.append((i,j)); size.append(size[i]+size[j])
        ends.append(len(mean))
    idm={m:t for t,m in enumerate(mk) if m}
    def parts(t):
        s=set(); q=[t]
        while q:
            u=q.pop()
            if mk[u] is not None and u not in s: s.add(u); q+=mk[u]
        return s
    for d in (1,2):
        L=[(i,j) for (i,j),t in idm.items() if i<j and ends[d]<=t<ends[d+1]]; tab=np.array([[(idm[l] in p)-(idm[l[::-1]] in p) for l in L] for p in map(parts,range(ends[3],ends[4]))]); bad=seen=0
        for k in (1,2,3):
            for S in itertools.combinations(range(len(L)),k):
                g=defaultdict(list)
                for v,x in Counter(map(tuple,tab[:,S])).items():
                    if all(v): g[tuple(map(abs,v))].append(x)
                for x in g.values(): seen+=1; bad+=not(len(x)==2**k and len(set(x))==1)
        print('   depth',d,':',len(L),'links; sets held with one twin each:',seen,'; sets with one way more often than another:',bad)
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
        w=best[2]; out.append((n,best[1],round(float(w.std()),3),round(float(w.min()),3),round(float(w.max()),3),(best[0]-L*math.log(K)-math.log(2*L))/math.log(10)))
    return nm,out
if __name__=='__main__':
    print('1. each way once'); exact(); print('2. rings round a link, by the meanings of its ends: (depth, depth of the links, spread over mean, lowest, highest)')
    for a in Q.STARTS[1:]: nm,o=spread(a,(16,25,35,60,80,100,150,200)); print('  ',nm,[x[:5] for x in o])
    print('3. rings of six: (depth, spread over mean, rings of six for one ring of four)')
    for a in Q.STARTS[1:]:
        ns=(14,16,20,25,35,50,60,80,100,150,200); nm,o=spread(a,ns); _,w=spread(a,ns,6); print('  ',nm,[(x[0],y[2],round(10**(y[5]-x[5]),1) if y[5]-x[5]<4 else '10^%.0f'%(y[5]-x[5])) for x,y in zip(o,w)])
