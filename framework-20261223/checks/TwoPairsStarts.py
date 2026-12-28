"""Two pairs, one thing of each meaning at the start (agent-written, Maldacena session, Dec 28, 2026). Step 93.

Two pairs have 15 meanings but the blank one. They are the 15 lines between six points: two lines are other when they share one end, and
[ij, jk] is a new thing on the line ik. A turn by ij swaps the points i and j (part 1 checks all this). So a start with one thing of each meaning
it has, that hangs together, is a connected graph on at most six points. A law that names no meaning is a law that does not name the points.
`TwoPairsLaws.txt` holds one law for each start, found by a search program: "size start | counts:kind ...". The counts are of all lines, up to renaming
the points; the kind is the pair of lines that may be compared. This program does not trust the search. It lists all starts (part 2), and replays
every law in every order (part 3): all runs must come to one and the same record, and there the law allows nothing.
Part 4 runs the law of the two starts for which no such law was found with one of them: a path on four points, where a law can withhold for ever."""
import os, random, sys
from itertools import combinations, permutations
from multiprocessing import Pool
from operator import itemgetter
def lines(n): return list(combinations(range(n), 2))
def part1():
    B = lambda m, n: sum((m >> 2*i & 1) * (n >> 2*i+1 & 1) + (m >> 2*i+1 & 1) * (n >> 2*i & 1) for i in range(2)) % 2
    for p in combinations(range(1, 16), 5):
        P = (0,) + p; m = {e: P[e[0]] ^ P[e[1]] for e in lines(6)}
        if len(set(m.values())) == 15 and all(B(m[e], m[f]) == (len(set(e) & set(f)) == 1) for e in m for f in m): break
    else: return False
    inv = {v: k for k, v in m.items()}
    for a in m:
        swap = {a[0]: a[1], a[1]: a[0]}
        for e in m:
            t = m[e] ^ m[a] if B(m[a], m[e]) else m[e]
            if inv[t] != tuple(sorted(swap.get(x, x) for x in e)): return False
    return True
def starts(n):
    E = lines(n); ix = {e: i for i, e in enumerate(E)}; gens = []
    for k in range(n - 1):
        s = {k: k + 1, k + 1: k}; gens.append([ix[tuple(sorted(s.get(x, x) for x in e))] for e in E])
    seen = {}; reps = []
    for m in range(1, (1 << len(E)) - 1):
        if m in seen: continue
        todo = [m]; seen[m] = m
        while todo:
            x = todo.pop()
            for g in gens:
                y = sum(1 << g[i] for i in range(len(E)) if x >> i & 1)
                if y not in seen: seen[y] = m; todo.append(y)
        reach = {0}
        for _ in range(n): reach |= {b for i, e in enumerate(E) if m >> i & 1 for a, b in (e, e[::-1]) if a in reach}
        if len(reach) == n: reps.append(m)
    return reps, seen
def replay(row):
    head, law = row.split("|"); size, *start = head.split(); size = int(size); n = max(int(c) for e in start for c in e)
    E = lines(n); ix = {e: i for i, e in enumerate(E)}; perms = []
    for p in permutations(range(n)): q = [ix[tuple(sorted((p[a], p[b])))] for a, b in E]; back = [q.index(i) for i in range(len(E))]; perms.append(itemgetter(*back))
    table = {}
    for x in law.split():
        k, (e, f) = x.split(":"); k = tuple(int(c, 36) for c in k); table.setdefault(k, set()).add((ord(e) - 97, ord(f) - 97))
    keys = set(table); nameless = all(g(k) == k or g(k) not in keys for k in keys for g in perms)       # one entry for each class of counts
    def sig(c): return [tuple(sorted(c[i] for i, e in enumerate(E) if v in e)) for v in range(n)]
    def fits(a, b):
        def go(p):
            if len(p) == n: yield p; return
            for t in range(n):
                if t not in p and b[t] == a[len(p)]: yield from go(p + (t,))
        return go(())
    keysig = {k: sig(k) for k in table}; memo = {}
    def allowed(c):
        if c not in memo:
            out = set()
            mine = sig(c)                                    # only renamings that keep what meets at each point can match
            for k, ks in keysig.items():
                if sorted(mine) != sorted(ks): continue
                for p in fits(mine, ks):
                    q = [ix[tuple(sorted((p[a], p[b])))] for a, b in E]
                    if all(k[q[i]] == c[i] for i in range(len(E))): back = {q[i]: i for i in range(len(E))}; out |= {(back[e], back[f]) for e, f in table[k]}
            memo[c] = out
        return memo[c]
    mean = [ix[(int(e[0]) - 1, int(e[1]) - 1)] for e in start]; item = {}; level = {frozenset(range(len(start)))}; k = len(start); most = 1
    third = {(e, f): ix[tuple(sorted(set(E[e]) ^ set(E[f])))] for e in range(len(E)) for f in range(len(E)) if len(set(E[e]) & set(E[f])) == 1}
    while k < size:
        new = set()
        for R in level:
            c = [0] * len(E)
            for i in R: c[mean[i]] += 1
            K = allowed(tuple(c)); acts = 0
            for u in R:
                for v in R:
                    if (mean[u], mean[v]) in K:
                        if (u, v) not in item: item[(u, v)] = len(mean); mean.append(third[(mean[u], mean[v])])
                        z = item[(u, v)]
                        if z not in R: new.add(R | {z}); acts += 1
            if not acts: return start, size, False, most
        level = new; k += 1; most = max(most, len(level))
    c = [0] * len(E)
    for i in next(iter(level)): c[mean[i]] += 1
    return start, size, len(level) == 1 and not allowed(tuple(c)) and size > len(start) and nameless, most
def star_run(seed):
    """x other to y1 and y2, which are silent to each other. x-like: x, x + y1, x + y2, x + y1 + y2. y-like: y1, y2.
    The law: until some meaning is there twice, first a y-like with x, then x-like with x-like. After that, the most common meaning is y-like.
    A meaning other to it is x-like. Never x-like first with y-like, and never let an x-like meaning catch up."""
    rng = random.Random(seed); oth = lambda e, f: len(set(e) & set(f)) == 1; add = lambda e, f: tuple(sorted(set(e) ^ set(f)))
    E = lines(4); xl = {(0, 2), (1, 2), (0, 3), (1, 3)}; pairs = [(u, v) for u in E for v in E if oth(u, v)]
    c = {e: 0 for e in E}; c.update({(0, 1): 1, (1, 2): 1, (2, 3): 1}); done = {k: set() for k in pairs}      # the things of one meaning are numbered
    for _ in range(300):
        M = max(c.values()); top = [e for e in E if c[e] == M]; deg = {e: sum(oth(e, f) and c[f] > 0 for f in E) for e in E}; line = any(c[u] and c[v] and c[add(u, v)] for u, v in pairs)
        def law(u, v):
            w = add(u, v)
            if M == 1: return deg[u] == deg[v] if c[w] else (not line and deg[u] < deg[v])
            return all(not (oth(u, t) and not oth(v, t)) and (not oth(w, t) or c[w] + 1 < M) for t in top)
        o = [(u, v) for u, v in pairs if len(done[(u, v)]) < c[u] * c[v] and law(u, v)]
        if not o or any(u in xl and v not in xl for u, v in o): return False
        u, v = rng.choice(o); i, j = rng.choice([(i, j) for i in range(c[u]) for j in range(c[v]) if (i, j) not in done[(u, v)]]); done[(u, v)].add((i, j)); c[add(u, v)] += 1
    return sum(1 for k in done if done[k]) >= 12
if __name__ == "__main__":
    ok = part1(); print("1. two pairs are the lines between six points, and a turn swaps two points:", ok)
    rows = open(os.path.join(os.path.dirname(os.path.abspath(__file__)), "TwoPairsLaws.txt")).read().strip().split("\n"); have = {n: set() for n in range(3, 7)}; left = []; total = 0
    for r in rows: e = r.split("|")[0].split()[1:]; have[max(int(c) for x in e for c in x)].add(frozenset((int(x[0]) - 1, int(x[1]) - 1) for x in e))
    print("2. starts that hang together and are not closed, up to a renaming of the points")
    for n in range(3, 7):
        reps, cls = starts(n); E = lines(n); got = {cls[sum(1 << E.index(e) for e in h)] for h in have[n]}; miss = [m for m in reps if m not in got]; total += len(reps)
        ok &= len(got) == len(have[n]); left += [[f"{a+1}{b+1}" for i, (a, b) in enumerate(E) if m >> i & 1] for m in miss]; print(f"   {n} points: {len(reps)} starts, a law for {len(got)}")
    print(f"   {total} starts, {len(rows)} laws; no law for: {left}"); ok &= len(left) == 2 and sorted(map(len, left)) == [2, 3]
    with Pool(4) as pool:
        res = pool.map(replay, rows, 1); good = sum(r[2] for r in res); ok &= good == len(rows)
        print(f"3. laws replayed in every order: {good} of {len(rows)} come to one record and stop there; sizes {min(r[1] for r in res)} to {max(r[1] for r in res)} things, at most {max(r[3] for r in res)} records of one size")
        st = sum(pool.map(star_run, range(20))); ok &= st == 20; print(f"4. a path on four points, the law that withholds x-like first with y-like: {st} of 20 random runs go on past 300 acts")
    print("all as said" if ok else "MISMATCH"); sys.exit(0 if ok else 1)
