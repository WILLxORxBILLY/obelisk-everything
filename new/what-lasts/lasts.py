# Round 60 (Lincoln session): what every act leaves alone.
# A start of n things is a table A over GF(2): A[i][j] = 1 when i and j are other, 0 when silent (A[i][i] = 0).
# A meaning is a sum of start things, a vector v over GF(2); comparing adds up, so w(u, v) = u . A v.
# Claim: v is left alone by every act (silent to every start thing and so to every made thing) just when A v = 0.
# So the things that last are the kernel of A, and there are exactly n - rank(A) independent ones.
import itertools, sys
import numpy as np

def rank2(M):
    M = [int("".join(str(int(x) & 1) for x in row), 2) if len(row) else 0 for row in M]
    r = 0; rows = list(M)
    while rows:
        p = max(rows)
        if p == 0: break
        rows.remove(p); r += 1
        hb = p.bit_length() - 1
        rows = [x ^ p if (x >> hb) & 1 else x for x in rows]
    return r

def table(n, edges):
    A = np.zeros((n, n), dtype=np.uint8)
    for a, b in edges: A[a, b] ^= 1; A[b, a] ^= 1
    return A

def made_closure(A):
    # every meaning that acts can make: start things, then [u, v] for u, v other, until nothing new
    n = len(A); have = {1 << i for i in range(n)}
    vec = lambda m: np.array([(m >> i) & 1 for i in range(n)], dtype=np.uint8)
    om = lambda a, b: int(vec(a) @ A @ vec(b)) & 1
    grew = True
    while grew:
        grew = False
        for a, b in itertools.combinations(sorted(have), 2):
            if om(a, b) and (a ^ b) not in have: have.add(a ^ b); grew = True
    return have, om

def brute(n_max):
    # for every pattern of other/silent on n <= n_max things: the meanings silent to every made thing are exactly the kernel
    bad = total = made_bad = 0
    for n in range(1, n_max + 1):
        pairs = list(itertools.combinations(range(n), 2))
        for bits in range(1 << len(pairs)):
            A = table(n, [p for i, p in enumerate(pairs) if (bits >> i) & 1])
            have, om = made_closure(A)
            lasting = {v for v in range(1 << n) if all(om(v, m) == 0 for m in have)}
            kernel = {v for v in range(1 << n) if not ((A @ np.array([(v >> i) & 1 for i in range(n)])) % 2).any()}
            total += 1
            if lasting != kernel or len(kernel) != 2 ** (n - rank2(A)): bad += 1
            # no act makes a lasting thing: the made things that last are only start things silent to everything
            if not (have & kernel) <= {1 << i for i in range(n) if not A[i].any()}: made_bad += 1
    return total, bad, made_bad

def row(n): return table(n, [(i, i + 1) for i in range(n - 1)])
def ring(n): return table(n, [(i, (i + 1) % n) for i in range(n)])
def complete(n): return table(n, list(itertools.combinations(range(n), 2)))
E6 = table(6, [(0, 2), (2, 3), (3, 4), (4, 5), (1, 3)])
def torus_places(L):  # square net of places on an L x L torus, each place other to its four neighbours
    idx = lambda r, c: (r % L) * L + (c % L); e = set()
    for r in range(L):
        for c in range(L):
            for dr, dc in ((0, 1), (1, 0)):
                a, b = idx(r, c), idx(r + dr, c + dc)
                if a != b: e.add((min(a, b), max(a, b)))
    return table(L * L, sorted(e)) if L > 2 else None
def links_world(points, links):  # start things are links; two are other when they share exactly one end
    n = len(links); A = np.zeros((n, n), dtype=np.uint8)
    for i, j in itertools.combinations(range(n), 2):
        if len(set(links[i]) & set(links[j])) == 1: A[i, j] = A[j, i] = 1
    return A
def torus_links(L):
    idx = lambda r, c: (r % L) * L + (c % L)
    links = [(idx(r, c), idx(r, c + 1)) for r in range(L) for c in range(L)] + [(idx(r, c), idx(r + 1, c)) for r in range(L) for c in range(L)]
    return links_world(L * L, links), L * L, len(links)

if __name__ == "__main__":
    what = sys.argv[1] if len(sys.argv) > 1 else "all"
    if what in ("all", "brute"):
        t, b, mb = brute(6)
        print(f"brute force, every pattern on 1 to 6 things ({t} tables): meanings silent to every made thing = kernel of A, count = 2^(n - rank): {t - b} of {t}")
        print(f"no act makes a lasting thing (the made things in the kernel are only start things silent to everything): {t - mb} of {t}")
    if what in ("all", "table"):
        print("start                           n   rank  cells  lasting (n - rank)")
        rows = [("five each two other (K5)", complete(5)), ("E6", E6)]
        rows += [(f"row of {k}", row(k)) for k in range(2, 9)]
        rows += [(f"ring of {k}", ring(k)) for k in range(3, 9)]
        rows += [(f"square net of places, torus {L}x{L}", torus_places(L)) for L in range(3, 11)]
        for name, A in rows:
            n = len(A); r = rank2(A); print(f"{name:<32}{n:<4}{r:<6}{r // 2:<7}{n - r}")
        for L in range(3, 11):
            A, V, E = torus_links(L); n = len(A); r = rank2(A)
            print(f"{'links on a torus ' + str(L) + 'x' + str(L):<32}{n:<4}{r:<6}{r // 2:<7}{n - r}   (rings: E - V + 1 = {E - V + 1})")
        cube_pts = list(range(8)); cube = [(a, b) for a, b in itertools.combinations(cube_pts, 2) if bin(a ^ b).count("1") == 1]
        A = links_world(8, cube); n = len(A); r = rank2(A)
        print(f"{'links of a cube':<32}{n:<4}{r:<6}{r // 2:<7}{n - r}   (rings: E - V + 1 = {len(cube) - 8 + 1})")
