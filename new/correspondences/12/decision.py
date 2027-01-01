import sys
from pathlib import Path
sys.path.insert(0,str(Path(__file__).resolve().parent))
from models import *
from functools import lru_cache
# Strictly increasing time, multiple possible scalar probes in each cut.
def minimum(R,V,chron=False):
    F=(1<<len(R))-1
    T=[(k,a,sum(b(a,g[k])<<j for j,(w,g,s) in enumerate(R))) for k in range(1,8) for a in V if a!=128]
    T=[t for t in T if t[2] not in (0,F)]
    Y=sum(s<<j for j,(w,g,s) in enumerate(R))
    @lru_cache(None)
    def go(S,k,c):
        lo=(S.bit_count()-1).bit_length() if chron else int(0<(S&Y)<S)
        if not lo:return ()
        if lo>c:return None
        for i,a,m in T:
            if i<k or (S&m) in (0,S):continue
            x=go(S&~m,i,c-1)
            if x==None:continue
            y=go(S&m,i,c-1)
            if y!=None:return (i,a,x,y)
    for c in range(1,10):
        d=go(F,1,c)
        if d!=None:break
    assert d
    def verify(S,d):
        if not d:
            assert S.bit_count()==1 if chron else (S&Y) in (0,S)
            return 0
        i,a,x,y=d;m=next(m for k,t,m in T if (i,a)==(k,t))
        return 1+max(verify(S&~m,x),verify(S&m,y))
    assert verify(F,d)==c
    # Set cover exact on cross-answer pairs
    diff=[{(k,a) for k,a,m in T if (m>>i^m>>j)&1} for i,j in combinations(range(len(R)),2) if chron or (Y>>i^Y>>j)&1]
    small=[]
    for d0 in sorted(diff,key=len):
        if not any(s<=d0 for s in small):small.append(d0)
    def cover(Q,depth):
        if not Q:return []
        if not depth:return None
        for t in sorted(Q[0]):
            ans=cover([s for s in Q if t not in s],depth-1)
            if ans!=None:return [t]+ans
    for m in range(c,11):
        C=cover(small,m)
        if C!=None:break
    assert all(q.intersection(C) for q in diff)
    return c,m,sorted(C),d
if __name__=='__main__':
 for j in [2,7]:
    for R in [fibre(),words()]:
        for hist in [False,True]:
            c,m,C,T=minimum(R,banks[j]['final'],hist)
            print(banks[j]['tag'],len(R),'history' if hist else 'sign',c,m,C,flush=True)
            if len(R)==44 and not hist:print('tree',T)
