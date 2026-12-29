"""Separate finite controls. Prefix lengths count calls and supply no selector input."""
from itertools import product,combinations
from collections import Counter
import json
V=range(16)
def b(x,y):
    return sum(((x>>i)&1) * ((y>>(i^1))&1) for i in range(4))%2
D=[[b(x,y) for y in V] for x in V]
def require(test):
    if not test: raise AssertionError('control failed')
def after(p,r,s,x):
    actor = r if D[p][x] else s
    return (x^actor)*D[actor][x]
def bit(p,X):
    count=Counter()
    checked=0
    for r,s in product(V,repeat=2):
        def second(x):
            return D[p][after(p,r,s,after(p,r,s,x))]
        count[len({second(x) for x in X})]+=1
        for x,y in combinations(X,2):
            if second(x)!=second(y): continue
            visited=set()
            while (x,y) not in visited:
                visited.add((x,y))
                require(D[p][x]==D[p][y])
                x=after(p,r,s,x)
                y=after(p,r,s,y)
            checked+=1
    return count,checked
def first_word(p):
    # Find a single predetermined three-turn word that reads the whole
    # four-dimensional profile from comparison with p, initial bit included.
    def tapes(seq):
        for x in V:
            t=D[p][x]
            for a in seq:
                if D[a][x]: x^=a
                t=2*t+D[p][x]
            yield t
    for w in product(V,repeat=3):
        t=list(tapes(w))
        if len(set(t))==16:return dict(actors=w,tapes=t)
    raise AssertionError(p)
def distance(p):
    counts=Counter()
    for x,y in combinations(V,2):
        if D[p][x]!=D[p][y]:
            counts[0]+=1
            continue
        def trial(x,r):
            z=(r^x)*D[r][x]
            return D[p][z],D[p][(r^z)*D[r][z]]
        first=any(trial(x,r)[0]!=trial(y,r)[0] for r in V)
        require(first!=(x^y==p and D[p][x]==1))
        if not first:require(any(trial(x,r)[1]!=trial(y,r)[1] for r in V))
        counts[1 if first else 2]+=1
    return counts
if __name__=='__main__':
    budgets=Counter()
    lengths=Counter()
    pairs=0
    turns={}
    for p in range(1,16):
        c,n=bit(p,[x for x in V if D[p][x]])
        budgets.update(c)
        pairs+=n
        lengths.update(distance(p))
        turns[p]=first_word(p)
    print(json.dumps(dict(rank=4,one_bit_classes=budgets,pair_cycles=pairs,
                          pair_distances=lengths,full_turn_tests=turns),indent=2))
