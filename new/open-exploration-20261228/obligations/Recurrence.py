"""Checks for the infinite-history construction. All words here are products."""
from itertools import product
from Survival import B, display, powerset

def effects(n):
    return {x:tuple(2*B(x,y)-1 for y in range(1,n)) for x in range(1,n)}

def run(n,R,tasks):
    V=tuple(range(1,n))
    outside=set(V)-R
    delta=effects(n)
    D=n//2
    m=[0]*(n-1)
    steps=0
    def play(w):
        nonlocal steps
        for x in w:
            steps+=1
            for i,d in enumerate(delta[x]):
                m[i]+=d
            assert all(m[z-1]>=stage-1-D for z in outside)
    for stage,(y,j,w) in enumerate(tasks,1):
        t=0 if y is None else j-m[y-1]
        threshold=stage+abs(t)+len(w)
        for z in sorted(outside):
            batch=[z^v for v in V if B(z,v)]
            while m[z-1]<threshold:
                before=m.copy()
                play(batch)
                before[z-1]+=D
                assert m==before
        if y is not None:
            assert y in R
            if t>0:
                x=next(x for x in V if B(y,x))
            else:
                x=y
            play([x]*abs(t))
            assert m[y-1]==j
        assert all(m[z-1]>=stage+len(w) for z in outside)
        play(w)
        assert all(m[z-1]>=stage for z in outside)
    return steps

def check(n):
    V=tuple(range(1,n))
    words=[w for k in (1,2) for w in product(V,repeat=k)]
    masks=list(map(set,powerset(V))) if n==4 else [
        set(),{1},{1,2,3,4},set(V),{y for y in V if not B(y,1)}]
    total=0
    for R in masks:
        jobs=[(y,j,w) for y in sorted(R) or [None] for j in range(-2,3)
              for w in (words if n==4 else [(1,),(3,5,9)])]
        total+=run(n,R,jobs)
    print('recurrence size',n,'probe sets',len(masks),'steps',total)

def small():
    n=4
    delta=effects(n)
    words=[w for k in range(4) for w in product(delta,repeat=k)]
    def effect(w):
        return tuple(sum(delta[x][i] for x in w) for i in range(n-1))
    # Compute the actual full display by vote counting, then compare every
    # pair of words at every past against the margin criterion.
    m={w:effect(w) for w in words}
    tests=0
    for h in words:
        for s,t in product(words,repeat=2):
            if m[s]==m[t]:
                assert sorted(s)==sorted(t)
                continue
            i=next(i for i in range(n-1) if m[s][i]!=m[t][i])
            d=-min(m[s][i],m[t][i])-m[h][i]
            x=next(x for x in delta if delta[x][i]==(1 if d>0 else -1))
            u=(x,)*abs(d)
            assert display(n,h+u+s)!=display(n,h+u+t)
            tests+=1
    print('revivals by direct vote counts',tests)

if __name__=='__main__':
    small()
    check(4)
    check(16)
