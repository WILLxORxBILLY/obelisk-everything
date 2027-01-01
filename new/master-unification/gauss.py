"""Compute all scalar experiments without a matrix-rank shortcut."""
from itertools import combinations
from fractions import Fraction
from functools import reduce
from operator import or_
def parity(v): return v.bit_count()%2
def run(j,s):
    points=range(1<<j)
    def q(v): return parity(v & (v>>s) & ((1<<s)-1))
    spaces=[list(points)]+[[v for v in points if not parity(v&a)] for a in points]
    rows=[[Fraction(abs(sum(1-2*(q(v)^parity(l&v)) for v in K)),len(K)) for K in spaces] for l in points]
    separate=sum(map(max,zip(*rows)))
    shared=max(map(sum,rows))
    assert separate==2**(j-s)+2**s and shared==2**(j-s)+1
    masks=[sum(1<<i for i,v in enumerate(row) if v) for row in rows]
    full=(1<<len(spaces))-1
    cover=next(c for n in range(1,s+2) for c in combinations(points,n) if reduce(or_,(masks[i] for i in c))==full)
    assert len(cover)==s+1
    print(j,s,separate,shared,cover)
if __name__=='__main__':
    assert __debug__
    print("j s separate shared first_optimal_cover")
    for j in range(7):
        for s in range(j//2+1): run(j,s)
