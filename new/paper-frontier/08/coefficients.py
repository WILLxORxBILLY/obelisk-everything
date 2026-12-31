"""Replica coefficients. Dyadic intervals, standard library only. No numerical optimizer."""
import itertools as it, json, sys
from math import comb,prod,factorial
from functools import lru_cache
from fractions import Fraction as F
from collections import Counter
def rootfloor(a,b,m):
    assert a>=0 and b>0 and m>0
    u=a//b
    lo,hi=0,1<<((u.bit_length()+m-1)//m)
    while hi-lo>1:
        t=(lo+hi)//2
        if t**m<=u:lo=t
        else:hi=t
    return lo
def ends(a,b,m,Q):
    u=rootfloor(a*Q**m,b,m)
    return (u,u+int(b*u**m!=a*Q**m))
def price(n,k,r,x,Q=2**48):
    assert 3<=n and 1<=k<=n and r>0 and len(x)==3 and min(x)>=0
    # Use zero-invariance on occupied coordinates before taking the radical.
    @lru_cache(None)
    def weights(m):
        d=len(m)
        atom=sum(prod(x[j]**i for j,i in zip(jj,m)) for jj in it.permutations(range(3),d))
        atom*=prod(range(n-2,n-d+1)) if d<3 else 1
        w=F(1)
        for order in it.permutations(m):
            s=r
            for i in order:
                w*=F(i,s)**i
                s-=i
        return atom,ends(w.numerator,w.denominator,factorial(d),Q)
    @lru_cache(None)
    def step(state):
        out=Counter()
        for cols in it.product(*([j for j in range(n) if not (mask>>j)&1] for mask in state)):
            m=tuple(sorted(Counter(cols).values()))
            nxt=tuple(sorted(mask|(1<<j) for mask,j in zip(state,cols)))
            out[nxt,m]+=1
        return out
    tab={(0,)*r:(1,1)}
    for i in range(n):
        t={}
        for st,(l,h) in tab.items():
            for (nxt,m),cnt in step(st).items():
                atom,(u,v)=weights(m)
                if i<k:u=v=atom
                a,b=t.get(nxt,(0,0))
                t[nxt]=(a+l*u*cnt,b+h*v*cnt)
        tab=t
    lo,hi=tab[((1<<n)-1,)*r]
    D=(n*(n-1)*(n-2))**k*comb(r+n-1,n-1)**(n-k)
    den=Q**(n-k)
    return dict(lo=lo,hi=hi,den=den,loss=D,
      interval6=[ends(lo,den*D,r*k,10**6)[0],ends(hi,den,r*k,10**6)[1]])
def direct(n,k,r,x,Q=2**48):
    # Independent full permutation-product oracle, labelled copies and placements.
    rows=list(it.permutations(range(n)))
    opts=[tuple(x[p.index(j)] if j in p else 0 for j in range(n))
          for p in it.permutations(range(n),3)]
    @lru_cache(None)
    def w(js):
        u=F(1)
        for p in rows:
            for j in js:
                u*=F(js.count(j),sum(l in p[p.index(j):] for l in js))
        return ends(u.numerator,u.denominator,len(rows),Q)
    tot=[0,0]
    for copies in it.product(rows,repeat=r):
        cols=list(zip(*copies))
        s=prod(sum(prod(a[j] for j in c) for a in opts) for c in cols[:k])
        for b in range(2):tot[b]+=s*prod(w(c)[b] for c in cols[k:])
    return tot
def controls():
    checks=0
    for n,r in [(3,1),(3,2),(3,3),(3,4),(4,2),(4,3),(5,2)]:
        for k in range(1,n+1):
            for x in [(3,3,1),(1,0,0),(2,1,4)]:
                p=price(n,k,r,x)
                assert [p['lo'],p['hi']]==direct(n,k,r,x)
                checks+=1
    print(json.dumps(dict(oracle=checks,x=[3,3,1],cases={
        str((n,k,r)):price(n,k,r,[3,3,1]) for n,r in [(3,4),(3,8),(4,3),(4,4),(5,3)] for k in range(1,n+1)}),indent=2))
if __name__=='__main__':
    if len(sys.argv)==1:controls()
    else:
        n,k,r,*x=map(int,sys.argv[1:])
        print(json.dumps(price(n,k,r,x)))
