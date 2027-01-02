import sys, math, itertools; sys.dont_write_bytecode=True
import numpy as np; from collections import Counter, defaultdict
src=open('/tmp/claude-0/s/503938981348/scratchpad/work/ground/keep330/BendScan.py').read(); i=src.index('def by_lot():'); j=src.index("    print('1. by lot",i); body=src[i:j]
import textwrap; import LineScan as Q, BehindScan as H
exec(textwrap.dedent(body[body.index('\n')+1:]))
# 1. every way once, exact: all things of round 3, links of depth 1 and of depth 2
def parts(t):
    s=set(); q=[t]
    while q:
        u=q.pop()
        if mk[u] is not None and u not in s: s.add(u); q+=mk[u]
    return s
for d in (1,2):
    L=[(i,j) for (i,j),t in idm.items() if i<j and ends[d]<=t<ends[d+1]]; tab=[]
    for t in range(ends[3],ends[4]): p=parts(t); tab.append([(idm[l] in p)-(idm[l[::-1]] in p) for l in L])
    tab=np.array(tab); bad=seen=0; most=0
    for k in (1,2,3):
        for S in itertools.combinations(range(len(L)),k):
            c=Counter(map(tuple,tab[:,S])); g=defaultdict(list)
            for v,x in c.items():
                if all(v): g[tuple(map(abs,v))].append(x)
            for key,x in g.items(): seen+=1; bad+=not(len(x)==2**k and len(set(x))==1); most=max(most,k)
    print('links of depth',d,':',len(L),'; sets of 1 to 3 of them that are held with one twin each in some thing of round 3:',seen,'; with a way more often than another:',bad)
# 2. how alike are the numbers of rings round different links of one thing, and what is the mean bend when a sum is told
for n in (12,13,14,15):
    rel=[]; co=[]
    for _ in range(12):
        h=lot(n); Y=np.zeros((N2,N2)); 
        for (i,j),t in idm.items():
            if t<ends[4] and h[t]: Y[i,j]+=1; Y[j,i]-=1
        one=np.abs(Y); N=np.array([four(one,np.nonzero(O[a]*O[b])[0],np.ones(N2)) for a,b in pick]); rel.append(N.std()/N.mean()); g=rng.choice(60,3,replace=False); w=np.array([1,2,-1.]); co.append(np.abs(N[g]*w/(N[g]*w*w).sum()-w/(w*w).sum()).max())
    print(n,'rings round a link: spread over mean within one thing',round(float(np.mean(rel)),3),'; mean bend with g1 + 2 g2 - g3 told, off the least squares by',round(float(np.mean(co)),3))
