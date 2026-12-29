"""Certificates, in formal supports. A copy of an original still counts as produced."""
from itertools import combinations
from heapq import heappush, heappop
from functools import cache
from collections import Counter
from Establish import wedge, pairs, parity, basis_add

def cost(n,d,first):
    # Vertices are single-bit masks throughout.
    items=[1<<i for i in range(n)]
    def positive(x,y):
        return parity(d&wedge(n,x,y))
    def twin(x,y):
        return all(positive(x,t)==positive(y,t) for t in items if t not in (x,y))
    unused=set(items)
    blocks=[]
    while unused:
        comp={min(unused)}
        while True:
            new={v for v in unused-comp if any(positive(v,w) for w in comp)}
            if not new: break
            comp |= new
        unused -= comp
        blocks.append(sorted(comp))
    alone=[c[0] for c in blocks if len(c)==1]
    big=[c for c in blocks if len(c)>1]
    big.sort(key=lambda c:first[0] not in c)
    twos=[c for c in big if len(c)==2]
    skip=twos[-1] if twos and not alone else None
    m=len(pairs(n))
    direct=len(big)+len(alone)*(len(alone)-1)//2
    waste=sum(len(c)>=3 and (twin(*first) if first[0] in c else
               all(positive(x,y) for x,y in combinations(c,2))) for c in big)
    waste+=len(twos)-int(skip is not None)
    rows,products,calls={},set(),[]
    def call(x,y,generated=False):
        assert (x in products if generated else x in items) and y in items
        r=wedge(n,x,y)
        calls.append((not generated,basis_add(rows,r)))
        if positive(x,y):
            products.add(x^y)
            return x^y
    bases=[]
    for comp in big:
        edges=[e for e in combinations(comp,2) if positive(*e)]
        a,b=first if first[0] in comp else min(edges,key=lambda e:twin(*e))
        u=call(a,b)
        if comp==skip: continue
        reached={a,b}
        if twin(a,b):
            basis=[u,call(u,a,True)]
        else:
            x=next(t for t in comp if t not in reached and positive(u,t))
            w=call(u,x,True)
            z=call(w,a if not positive(a,x) else b,True)
            basis=[u,w,z]
            reached.add(x)
        while len(reached)<len(comp):
            j=next(t for t in comp if t not in reached and any(positive(t,v) for v in reached))
            gained=[call(v,j,True) for v in basis]
            basis.append(next(p for p in gained if p))
            reached.add(j)
        bases.append((comp,basis))
    done=set()
    for comp,basis in bases:
        done.update(comp)
        for x in basis:
            for y in set(items)-done:
                assert call(x,y,True) is None
    for a,b in combinations(alone,2):
        assert call(a,b) is None
    assert len(rows)==m and len(calls)==m+waste and sum(a for a,b in calls)==direct
    return direct,m+waste

def search(n,d):
    # Raw search. After every call store *all* consistent tables, and which
    # formal supports are available as products. Repeating a support changes
    # no future query here. Costs charge a direct call between original tokens.
    items={1<<i for i in range(n)}
    @cache
    def mask(x,y):
        r=wedge(n,x,y)
        return sum(1<<b for b in range(1<<len(pairs(n))) if parity(b&r))
    todo=[(1,1,mask(1,2),frozenset([3]))]
    seen=set()
    while todo:
        direct,total,bank,prod=heappop(todo)
        if bank==1<<d: return direct,total
        if (bank,prod) in seen: continue
        seen.add((bank,prod))
        for x,y in combinations(items|prod,2):
            m=mask(x,y)
            if (m>>d)&1:
                new=bank&m
                ps=prod|{x^y}
            else:
                new=bank&~m
                ps=prod
            if (new,ps) in seen: continue
            heappush(todo,(direct+int(x not in prod and y not in prod),total+1,new,ps))
    raise AssertionError('unreachable')

if __name__=='__main__':
    for n in range(2,7):
        counts=Counter()
        for d in range(1,1<<len(pairs(n)),2):
            actual=cost(n,d,(1,2))
            if n<=4: assert search(n,d)==actual
            counts[actual]+=1
        print('n',n,'certificates',sum(counts.values()),'raw optimal search',n<=4,
              'distinct cost pairs',len(counts))
