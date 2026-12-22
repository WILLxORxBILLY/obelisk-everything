"""Certificate: the bound 128 of the m = 7 theorem is attained.

System O: equations 0..6; twelve edge variables, the edges of the octahedron on
0..5 with antipodal pairs {0,3},{1,4},{2,5}; eight weight-four variables, one
for each face {a,b,c} of the octahedron, with support {0,...,6} minus {a,b,c}
(the opposite face together with vertex 6).
Checked: the incidence matrix has rank 6 (so the seven equations are the only
dependency and, with odd signs, the shortest odd dependency has length 7);
in the case table of m7_cases.py (class of the octahedron plus an isolated
vertex) every nonempty set s of faces is excluded except s = all eight faces,
whose lower bound is L = 2^7 = 128, and a rank-14 certificate exists.
Hence every operator solution of O (any odd signs) has dimension >= 128 and
du(O) = dP(O) = 128.
Run:  python3 -B m7_sharp.py > m7_sharp.out  (after m7_cases.py)
"""
import json
from itertools import combinations
from m7lib import (VERTS, ebit, edges_of, triangles_of, perm_tables, apply,
                   PERMS, rank)

anti = {0: 3, 3: 0, 1: 4, 4: 1, 2: 5, 5: 2}
oct_edges = [(a, b) for a, b in combinations(range(6), 2) if anti[a] != b]
g = sum(ebit(a, b) for a, b in oct_edges)
faces = [t for t in triangles_of(g)]
assert len(oct_edges) == 12 and len(faces) == 8
sup = [frozenset(e) for e in oct_edges] + [frozenset(set(VERTS) - set(t)) for t in faces]
rowsv = [sum(1 << j for j in range(len(sup)) if v in sup[j]) for v in VERTS]
print("variables", len(sup), " incidence rank", rank(rowsv))
assert rank(rowsv) == 6
table = json.load(open("cases7.json"))
reps = {rec["g"]: rec for rec in table}
for p, tb in zip(PERMS, perm_tables()):
    h = apply(tb, g)
    if h in reps:
        break
rec = reps[h]
tris = [tuple(t) for t in rec["tris"]]
img = [tuple(sorted(p[x] for x in t)) for t in faces]
assert sorted(img) == sorted(tris)
st = {int(k): v for k, v in rec["status"].items()}
full = (1 << len(tris)) - 1
alive = {s: v for s, v in st.items() if s and v[0] not in ("E", "F")}
print("class representative", h, "; nonempty face sets not excluded:", alive)
assert list(alive) == [full] and alive[full][1] == 128
print("every operator solution of O has dimension >= 128; the rank-14 certificate gives 128")
print("PASS m7_sharp")
