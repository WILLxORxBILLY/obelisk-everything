"""All counts are exact. Python 3, standard library."""
from itertools import product, permutations
from collections import Counter
from pathlib import Path
import sys
sys.path.insert(0,str(Path(__file__).resolve().parents[1]/'question-histories'))
import importlib.util
spec=importlib.util.spec_from_file_location('prior',Path(sys.path[0])/'audit.py')
prior=importlib.util.module_from_spec(spec)
spec.loader.exec_module(prior)
step=prior.step

def live(i,j):
    return sum((i>>p & 1)*(j>>q & 1) for p in range(4) for q in range(4) if p!=q)%2

def fibres():
    for result in range(1,16):
        parents={x for x in range(16) if live(x,x^result)}
        assert len(parents)==8
        assert len({tuple(sorted((x,x^result))) for x in parents})==4
        for a in parents:
            reached=set()
            for v in range(16):
                if live(result,v):
                    continue
                reached.add(a^v if live(a,v) else a)
            # A single flip need not suffice. Flipping at the result
            # swaps any pair reached.
            assert reached | {x^result for x in reached} == parents
    print("15 live outputs, each with 8 ordered or 4 unordered live decompositions.")

def encoded(s):
    return tuple(u for a,b in zip(s[:3],s[3:]) for u in (a,b,a^b))

def act(p,s):
    return tuple(s[i] for i in p)

def period(p,s):
    t=act(p,s)
    for n in range(1,13):
        if t==s:
            return n
        t=act(p,t)
    raise AssertionError("outside permutation possibilities")

def triples():
    bits=list(product((0,1),repeat=6))
    states=[encoded(x) for x in bits]
    old=(7,8,6,0,1,2,3,4,5)
    assert all(encoded(step(x))==act(old,encoded(x)) for x in bits)
    nested={s for s in states if all(s[i]^s[i+3]^s[i+6]==0 for i in range(3))}
    assert len(nested)==16
    P=list(permutations(range(3)))
    orders=Counter()
    both=Counter()
    for blocks in P:
        for local in product(P,repeat=3):
            p=tuple(3*blocks[i]+j for i in range(3) for j in local[i])
            n=period(p,tuple(range(9)))
            orders[n]+=1
            if all(act(p,s) in nested for s in nested):
                both[n]+=1
            if n==9:
                survivors=nested.copy()
                for _ in range(9):
                    survivors={s for s in survivors if act(p,s) in survivors}
                assert survivors=={(0,)*9}
                assert all(period(p,x)==9 for x in states[1:])
    assert sum(orders.values())==1296 and orders[9]==144
    print("Two-level symmetries",sorted(both.items()))
    assert sum(both.values())==36 and both[9]==0
    print("Slot permutation orders and counts",sorted(orders.items()))
    print("144 nine-cycles x 63 nonzero states checked. Old step matches all 64 states.")
    for p in [(6,7,8,0,1,2,3,4,5),old]:
        print("State periods for",p,sorted(Counter(period(p,s) for s in states).items()))

if __name__=='__main__':
    if not __debug__:
        raise RuntimeError("Enable assertions")
    fibres()
    triples()
