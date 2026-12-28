"""Second road for BalancedStart.lean (agent-written, Maldacena session, Dec 28, 2026).

One, two and three pairs: 3, 15 and 63 meanings but the blank one. The start holds k things of each. A thing is how it was built.
Laws that name no meaning are drawn at random. A law reads how many things mean u, v and u + v (part A), or these and also how many meanings
are as common as u (part B, a count that a law on three counts cannot read). Each law is run in random orders.
Lean says: no such law that acts always stops at the same things. So for each law that stops, two orders must end differently.
Then the law keepTop of the same file is run from uneven starts, where Lean says that it withholds for ever and goes on."""
import random, sys
from multiprocessing import Pool
def B(m, n, p): return sum((m >> 2*i & 1) * (n >> 2*i+1 & 1) + (m >> 2*i+1 & 1) * (n >> 2*i & 1) for i in range(p)) % 2
def run(kinds, size, start, law, rng, limit, seen=None):
    things = [[] for _ in range(size)]; done = {}; made = set(); n = 0
    for m, k in start.items(): things[m] = [(m, i) for i in range(k)]
    k = max(start.values())
    while n < limit:
        c = [len(t) for t in things]; rank = [0] * (n + k + 2)
        for m in range(1, size): rank[c[m]] += 1
        if seen is not None and not seen(c): return False
        o = [(m, x) for m, x in kinds if len(done.get((m, x), ())) < c[m] * c[x] and law(c[m], c[x], c[m ^ x], rank[c[m]] if seen is None else c)]
        if not o: return frozenset(made)
        m, x = rng.choice(o); d = done.setdefault((m, x), set())
        while True:
            u, v = rng.choice(things[m]), rng.choice(things[x])
            if (u, v) not in d: break
        d.add((u, v)); made.add((u, v)); things[m ^ x].append((u, v)); n += 1
    return None
def balanced(job):
    """random laws from a start with as many of each meaning in `start`: does one stop at one set?"""
    name, pairs, start, laws, limit, part, seed = job
    size = 4 ** pairs; kinds = [(m, x) for m in range(1, size) for x in range(1, size) if B(m, x, pairs)]; k = max(start.values())
    rng = random.Random(seed); on = differ = bad = 0
    for _ in range(laws):
        table = {(k, k, k) if part == "A" else (k, k, k, len(start)): True}; p = rng.choice([0.1, 0.2, 0.35])   # the first act is allowed
        def law(a, b, c, r):
            key = (a, b, c) if part == "A" else (a, b, c, r)
            if key not in table: table[key] = rng.random() < p
            return table[key]
        first = run(kinds, size, start, law, rng, limit)
        if first is None: on += 1; continue
        for _ in range(200):
            if run(kinds, size, start, law, rng, limit) != first: differ += 1; break
        else: bad += 1
    return bad == 0, laws, f"{name}, part {part}, {laws} laws: first run goes past {limit} acts {on}, stop and the order decides {differ}, stop at one set {bad}"
def uneven(job):
    """the law keepTop: it reads counts only, goes on, and keeps the top meanings on top, so that it always knows which pairs to refuse"""
    name, pairs, start, runs, limit = job
    size = 4 ** pairs; kinds = [(m, x) for m in range(1, size) for x in range(1, size) if B(m, x, pairs)]
    k = max(start.values()); T = {m for m in start if start[m] == k}; rng = random.Random(3); good = 0; memo = {}
    def seen(c):
        line = sorted(c[1:], reverse=True)[len(T) - 1]                       # the |T|-th highest count: "top" means at least that
        memo["line"] = line; return min(c[t] for t in T) > max(c[m] for m in range(1, size) if m not in T)
    def keep(a, b, w, c): line = memo["line"]; return (a < line or b >= line) and (w >= line or w + 1 < line)
    for _ in range(runs): good += run(kinds, size, start, keep, rng, limit, seen) is None
    return good == runs, 0, f"{name}: {len(T)} top meaning(s), {good} of {runs} runs go on past {limit} acts"
def closure(P, pairs):
    P = set(P)
    while True:
        Q = P | {u ^ v for u in P for v in P if B(u, v, pairs)}
        if Q == P: return P
        P = Q
def path_of_four():
    """one thing of each of a, b, c, d in a path; the law reads only which meanings are present: u with v when each is other to exactly
    (number present - 2) of them. Every order is run. Then the law is tested for names: no turn may change its answer."""
    deg = lambda P, u: sum(B(u, x, 2) for x in P)
    law = lambda P, u, v: deg(P, u) == deg(P, v) == len(P) - 2
    start = [1, 2, 5, 8]; mean = {(m,): m for m in start}; S0 = frozenset(mean); seen = {S0}; todo = [S0]; ends = set(); made = set()
    while todo:
        R = todo.pop(); P = frozenset(mean[i] for i in R); made |= R; acts = []
        if len(R) > 12: return False, 0, "path of four: goes on"
        for u in R:
            for v in R:
                if B(mean[u], mean[v], 2) and (u, v) not in R and law(P, mean[u], mean[v]): mean[(u, v)] = mean[u] ^ mean[v]; acts.append((u, v))
        if not acts: ends.add(R)
        for z in acts:
            if R | {z} not in seen: seen.add(R | {z}); todo.append(R | {z})
    turn = lambda a, m: m ^ a if B(a, m, 2) else m; named = 0
    for bits in range(1 << 15):
        P = frozenset(m for m in range(1, 16) if bits >> (m - 1) & 1)
        if len(P) > 6: continue
        for a in (1, 2, 4, 8, 5):
            Q = frozenset(turn(a, m) for m in P)
            named += sum(law(P, u, v) != law(Q, turn(a, u), turn(a, v)) for u in P for v in P if B(u, v, 2))
    good = len(ends) == 1 and made == next(iter(ends)) and len(made) == 6 and named == 0
    return good, 0, f"every order stops at the same {len(made)} things: {len(ends) == 1}; turns that change the law's answer: {named}"
def staged(job):
    """the laws of `line_withholds` and `hub_withholds`: one thing of each; first raise a set T of meanings to two each, then keep T on top"""
    name, pairs, start, runs, limit = job; size = 4 ** pairs; ms = range(1, size)
    pr = [(m, x) for m in ms for x in ms if B(m, x, pairs)]; P = set(start)
    tri = {m ^ x for m, x in pr if m in P and x in P} & P
    by = {}
    for m, x in pr:
        if m in P and x in P: by.setdefault(m ^ x, set()).add(frozenset((m, x)))
    T = tri or {w for w, k in by.items() if len(k) > 1}; N = len(P) + len(T) * (1 if tri else 2); rng = random.Random(9); good = 0
    for _ in range(runs):
        c = [0] * size; done = {}; ok = bool(T)
        for m in P: c[m] = 1
        def second(m, x): return any(c[a] == c[b] == 1 and a not in (m, x) and a ^ b == m ^ x for a, b in pr)
        for _ in range(limit):
            if sum(c) < N:                                                    # the first stage; it reads counts only
                if tri: law = lambda m, x: c[m] and c[x] and c[m ^ x] == 1
                else:
                    hub = any(c[m] == c[x] == c[m ^ x] == 1 and second(m, x) for m, x in pr)
                    law = lambda m, x: c[m] == c[x] == 1 and second(m, x) and (c[m ^ x] == 1 or (c[m ^ x] == 0 and not hub))
            else:
                line = sorted(c[1:], reverse=True)[len(T) - 1]; ok &= {m for m in ms if c[m] >= line} == T
                law = lambda m, x: (c[m] < line or c[x] >= line) and (c[m ^ x] >= line or c[m ^ x] + 1 < line)
            o = [(m, x) for m, x in pr if len(done.get((m, x), ())) < c[m] * c[x] and law(m, x)]
            ok &= bool(o) and not any(m in T and x not in T for m, x in o)
            if not ok: break
            m, x = rng.choice(o); d = done.setdefault((m, x), set())
            while True:
                q = (rng.randrange(c[m]), rng.randrange(c[x]))
                if q not in d: break
            d.add(q); c[m ^ x] += 1
        good += ok
    return good == runs, 0, f"{name}: {'triangle' if tri else 'two pairs, one sum'}, {len(T)} meanings raised; {good} of {runs} runs go on past {limit} acts and never begin with a raised one and end with another"
def pieces():
    """two pieces silent to each other, on three pairs: one pair (3 meanings) and two pairs (15 meanings), one thing of each. The law reads only which
    meanings are present: compare two others when their piece has four meanings or more. The small piece must be left alone, and the runs must go on."""
    size = 64; pr = [(m, x) for m in range(1, size) for x in range(1, size) if B(m, x, 3)]; small = [1, 2, 3]; large = [4 * m for m in range(1, 16)]
    def piece(P, u):
        seen = {u}; todo = [u]
        while todo:
            m = todo.pop()
            for x in P:
                if x not in seen and B(m, x, 3): seen.add(x); todo.append(x)
        return seen
    law = lambda P, u: len(piece(P, u)) >= 4
    rng = random.Random(4); good = 0; named = 0
    for _ in range(10):
        c = {m: 1 for m in small + large}; done = {}; ok = True
        for _ in range(200):
            P = set(c); yes = {m for m in P if law(P, m)}
            o = [(m, x) for m, x in pr if m in yes and x in P and len(done.get((m, x), ())) < c[m] * c[x]]
            ok &= bool(o) and not any(m in small or x in small for m, x in o)
            if not ok: break
            m, x = rng.choice(o); d = done.setdefault((m, x), set())
            while True:
                q = (rng.randrange(c[m]), rng.randrange(c[x]))
                if q not in d: break
            d.add(q); c[m ^ x] = c.get(m ^ x, 0) + 1
        good += ok
    for _ in range(3000):
        P = set(rng.sample(range(1, size), rng.randint(2, 14))); a = rng.randrange(1, size); t = lambda m: m ^ a if B(a, m, 3) else m; Q = {t(m) for m in P}
        named += any(law(P, u) != law(Q, t(u)) for u in P)
    return good == 10 and named == 0, 0, f"{good} of 10 runs go on past 200 acts and never touch the small piece; turns that change the law's answer: {named} of 3000"
def copies(pairs):
    """copies of one x and one y, silent to each other; random laws that name nothing: the three counts, and how many meanings are as common as u, so
    that a law may read one copy while it acts in another. Lean says: none that acts always stops at the same things. Also: three turns swap two copies."""
    size = 4 ** pairs; start = {1 << i: 1 for i in range(2 * pairs)}; kinds = [(m, x) for m in range(1, size) for x in range(1, size) if B(m, x, pairs)]
    rng = random.Random(40 + pairs); on = differ = bad = 0
    for _ in range(400):
        table = {(1, 1, 0, 2 * pairs): True}; p = rng.choice([0.15, 0.3, 0.5])
        def law(a, b, c, r):
            if (a, b, c, r) not in table: table[(a, b, c, r)] = rng.random() < p
            return table[(a, b, c, r)]
        first = run(kinds, size, start, law, rng, 80)
        if first is None: on += 1; continue
        for _ in range(300):
            if run(kinds, size, start, law, rng, 80) != first: differ += 1; break
        else: bad += 1
    t = lambda a, m: m ^ a if B(a, m, pairs) else m
    swap = [t(15, t(10, t(5, m))) for m in (1, 2, 4, 8)] == [4, 8, 1, 2]
    return bad == 0 and swap, 400, f"{pairs} copies, 400 laws: first run goes past 80 acts {on}, stop and the order decides {differ}, stop at one set {bad}; three turns swap two copies: {swap}"
def do(job):
    if job[0] == "c": return copies(job[1])
    if job[0] == "q": return pieces()
    if job[0] == "s": return staged(job[1:])
    if job[0] == "p": return path_of_four()
    return balanced(job[1:]) if job[0] == "b" else uneven(job[1:])
if __name__ == "__main__":
    whole = lambda pairs, k: dict.fromkeys(range(1, 4 ** pairs), k); jobs = []
    for pairs, k, laws, limit in [(1, 1, 3000, 40), (1, 2, 3000, 40), (1, 3, 1500, 60), (2, 1, 750, 90), (2, 2, 300, 120), (3, 1, 100, 200)]:
        for part in "AB": jobs.append(("b", f"{pairs} pair(s), {k} of each", pairs, whole(pairs, k), laws, limit, part, 100 * pairs + 10 * k + (part == "B")))
    ten = closure({1, 2, 5, 8}, 2); assert len(ten) == 10
    jobs.append(("b", "the ten meanings that a path of four makes, 1 of each", 2, dict.fromkeys(ten, 1), 500, 90, "A", 7))
    for name, pairs, start, runs, limit in [("path of four, one end twice", 2, {1: 2, 2: 1, 5: 1, 8: 1}, 10, 300), ("path of four, two of each", 2, {1: 2, 2: 2, 5: 2, 8: 2}, 10, 300),
            ("star, middle twice", 2, {1: 2, 2: 1, 6: 1, 10: 1}, 10, 300), ("all fifteen, one of them twice", 2, {m: 1 + (m == 9) for m in range(1, 16)}, 10, 300),
            ("path of six, one end twice", 3, {1: 2, 2: 1, 5: 1, 8: 1, 20: 1, 32: 1}, 4, 200), ("one pair, two of each", 1, {1: 2, 2: 2}, 10, 300)]: jobs.append(("u", name, pairs, start, runs, limit))
    jobs.append(("p",)); octa = [m for m in range(1, 16) if m not in (3, 12, 15)]
    for name, pairs, start, runs, limit in [("a triangle with a tail", 2, [1, 2, 3, 5], 10, 200), ("fifteen but three that are silent to each other", 2, octa, 10, 200), ("a cycle of four", 2, [1, 2, 5, 6], 10, 200),
            ("three pairs, a triangle", 3, [1, 2, 3, 18, 33, 5], 5, 200), ("three pairs, no triangle, two pairs with one sum", 3, [1, 2, 5, 6, 17, 18], 5, 200)]: jobs.append(("s", name, pairs, start, runs, limit))
    jobs += [("q",), ("c", 2), ("c", 3)]; ok = True; n = 0
    with Pool(4) as pool:
        for i, (good, laws, line) in enumerate(pool.imap(do, jobs, 1)):
            if i == 0: print("balanced starts, laws drawn at random")
            if i == 13: print("uneven starts, the law keepTop")
            if i == 19: print("one thing of each of a path of four, a law that reads only which meanings are present")
            if i == 20: print("one thing of each, the laws that raise a set of meanings first and keep it on top")
            if i == 25: print("two pieces of different size, a law that reads only which meanings are present")
            if i == 26: print("several copies of one x and one y")
            ok &= good; n += laws; print("  " + line)
    print(f"{n} random laws; all as Lean says" if ok else "MISMATCH"); sys.exit(0 if ok else 1)
