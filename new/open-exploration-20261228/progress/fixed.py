"""Minimum dimension of simultaneous signed witnesses for a report."""
from itertools import combinations
from collections import Counter
from functools import cache
from Action import B, conflicts, follow
from Reports import partitions
from Selection import seven

bank = list(seven().values())
witnesses = {(i,j):conflicts(bank[i],bank[j]) for i,j in combinations(range(7),2)}
def needed(report):
    return tuple(sorted(k for k in witnesses if report[k[0]]!=report[k[1]]))

@cache
def optimum(S,need):
    # Return 6 if impossible (only five wires).
    pending = [p for p in need if S.isdisjoint(witnesses[p])]
    if not pending:
        return len(S).bit_length()-1, ()
    def choices(p):
        return {x for x in witnesses[p] if all(not B(x,y) for y in S)}
    opts = min(map(choices,pending),key=len)
    best = (6,())
    for x in sorted(opts):
        d,w = optimum(S.union(v^x for v in S),tuple(pending))
        best = min(best,(d,(x,)+w))
    return best

def replay(report,w,sources):
    if not w:
        assert len({report[i] for i in sources})<=1
        return
    for r in range(2):
        replay(report,w[1:],follow(sources,w[0],r))

def solve(report):
    d,w = optimum(frozenset({0}),needed(report))
    if d!=6:
        assert d==len(w)
        replay(report,w,dict(enumerate(bank)))
    return d,w

if __name__=='__main__':
    counts=Counter()
    missed=[]
    for report in partitions():
        d,w=solve(report)
        counts[len(set(report)),d]+=1
        if len(set(report))==2 and d==6:
            missed.append(''.join(map(str,report)))
    print('arity, fixed questions 0-5, impossible')
    for arity in range(1,7):
        print(arity,[counts[arity,d] for d in range(7)])
    print('binary reports needing feedback',missed)
