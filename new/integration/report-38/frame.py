"""F8 from the frozen ten-row basis, two exact and commuting matrix factors."""
from words import *
from functools import lru_cache
from fractions import Fraction as F
from bridge import write
def inc(u,v):return B(u[0],v[0])^B(u[1],v[1])
def add(u,v):return u[0]^v[0],u[1]^v[1]
def generate(cols):
    out=[(0,0)]
    for a in cols:out.extend([add(b,a)for b in out])
    return out
def charge(w):return q[w[0]]+2*q[w[1]]
def normal(space):
    # recursive F8 hyperbolic Gram-Schmidt
    if len(space)==1:return []
    a=space[1]
    b=next(x for x in space if inc(a,x))
    return [(a,b)]+normal([x for x in space if not inc(x,a)and not inc(x,b)])
(x,z),(y,t),(e,f),(g,h)=basis
i=x^z;j=x^y^t
p=e^f;l=e^g^h
source=[(i,x),(0,z),(j,y),(0,t),(0,p),(0,l)]
W=generate(source)
C=[v for v in product(range(256),repeat=2)if not any(inc(v,u) for u in source)]
HW=normal(W);HC=normal(C)
def verify():
    assert len(set(W))==64 and len(C)==1024 and set(C)&set(W)=={(0,0)}
    generators=[u for pair in HW+HC for u in pair]
    assert len(generators)==16
    for a,u in enumerate(generators):
        for b,v in enumerate(generators):
            assert inc(u,v)==(a^b==1)
    # Compare signed actions on the grade basis, including all input transvections.
    for a in hot:
        assert all(q[v^a*B(a,v)]==q[v] for v in V)
    assert len(hot)==120
    assert np.array_equal(G.transpose(0,2,1),np.array([(-1)**q[v]*G[v]for v in V]))
    for u in range(64):
        a,b=W[u]
        d=[u>>j&1 for j in range(6)]
        assert q[a]==(d[0]|d[2]) and q[b]==(d[0]*d[1]^d[2]*d[3]^(d[4]|d[5]))
    assert [W.index(v)for v in W if charge(v)==0]==[0,2,8,10]
    assert sum(charge(v)==0 for v in C)==136
    assert Counter(map(charge,W))=={0:4,1:24,2:12,3:24}
    write('frame',dict(inputPairs=basis,source=source,logical=W,charges=[charge(v)for v in W],frame=HW+HC,
        logicalCounts=[sum(charge(v)==j for v in W) for j in range(4)],
        messageCounts=[sum(charge(v)==j for v in C)for j in range(4)]))
    print('factor',len(W),len(C),Counter(map(charge,W)),Counter(map(charge,C)))
if __name__=='__main__':verify()
