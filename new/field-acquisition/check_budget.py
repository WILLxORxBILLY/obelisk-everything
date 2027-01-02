"""Cross-check the sharp interpolation using an integer chain DP."""
from functools import lru_cache
from fractions import Fraction
import json

def check(p,q):
    # Maximize 12*q*L - (4*q-p)*sum(stage sizes) over arbitrary chains.
    @lru_cache(None)
    def best(i,s,n):
        return max([0]+[12*q*l-(4*q-p)*s+best(i+l,nxt,n)
                        for l in range(1,min(n-i,(s*q-p*i)//(2*q))+1)
                        for nxt in range(1,s+1)])
    eq=[]
    for n in range(1,41):
        gap=(4*q-p)*n-best(0,n,n)
        assert gap>=0
        if not gap:eq.append(n)
        if not n%(4*q):assert not gap
    return dict(alpha=str(Fraction(p,q)),coefficient=str(5+Fraction(12*q,4*q-p)),
                equality=eq,states=best.cache_info().currsize)

if __name__=='__main__':
    print(json.dumps([check(p,8) for p in range(9)],indent=2))
