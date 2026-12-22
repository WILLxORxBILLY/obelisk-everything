"""Clock-free finite controls, Python 3.9+, standard library.

Run with --write to regenerate table.json, otherwise compare with it.
All starts are rebuilt from digits, without reading the earlier study.
"""
from collections import Counter
from fractions import Fraction
from itertools import combinations, permutations
import json
from math import comb, factorial, prod
from pathlib import Path
import sys

if not __debug__:
    raise RuntimeError("Enable assertions")

N = 33
D = 3**N - 1
SLOTS = tuple(range(N))
TIED = (32, 1, 3, 5, 7, 9, 11)  # digit positions 0,4,...,24
PATH = Path(__file__).with_name("table.json")


def prepare(row, tag):
    digits = []
    for j in range(8):
        d = tag if j == 7 else (0 if row == 7 else min((row-j)%7, (j-row)%7))
        digits.extend([1, 0, *divmod(d, 3)])
    digits.append(sum(digits) % 2)
    assert len(digits) == N
    return int(''.join(map(str, digits)), 3)


def mark(bit):
    return sum(((k >> bit) & 1) * 3**(32-4*(k-1)) for k in range(1, 8))


def anonymous(values):
    seen = {}
    return tuple(seen.setdefault(v, len(seen)) for v in values)


def columns(starts):
    assert len(set(starts)) == len(starts)
    assert all(0 < x < D and x % 2 == 0 for x in starts)
    out = []
    for s in SLOTS:
        y = [x * 9**(s+1) % D for x in starts]
        assert all(18*u % D for u in y)
        cells = [18*u//D for u in y]
        wires = [tuple(9*(v % D)//D for v in (u, u+D//2, -u, D//2-u)) for u in y]
        assert anonymous(cells) == anonymous(wires)
        out.append(cells)
    assert len(set(zip(*out))) == len(starts)
    assert all(len(set(v)) == N for v in zip(*[[x*9**s % D for x in starts] for s in SLOTS]))
    return out


def cuts(col):
    """Map each nonconstant binary coarsening to number of 1-blocks."""
    blocks = [sum(1 << r for r, b in enumerate(col) if b == i) for i in sorted(set(col))]
    return {sum(group): k for k in range(1, len(blocks))
            for group in combinations(blocks, k)}


def neighborhoods(cols):
    """For each high column, list every neighbor sharing a nonconstant bit.
    Verify each such edge admits one bit simultaneously small at both ends."""
    sizes = [len(set(c)) for c in cols]
    cs = [cuts(c) for c in cols]
    high = {i: set() for i in SLOTS if sizes[i] > 5}
    chosen = {}
    for i in high:
        for j in SLOTS:
            common = cs[i].keys() & cs[j].keys()
            if i == j or not common:
                continue
            high[i].add(j)
            def fits(t, v):
                cap = 4 if len(cols[0]) >= 72 and t != 14 else 5
                return cs[t][v] <= 4 and sizes[t]-cs[t][v] <= cap
            edge = tuple(sorted((i,j)))
            chosen[edge] = min(v for v in common if fits(i,v) and fits(j,v))
    assert all(set(high)-{i} <= high[i] for i in high)
    return high, chosen


def feasible(order, high):
    return all(order[p-1] in high[t] or order[(p+1)%N] in high[t]
               for p, t in enumerate(order) if t in high)


def check_triples(high):
    """Complete every locally allowed centered triple to a feasible cycle."""
    def extends(x,y,z):
        for extra in permutations(sorted(set(high)-{x,y,z})):
            for k in range(len(extra)+1):
                path = (*extra[:k],x,y,z,*extra[k:])
                rest = set(SLOTS)-set(path)
                def options(t,neighbor):
                    return rest & high[t] if t in high and neighbor not in high[t] else rest
                left = options(path[0],path[1])
                right = options(path[-1],path[-2])
                if left and right and len(left | right)>1:
                    a,b = next((a,b) for a in left for b in right if a!=b)
                    if feasible((a,*path,b,*sorted(rest-{a,b})), high):
                        return True
        return False
    rejected = 0
    for y in SLOTS:
        for x,z in combinations([i for i in SLOTS if i!=y],2):
            if y in high and not high[y].intersection({x,z}):
                rejected += 1
            else:
                assert extends(x,y,z)
    return rejected


def realization(cols, chosen, order):
    """Construct an exact 33-periodic state per row for a feasible cycle."""
    edge = [chosen.get(tuple(sorted((order[p-1], t))), 0) for p, t in enumerate(order)]
    markers = {}
    for p,t in enumerate(order):
        if len(set(cols[t])) == 1:
            markers[p % 11] = t
    count = 1 if len(cols[0]) >= 72 else 3
    selected = set(sorted(markers.values())[:count])
    assert len(selected) == count
    result = []
    for p,t in enumerate(order):
        perm = {}
        for r,v in enumerate(cols[t]):
            h = (edge[p] >> r) & 1
            b = (edge[(p+1)%N] >> r) & 1
            if v not in perm:
                perm[v] = next(i for i in ([2] if t in selected else [*range(3,18),0,1,2])
                               if i//9 == h and i%2 == b and i not in perm.values())
            assert (perm[v]//9, perm[v]%2) == (h,b)
        result.append([perm[v] for v in cols[t]])
    den = 9**N-1
    for cells in zip(*result):
        a = sum((x//2)*9**(N-1-p) for p,x in enumerate(cells))
        orbit = [a*9**p % den for p in SLOTS]
        assert len(set(orbit)) == N
        assert all(18*y % den and 18*y//den == i for y,i in zip(orbit,cells))
    assert len(set(zip(*result))) == len(cols[0])


def count_cycles(high):
    """Double inclusion-exclusion. A prescribed union of disjoint paths
    with e edges and p nonempty paths contributes 2^p (32-e)! cycles."""
    total = 0
    for k in range(len(high)+1):
        for bad in combinations(high,k):
            forbidden = sorted({tuple(sorted((i,j))) for i in bad for j in high[i]})
            for e in range(min(2*k,len(forbidden))+1):
                for edges in combinations(forbidden,e):
                    # Mate of each path endpoint, None for an interior vertex.
                    mate = {}
                    for a,b in edges:
                        u,v = mate.get(a,a),mate.get(b,b)
                        if u is None or v is None or u == b:
                            break
                        mate[a] = mate[b] = None
                        mate[u],mate[v] = v,u
                    else:
                        total += (-1)**(k+e) * 2**(len(mate)-e) * factorial(32-e)
    return total


def count_gaps(high):
    """Independent direct count by gaps between special slots."""
    if len(high) == 2:
        a,b = high
        low = sorted(set(SLOTS)-set(high))
        # Adjacent highs. Otherwise three or four different low neighbors.
        shared = sum((x in high[a] or y in high[a]) and (z in high[b] or y in high[b])
                     for x,y,z in permutations(low,3))
        apart = sum((x in high[a] or y in high[a]) and (z in high[b] or w in high[b])
                    for x,y,z,w in permutations(low,4))
        return 2*factorial(31) + 2*shared*factorial(28) + 28*apart*factorial(27)
    special = set(high).union(*high.values())
    assert special == {13,14,15,30,31}
    total = 0
    for tail in permutations(sorted(special-{14})):
        order = (14, *tail)
        for gaps in range(1,32):
            # Bits mark nonempty gaps immediately after each special slot.
            if all((not gaps & (1 << p) and order[(p+1)%5] in high[t]) or
                   (not gaps & (1 << ((p-1)%5)) and order[p-1] in high[t])
                   for p,t in enumerate(order) if t in high):
                total += comb(27,bin(gaps).count('1')-1)*factorial(28)
    return total


def check(starts):
    n = len(starts)
    cols = columns(starts)
    signatures = list(map(anonymous,cols))
    mult = Counter(signatures)
    sym = prod(factorial(m) for m in mult.values())
    assert (len(mult),sym) == ((33,1) if n > 72 else (27,5040))
    assert all(len(set(c)) <= 9 for c in cols)
    assert all(cols[t][:min(n,72)] == [6]*min(n,72) for t in TIED)
    if n > 72:
        for k,t in enumerate(TIED,1):
            assert [i for i in cols[t][-3:]] == [6*((k>>b)&1) for b in range(3)]
    high, chosen = neighborhoods(cols)
    for order in [SLOTS, SLOTS[::-1], (16,*SLOTS[1:16],0,*SLOTS[17:])]:
        assert feasible(order,high)
        realization(cols,chosen,order)
    rejected = check_triples(high)
    assert rejected == (87 if n==8 else 1190)
    cycles = count_cycles(high)
    assert cycles == count_gaps(high)
    ratio = Fraction(cycles,factorial(32))
    assert ratio == (Fraction(5969,7192) if n==8 else Fraction(9391,431520))
    assert cycles % sym == 0
    print(f"{n} rows | {len(mult)} distinct columns | {sym} invisible slot permutations")
    print(f"  block counts: {' '.join(str(len(set(c))) for c in cols)}")
    for i,v in high.items():
        print(f"  {i} needs a neighbor in {sorted(v)}")
    print(f"  impossible centered triples: {rejected} / {N*comb(32,2)}")
    print(f"  feasible cycles: {cycles} / 32! = {ratio}")
    print(f"  after merging identical columns: {cycles//sym}")
    return dict(partitions=signatures, neighbors={str(i):sorted(v) for i,v in high.items()},
                cycles=str(cycles), fraction=str(ratio), stabilizer=sym)


if __name__ == "__main__":
    baseline = [prepare(r,r) for r in range(8)]
    variant = [prepare(r,t) for r in range(8) for t in range(9)]
    data = {str(len(a)): check(a) for a in (baseline,variant,variant+[mark(b) for b in range(3)])}
    assert data["72"]["neighbors"] == data["75"]["neighbors"]
    encoded = json.dumps(data, separators=(",",":")) + "\n"
    if sys.argv[1:] == ["--write"]:
        PATH.write_text(encoded)
    assert encoded == PATH.read_text()
    print("PASS. Two cycle counts agree. The 72- and 75-row constraints coincide.")
