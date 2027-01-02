"""Combinatorial nullity-two rule and exhaustive relation-space test."""
from collections import Counter
import json
from ordered import *

def local(E,O,k):
    marks=list(indices(E))
    for i,j in zip(marks,marks[1:]+marks[:1]):
        run=1<<i
        while i!=j:
            i=(i+1)%k
            run|=1<<i
        if not (O&~run) or not ((O^E)&~run):return True
    return False

def price(S):
    k=len(S)
    _,R=split(S)
    assert len(R)==2
    odd=[r for r in [*R,R[0]^R[1]] if r.bit_count()%2]
    return 2*(k+int(bool(odd) and local(odd[0]^odd[1],odd[0],k)))

def rows(E,O,k):
    # A basis of the orthogonal complement to the two supplied relations.
    B=split([((E>>i)&1)+2*((O>>i)&1) for i in range(k)])[1]
    return [col(B,x) for x in eye(k)]

def test():
    stats=Counter()
    for k in range(4,9):
        N=1<<k
        excluded=set(eye(k)+tuple(edge(list(eye(k)))))
        for E in range(1,N):
            if E.bit_count()%2 or E in excluded:continue
            for O in range(1,N,1):
                if not O.bit_count()%2 or O in excluded or O^E in excluded or O>O^E:continue
                S=rows(E,O,k)
                t=price(S)
                assert len(S)==len(normalize(S[0],S[1:]))
                witness=kernel_search(k-2,S,0,dict(states=0,systems=0,peak=0))
                assert bool(witness)==(t==2*k),(E,O,S,t)
                stats[str(k)+(' blocked' if not witness else ' closes')]+=1
    return stats

if __name__=='__main__':print(json.dumps(test(),indent=2))
