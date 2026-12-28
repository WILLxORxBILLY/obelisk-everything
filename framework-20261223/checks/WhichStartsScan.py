"""Second road for WhichStartsStop.lean (agent-written, Maldacena session, Dec 28, 2026).

One pair has three meanings: x, y, x + y. A start is (a, b, c): how many things of each. A thing is how it was built.
A law on counts answers for (u, v) from three numbers: how many things mean u, v and u + v. Two orders of a pair are two kinds.
Part 1: every law on counts, tried act by act, up to a size: is there one that acts and always stops at the same things?
Part 2: the law "only when what they make is strictly the most common", run in every order.
Lean says: a stopping law exists exactly when a, b, c are all at least 1 and one of them is strictly the largest.
Part 3: two laws that never stop and still withhold every pair that begins with one meaning. There are six kinds of pair (two orders of three);
two are withheld and four are done."""
import random, sys, time
from multiprocessing import Pool
class Need(Exception): pass
class World:
    def __init__(w, start):
        w.mean = [m for m, k in zip((1, 2, 3), start) for _ in range(k)]
        w.S = frozenset(range(len(w.mean))); w.idx = {}
    def acts(w, R, law):
        c = [0] * 4
        for i in R: c[w.mean[i]] += 1
        out = []
        for u in sorted(R):
            for v in sorted(R):
                if w.mean[u] != w.mean[v]:
                    if (u, v) not in w.idx: w.idx[(u, v)] = len(w.mean); w.mean.append(w.mean[u] ^ w.mean[v])
                    z = w.idx[(u, v)]
                    if z not in R and law((c[w.mean[u]], c[w.mean[v]], c[w.mean[u] ^ w.mean[v]])): out.append(z)
        return out
    def ends(w, law, size):
        """None: some run goes past `size`. False: the law never acts, or the runs end at different things. Else: the one end."""
        R = w.S; a = w.acts(R, law)
        if not a: return False
        while a:
            R = R | {a[0]}
            if len(R) > size: return None
            a = w.acts(R, law)
        E = R; seen = {w.S}; todo = [w.S]
        while todo:
            R = todo.pop(); a = w.acts(R, law)
            if not a and R != E: return False
            for z in a:
                if z not in E: return False
                if R | {z} not in seen: seen.add(R | {z}); todo.append(R | {z})
        return E
def search(job):
    start, size = job; w = World(start); f = {}; n = [0, 0, 0]
    def law(k):
        if k not in f: raise Need(k)
        return f[k]
    def go():
        try: r = w.ends(law, size)
        except Need as e:
            k = e.args[0]
            for b in (True, False): f[k] = b; go()
            del f[k]; return
        n[0 if r is None else 1 if r is False else 2] += 1
    go(); return start, size, n
def rarer(k): return k[0] < k[2] and k[1] < k[2]
def top(k): p, q, r = k; return (p < r and q < r) or (p < q and r + 1 < q)
def rare(k): p, q, r = k; return (q < p and q < r) or (r + 1 < p and r + 1 < q)
def withhold(s, f, kind):
    """the meaning that is strictly most common (or rarest) at the start is never the first of a pair, in random runs that all go on"""
    rng = random.Random(1); z = 1 + s.index(kind(s)); kinds = set()
    for _ in range(20):
        mean = [m for m, k in zip((1, 2, 3), s) for _ in range(k)]; done = set()
        for _ in range(45):
            c = [mean.count(m) for m in range(4)]
            o = [(u, v) for u in range(len(mean)) for v in range(len(mean)) if mean[u] != mean[v] and (u, v) not in done and f((c[mean[u]], c[mean[v]], c[mean[u] ^ mean[v]]))]
            if not o or any(mean[u] == z for u, _ in o): return False, 0
            k = rng.choice(sorted({(mean[u], mean[v]) for u, v in o})); u, v = rng.choice([p for p in o if (mean[p[0]], mean[p[1]]) == k])
            done.add((u, v)); kinds.add(k); mean.append(mean[u] ^ mean[v])
    return len(kinds) == 4, f"{len(kinds)} kinds are done"
def points(s): return min(s) >= 1 and sorted(s)[2] > sorted(s)[1]
if __name__ == "__main__":
    t = time.time(); ok = True
    jobs = [((0,1,1),7), ((0,1,2),7), ((0,1,3),7), ((0,2,2),7), ((0,2,3),8), ((0,3,3),9), ((1,1,1),6), ((1,2,2),8), ((2,2,2),9), ((1,1,2),6), ((1,1,3),7), ((1,1,4),8)]
    print("1. every law on counts, up to a size")
    with Pool(4) as pool:
        for start, size, n in pool.imap(search, jobs, 1):
            good = (n[2] > 0) == points(start); ok &= good
            print(f"  start {start}, up to {size} things: stop at one set {n[2]}, never act or the order decides {n[1]}, go past the size {n[0]}  {'as Lean says' if good else 'NOT as Lean says'}")
    print("2. the law 'only when what they make is strictly the most common'")
    for s in [(1,1,2), (1,1,5), (1,2,3), (2,1,3), (1,2,4), (2,2,3), (1,3,4), (1,4,5), (3,1,4)]:
        w = World(s); E = w.ends(rarer, 40); a, b, c = sorted(s); good = E not in (None, False) and len(E) == sum(s) + 2 * a * b; ok &= good
        print(f"  start {s}: {'every order stops at the same ' + str(len(E)) + ' things' if good else 'FAILS'}")
    print("3. two laws that withhold one kind for ever and never stop (random runs, 45 acts, 20 runs each)")
    for name, f, kind, starts in [("never begin with the strictly most common, and keep it so", top, max, [(1,1,2), (0,1,2), (0,2,3), (2,1,0), (1,2,3)]),
                                  ("never begin with the strictly rarest, and keep it so", rare, min, [(0,2,2), (2,2,0), (1,2,2), (0,2,3), (1,2,3)])]:
        print(f"  {name}")
        for s in starts: good, seen = withhold(s, f, kind); ok &= good; print(f"    start {s}: {'goes on, and that meaning never comes first; ' + str(seen) if good else 'FAILS'}")
    print("all as Lean says" if ok else "MISMATCH"); sys.exit(0 if ok else 1)
