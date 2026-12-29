"""Independent finite cross-check using bit sets, without Lean or the .obl evaluator."""
from itertools import permutations, combinations
from collections import Counter
import json

def matrices(n):
    edges = list(combinations(range(n),2))
    for mask in range(1<<len(edges)):
        rows=[0]*n
        for k,(i,j) in enumerate(edges):
            if mask>>k & 1:
                rows[i] |= 1<<j
                rows[j] |= 1<<i
        yield rows

# Classify successful permutations from the hit bits alone.
def classify(n):
    pats=list(permutations(range(n)))
    counts=Counter()
    for adj in matrices(n):
        for opening in range(1<<n):
            wins=[]
            for path in pats:
                f=opening
                for i in path:
                    if not f>>i&1: break
                    f ^= adj[i]
                else: wins.append(path)
            expected=[]
            if opening.bit_count()==1:
                u=opening.bit_length()-1
                for path in pats:
                    if path[0]!=u:continue
                    if all(adj[a] == ((1<<path[i-1] if i else 0) |
                         (1<<path[i+1] if i+1<n else 0)) for i,a in enumerate(path)):
                        expected.append(path)
            assert (wins if len(wins)==1 else []) == expected
            counts[['none','unique','many'][min(len(wins),2)]]+=1
    return dict(size=n,permutations_checked=sum(counts.values())*len(pats),**counts)

# Repeats allowed. Saturate the finite state graph on current hit bits and
# the change of the requested bit. Compare with plain graph connectivity.
def connectivity(n):
    count=reachable=0
    for adj in matrices(n):
        for opening in range(1<<n):
            for target in range(1<<n):
                for mask in range(1<<n):
                    first=opening & mask
                    seen=first
                    while True:
                        prior=seen
                        for i in range(n):
                            if seen>>i&1:seen |= adj[i]&mask
                        if prior==seen:break
                    states={(first,0)}
                    stack=list(states)
                    while stack:
                        f,bit=stack.pop()
                        for i in range(n):
                            if not (f>>i&1): continue
                            u=(f^(adj[i]&mask),bit^(target>>i&1))
                            if u not in states:
                                states.add(u)
                                stack.append(u)
                    yes=any(bit for f,bit in states)
                    assert yes==bool(seen & target)
                    count+=1
                    reachable+=yes
    return dict(size=n,instances=count,can_flip=reachable)

# All nonzero transition pairs of the indicated dimensions. The row of
# a vector is computed directly from its coordinates and the table.
def alternate(n):
    count=0
    for adj in matrices(n):
        rows=[0]*(1<<n)
        for i in range(1<<n):
            for j in range(n):
                if i>>j&1:rows[i]^=adj[j]
        def hit(x,y):return (rows[x]&y).bit_count()&1
        for x in range(1<<n):
            for a in range(1<<n):
                if not hit(x,a):continue
                y=x^a
                assert hit(x,y) and hit(x^y,x) and x^y^x==y
                assert len({rows[x],rows[a],rows[y]})==3
                count+=1
    return dict(size=n,positive_pairs=count)

if __name__=='__main__':
    assert __debug__
    print(json.dumps(dict(orders=[classify(n) for n in range(1,6)],
        graphs=[connectivity(n) for n in range(1,5)],
        replacements=[alternate(n) for n in range(1,6)]),indent=2))
