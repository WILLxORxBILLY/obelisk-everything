"""Check the exact criterion on all two-letter accessible machines of size at most four."""
from itertools import product
from collections import Counter
from math import factorial

def explore(start,steps):
    seen={start}
    pending=[start]
    while pending:
        for y in steps(pending.pop()):
            if y not in seen:
                pending.append(y)
                seen.add(y)
    return seen

def safe(letters,x,y):
    # All synchronized pairs of endpoints. Recovery projects to the old state.
    visited=explore((x,y),lambda pair: ((g[pair[0]],g[pair[1]]) for g in letters))
    return len({b for a,b in visited})==len(visited)

def check(n):
    I=tuple(range(n))
    count=Counter()
    for S in product(product(I,repeat=n),repeat=2):
        if len(explore(0,lambda x: (g[x] for g in S)))<n:continue
        passed=all(safe(S,x,g[x]) for x in I for g in S)
        onto=all(len(set(g))==n for g in S)
        # An independent check by enumerating the transformations, not endpoint pairs.
        monoid=explore(I,lambda t: (tuple(g[i] for i in t) for g in S))
        contextual=len(monoid)==n
        assert passed==(onto and contextual)
        if onto:
            assert len(monoid)%n==0 and len(monoid)<=factorial(n)
        count[onto,contextual]+=1
    print('states',n,'accessible',sum(count.values()),'by (permutations,contextual)',sorted(count.items()))

if __name__=='__main__':
    for n in range(1,5):check(n)
