"""Compute complete phase responses on literal words and on all color allocations."""
from itertools import product
from math import prod
from pathlib import Path
import sys
sys.path.insert(0,str(Path(__file__).resolve().parent.parent/'capacity'))
from Crossing import X,P,step

def check(raw):
    S=tuple(raw)+(X,P)
    base=tuple((i,()) for i in range(3))
    now={base}
    reached=set()
    # Advance normalized triples of endpoints, deduplicating identical functions.
    for _ in range(11):
        reached.update(now)
        now={tuple(step(t,a) for t in q) for q in now for a in S}
    for i in range(3):
        assert len({(q[i],q[(i+1)%3]) for q in reached})==len(reached)
    print(len(S),'commands, distinct phase tables through length 10',len(reached))
    count=0
    peak=0
    for n in product(range(13),repeat=3):
        if sum(n)>12: continue
        options=[range(m+1) if i in raw else (m,) for i,m in enumerate(n)]
        effects=set()
        for p in product(*options):
            def other(k):
                return tuple(n[i]-p[i]+p[(i-k)%3] for i in range(3))
            effects.add((other(1),other(2)))
        assert len({x for x,y in effects})==len(effects)
        assert len({y for x,y in effects})==len(effects)
        predicted=n[0]+1 if len(raw)==1 else prod(i+1 for i in n)-prod(n)
        assert len(effects)==predicted
        peak=max(peak,predicted)
        count+=1
    print('allocations by final count triple',count,'maximum cost',peak)

if __name__=='__main__':
    check((0,))
    check((0,1,2))
