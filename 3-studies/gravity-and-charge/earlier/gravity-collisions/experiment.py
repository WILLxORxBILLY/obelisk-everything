"""Measure the frozen propagation symbols first. No metric or collision solver here."""
from fractions import Fraction as Q
from pathlib import Path
import sys
from functools import lru_cache
import json

HERE = Path(__file__).resolve().parent
sys.path.insert(0, str(HERE / 'upstream'))
import emit

def det(h):
    a,b,p,q=h
    return a*b-p*p-q*q

def lower(symbol):
    # e_-- = (H_time - H_radial)/2
    return tuple((a-b)*Q(1,2) for a,b in zip(symbol[0],symbol[1]))

@lru_cache(None)
def measured(n, t, energy, policy):
    grid=emit.table(n,t)
    count={'packet':1,'units':energy,'doubled':2*energy,
           'common':1,'erased':energy}[policy]
    if policy=='common':
        # One sign reused for every unit. Multiply the actual glides.
        branches=[]
        for arm in emit.arms:
            A=emit.I
            for _ in range(energy):
                A=emit.mul(A,arm)
            branches.append(tuple(emit.arm(A,h) for h in emit.initial))
        changed=emit.linear(*branches,Q(1,2),Q(1,2))
        out=[emit.mix(row,emit.initial,changed) for row in emit.classes(grid,'square')]
        assert all(s==out[0] for s in out)
        current=out[0] # quiet ticks preserve the row
    else:
        current=emit.run(grid,[True]*count+[False,False],
                         mode='erase' if policy=='erased' else 'square')
    H=lower(current)
    beta=n*(det(H)-det(lower(emit.initial)))
    assert beta.denominator==1
    return dict(lower=[str(x) for x in H],gain=int(beta))

def outcomes():
    return {policy:{e:[dict(size=n,relabel=t,**measured(n,t,e,policy))
                       for n in (8,11,17) for t in (False,True)]
                    for e in (1,10,25,40,16,34)}
            for policy in ('packet','units','common','erased','doubled')}

if __name__=='__main__':
    if not __debug__: raise RuntimeError('Assertions required')
    print(json.dumps(outcomes(),indent=2,sort_keys=True))

