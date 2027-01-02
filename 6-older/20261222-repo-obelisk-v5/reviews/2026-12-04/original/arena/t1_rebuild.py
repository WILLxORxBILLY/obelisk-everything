"""Independent rebuild of Cone3D and WeightedTable generators from the stated convention."""
import sys
from fractions import Fraction as F
from pathlib import Path
W = str(Path(__file__).resolve().parents[4])
sys.path.insert(0, W+"/arena")
import hosts as H, evaluate as EV

def my_cone(n, ring=True):
    # sites: (side, i, j); i radius idx, j depth idx. E: i>j, I: i<j, i==j split in halves.
    r = lambda k: F(2*k+1, 2*n) if ring else F(1)
    face = lambda k: F(k+1, n) if ring else F(1)
    vol = {}
    for i in range(n):
        for j in range(n):
            if i > j: vol[("E", i, j)] = r(i)
            elif i < j: vol[("I", i, j)] = r(i)
            else:
                vol[("E", i, i)] = r(i)/2; vol[("I", i, i)] = r(i)/2
    cond = {}
    def add(a, b, c):
        assert a in vol and b in vol, (a, b)
        cond[frozenset((a, b))] = cond.get(frozenset((a, b)), 0) + c
    # geometric rule: a full square (i,j) with i>j is exterior, i<j interior.
    # diagonal square: exterior triangle owns bottom (toward j-1) and right (toward i+1) faces,
    # interior triangle owns left (toward i-1) and top (toward j+1) faces.
    def owner(i, j, direction):
        if i > j: return "E"
        if i < j: return "I"
        return {"right": "E", "down": "E", "left": "I", "up": "I"}[direction]
    for i in range(n):
        for j in range(n):
            if i + 1 < n:
                a, b = owner(i, j, "right"), owner(i+1, j, "left")
                assert a == b, ("radial link would cross surface", i, j)
                add((a, i, j), (b, i+1, j), face(i))          # face radius (i+1)/n, length 1/n, distance 1/n
            if j + 1 < n:
                a, b = owner(i, j, "up"), owner(i, j+1, "down")
                assert a == b, ("vertical link would cross surface", i, j)
                add((a, i, j), (b, i, j+1), r(i))             # face area r_i * (1/n), distance 1/n
    return vol, cond

def gen(sites, vol, cond, extra=None):
    ix = {s: a for a, s in enumerate(sites)}; N = len(sites)
    L = [[F(0)]*N for _ in range(N)]
    allc = dict(cond)
    if extra:
        for k, c in extra.items(): allc[k] = allc.get(k, 0) + c
    for k, c in allc.items():
        a, b = tuple(k)
        # flux a->b = c*(u_a/V_a - u_b/V_b)
        L[ix[b]][ix[a]] += c/vol[a]; L[ix[a]][ix[a]] -= c/vol[a]
        L[ix[a]][ix[b]] += c/vol[b]; L[ix[b]][ix[b]] -= c/vol[b]
    return L

for n in (4, 8):
    for ring, mk in ((True, H.Cone3D), (False, H.FlatMeridian)):
        h = mk(n)
        vol, cond = my_cone(n, ring)
        assert set(vol) == set(h.sites) and all(vol[s] == h.vol[s] for s in h.sites)
        for g in (F(0), F(1,4), F(1), F(4), F(7,3)):
            extra = {frozenset((s, ("I", s[2], s[1]))): g*(vol[s]+vol[("I", s[2], s[1])])/2 for s in vol if s[0]=="E"} if g else None
            mine = gen(h.sites, vol, cond, extra)
            assert mine == EV.generator(h, g), (n, ring, g)
    print("n=%d: Cone3D and FlatMeridian generators equal my independent rebuild for g in 0,1/4,1,4,7/3" % n)
    # folded table
    vol, cond = my_cone(n, True)
    key = lambda s: (max(s[1], s[2]), min(s[1], s[2]))
    tv, tc = {}, {}
    for s, v in vol.items(): tv[key(s)] = tv.get(key(s), 0) + v
    for k, c in cond.items():
        a, b = tuple(k); kk = frozenset((key(a), key(b)))
        assert len(kk) == 2
        tc[kk] = tc.get(kk, 0) + c
    t = H.WeightedTable(n)
    assert set(tv) == set(t.sites) and all(tv[s] == t.vol[s] for s in t.sites)
    assert gen(t.sites, tv, tc) == EV.generator(t)
    print("n=%d: WeightedTable generator equals cone folded across the mirror" % n)
    # sanity: conservation, detailed balance, volume totals
    c = H.Cone3D(n); L = EV.generator(c, F(1))
    N = len(c.sites)
    assert all(sum(L[a][b] for a in range(N)) == 0 for b in range(N))
    V = [c.vol[s] for s in c.sites]
    assert all(L[a][b]*V[b] == L[b][a]*V[a] for a in range(N) for b in range(N))
    ext = sum(c.vol[s] for s in c.sites if s[0]=="E")/n**2; inn = sum(c.vol[s] for s in c.sites if s[0]=="I")/n**2
    print("   exterior vol/2pi = %s (%.5f; continuum 1/3)  interior = %s (%.5f; continuum 1/6)" % (ext, ext, inn, inn))
    # true volume of the surface halves vs the code's equal split
    k = n//2
    print("   surface bin k=%d: code gives each half %s; exact exterior half %s, exact interior half %s (units 1/n^2)" % (k, c.vol[("E",k,k)], F(3*k+2, 6*n), F(3*k+1, 6*n)))
