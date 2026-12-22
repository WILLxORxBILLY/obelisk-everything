"""Exact parity-class sizes for equality and difference tables. No dependencies."""
from functools import lru_cache as cache0
from math import factorial as fac, comb
from itertools import product
from collections import Counter
import argparse
cache=cache0(None)

@cache
def blocks(n,even,odd,extra):
    """Labeled nonempty boxes, counts of even, odd and unconstrained boxes."""
    if n<2*even+odd+extra or (not extra and (n-odd)%2): return 0
    if even+odd+extra==0: return int(n==0)
    if extra: return sum(comb(n,i)*blocks(n-i,even,odd,0) for i in range(1,n+1))
    if odd: return sum(comb(n,i)*blocks(n-i,even,odd-1,0) for i in range(1,n+1,2))
    return sum(comb(n,i)*blocks(n-i,even-1,0,0) for i in range(2,n+1,2))

@cache
def types(q):
    # k00=a, k01=b, k10=c, k11=d. p and t indicate isolated endpoints.
    return [(a,b,c,d,p,t,fac(a)*fac(b)*fac(c)*fac(d))
            for p,t in product(range(2),repeat=2)
            for a in range(q-p-t+1) for b in range(q-p-t-a+1)
            for c in range(q-p-t-a-b+1) for d in range(q-p-t-a-b-c+1)]

def size(m,n,q,r,s,*,difference=True):
    """A SINGLE record with r odd rows and s odd columns. Defaults to differences."""
    if min(m,n,q)<1 or not 0<=r<=m or not 0<=s<=n: raise ValueError
    if difference:
        if n%2: r=m-r
        if m%2: s=n-s
    if (r-s)%2: return 0
    ans=0
    for a,b,c,d,p,t,div in types(min(q,m+1,n+1)):
        if d%2!=r%2: continue
        ways=(blocks(r,b,d,0)*blocks(s,c,d,0)*blocks(m-r,a,c,p)*blocks(n-s,a,b,t))
        assert ways%div==0
        ans+=ways//div
    return ans

def best(m,n,q,*,difference=True):
    data={(r,s):size(m,n,q,r,s,difference=difference)
          for r in range(m+1) for s in range(r%2,n+1,2)}
    z=max(data.values())
    return z,[k for k,v in data.items() if v==z]

def all_words(m,n,q):
    """Independent direct generator, column masks of equality."""
    tables=set()
    for rows in product(range(q),repeat=m):
        masks={sum((x==y)<<i for i,x in enumerate(rows)) for y in range(q)}
        tables.update(product(masks,repeat=n))
    out=Counter()
    for w in tables:
        row=col=0
        for j,mask in enumerate(w):
            row ^= mask
            col |= (bin(mask).count('1')%2)<<j
        out[row,col]+=1
    return out

if __name__=='__main__':
    p=argparse.ArgumentParser(description=__doc__)
    for key in ['m','n','q']: p.add_argument(key,type=int)
    p.add_argument('--weights',nargs=2,type=int)
    p.add_argument('--equality',action='store_true')
    a=p.parse_args()
    if a.weights is None: print(best(a.m,a.n,a.q,difference=not a.equality))
    else: print(size(a.m,a.n,a.q,*a.weights,difference=not a.equality))
