"""Fixed 2x2 and 3x3 unit-margin checks with the complete finite input list."""
from itertools import combinations, product
from collections import Counter
from pathlib import Path
import json
import sys


def incidences(n):
    # A one-hot word in each row. Admit if also one-hot in each column.
    return [sum(1 << (a*n+k) for a,k in enumerate(cols))
            for cols in product(range(n), repeat=n) if len(set(cols)) == n]


def circuits(n):
    # All oriented alternating simple cycles. n <= 3. The union of two
    # disjoint bijections between the same 2 or 3 vertices per side is connected.
    out = set()
    for size in range(2,n+1):
        for left in combinations(range(n),size):
            for right in combinations(range(n),size):
                words = [sum(1 << (a*n+k) for a,k in zip(left,order))
                         for order in product(right, repeat=size) if len(set(order))==size]
                out.update((min(x,y),max(x,y)) for x,y in combinations(words,2) if not (x&y))
    return sorted(out)


def admits(n, edges):
    # Hall's inequalities for this tiny unit-margin graph.
    for subset in range(1,1 << n):
        neighbors = {k for a in range(n) for k in range(n)
                     if subset>>a&1 and edges>>(a*n+k)&1}
        if len(neighbors)<subset.bit_count():
            return False
    return True


def check(n):
    words, cycles = incidences(n), circuits(n)
    totals = Counter()
    patterns = Counter()
    for edges in range(1 << (n*n)):
        candidates = [w for w in words if w & edges == w]
        if not candidates:
            totals["infeasible"] += 1
            continue
        supported = 0
        for w in candidates:
            supported |= w
        totals["feasible"] += 1
        totals["pruned"] += edges != supported
        active = [(p,m) for p,m in cycles if (p|m) & supported == p|m]
        deltas = { (a&~b,b&~a) for a,b in combinations(sorted(candidates),2)}
        totals["cycles_not_one_difference"] += len(set(active) - deltas)
        for event in range(1 << (n*n)):
            hits = [(event & w).bit_count() for w in candidates]
            answers = (len(set(hits))==1, len({h%2 for h in hits})==1,
                       len({h>0 for h in hits})==1,
                       len({(h>0,h<n) for h in hits})==1)
            changes = [(p & event).bit_count()-(m & event).bit_count() for p,m in active]
            yes = not (supported & event) or not admits(n, supported & ~event)
            no = not (supported & ~event) or not admits(n, supported & event)
            predicted = (not any(changes), all(d%2==0 for d in changes), yes, yes and no)
            if answers != predicted:
                raise AssertionError((n,edges,event,answers,predicted))
            patterns["".join("1" if a else "0" for a in answers)] += 1
            totals["events"] += 1
    return dict(totals=dict(totals), constant_in_order_count_parity_yes_force=dict(patterns))


if __name__=="__main__":
    data = json.dumps({n:check(n) for n in (2,3)},sort_keys=True,indent=2)+"\n"
    if "--emit" in sys.argv:
        print(data,end="")
    elif Path(__file__).with_suffix(".json").read_text() != data:
        raise ValueError("integer results changed")
    else:
        print("All 2x2 and 3x3 unit-margin masks and events verified")
