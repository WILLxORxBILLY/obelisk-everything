"""Certificate: classification of all 2^21 labelled simple graphs on 7 vertices.

Every graph is shown to be
  (P) a spanning subgraph of an explicit triangulated sphere on the 7 vertices
      (hence planar, with an explicit embedding), or
  (Q) a supergraph of a subdivision of K_{3,3} (at most one subdividing vertex
      fits on 7 vertices), or
  (R) a supergraph of a subdivision of K_5 with at most two subdividing vertices,
      but not in (Q).
The three classes are certified by explicit objects; no class needs
Kuratowski's theorem.  (P) and (Q u R) are checked to be disjoint.

Also: isomorphism classes of all graphs (expected 1044) and of the planar ones
(expected 822); representatives (least mask in each orbit) are written to
planar_reps.json; the triangulations (with their faces) to triangulations.json.
Run:  python3 -B m7_cover.py > m7_cover.out
"""
import json
from itertools import combinations, permutations
from collections import Counter
from m7lib import (EDGES, VERTS, FULL, ebit, triangulations, popcount,
                   perm_tables, apply, face_graph)

T = triangulations()
print("labelled triangulated spheres on 7 vertices:", len(T))
tabs = perm_tables()
types = {}
for g in T:
    rep = min(apply(t, g) for t in tabs)
    types[rep] = types.get(rep, 0) + 1
print("isomorphism types of triangulations:", len(types),
      "orbit sizes", sorted(types.values()))

M = 1 << 21
mark = bytearray(M)          # 1 = P, 2 = Q, 3 = R
for g in T:
    mark[g] = 1
for g in range(M - 1, -1, -1):     # downward closure
    if mark[g]:
        x = g
        while x:
            low = x & -x
            mark[g ^ low] = 1
            x ^= low
nP = sum(1 for v in mark if v == 1)
print("P: subgraphs of triangulations:", nP)


def up(g, val):
    comp = FULL ^ g
    y = comp
    while True:
        h = g | y
        assert mark[h] != 1, ("planar graph containing a Kuratowski subdivision", h)
        if mark[h] == 0:
            mark[h] = val
        if y == 0:
            break
        y = (y - 1) & comp


def k33(A, B):
    return sum(ebit(a, b) for a in A for b in B)


def k5(S):
    return sum(ebit(a, b) for a, b in combinations(S, 2))


def subdivide(g, a, b, z):
    """replace edge ab of g by the path a-z-b"""
    assert g & ebit(a, b)
    return (g ^ ebit(a, b)) | ebit(a, z) | ebit(z, b)


Q = set()
for six in combinations(VERTS, 6):
    z = next(v for v in VERTS if v not in six)
    for A in combinations(six, 3):
        if 0 not in A and min(six) not in A:
            continue
        B = tuple(v for v in six if v not in A)
        g = k33(A, B)
        Q.add(g)
        for a in A:
            for b in B:
                Q.add(subdivide(g, a, b, z))
print("K33 subdivisions on 7 vertices (labelled):", len(Q))
R = set()
for five in combinations(VERTS, 5):
    rest = [v for v in VERTS if v not in five]
    g = k5(five)
    R.add(g)
    for (a, b) in combinations(five, 2):
        for z in rest:
            h = subdivide(g, a, b, z)
            R.add(h)
            w = next(v for v in rest if v != z)
            # second subdividing vertex on any edge of the once-subdivided K5
            for (c, d) in [e for e in EDGES if h & ebit(*e)]:
                R.add(subdivide(h, c, d, w))
print("K5 subdivisions with <= 2 subdividing vertices (labelled):", len(R))
for g in Q:
    up(g, 2)
for g in R:
    up(g, 3)
C = Counter(mark)
print("counts P,Q,R,unclassified:", C[1], C[2], C[3], C[0])
assert C[0] == 0 and C[1] + C[2] + C[3] == M

# isomorphism classes
seen = bytearray(M)
reps = []
planar_reps = []
for g in range(M):
    if seen[g]:
        continue
    reps.append(g)
    if mark[g] == 1:
        planar_reps.append(g)
    for t in tabs:
        seen[apply(t, g)] = 1
print("isomorphism classes of graphs:", len(reps), " planar classes:",
      len(planar_reps), " Q-classes:", sum(1 for g in reps if mark[g] == 2),
      " R-classes:", sum(1 for g in reps if mark[g] == 3))
# class consistency: mark is constant on orbits (sanity)
for g in reps:
    assert len({mark[apply(t, g)] for t in tabs}) == 1
print("marks constant on isomorphism classes: yes")
json.dump(planar_reps, open("planar_reps.json", "w"))
json.dump({str(g): sorted(sorted(f) for f in F) for g, F in T.items()},
          open("triangulations.json", "w"))
json.dump({"mark_R": [g for g in range(M) if mark[g] == 3]},
          open("classR.json", "w"))
print("PASS m7_cover")
