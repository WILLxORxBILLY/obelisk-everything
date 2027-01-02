"""Independent full-state comparison plus literal F18 control."""
from continuous import *
from itertools import product,permutations
from functools import cache
from random import Random
from collections import Counter
import json

def apply(F,x):return sum(((x&a).bit_count()%2)<<i for i,a in enumerate(F))
def independent(F):return all(apply(F,x) for x in range(1,1<<len(F)))

@cache
def brute(F,D):
    # Sensor 1. Enumerate all finite normalized moves, using only literal maps.
    if not D:
        return len({apply(F,x)^x for x in range(1<<len(F))}).bit_length()-1
    choices=[]
    for v in range(1,1<<len(F),2):
        G=tuple(a^(D[0] if v>>i&1 else 0) for i,a in enumerate(F))
        if independent(G):choices.append(brute(G,D[1:]))
    return min(choices)

def verify(w,full=False):
    n=w['n']
    def act(x,u,v):
        g=u|(v<<n)
        return x^g if ((x&(v|(u<<n))).bit_count()&1) else x
    for t in (range(1<<n) if full else eye(n)):
        x=apply(w['initial'],t)<<n
        for label,ops in zip(w['masks'][1:],w['blocks']):
            for u,v in ops:x=act(act(x,u,0),u,v)
            assert x%(1<<n)==0 and (label&t).bit_count()%2==((x>>n)&w['sensor']).bit_count()%2
        for u,v in w['cleanup']:x=act(act(x,u,0),u,v)
        assert x==t<<n

def small(n,m):
    frames=[F for F in permutations(range(1,1<<n),n) if independent(F)]
    counts=Counter()
    first=None
    for length in range(1,m+1):
        for a in product(range(1,1<<n),repeat=length):
            if any(x==y for x,y in zip(a,a[1:]+(1,))):continue
            D=tuple(x^y for x,y in zip(a,a[1:]+(1,)))
            outside=rank((1,)+D)>rank(D)
            for F in frames:
                if F[0]!=a[0]:continue
                value=brute(F,D)
                if outside:
                    w=optimal(F,1,list(D))
                    verify(w,True)
                    assert w['extra']==value
                    counts['external']+=1
                    counts['dependent']+=int(rank(D)<length)
                    counts['positive']+=int(value>0)
                else:
                    z=profile(F,1,list(D))
                    gap=value-z['extra']
                    assert gap>=0
                    if gap and not first:first=dict(F=F,D=D,predicted=z['extra'],actual=value)
                    counts['inside_gap_'+str(gap)]+=1
    return dict(n=n,length=m,counts=counts,first=first)

def trials():
    rng=Random(75817)
    examples=Counter()
    for n in range(4,10):
        for _ in range(36):
            axes=list(eye(n))
            for j in range(n*6):
                a,c=rng.sample(range(n),2)
                axes[a]^=axes[c]
            b=axes[0]
            D=[row(rng.randrange(1,1<<(n-1)),axes[1:]) for i in range(rng.randrange(1,2*n+3))]
            F=[b^total(D)]
            while len(F)<n:
                v=rng.randrange(1<<n)
                if rank(F+[v])>len(F):F.append(v)
            z=optimal(mul(inverse(axes),F),b,D)
            verify(z)
            examples['tested']+=1
            examples['both_costs']+=int(0<z['fixed']<z['extra'])
            examples['credit_used']+=int(max(z['missing'])>z['extra']-z['fixed'])
    return examples

def exposure():
    # All GL(2,2) actions on the fresh coordinates. Vary old & mixed cuts.
    rng=Random(2416)
    F=(1,2,4,10,20)
    U=[2,4]
    hist=Counter()
    for j in range(120):
        D=[]
        while rank(D)<4:D.append(2*rng.randint(1,15))
        if total(D):D.append(total(D))
        def inside(X):return [u for u in [2,4,6] if rank(X+[u])==rank(X)]
        expected=[2-rank(inside(D[:i])+inside(D[i:])) for i in range(len(D)+1)]
        actual=[0]*len(expected)
        for y1,y2 in permutations((8,16,24),2):
            moved=[row(x,[1,2,4,y1,y2]) for x in D]
            z=optimal(F,1,moved)
            verify(z,True)
            actual=[max(old,m-s) for old,m,s in zip(actual,z['missing'],z['slack'])]
        assert expected==actual
        hist[max(expected)]+=1
    return hist

def tariff():
    stats=Counter()
    for t in range(1,7):
        for h in range(t//2+1):
            A=list(eye(t+1))[1:]
            m=max(t,2*(t-h)-1)
            D=A+A[:m-t]
            assert max(t-max(rank(D[:i]),rank(D[i:])) for i in range(m+1))==h
            # At cut t-h, send the last h axes onto B modulo J.
            images=A[:]
            for i in range(h):images[m-t+i],images[t-h+i]=images[t-h+i],images[m-t+i]
            F=(1^total(D),*images)
            z=optimal(F,1,D)
            verify(z,True)
            assert z['extra']==h
            stats['attained']+=1
    return stats

def pairs():
    # Every permutation at k=2. Construct a peak placement for k=3..8.
    rng=Random(7229)
    hist=Counter()
    for k in range(2,9):
        n=2*k+1
        I=eye(n)
        U=list(I[1:k+1])
        Y=list(I[k+1:])
        F=I[:k+1]+tuple(a^b for a,b in zip(U,Y))
        for seq in (permutations(range(4)) if k==2 else
                    [rng.sample(range(2*k),2*k) for _ in range(10)]):
            active=set()
            largest=[]
            for t in seq:
                active.symmetric_difference_update({t//2})
                if len(active)>len(largest):largest=sorted(active)
            # Force a crossing in every even subset of the open pairs.
            # For Y-first, pv=0, qv=v. Otherwise pv=v, qv=0.
            choices=permutations(Y) if k==2 else [Y]
            reached=[]
            for placement in choices:
                D=[placement[j//2]^(U[j//2] if j%2 else 0) for j in seq]+[total(U)]
                z=optimal(F,1,D)
                verify(z,k==2)
                reached.append(z['extra'])
            assert max(reached)==len(largest)-1
            hist['orders']+=1
            hist['paths']+=len(reached)
    return hist

if __name__=='__main__':
    print(json.dumps(dict(exhaustive=[small(2,6),small(3,4)],trials=trials(),
          placement=exposure(),tariff=tariff(),pairs=pairs()),indent=2))
