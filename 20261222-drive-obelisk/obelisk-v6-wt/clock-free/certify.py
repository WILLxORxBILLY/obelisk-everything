"""Additional exact checks for the minimum table and the two sampler cycles."""
from orbit import SITES, D, wire, anon, ROOT
from itertools import combinations
from math import comb
from random import Random
from collections import Counter
import json

if not __debug__:
    raise RuntimeError("Enable assertions")

def check_minimum(n):
    edges=[frozenset((i,(i+1)%n)) for i in range(n)]
    candidate={a|b for a,b in combinations(edges,2)}
    triples={x for x in candidate if len(x)==3}
    minimal=triples|{x for x in candidate if len(x)==4 and not any((x-{i}) in triples for i in x)}
    assert len(triples)==n and len(minimal)==n*(n-3)//2
    for i,e in enumerate(edges):
        assert sum(i in t for t in minimal)==2*n-7
        together=[t for t in minimal if e<=t]
        assert len(together)==n-3
        assert max(Counter(k for t in together for k in t-e).values())<=2
    assert 4*(n-5)>3*n-7 and n-3>max(4*r+(3-r)**2 for r in range(4))

def sample(background):
    words=[background^(1<<i) for i in SITES]
    starts=[]
    for w in words:
        if w==0 or w==2**33-1:
            return None
        a=2*sum(3**i for i in SITES if w>>i&1)
        b=bin(w).count('1')%2
        assert (2*D*b+a)%4==0
        starts.append((2*D*b+a)//4)
    for t in SITES:
        col=[wire(x*3**t,D) for x in starts]
        expected=[i if i in ((32-t)%33,(31-t)%33) else -1 for i in SITES]
        assert anon(col)==anon(expected)
    assert ({9*x%D for x in starts}==set(starts))==(background in (0,2**33-1))
    return set(starts)

def speed(data):
    def distinguishes(positions):
        return len(set(zip(*(data['screens'][data['fine'][i]] for i in positions))))==33
    panels=[{(i+2*k)%33 for k in range(16)} for i in SITES]
    for i,p in enumerate(panels):
        assert distinguishes(p)
        assert {j for j,q in enumerate(panels) if len(p&q)==15}=={(i+2)%33,(i-2)%33}
    # All maximal failure sets suffice to test the cover formula.
    assert len(set(map(tuple,data['failures'])))==33
    assert {frozenset(group) for group in data['failures']}=={
        frozenset(data['fine'][(i+t)%33] for t in range(3)) for i in SITES}

if __name__=='__main__':
    for n in range(16,78):
        check_minimum(n)
    print("Minimum-table incidence counts and bounds checked at n=16..77.")
    data=json.loads((ROOT/'orbit.json').read_text())
    speed(data)
    print("All 33 optimal panels identify. Their 15-test overlaps form the step-two cycle.")
    a=sample(0)
    assert a==set(data['numerators']) and sample(2**33-1)=={D-v for v in a}
    for i in SITES:
        assert sample(1<<i) is None and sample((2**33-1)^(1<<i)) is None
    rng=Random(193)
    for _ in range(150):
        bg=rng.randrange(1,2**33-1)
        assert sample(bg) is not None
    assert sum(comb(33,k) for k in range(34) if k not in (1,32))==2**33-66
    print("Two closed samples, 66 excluded backgrounds and 150 other examples checked.")
    print("Closed formula for the number of admissible backgrounds:",2**33-66)
