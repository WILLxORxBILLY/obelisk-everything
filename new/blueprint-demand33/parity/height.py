"""Synthesize a distance-three panel from actual local norm tests, allowing ramification."""
from functools import lru_cache,reduce
from itertools import combinations
from math import prod,gcd
from operator import xor
from front33 import P,prime,panel,represent,parity,linBasis,bits
@lru_cache(None)
def squarefree(n):
    # 0 for nonsquarefree, empty tuple for one
    v=2
    while v*v<=n:
        if n%v==0:
            if n%(v*v)==0:return None
            more=squarefree(n//v)
            return (v,)+more if more is not None else None
        v+=1 if v==2 else 2
    return (n,) if n>1 else ()
def neg(u,p):
    a=pow(u,(p-1)//2,p)
    assert a in (1,p-1)
    return int(a==p-1)
# The product formula determines the sum of all unramified coordinate rows
# from the other rows. Those coordinate rows have disjoint supports.
@lru_cache(None)
def external(q):return sum(neg(p,q)<<i for i,p in enumerate(P))
E=sum((p%4==3)<<i for i,p in enumerate(P))
K=sum((p%8 in (3,5))<<i for i,p in enumerate(P))
def signature(D,F):
    odd=D//2 if D%2==0 else D
    a=(E if odd%4==3 else 0)^(K if D%2==0 else 0)
    row=a
    for q in F:
        if q==2:continue
        if q in P:
            v=sum(neg(p if p!=q else -(D//q),q)<<i for i,p in enumerate(P))
        else:v=external(q)
        if a and v and a!=v:return 0
        if v:a=v
        row^=v
    if row and (row!=a or parity(row)==0 or row.bit_count()!=1):return 0
    return a
def local_rows(D):
    f=squarefree(D)
    assert f is not None
    odd=D//2 if D%2==0 else D
    h={2:(E if odd%4==3 else 0)^(K if D%2==0 else 0)}
    for q in sorted(set(P)|set(f)-{2}):
        if D%q==0:
            h[q]=sum(neg(p if p!=q else -(D//q),q)<<i for i,p in enumerate(P))
        else:h[q]=neg(D,q)<<P.index(q)
    assert reduce(xor,h.values())==0
    return h

def joint(D,d):
    # Independent evaluation on each promised representative, no reciprocity shortcut.
    q=D//2 if D%2==0 else D
    e=((q-1)//2)*((d-1)//2)+(D%2==0)*((d*d-1)//8)
    for p in set(P)|set(squarefree(D))-{2}:
        u,v=D%p==0,d%p==0
        a=D//p if u else D
        b=d//p if v else d
        e|=((u*v*(p-1)//2)^(neg(a,p)*v)^(neg(b,p)*u))
    return int(e%2==0)

@lru_cache(None)
def column(m):return sum(parity(m&s)<<s for s in range(1,256))
def distance3(M):
    a=b=c=0
    for m in M:
        v=column(m);c|=b&v;b|=a&v;a|=v
    return c.bit_count()==255
def compile_panel(rational):
    first={};cases=0;tested=0
    H=1
    while True:
        H+=1;F=squarefree(H)
        if F is None:continue
        for b in range(1,H if rational else 2):
            if gcd(H,b)!=1:continue
            G=squarefree(b)
            if G is None:continue
            cases+=1
            v=signature(H*b,F+G)
            if not v:continue
            if v not in first:
                for m in combinations(first,11):
                    tested+=1
                    if distance3(m+(v,)):
                        first[v]=(H,b)
                        return dict(height=H,menu=first,used=m+(v,),cases=cases,panels=tested)
                first[v]=(H,b)
def basis(G):
    take,solve=linBasis([])
    order=[j for j,v in enumerate(G) if take(v)]
    assert len(order)==8
    order+=[j for j in range(12) if j not in order]
    check=[solve(G[j])[1] for j in order[8:]]
    H=tuple(sum(((m>>j)&1)<<k for k,m in enumerate(check)) for j in range(8))+(1,2,4,8)
    assert len(set(H)|{0})==13
    return order,H,[solve(1<<j)[1] for j in range(8)]
def verify(site):
    M=site["used"];Q=[prod(site["menu"][m]) for m in M]
    assert distance3(M)
    for m,d in zip(M,Q):
        assert set(local_rows(d).values())-{0}=={m}
        for x in range(256):assert 1^joint(d,represent(x))==parity(x&m)
    return [site["menu"][m] for m in M]
if __name__=="__main__":
    for rat in (False,True):
        site=compile_panel(rat);print(site);print(verify(site));print(basis(site["used"]))

