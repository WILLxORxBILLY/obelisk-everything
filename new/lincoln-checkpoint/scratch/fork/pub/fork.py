# Links or places: which patterns of start things can links have, and how many meanings each start makes. Own code, standard library only.
from itertools import combinations
def by_links(n, E, repeats):
    """can start things 0..n-1 be links (each a pair of points; other = exactly one end in common) with exactly the pattern E?"""
    adj = lambda i, j: (min(i, j), max(i, j)) in E
    def go(k, got, pts):
        if k == n: return got
        for a in range(pts + 1):
            for b in range(a + 1, pts + 2):
                ok = all((len({a, b} & set(got[u])) == 1) == adj(u, k) and (repeats or {a, b} != set(got[u])) for u in range(k))
                if ok:
                    r = go(k + 1, got + [(a, b)], max(pts, b + 1))
                    if r: return r
        return None
    return go(1, [(0, 1)], 2)
claw = {(0, 1), (0, 2), (0, 3)}
E6 = {(0, 1), (0, 2), (0, 3), (1, 4), (2, 5)}          # x=0 with y=1, z=2, w=3; y with y'=4; z with z'=5
row6 = {(i, i + 1) for i in range(5)}
for name, n, E in (('claw x; y, z, w', 4, claw), ('E6: x-y-y\', x-z-z\', x-w', 6, E6), ('row of six', 6, row6)):
    print(f'1. {name:24s} | as links, no two with the same ends: {by_links(n, E, False)} | as links, repeats allowed: {by_links(n, E, True)}')
def made(n, E):
    """meanings made from start things with pattern E: start vectors e_i, other(u, v) = the form given by E over GF(2); an act joins two that are other"""
    om = lambda u, v: sum(((u >> i & 1) & (v >> j & 1)) ^ ((u >> j & 1) & (v >> i & 1)) for i, j in E) & 1
    M = {1 << i for i in range(n)}; grew = True
    while grew:
        new = {u ^ v for u in M for v in M if om(u, v)} - M; grew = bool(new); M |= new
    return len(M)
print(f'2. meanings made: row of six links {made(6, row6)} (the 21 ways between 7 points) | E6 {made(6, E6)} | claw {made(4, claw)} | row of four {made(4, {(0,1),(1,2),(2,3)})}')
# 3. the square net: E6 at every place, the claw too; the line of places has neither
def next_(p, q): return abs(p[0] - q[0]) + abs(p[1] - q[1]) == 1
def pattern(pts): return {(i, j) for i, j in combinations(range(len(pts)), 2) if next_(pts[i], pts[j])}
ok = all(pattern([(a, b), (a + 1, b), (a - 1, b), (a, b + 1), (a + 2, b), (a - 2, b)]) == E6 for a in range(-5, 6) for b in range(-5, 6))
print(f'3. square net of places: the six places x, x+(1,0), x-(1,0), x+(0,1), x+(2,0), x-(2,0) have the pattern E6 at all 121 places tried: {ok}')
