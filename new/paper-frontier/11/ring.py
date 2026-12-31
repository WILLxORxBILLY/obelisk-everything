"""Min-plus dynamic program with witnesses and an independent endpoint oracle."""
import json
from itertools import product,permutations
from collections import Counter
from fractions import Fraction as F
from pathlib import Path
OFF=(0,1,3)
P=(3,2,5,1,4,6,0,5)
MATCH=[''.join(map(str,p)) for p in permutations(range(3))]
def trim(d):
    h={}
    for m,t in sorted(d):
        if not h or min(s[1] for s in h)>t:h[m,t]=d[m,t]
    return h
def frontier(n):
    allw={}
    for start in range(8):
        D={start:{(0,0):''}}
        for _ in range(n):
            V={}
            for j,A in D.items():
                for b in (0,1):
                    k=(2*j+b)%8
                    d=j//4+(j//2)%2+b
                    assert P[j]+5*(d%2==0)+7*(d==3)>=P[k]+1
                    for (m,t),s in A.items():
                        V.setdefault(k,{})[m+(d%2==0),t+(d==3)]=s+str(j//4)
            D={k:trim(v) for k,v in V.items()}
        for (m,t),s in D.get(start,{}).items():
            for u in range(t+1):allw[m+2*u,t-u]=s
    return [[m,t,v] for (m,t),v in trim(allw).items()]
def rows(n,m,t,w):
    q=[]
    for i in range(n):
        a=[j for j,d in enumerate(OFF) if w[(i+d)%n]=='1']
        q.append(3 if len(a)==3 and q.count(3)<t else (a or [0])[0])
    mis=sum(int(w[(i+d)%n])!=(a in (j,3)) for i,a in enumerate(q) for j,d in enumerate(OFF))
    assert mis==m and q.count(3)==t
    return q
def brute(n):
    hist=Counter()
    for x in product(range(4),repeat=n):
        m=0
        for i in range(n):
            a=x[i] in (0,3)
            m+=not (a==(x[i-1] in (1,3))==(x[i-3] in (2,3)))
        hist[m,x.count(3)]+=1
    assert sorted(trim(hist))==[(m,t) for m,t,w in frontier(n)]
    return [[m,t,c] for (m,t),c in sorted(hist.items())]
def verify():
    import sys
    sys.path.insert(0,str(Path('../10').resolve()))
    import switch as s
    def K(x,y):return s.mu(s.ten,x,y)^s.mu(s.ten,x,s.mu(s.ten,x,y))
    # masks 5 and 10 have independent residuals on both parts.
    M={K(5,y)^K(10,y)^K(15,y) for y in range(64)}
    assert len(M)==16
    assert all(s.mu(s.ten,35,y)==35*s.dot(35,y) for y in range(64))
    assert sum(bool(K(x,y)) for x in range(64) for y in range(64))==1728
    out={}
    for n in range(7,43):
        v=frontier(n)
        for a in v:rows(n,*a)
        assert v[0][:2]==[0,n if n%7 else n//7]
        assert v[-1][:2]==[(n+4)//5,0]
        assert all(5*m+7*t>=n for m,t,w in v)
        assert {tuple(x[:2]) for x in v if 5*x[0]+7*x[1]==n}=={(m,(n-5*m)//7) for m in range(n//5+1) if (n-5*m)%7==0}
        out[n]=v
    print(json.dumps(dict(front=out,hist={n:brute(n) for n in (7,8,9)},commutator=sorted(M),
        detection=[str(1-F(37,64)**t) for t in range(10)],match=MATCH),indent=1))
if __name__=='__main__':verify()
