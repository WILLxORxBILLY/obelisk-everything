"""C1. Geometry of the 24-cell fragment and its operational equivalences.

Independent rebuild (own code). Checks:
  * the 24 states and 12 axes (manuscript main.tex:27-34, Lean axis12);
  * the polar body P° computed by exact vertex enumeration from its
    24 facet inequalities (not assumed from the manuscript);
  * incidence numbers used later (each vertex of P° tight on 6 states,
    each state on exactly one facet of P°);
  * the preparation equivalences: dim ker(Omega) = 19 and the span of all
    equal-weight two-state relations (claim Thm 1(b), main.tex:48);
  * the effect-side equivalences (19-dim as well);
  * Hance Prop. 5 facts (frames, cross-frame overlaps, 16 hexagons).
Run: python3 c1_geometry_equivalences.py
"""
import itertools, json, os, sys
sys.path.insert(0, os.path.dirname(os.path.abspath(__file__)))
from c24_common import *

log = Log()
log("C1 geometry and equivalences")

# --- states ---------------------------------------------------------------
log.check("24 distinct states", len(set(V24)) == 24)
log.check("all states are unit vectors", all(dot(v, v) == 1 for v in V24))
ips = sorted({dot(V24[a], V24[b]) for a in range(24) for b in range(24) if a != b})
log.check("distinct-state overlaps lie in {-1,-1/2,0,1/2}", ips == [F(-1), F(-1, 2), F(0), F(1, 2)], str(ips))
for fr in "ABC":
    ax = frame_axes(fr)
    log.check(f"frame {fr} axes are an orthonormal basis", all(dot(ax[i], ax[j]) == (1 if i == j else 0) for i in range(4) for j in range(4)))
cross = {abs(dot(u, v)) for fu, u in zip(FRAME_OF_AXIS, AX12) for fv, v in zip(FRAME_OF_AXIS, AX12) if fu != fv}
log.check("vectors from different frames overlap +-1/2 (Hance Prop 5)", cross == {F(1, 2)})
# parity description of B and C (main.tex:29-30)
for j in range(4, 12):
    s = [2 * x for x in AX12[j]]
    prod = s[0] * s[1] * s[2] * s[3]
    want = 1 if FRAME_OF_AXIS[j] == "B" else -1
    assert prod == want
log.check("frame B = even sign parity, frame C = odd sign parity", True)

# --- polar body -----------------------------------------------------------
W = polar_vertices(V24)
log.check("polar body P° has exactly 24 vertices (exact enumeration of 10626 4-subsets)", len(W) == 24, str(len(W)))
perm_type = all(sorted(abs(x) for x in w) == [0, 0, 1, 1] for w in W)
log.check("every vertex of P° is a permutation of (+-1,+-1,0,0)", perm_type)
log.check("vertices of P° have squared norm 2", all(dot(w, w) == 2 for w in W))
tight_per_w = [sum(1 for v in V24 if dot(v, w) == 1) for w in W]
log.check("each vertex of P° is tight on exactly 6 of the 24 states", set(tight_per_w) == {6})
facets_per_v = [sum(1 for w in W if dot(v, w) == 1) for v in V24]
log.check("each state is tight on exactly 6 vertices of P° (facet F_v is an octahedron)", set(facets_per_v) == {6})
# each state v lies in exactly one facet {w: v.w = 1} of P°, because v.v' < 1 for v' != v
log.check("each state v satisfies v'.v < 1 for all other states v' (lies on one facet only)",
          all(dot(V24[a], V24[b]) < 1 for a in range(24) for b in range(24) if a != b))
# facet octahedron: its 6 vertices form 3 pairs whose midpoints are v
ok = True
for v in V24:
    fv = [w for w in W if dot(v, w) == 1]
    pairs = [(x, y) for x, y in itertools.combinations(fv, 2) if scale(F(1, 2), add(x, y)) == v]
    ok &= (len(pairs) == 3)
log.check("each facet octahedron has 3 antipodal vertex pairs with midpoint v", ok)
support = {}
for w in W:
    support[w] = max(sum(abs(dot(n, w)) for n in AX12), F(0))
log.check("sum_j |n_j . w| = 6 at every vertex w of P° (support computation)", set(support.values()) == {F(6)})
# P subset P°  and  P = midpoints of dual 16-cell pairs
dual16 = [w for w in W if (w[0] != 0 and w[1] != 0) or (w[2] != 0 and w[3] != 0)]
log.check("dual 16-cell Lambda_8 = {(+-1,+-1,0,0),(0,0,+-1,+-1)} has 8 points", len(dual16) == 8)
mid_ok = all(any(scale(F(1, 2), add(x, y)) == v for x, y in itertools.combinations(dual16, 2)) for v in V24)
log.check("every state is a 1/2+1/2 midpoint of two Lambda_8 points (Thm 2(a) geometric part)", mid_ok)

# --- preparation equivalences --------------------------------------------
Omega = [[F(1)] * 24] + [[V24[a][i] for a in range(24)] for i in range(4)]
rk = rank(Omega)
log.check("rank Omega = 5, so dim ker Omega = 19", rk == 5 and 24 - rk == 19)
by_sum = {}
for a, b in itertools.combinations(range(24), 2):
    by_sum.setdefault(add(V24[a], V24[b]), []).append((a, b))
rels = []
for s, prs in by_sum.items():
    for (a, b), (c, d) in itertools.combinations(prs, 2):
        r = [F(0)] * 24
        r[a] += 1; r[b] += 1; r[c] -= 1; r[d] -= 1
        rels.append(r)
r_all = rank(rels)
log(f"  equal-weight two-state relations enumerated: {len(rels)} (from {sum(1 for p in by_sum.values() if len(p) > 1)} coincident pair-sums)")
log.check("all relations lie in ker Omega", all(all(sum(Omega[i][a] * r[a] for a in range(24)) == 0 for i in range(5)) for r in rels))
log.check("two-state equal-weight relations span all 19 dims of ker Omega (Thm 1(b))", r_all == 19, str(r_all))
anti = [r for (s, prs) in by_sum.items() if s == zero() for r in []]
anti_rels = []
zprs = by_sum[zero()]
for (a, b), (c, d) in itertools.combinations(zprs, 2):
    r = [F(0)] * 24
    r[a] += 1; r[b] += 1; r[c] -= 1; r[d] -= 1
    anti_rels.append(r)
log(f"  antipodal-only relations span {rank(anti_rels)} dims (of 19)")
log.check("antipodal relations alone do NOT span ker Omega (negative control)", rank(anti_rels) == 11)

# --- effect equivalences --------------------------------------------------
eff = [[F(1, 2)] + [F(1, 2) * x for x in n] for n in AX12] + [[F(1, 2)] + [F(-1, 2) * x for x in n] for n in AX12]
log.check("24 sharp effects span the 5-dim effect space; 19-dim relation space", rank(eff) == 5)

# --- hexagons (Hance Prop. 5) ---------------------------------------------
hexes = set()
for a, b in itertools.combinations(range(24), 2):
    if dot(V24[a], V24[b]) == F(1, 2):
        # plane spanned by v_a, v_b: collect all states in it
        M = [list(V24[a]), list(V24[b])]
        inplane = frozenset(c for c in range(24) if rank(M + [list(V24[c])]) == 2)
        if len(inplane) == 6:
            hexes.add(inplane)
log.check("the 24-cell contains 16 regular hexagons (Hance Prop 5)", len(hexes) == 16, str(len(hexes)))
comp_ok = all(sorted(FRAME_OF_VERTEX[c] for c in hx) == ["A", "A", "B", "B", "C", "C"] for hx in hexes)
log.check("each hexagon takes one antipodal pair from each frame", comp_ok)

ok = log.summary()
out = {
    "polar_vertices": [[str(x) for x in w] for w in W],
    "dual16": [[str(x) for x in w] for w in dual16],
    "n_pair_relations": len(rels),
    "rank_pair_relations": r_all,
    "rank_antipodal_relations": rank(anti_rels),
    "hexagons": [sorted(hx) for hx in sorted(hexes, key=sorted)],
}
json.dump(out, open(os.path.join(os.path.dirname(os.path.abspath(__file__)), "c1_geometry.json"), "w"), indent=1)
sys.exit(0 if ok else 1)
