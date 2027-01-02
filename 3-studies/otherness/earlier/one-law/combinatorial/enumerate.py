"""Exhaust the orientations of each labelled complete graph through six vertices."""
from itertools import combinations, product
from math import factorial

for n in range(1, 7):
    vertices = range(n)
    edges = list(combinations(vertices, 2))
    coherent = 0
    for bits in product((0, 1), repeat=len(edges)):
        pick = {(x, x): x for x in vertices}
        for e, bit in zip(edges, bits):
            i, j = e
            pick[i, j] = pick[j, i] = e[bit]
        if any(not any(all(pick[x, y] == x for y in tri) for x in tri)
               for tri in combinations(vertices, 3)):
            continue
        coherent += 1
        chain = sorted(vertices, key=lambda x: sum(pick[x,y] == y for y in vertices))
        assert all(pick[x,y] == x for x,y in combinations(chain, 2))
        a = chain[0]
        interior, cells, lateral = set(), set(), set()
        for x, y in product(vertices, repeat=2):
            if x == a:
                continue
            if pick[x,y] == x:
                cells.add((x,y))
                if x == y:
                    lateral.add((x,y))
            else:
                interior.add((x,y))
            assert pick[x,y] == (x if (x,y) in cells else y)
        assert len(interior) == len(cells) == n*(n-1)//2
        assert len(lateral) == n-1
    assert coherent == factorial(n)
    print(f'{n} labels    {coherent:4} / {2**len(edges):5} orientations pass')
