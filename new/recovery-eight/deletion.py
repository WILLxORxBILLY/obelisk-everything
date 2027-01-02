"""Formal coefficient test for the two 1948 cosets in phase coordinates."""
from collections import Counter
from functools import lru_cache

@lru_cache(None)
def poly(word):
    d=Counter({(0,0,0):1,(1,1,0):1})
    for letter in word:
        e=Counter()
        for (i,j,m),v in d.items():
            for h in (0,1):
                e[i,h,m+(1<<(4*(4*letter+2*h+j)))]+=v
        d=e
    return d

def add(d,v,c):
    for m,b in v.items():
        d[m]+=b*c

S=[0,20,520,540,1280,1300,1800,1820]
for base in (1552,1554):
    P=Counter()
    D=[[Counter() for _ in range(4)] for j in range(12)]
    for i,s in enumerate(S):
        sign=(-1)**i.bit_count()
        w=tuple(2*(1948>>j&1)+((base^s)>>j&1) for j in reversed(range(12)))
        add(P,poly(w),sign)
        for j,a in enumerate(w):
            add(D[j][a],poly(w[:j]+w[j+1:]),sign)
    assert not any(P.values())
    live=[j+1 for j in range(12) if any(any(x.values())for x in D[j])]
    assert live
    for a in range(4):
        v=Counter()
        for row in D:add(v,row[a],1)
        assert not any(v.values())
    print('1948 coset',base,'nonzero individual deletions',live,'all four grouped derivatives zero')
