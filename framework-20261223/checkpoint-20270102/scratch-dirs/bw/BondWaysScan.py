# Framework session, Dec 31, 2026. On the net of triangles (axial places), two lone things with any of the six ways.
# 1. How many links can two close in one beat? 2. For a bond felt within rho links, how far apart can two be
# and still come into the bond in one beat? That is how far an act must reach to pay for the new pair.
# 3. Two with one way keep their distance.
W = [(1,0),(0,1),(-1,1),(-1,0),(0,-1),(1,-1)]
def d(a, b):
    x, y = b[0]-a[0], b[1]-a[1]
    return (abs(x) + abs(y) + abs(x+y)) // 2
P = [(x, y) for x in range(-8, 9) for y in range(-8, 9) if d((0,0), (x,y)) <= 8]
close = 0; same_ok = True; need = {}
for q in P:
    for u in W:
        for v in W:
            d0 = d((0,0), q); d1 = d(u, (q[0]+v[0], q[1]+v[1]))
            close = max(close, d0 - d1)
            if u == v and d0 != d1: same_ok = False
            for rho in (0, 1, 2):
                if d0 > rho and d1 <= rho: need[rho] = max(need.get(rho, 0), d0)
print("places tried", len(P), "ways", len(W))
print("most links closed in one beat:", close)
for rho in (0, 1, 2):
    print(f"bond within {rho} link(s): two can enter it from {need[rho]} links apart, so an act must reach {need[rho]} links ({need[rho]-rho} more than the bond)")
print("two with one way keep their distance:", same_ok)
# 4. Acts at touch (reach 1), bond within 1 link: for which two ways can a lone pair come into the bond from outside
# the act's reach? Then the bond must be 0 for them. Ways: the six, and standing still (0, 0).
W0 = W + [(0, 0)]
bad = set()
for q in P:
    for u in W0:
        for v in W0:
            if d((0,0), q) > 1 and d(u, (q[0]+v[0], q[1]+v[1])) <= 1: bad.add((u, v))
pairs = [(u, v) for u in W0 for v in W0]
print("acts at touch: pairs of ways that can enter the bond unseen:", len(bad), "of", len(pairs), "; all with u != v:", all(u != v for u, v in bad), "; every u != v among them:", all((u, v) in bad for u, v in pairs if u != v))
