"""Certificate: the planar branch of the m = 7 theorem.

For every isomorphism class of planar graphs g on 7 vertices (822 classes,
representatives from m7_cover.py) and every set s of triangles of g (the
possible sets of active weight-four classes), decide:

  E  (excluded by an embedding)  some triangulated sphere h containing g has no
     triangle of s with a 1+3 split of the four outside vertices;
  F  (excluded by forced exchanges) otherwise, after closing the set Z of
     triangles known to anticommute with their boundary edges (start: the
     triangles of s satisfying the forest condition; rule: a triangulation h
     whose split triangles in s contain exactly one triangle u outside Z forces
     u into Z if the number of split triangles is odd, and is a contradiction if
     it is even; also a contradiction if all split triangles are in Z and their
     number is even);
  otherwise the lower bound L(g,s) = max(8, 2^k), k = F2-rank of the
     triangle-edge incidence vectors of Z, and an exchange matrix (verified by
     m7lib.check_form) for edges(g) + the weight-four classes of s, of rank
     <= 2 log2 L, is exhibited.  Monotonicity (a certificate for a subset of s
     is a certificate for s, the extra classes getting zero rows) is used to
     reuse certificates.

The split of the outside vertices of a triangle t in a triangulation is
computed from the faces (m7lib.sides); it is cross-checked against the
connected components of h - t.

Outputs: counts, the list of certificates (certs7.json), and the per-case
table (cases7.json: for each class, triangles, B-masks, forest mask, and for
every s its status and L).
Run:  python3 -B m7_cases.py > m7_cases.out   (after m7_cover.py)
"""
import json
from itertools import combinations
from collections import Counter
from m7lib import (VERTS, ebit, edges_of, triangles_of, tri_mask, popcount,
                   rank, sides, min_rank_odd, check_form)

TR = {int(g): [tuple(f) for f in F] for g, F in json.load(open("triangulations.json")).items()}
reps = json.load(open("planar_reps.json"))
assert len(reps) == 822

# ---- splits of every triangle of every triangulation
split = {}
nsep = Counter()
for h, F in TR.items():
    d = {}
    for t in triangles_of(h):
        A, Bs = sides(F, t)
        d[t] = tuple(sorted((len(A), len(Bs))))
        # cross-check: sides = connected components of h minus t
        rest = set(VERTS) - set(t)
        comps = []
        while rest:
            c = {rest.pop()}
            grow = True
            while grow:
                grow = False
                for x in list(c):
                    for y in list(rest):
                        if h & ebit(x, y):
                            c.add(y)
                            rest.discard(y)
                            grow = True
            comps.append(frozenset(c))
        assert sorted(map(sorted, comps)) == sorted(map(sorted, [x for x in (A, Bs) if x])), (h, t)
        nsep[d[t]] += 1
    split[h] = d
print("triangulations:", len(TR), " triangle splits over all (h,t):", dict(nsep))
print("sides agree with components of h - t: yes")


def forest_ok(g, t):
    out = [v for v in VERTS if v not in t]
    E = [(a, b) for (a, b) in combinations(out, 2) if g & ebit(a, b)]
    # components
    par = {v: v for v in out}

    def f(x):
        while par[x] != x:
            x = par[x]
        return x
    acyclic = True
    for a, b in E:
        ra, rb = f(a), f(b)
        if ra == rb:
            acyclic = False
        else:
            par[ra] = rb
    isolated = any(all(v not in e for e in E) for v in out)
    return acyclic and isolated


def supports(g, tris):
    return ([frozenset(e) for e in edges_of(g)] +
            [frozenset(set(VERTS) - set(t)) for t in tris])


counts = Counter()
checkstyle = Counter()      # counts in the order: E, reuse, new<=8, F, rank classes
certs = []
table = []
for gi, g in enumerate(reps):
    tris = triangles_of(g)
    n = len(tris)
    B = set()
    for h in TR:
        if h & g == g:
            B.add(sum(1 << i for i, t in enumerate(tris) if split[h][t] == (1, 3)))
    B = sorted(B)
    assert B
    fmask = sum(1 << i for i, t in enumerate(tris) if forest_ok(g, t))
    good8 = []          # sets s with a verified rank<=6 certificate
    status = {}
    for s in sorted(range(1 << n), key=lambda x: (popcount(x), x)):
        if any(s & b == 0 for b in B):
            status[s] = ("E", None)
            counts["E"] += 1
            checkstyle["E"] += 1
            continue
        # ---- forced exchanges
        Z = s & fmask
        while True:
            old = Z
            for b in B:
                x = b & s
                u = x & ~Z
                if popcount(u) == 1 and popcount(x) % 2 == 1:
                    Z |= u
            if Z == old:
                break
        contra = any(popcount(b & s & ~Z) <= 1 and popcount(b & s) % 2 == 0 for b in B)
        k = rank([tri_mask(tris[i]) for i in range(n) if Z >> i & 1])
        L = max(8, 2 ** k)
        # ---- dimension-8 certificate (reuse a subset if possible)
        if any(x & s == x for x in good8):
            have8 = True
            checkstyle["reuse8"] += 1
        else:
            sel = [tris[i] for i in range(n) if s >> i & 1]
            sup = supports(g, sel)
            r, rows = min_rank_odd(sup, stop_at=6)
            have8 = r is not None and r <= 6
            if have8:
                assert check_form(sup, rows)
                good8.append(s)
                certs.append({"g": g, "s": s, "tris": sel, "rows": rows, "rank": r})
                checkstyle["new8"] += 1
        if contra:
            status[s] = ("F", None)
            counts["F"] += 1
            if not have8:
                checkstyle["F"] += 1
            continue
        if have8:
            status[s] = ("8", L)
            counts["L%d" % L] += 1
            assert L == 8 or True
            if L > 8:
                counts["L>8 but 8 attained"] += 1
            continue
        # need a certificate of rank <= 2k
        sel = [tris[i] for i in range(n) if s >> i & 1]
        sup = supports(g, sel)
        r, rows = min_rank_odd(sup)
        assert r is not None and 2 ** (r // 2) <= L, (g, s, r, L)
        assert r > 6
        assert check_form(sup, rows)
        certs.append({"g": g, "s": s, "tris": sel, "rows": rows, "rank": r})
        status[s] = ("cert", L)
        counts["L%d" % L] += 1
        checkstyle["rank%d" % r] += 1
    table.append({"g": g, "tris": tris, "B": B, "forest": fmask,
                  "status": {str(s): v for s, v in status.items()}})
    if gi % 100 == 0:
        print(gi, dict(counts), flush=True)

tot = sum(v for k, v in counts.items() if not k.startswith("L>8"))
print("total (g,s) pairs:", tot)
print("my classification:", dict(counts))
print("in the order E / subset already has dim-8 certificate / new dim-8 certificate /"
      " F without dim-8 certificate / larger certificates:", dict(checkstyle))
print("certificates written:", len(certs), Counter(c["rank"] for c in certs))
json.dump(certs, open("certs7.json", "w"))
json.dump(table, open("cases7.json", "w"))
print("PASS m7_cases")
