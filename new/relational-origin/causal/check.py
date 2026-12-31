"""Independent contact graph, fixed expressions, hidden shifts and calibration."""
from itertools import product,permutations,combinations
from collections import Counter
from pathlib import Path
import sys
sys.path.insert(0,str(Path(__file__).resolve().parents[1]/'partition'))
from model import B,Q,T,spans

def active(u,b=B):
    return all(b(a,c) for a,c in zip(u,u[1:]))

def moves(u,b=B):
    assert active(u,b)
    for i,(a,c) in enumerate(zip(u,u[1:])):
        v=u[:i+1]+(a^c,)+u[i+2:]
        if active(v,b):
            yield v,(a,c)

def choices(s,b=B):
    x,y,p,q=s
    assert b(x,y)==b(y,p)==1
    flip=b(x,q)
    # Expression implementation. Each zero on an inactive wire is a profile.
    t=lambda a,z:z^(a if b(a,z) else 0)
    d=q^t(x,q)
    a=x^d
    c=t(y,d)^d
    assert (a,c)==((0,y) if flip else (x,0))
    Y=t(a,y)
    P=t(c,p)
    issued=[(i,j) for i,j in [(a,y),(c,p)] if b(i,j)]
    assert len(issued)==1
    w=issued[0]
    z=w[0]^w[1]
    assert ((x,Y,P),w) in list(moves((x,y,p),b))
    return (x,Y,P,z),w

def undo(s,b=B):
    x,y,p,q=s
    if b(y,q)==0:
        assert q==y
        return (x,x^y,p,p),(x,x^y)
    assert q==p
    return (x,y,p^y,p^y if b(x,p^y) else y),(y,p^y)

def walk(x,y,d=0,b=B):
    u=(x,y,x^d,x^d)
    out=[]
    while True:
        s,w=choices(u,b)
        assert undo(s,b)==(u,w)
        out.append((u,w))
        if s==out[0][0]: break
        if len(out)>6: raise ValueError('bad period')
        u=s
    assert len(out)==6
    for i,(u,w) in enumerate(out):
        p=out[i-1][0][:3]
        options=list(moves(u[:3],b))
        safe=[v for v in options if len(options)==1 or v[0]!=p]
        assert safe==[(out[(i+1)%6][0][:3],w)]
    return out

def inner(path,b=B,role=None):
    return tuple(tuple(b(i,j) for i in s for j in s)+
          (() if role is None else tuple(role(i) for i in s)) for s,w in path)

def ordertest():
    # Every total memory-one rule on P4, allowing nondeterminism.
    path=[(1,3,2),(1,3,1),(1,2,1),(1,2,3)]
    edges={(i,path.index(v)):a for i,u in enumerate(path) for v,a in moves(u)}
    assert len(edges)==6
    assert set(edges.values())==set(permutations((1,2,3),2))
    def opts(e):
        d=[t for t in edges if t[0]==e[1]]
        return [c for i in range(1,len(d)+1) for c in combinations(d,i)]
    def acyclic(g,omit):
        live=set(g)-{omit}
        while True:
            v={s for s in live if live.intersection(g[s])}
            if v==live:return not v
            live=v
    n=0
    for rows in product(*(opts(e) for e in edges)):
        g=dict(zip(edges,rows))
        allpaid=all(acyclic(g,e) for e in edges)
        guard=all((len(list(moves(path[b])))==1 or (b,a) not in g[a,b]) for a,b in g)
        assert guard==allpaid
        n+=allpaid
    assert n==1
    print("Two live links | 81 nonblocking tables | one universally serves | six distinct payments")
    bad=[(1,2,1,2),(1,3,1,2),(1,3,1,3),(1,2,1,3)]
    for k in range(0,11):
        ring=[tuple(2 if i%2 else 1 for i in range(k,0,-1))+u for u in bad]
        for u,v in zip(ring,ring[1:]+ring[:1]):
            assert any(t==v and w[0]==1 for t,w in moves(u))
    print("Avoidance | 3 to 13 links | only 1 acts on the four-cycle")
    for n in range(1,11):
        states=[u for tail in product((1,2,3),repeat=n) if active(u:=(1,)+tail)]
        assert len(states)==2**n
        assert sum(len(list(moves(u))) for u in states)==(n+1)*2**(n-1)
    # Two writable slots. Unordered values in an ordered call, with a retained result.
    for x,y in permutations((1,2,3),2):
        for side in (0,1):
            u=(x,y)
            prev=side
            seen=[]
            for i in range(6):
                p=u[prev]
                assert u not in seen
                seen.append(u)
                z=u[0]^u[1]
                allowed=[]
                for k in (0,1):
                    v=list(u);v[k]=z
                    if p!=v[0]^v[1]:allowed.append((tuple(v),k))
                assert len(allowed)==1
                u,prev=allowed[0]
            assert (u,prev)==((x,y),side)
    print("Ordered produce | both initial incidences on all six pairs give six-step coverage")

def minimum(D,t):
    for n in range(len(t)+1):
        for C in combinations(t,n):
            if all(not z or any(B(c,z) for c in C) for z in D):return C
    raise AssertionError

def counts(r):
    V=range(1<<r)
    total=0
    pop=Counter()
    for x in V:
        for y in V:
            if not B(x,y):continue
            ref=walk(x,y)
            ideal=set(permutations([x,y,x^y],2))
            for d in V:
                if B(x,d) or B(y,d):continue
                path=walk(x,y,d)
                assert inner(path)==inner(ref)
                equal=inner(path,role=Q)==inner(ref,role=Q)
                assert equal==(Q(d)==0)
                W={w for s,w in path}
                assert len(W)==6 and (W==ideal)==(d==0)
                assert ((y,x) in W)==(d==0)
                assert len({s[:3] for s,w in path})==4
                pop[(equal,d==0)]+=1
                total+=1
    N=1<<r
    assert total==(N-1)*(N//2)*(N//4)
    C=list(range(4,N,4))
    K=[0]+C
    D=[z for z in K if not Q(z)]
    assert len(D) in (3,10)
    print("Rank",r,"| oriented inner cuts",total,"| components",total//2,
          "| (same chart observations, correct):",sorted(pop.items()))
    print("Pinned 1,2 | polar alternatives",len(K),"charge-compatible",D,
          "| minimum polar tests",minimum(K,C),"after role",minimum(D,C))
    assert len(minimum(K,C))==r-2 and len(minimum(D,C))==r//2-1
    for x,y,d in [(1,2,4),(1,10,5)]:
        for a in [0,d]:
            trial=walk(x,y,a)
            print("Rank",r,"pin",x,y,"shift",a,[(s,w) for s,w in trial])
        assert inner(walk(x,y),role=Q)==inner(walk(x,y,d),role=Q)
    for a,b in [(1,4),(4,1)]:
        Y=10; mask=0
        for j in (a,b):
            assert B(j,Y)
            Y=T(j,Y)
            mask ^= (((j&0x55)<<1)^((j&0xaa)>>1))
        assert (Y,mask)==(15,10)
    assert B(2,5) and B(7,6) and (2^5^6)==1 and B(8,7)!=B(8,3)
    print("Observer 35, common endpoint and chart 15,10 | Blueprint 12 middles 3 and 7")

def cube(i,j):
    return sum((i>>k & 1)*(j>>(k^t)&1) for k in range(8) for t in (1,2,4))%2

def role(i):
    return (i.bit_count()+sum((i>>k & 1)*(i>>(k^t)&1)
        for k in range(8) for t in (1,2,4) if k<(k^t))+cube(24,i))%2

def geometry():
    pin=(32,2,1,4,64)
    for S in [(1,2,4,8,16,32,64,128),(2,32,1,16,4,64,73,148),
              (32,2,1,4,64,27,134,119)]:
        assert set(pin)<=set(S)
    assert all(cube(i,j)==(abs(a-b)==1)
               for a,i in enumerate(pin) for b,j in enumerate(pin))
    for y,p in [(2,32),(4,64)]:
        a=walk(1,y,0,cube)
        b=walk(1,y,p^1,cube)
        assert inner(a,cube,role)==inner(b,cube,role)
        assert all((y,1)!=w for s,w in b)
        print("Geometry pin",1,y,p,"| shift",p^1,"| role 24 agrees | ordered calls",[w for s,w in b])

if __name__=='__main__':
    ordertest()
    for r in [4,6]:counts(r)
    geometry()
