"""All quadratic refinements on five bits. Find shortest odd line relations in each type."""
from itertools import combinations
from collections import Counter
import numpy as np
from bridge import run,save,write
import json
def columns(n):
    mask=[a|b for a,b in combinations([1<<i for i in range(n)],2)]
    return [sum((x&t==t)<<j for j,t in enumerate(mask))|(x<<len(mask))for x in range(1<<n)]
def pencil(n):
    v=columns(n)
    lines=[(i,j,i^j)for i,j in combinations(range(1,1<<n),2)if j<i^j]
    form=[v[i]^v[j]^v[k]for i,j,k in lines]
    return v,lines,form
def shape(n):
    v,lines,f=pencil(n)
    reps={};counts=Counter()
    vals=np.array([[int((x&m).bit_count()%2) for m in v]for x in range(1<<(n*(n+1)//2))],dtype=np.uint8)
    rad=np.zeros(len(vals),dtype=int)
    allx=np.arange(1<<n)
    for i in range(1<<n):
        rad+=np.all(vals^vals[:,i:i+1]==vals[:,allx^i],axis=1)
    for m,size in enumerate(rad):
        k=(int(size),int(vals[m].sum()))
        counts[k]+=1;reps.setdefault(k,m)
    # Congruence is used only to report types. Check each candidate directly by binary elimination.
    def solve(which):
        basis={}
        for j in which:
            x=f[j];h=1<<j
            while x:
                i=x.bit_length()-1
                if i not in basis:
                    basis[i]=x,h;break
                a,b=basis[i];x^=a;h^=b
            if not x and h.bit_count()%2:return [u for u in which if h>>u&1]
        return []
    ok=0;small=[];sizes=Counter()
    L=np.array(lines)
    for start in range(0,len(vals),512):
        w=np.any(vals[start:start+512,L],axis=2)
        for i,a in enumerate(w):
            z=solve(np.flatnonzero(~a).tolist())
            if z:
                m=0
                for j in z:m^=f[j]
                assert m==0 and len(z)%2
                sizes[len(z)]+=1
            else:ok+=1;small.append(start+i)
    if n==5:assert not ok
    if n==4:assert ok>0
    summary=[]
    for k,w in sorted(reps.items()):
        L=[j for j,(a,b,c)in enumerate(lines) if not (vals[w,a] or vals[w,b]or vals[w,c])]
        result=solve(L)
        summary.append(dict(rad=k[0],ones=k[1],forms=counts[k],qmask=w,lines=len(L),
                                cycle=[lines[j] for j in result],zero=[i for i in range(1,1<<n) if not vals[w,i]]))
    print(n,'coordinates, no odd obstruction for',ok,'/',len(vals),'cycles',sizes)
    return dict(n=n,types=summary,passCount=ok,sizes=sizes)
low=shape(4);high=shape(5)
write('five',dict(low=low,high=high))
