"""Exhaustive histories on small named tables, with repeated meanings allowed."""
from itertools import combinations,product

def verify(n):
    N = 1<<n
    positions = range(n)
    allmask = N-1
    pairs = list(combinations(positions,2))
    tests = [0]*5
    for graph in range(1,1<<len(pairs)):
        rows = [0]*n
        for k,(i,j) in enumerate(pairs):
            if graph>>k&1:
                rows[i] |= 1<<j
                rows[j] |= 1<<i
        # A contact can create any currently missing position whose
        # full row equals the sum. Check all inputs and histories.
        make = [[] for _ in positions]
        for z,(i,j) in product(positions,pairs):
            if rows[i]>>j&1 and rows[i]^rows[j]==rows[z]:
                make[z].append((1<<i)|(1<<j))
        if not any(make): continue
        good = [False]*N
        must = [None]*N
        good[-1] = True
        must[-1] = set()
        for s in reversed(range(N-1)):
            for z in positions:
                if s>>z&1: continue
                t = s|1<<z
                if not good[t]: continue
                for pair in make[z]:
                    if pair&s != pair: continue
                    evidence = must[t]|{pair}
                    if good[s]: must[s] &= evidence
                    else: must[s] = evidence
                    good[s] = True
        roots = [s for s in range(N) if good[s] and
                 all(not good[s^(1<<i)] for i in positions if s>>i&1)]
        assert allmask not in roots
        for s in roots:
            assert len(set(rows))==len({v&s for v in rows})
        forced = set.intersection(*(must[s] for s in roots))
        predicted = set()
        for i,v in enumerate(rows):
            assert any(s>>i&1 for s in roots)
            assert bool(make[i]) == any(not s>>i&1 for s in roots)
            if not make[i]: continue
            eq = sum(1<<k for k,w in enumerate(rows) if w==v)
            assert max((eq&s).bit_count() for s in roots)==1
            if eq.bit_count()>1 and len(make[i])==1:
                predicted.update(make[i])
        assert forced==predicted
        tests[0] += 1
        tests[1] += len(roots)
        tests[2] += int(bool(forced))
        tests[3] += len(forced)
        tests[4] += int(len({s.bit_count() for s in roots})>1)
    return tests

if __name__=='__main__':
    for n in range(3,7):
        print(n,'slots: productive tables, minimal sets, tables with forced pairs, forced pairs, size variation', verify(n))
