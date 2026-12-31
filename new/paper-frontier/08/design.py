"""Exact small-instance implementation of D. Supply n Q T on the command line."""
from pathlib import Path
import sys,json
sys.path.insert(0,str(Path(__file__).resolve().parent))
from finite import differences, plan, rows, cells, F
from functools import lru_cache
from math import isqrt
assert __debug__

def scale_grid(n,s,T):
    a=1
    while a**10<s:a+=1
    for h in range(a):
        u=F(a-1+h,4*(a-1))
        for j in range(a):
            x=F(a-1+j,8*(a-1))
            for parity in (0,1):
                t=round(min(s*s,T)*u)
                if t%2!=parity:t+=1
                i=round(s*x)-1
                if 1<=t<=T and 0<=i<n//2:yield t,i

def design(n,q,T):
    assert n>=3 and T>=n-2 and q>=2
    m=n-1
    d=differences(m,q)
    R=len(cells(m))
    scales=sorted({2**e for e in range(1,n.bit_length())}|{n})
    @lru_cache(None)
    def row(t,i):return rows(m,[(t,i)])[0]
    def make(J):
        basis={}
        taps=[]
        def add(t,i):
            if len(taps)==R:return False
            a=list(map(F,row(t,i)))
            for k,b in basis.items():
                if a[k]:
                    c=a[k];a=[x-c*y for x,y in zip(a,b)]
            k=next((k for k,x in enumerate(a) if x),None)
            if k is None:return False
            basis[k]=[x/a[k] for x in a]
            taps.append((t,i))
            return True
        for t in range(1,min(T,J)+1):
            for i in range(min(n//2,J)):add(t,i)
        for s in scales:
            for t,i in scale_grid(n,s,T):
                if s<=J**10:add(t,i)
                else:
                    candidates=sorted(range(max(0,i-isqrt(s)),min(n//2,i+isqrt(s)+1)),key=lambda k:abs(k-i))
                    if not any(add(t,k) for k in candidates):return None
        for t,i in plan(m):add(t,i)
        assert len(taps)==R
        return sorted(taps)
    def gap(P):
        M=[[(u,weight*4**(T-t)) for u,weight in enumerate(row(t,i))if weight]for t,i in P]
        return F(min(max(abs(sum(x[j]*w for j,w in r))for r in M)for x in d),q*4**T)
    early=plan(m)
    best=(gap(early),early)
    seen={tuple(early)}
    for j in range(1,n+1):
        p=make(j)
        if p and tuple(p) not in seen:
            seen.add(tuple(p))
            best=max(best,(gap(p),p))
    return dict(n=n,Q=q,T=T,compared=len(seen),gap=str(best[0]),basis=best[1])
if __name__=='__main__':
    print(json.dumps(design(*map(int,sys.argv[1:])),indent=1))
