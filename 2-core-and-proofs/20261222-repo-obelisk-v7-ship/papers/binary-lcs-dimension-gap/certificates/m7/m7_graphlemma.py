"""Certificate: finite inputs of the graph lemma (odd graph systems on at most
seven vertices without a K_{3,3}-subdivision need dimension >= 8).

Checks, using the explicit planar certificates (subgraphs of triangulated
spheres, from triangulations.json written by m7_cover.py):
 (n4) every graph on 4 vertices of minimum degree >= 3 is planar-certified;
 (n5) every graph on 5 vertices of minimum degree >= 3 is planar-certified or K5;
 (n6) every graph on 6 vertices of minimum degree >= 3 is planar-certified or
      contains K_{3,3} as a subgraph (explicit bipartition exhibited);
 (n7) every graph on 7 vertices of minimum degree >= 3 that is not
      planar-certified and contains no K_{3,3}-subdivision (class R of
      m7_cover.py) is a "diamond": there are distinct a,b,f,z such that
      f and z have exactly the neighbours {a,b,z} and {a,b,f}, and the other
      five vertices span K5 or K5 minus the edge ab.
Run:  python3 -B m7_graphlemma.py > m7_graphlemma.out   (after m7_cover.py)
"""
import json
from itertools import combinations, permutations
from m7lib import EDGES, VERTS, ebit, edges_of, degrees, popcount

TR = json.load(open("triangulations.json"))
M = 1 << 21
planar = bytearray(M)
for g in TR:
    planar[int(g)] = 1
for g in range(M - 1, -1, -1):
    if planar[g]:
        x = g
        while x:
            low = x & -x
            planar[g ^ low] = 1
            x ^= low
R = set(json.load(open("classR.json"))["mark_R"])


def mindeg(g, vs):
    d = degrees(g)
    return min(d[v] for v in vs)


def has_k33(g, vs):
    vs = list(vs)
    for A in combinations(vs, 3):
        B = [v for v in vs if v not in A]
        if all(g & ebit(a, b) for a in A for b in B):
            return (A, tuple(B))
    return None


def k5(S):
    return sum(ebit(a, b) for a, b in combinations(S, 2))


for n in (4, 5, 6):
    vs = tuple(range(n))
    # enumerate graphs on vertices 0..n-1 directly
    E = [e for e in EDGES if e[1] < n]
    cnt = 0
    nonplanar = []
    for bits in range(1 << len(E)):
        g = sum(ebit(*E[k]) for k in range(len(E)) if bits >> k & 1)
        if mindeg(g, vs) < 3:
            continue
        cnt += 1
        if planar[g]:
            continue
        nonplanar.append(g)
    if n == 4:
        assert not nonplanar
        print("n4: min-degree>=3 graphs", cnt, "all planar-certified")
    if n == 5:
        assert nonplanar == [k5(vs)]
        print("n5: min-degree>=3 graphs", cnt, "not planar-certified: only K5")
    if n == 6:
        for g in nonplanar:
            assert has_k33(g, vs)
        print("n6: min-degree>=3 graphs", cnt, "not planar-certified", len(nonplanar),
              "each containing K33 as a subgraph")

# n = 7
res = [g for g in R if mindeg(g, VERTS) >= 3]


def diamond(g):
    for a, b, f, z in permutations(VERTS, 4):
        if a > b:
            continue
        need = [(a, f), (a, z), (b, f), (b, z), (f, z)]
        if not all(g & ebit(*e) for e in need):
            continue
        d = degrees(g)
        if d[f] != 3 or d[z] != 3:
            continue
        rest = [v for v in VERTS if v not in (f, z)]
        core = g & k5(rest)
        if core | ebit(a, b) == k5(rest):
            return (a, b, f, z, bool(core & ebit(a, b)))
    return None


wit = {}
for g in res:
    w = diamond(g)
    assert w, g
    wit[g] = w
print("n7: class R graphs", len(R), "of minimum degree >= 3:", len(res),
      "all diamonds; with direct edge ab:", sum(1 for w in wit.values() if w[4]),
      "without:", sum(1 for w in wit.values() if not w[4]))
# conversely every diamond is in R (sanity: diamonds are not planar and contain no
# K33 subdivision); count labelled diamonds directly
D = set()
for a, b, f, z in permutations(VERTS, 4):
    rest = [v for v in VERTS if v not in (f, z)]
    base = k5(rest) | ebit(a, f) | ebit(a, z) | ebit(b, f) | ebit(b, z) | ebit(f, z)
    D.add(base)
    D.add(base ^ ebit(a, b))
print("labelled diamonds:", len(D), " equal to the residual set:", D == set(res))
assert D == set(res)
print("PASS m7_graphlemma")
