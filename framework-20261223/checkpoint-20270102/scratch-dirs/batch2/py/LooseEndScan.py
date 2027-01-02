"""Second road for `leaf_end` and `star_of_same` in BalancedStart.lean (agent-written, Maldacena session, Dec 28, 2026). Step 93.

A start with one thing of each meaning, no three or four of which add up to nothing, is a graph: a line joins two that are other.
A pair a - b is clear when neither end can be mistaken for the new thing a + b, as far as the numbers of others tell. Lean says: a graph that hangs
together, with three points or more, has no clear pair exactly when it is a star (one point joined to all the rest, the rest loose ends).
Part 1: every connected graph on 2 to 6 points, up to renaming. Part 2: random connected graphs on 7 to 16 points, and trees, where loose ends are many."""
import random, sys
from collections import Counter
from itertools import combinations
def same(g, a, b):
    """a can be mistaken: the others of b that are other to a have one more other each, one for one, than those that are not"""
    d = [len(x) for x in g]
    return Counter(d[m] for m in g[b] if m in g[a]) == Counter(d[m] + 1 for m in g[b] if m != a and m not in g[a])
def clear(g): return sum(not same(g, a, b) and not same(g, b, a) for a in range(len(g)) for b in g[a] if a < b)
def moved(g, a, b):
    """directly: put a + b in the place of a, and compare the numbers of others in the two graphs"""
    h = [set(x) for x in g]; new = (g[a] ^ g[b]) - {a, b} | {b}
    for x in h: x.discard(a)
    h[a] = new
    for m in new: h[m].add(a)
    return Counter(map(len, h)) == Counter(map(len, g))
def star(g): n = len(g); return any(len(x) == n - 1 for x in g) and sum(map(len, g)) == 2 * (n - 1)
def joined(g):
    seen = {0}; todo = [0]
    while todo:
        for m in g[todo.pop()]:
            if m not in seen: seen.add(m); todo.append(m)
    return len(seen) == len(g)
def graphs(n):
    E = list(combinations(range(n), 2)); ix = {e: i for i, e in enumerate(E)}; gens = []; seen = set()
    for k in range(n - 1): s = {k: k + 1, k + 1: k}; gens.append([ix[tuple(sorted(s.get(x, x) for x in e))] for e in E])
    for m in range(1, 1 << len(E)):
        if m in seen: continue
        seen.add(m); todo = [m]
        while todo:
            x = todo.pop()
            for g in gens:
                y = sum(1 << g[i] for i in range(len(E)) if x >> i & 1)
                if y not in seen: seen.add(y); todo.append(y)
        g = [set() for _ in range(n)]
        for i, (a, b) in enumerate(E):
            if m >> i & 1: g[a].add(b); g[b].add(a)
        if joined(g): yield g
if __name__ == "__main__":
    ok = True; print("1. every connected graph, up to renaming")
    for n in range(2, 7):
        G = list(graphs(n)); none = [g for g in G if not clear(g)]; good = len(none) == 1 and star(none[0]); ok &= good
        agree = all(same(g, a, b) == moved(g, a, b) for g in G for a in range(n) for b in g[a]); ok &= agree
        print(f"   {n} points: {len(G)} graphs; without a clear pair: {len(none)}, the star: {good}; 'can be mistaken' agrees with putting a + b in the place of a: {agree}")
    rng = random.Random(11); bad = stars = 0; N = 6000
    for t in range(N):
        n = rng.randint(7, 16); g = [set() for _ in range(n)]
        for v in range(1, n): u = rng.choice([0, rng.randrange(v), max(range(v), key=lambda x: len(g[x]))]); g[u].add(v); g[v].add(u)
        for _ in range(rng.choice([0, 0, 1, 2, n, 3 * n])):
            a, b = rng.sample(range(n), 2); g[a].add(b); g[b].add(a)
        s = star(g); stars += s; bad += (clear(g) == 0) != s
    ok &= bad == 0; print(f"2. {N} random connected graphs on 7 to 16 points, {stars} of them stars: {bad} exceptions")
    print("all as Lean says" if ok else "MISMATCH"); sys.exit(0 if ok else 1)
