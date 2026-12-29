"""Independent finite calculations on the profile space, using no compiler calls."""
from collections import Counter
from itertools import combinations
from pathlib import Path
import json

def geom(n):
    size=1<<(n+2)
    t=tuple(4<<i for i in range(n))
    ports=(1,2)+t
    # a hits every other port. b hits a alone. Distinct t ports all hit.
    rows=(size-2,1)+tuple((size-1)^2^x for x in t)
    form=[]
    for x in range(size):
        r=0
        for k,p in enumerate(ports):
            if x&p: r ^= rows[k]
        form.append(r)
    assert len(set(form))==size
    return ports,t,lambda x,y:(form[x]&y).bit_count()&1

def bits(mask):
    while mask:
        bit=mask & -mask
        yield bit.bit_length()-1
        mask-=bit

def search(n):
    # A node is the set of available rows. Recreating a present row
    # cannot help a row-level shortest run. Track which first creations
    # among the requested targets directly used q. No cap on other rows.
    ports,t,B=geom(n+(n%2))
    t=t[:n]
    q=3
    labels={q^u:1<<i for i,u in enumerate(t)}
    want=sum(1<<x for x in labels)
    start=sum(1<<x for x in (*ports,q))
    frontier={(start,0)}
    counts=[]
    best={}
    for cost in range(2*n+1):
        counts.append(len(frontier))
        follow=set()
        for mask,direct in frontier:
            if mask&want==want:
                best.setdefault(direct,cost)
                continue
            if cost+(want & ~mask).bit_count()>2*n:continue
            for x,y in combinations(bits(mask),2):
                v=x^y
                if (mask>>v)&1 or not B(x,y):continue
                d=direct | (labels.get(v,0) if q in (x,y) else 0)
                follow.add((mask|(1<<v),d))
        frontier=follow
    assert len(best)==1<<n
    assert all(best[s]==2*n-s.bit_count() for s in best)
    return dict(targets=n,states_per_depth=counts,
                min_by_direct_subset={format(k,'0%db'%n):best[k] for k in sorted(best)})

def closures():
    _,_,B=geom(2)
    q=3
    def close(S,avoid):
        while True:
            old=len(S)
            S |= {i^j for i,j in combinations(S,2) if B(i,j) and
                  (not avoid or q not in (i,j,i^j))}
            if old==len(S):return S
    c=Counter()
    for x in range(1<<12):
        seeds={1,2}|{4+i for i in bits(x)}
        full=close(seeds|{q},False)
        skip=close(set(seeds),True)
        assert skip==full-{q}
        extra=any(r not in (1,2,q) and B(r,s) for r in seeds for s in seeds|{q})
        route=any(B(r,s) and r^s!=q for r,s in combinations(seeds,2))
        assert extra==route
        c['inventories']+=1
        c['additional_rows_recovered']+=len(skip-seeds)
        c['depth_can_avoid_q' if route else 'depth_needs_q']+=1
    return dict(c)

def routes():
    _,_,B=geom(2)
    F=lambda x,y:(x^y) if B(x,y) else 0
    T=lambda x,y:(x^y) if B(x,y) else y
    c=Counter()
    for a in range(16):
        for b in range(16):
            if not B(a,b): continue
            q=F(a,b)
            for x in range(16):
                c['all']+=1
                assert F(q,x)==F(a,F(b,x))^F(b,F(a,x))
                assert T(q,x)==T(a,T(b,T(a,x)))
                if not B(q,x): continue
                i,j=(a,b) if B(a,x) else (b,a)
                assert B(i,x) and not B(j,x)
                assert B(i,T(q,x))==0 and B(j,T(q,x))==1
                if x==j:
                    assert F(q,x)==i
                    c['already_present']+=1
                else:
                    m=F(i,x)
                    assert m!=q and not B(q,m) and B(j,m)
                    assert F(j,m)==F(q,x)!=q
                    c['two_step']+=1
    return dict(c)

def native():
    folder=Path(__file__).resolve().parent/'evidence'
    def read(name):
        m=json.loads((folder/(name+'.json')).read_text())['payload']['result']
        assert all(j['satisfied'] for j in m['judgments'])
        return m['values']
    r=read('FirstUse')
    ports,t,B=geom(2)
    acts=[(3,4),(3,8),(1,2),(1,4),(1,8),(4,8),(3,1),(3,2)]
    assert {tuple(sorted(p)) for p in acts}=={tuple(sorted(p)) for p in combinations(ports+(3,),2) if B(*p)}
    for i,(x,y) in enumerate(acts):
        assert r['usedQ'][i]==int(3 in (x,y))
        assert r['oneOfTwo'][i]==int(x^y in (7,11))
        assert [r[k][i] for k in ('ra','rb','rcBit','rdBit')]==[B(z,x^y) for z in ports]
    r=read('Names')
    assert r['noQ']==[1,1,0,0,0,0] and r['on']==[0,0,1,1,1,1]
    r=read('ParentPaths')
    inputs=[0,1,2,4,8,3,5,9,6,10,12,7,11,13,14,15]
    for i,u in enumerate(inputs):
        for k,z in zip('abcd',ports):
            assert r['via'+k][i]==B(z,(u^3) if B(3,u) else 0)
    return 'passed'

if __name__=='__main__':
    if not __debug__:raise ValueError('Use Python without -O')
    print(json.dumps(dict(native=native(),routes=routes(),closures=closures(),
                          search=[search(n) for n in (1,2,3,4)]),indent=2))
