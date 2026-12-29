"""Evaluate turns in the actual comparison pairing, with optional row shifts."""
from itertools import product
from collections import deque

def seven(x,y):
    return 6 if 6 in (x,y) else 2*min(2,x//2+y//2)+((x^y)&1)
def show(x):
    return int(x in (1,2,5))

def rows(n,m,f):
    return [sum(f(m(x,y))<<y for y in range(n)) for x in range(n)]

def paths(Q):
    # Words of turns by original axes, no shifts.
    work=deque([Q[0]])
    result={Q[0]}
    while work:
        x=work.popleft()
        for i,a in enumerate(Q):
            if x>>i&1 and x^a not in result:
                result.add(x^a)
                work.append(x^a)
    return result

def structure(Q,m):
    reps={0:0}
    for i,q in enumerate(Q):
        if q not in reps: reps.update({x^q:b^(1<<i) for x,b in list(reps.items())})
    def shift(p,i):
        return sum((p>>m(i,j)&1)<<j for j in range(len(Q)))
    SH={(p,i):shift(p,i) for p in reps for i in range(len(Q))}
    def pair(p,q):
        return (p&reps[q]).bit_count()%2
    def mul(p,q):
        a=reps[q]
        z=0
        while a:
            i=(a&-a).bit_length()-1
            z ^= SH[p,i]
            a &= a-1
        return z
    return reps,pair,mul,SH

def family(k):
    grades=1<<k
    base=rows(7,seven,show)
    reps,pair,mul,sh=structure(base,seven)
    assert len(reps)==16
    c0=base[2]^base[4]
    assert c0==3 and c0 not in paths(base) and c0^base[0] not in paths(base)
    assert sh[base[0]^base[2],2]==c0
    # Stabilize using old axes and old shifts only in grade zero.
    R=set(base)
    while True:
        more=R|{p^a for p in R for a in base if pair(p,a)}|{sh[p,i] for p in R for i in range(7)}
        if more==R:break
        R=more
    assert R==set(reps)
    # Direct product with the grading group, identifying the zeros.
    zero=6*grades
    def m(x,y):
        if zero in (x,y):return zero
        return 6*((x//6)^(y//6))+seven(x%6,y%6)
    def f(x):return int(x<6 and show(x))
    Q=rows(zero+1,m,f)
    assert len(set(Q))==zero+1
    assert all(Q[x]==base[x%6]<<(6*(x//6)) for x in range(zero))
    assert Q[zero]==0 and all(m(x,2)!=zero for x in range(zero))
    assert all(m(m(x,1),1)==x!=m(x,1) for x in range(zero))
    units={x for x in range(zero) if x%6<2}
    assert all(f(m(1,u))==f(m(2,u)) for u in units)
    assert set(Q[x] for x in range(zero+1) if x not in units)=={Q[m(2,x)] for x in range(zero+1)}
    target=sum(1<<x for x in units)
    hom={p<<(6*i) for p in reps for i in range(grades)}
    assert len(hom)==15*grades+1
    assert ((target in hom)==(k==0)) and ((target^Q[0] in hom)==(k==0))
    assert all(mul(p,q) in R for p,q in product(R,repeat=2))
    # Blockwise shifts by a grade unit merely permute blocks.
    p=c0
    for i in range(k):
        t=6*(1<<i)
        moved=sum((p>>m(t,j)&1)<<j for j in range(zero+1))
        assert moved&p==0
        p ^= moved
    assert p==target
    if k==1:
        rr,B,M,_=structure(Q,m)
        assert len(rr)==256
        assert all((not B(x,y) or x^y in hom) and M(x,y) in hom for x,y in product(hom,repeat=2))
        assert all(M(x,target)==(target if B(x,target) else 0) for x in rr)
        assert not any((x^target) in hom for x in hom if B(x,target))
    print('k',k,'old states',len(Q),'free closure',len(hom),'supplied sums',k)

def connected(k):
    # Coordinates are group elements then e,h. The last zero row is omitted.
    n=1<<k
    e,h=n,n+1
    def m(x,y):
        if x<n and y<n:return x^y
        if x<n or y<n:return max(x,y)
        return e+(x!=y)
    Q=rows(n+2,m,lambda x:int(x in (1,h)))
    C=(1<<n)-1
    assert all((q>>h)&1 for q in Q[:n]) and (Q[e]>>h)&1
    def quad(x):
        g=x&C
        pairs=sum((g>>i)&(g>>(i+1))&1 for i in range(0,n,2))
        return (x.bit_count()+pairs+(x>>h&1)*((x&((1<<h)-1)).bit_count()))%2
    reps,B,M,sh=structure(Q,m)
    assert len(reps)==1<<(n+2)
    K={x for x,a in reps.items() if not x or quad(a)}
    assert C not in K and C^Q[0] not in K
    assert all(sh[x,i] in K for x in K for i in range(n+2))
    assert all(x^y in K for x,y in product(K,repeat=2) if B(x,y))
    R=set(Q)|{0}
    while True:
        more=R|{p^a for p in R for a in Q if B(p,a)}|{sh[p,i] for p in R for i in range(n+2)}
        if more==R:break
        R=more
    assert R==K
    print('connected, top size',n,'free closure',len(K),'of',len(reps),'both missing')

if __name__=='__main__':
    for k in range(6): family(k)
    for k in (2,3): connected(k)
