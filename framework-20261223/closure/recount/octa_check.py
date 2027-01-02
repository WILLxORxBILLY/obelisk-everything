# My own check of the Finster session's octahedron count for run 108 (written from its messages alone):
# in E6 mod 2 (36 made = charged things), every full silent set has 4 made of its 7 sure things; a made fact is other to 20 made
# things and one not made to 16; for a made writer c other to all four made facts, the 15 made things silent to c are the links of six
# places, and the made facts part two places 2 or 4 times (an octahedron), the three facts not made 2 or 0 times.
import itertools
adj = {(0, 1), (1, 2), (2, 3), (3, 4), (2, 5)}
n = 6
def B(u, v):
    s = 0
    for i, j in adj:
        s ^= ((u >> i) & 1) & ((v >> j) & 1) ^ ((u >> j) & 1) & ((v >> i) & 1)
    return s
def q(u):
    bits = [i for i in range(n) if u >> i & 1]
    return (len(bits) + sum(1 for a, b in itertools.combinations(bits, 2) if (a, b) in adj or (b, a) in adj)) % 2
made = [u for u in range(1, 64) if q(u) == 1]
# all full silent sets: 3-dimensional subspaces on which B vanishes
subs = set()
for a, b, c in itertools.combinations(range(1, 64), 3):
    if B(a, b) or B(a, c) or B(b, c): continue
    span = frozenset({a, b, c, a ^ b, a ^ c, b ^ c, a ^ b ^ c})
    if len(span) == 7: subs.add(span)
subs = list(subs)
print("full silent sets:", len(subs))
print("each has just four made of its seven sure things:", all(sum(q(v) for v in L) == 4 for L in subs))
reach = lambda v: sum(B(v, x) for x in made)
print("reach over made things: made facts", sorted({reach(v) for v in made}), "; facts not made", sorted({reach(v) for v in range(1, 64) if q(v) == 0}))
c = made[0]; good = [L for L in subs if all(B(c, f) for f in L if q(f))]
print("for one made writer c: full sets with c other to all four made facts:", len(good))
links = [x for x in made if x != c and B(x, c) == 0]
print("made things silent to c:", len(links), "; each other to", sorted({sum(B(x, y) for y in links) for x in links}), "of them")
stars = [s for s in itertools.combinations(links, 5) if all(B(a, b) for a, b in itertools.combinations(s, 2))]
print("sets of five each two other among them (places):", len(stars), "; each link in", sorted({sum(x in s for s in stars) for x in links}), "places")
ok = True; patt = set()
for L in good:
    mf = [f for f in L if q(f)]; nf = [f for f in L if not q(f)]
    prof = []
    for x in links:
        prof.append((sum(B(x, f) for f in mf), sum(B(x, f) for f in nf)))
    counts = {p: prof.count(p) for p in set(prof)}
    patt.add(tuple(sorted(counts.items())))
print("for each such full set, (made facts crossed, facts not made crossed) over the 15 links:", sorted(patt))
