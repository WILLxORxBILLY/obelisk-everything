"""Second road for BalancedStart.lean (agent-written, Maldacena session, Dec 28, 2026).

One, two and three pairs: 3, 15 and 63 meanings but the blank one. The start holds k things of each. A thing is how it was built.
Laws that name no meaning are drawn at random. A law reads how many things mean u, v and u + v (part A), or these and also how many meanings
are as common as u (part B, a count that a law on three counts cannot read). Each law is run in random orders.
Lean says: no such law that acts always stops at the same things. So for each law that stops, two orders must end differently."""
import random, sys, time
def B(m, n, p): return sum((m >> 2*i & 1) * (n >> 2*i+1 & 1) + (m >> 2*i+1 & 1) * (n >> 2*i & 1) for i in range(p)) % 2
def run(kinds, size, k, law, rng, limit):
    things = [[] for _ in range(size)]; done = {}; made = set(); n = 0
    for m in range(1, size): things[m] = [(m, i) for i in range(k)]
    while n < limit:
        c = [len(t) for t in things]; rank = [0] * (n + k + 2)
        for m in range(1, size): rank[c[m]] += 1
        o = [(m, x) for m, x in kinds if len(done.get((m, x), ())) < c[m] * c[x] and law(c[m], c[x], c[m ^ x], rank[c[m]])]
        if not o: return frozenset(made)
        m, x = rng.choice(o); d = done.setdefault((m, x), set())
        while True:
            u, v = rng.choice(things[m]), rng.choice(things[x])
            if (u, v) not in d: break
        d.add((u, v)); made.add((u, v)); things[m ^ x].append((u, v)); n += 1
    return None
if __name__ == "__main__":
    ok = True
    for pairs, k, laws, limit in [(1, 1, 6000, 40), (1, 2, 6000, 40), (1, 3, 3000, 60), (2, 1, 1500, 90), (2, 2, 600, 120), (3, 1, 200, 200)]:
        size = 4 ** pairs; kinds = [(m, x) for m in range(1, size) for x in range(1, size) if B(m, x, pairs)]
        for part in "AB":
            rng = random.Random(100 * pairs + 10 * k + (part == "B")); on = differ = 0
            for _ in range(laws // 2):
                table = {(k, k, k) if part == "A" else (k, k, k, size - 1): True}; p = rng.choice([0.1, 0.2, 0.35])   # the first act is allowed
                def law(a, b, c, r):
                    key = (a, b, c) if part == "A" else (a, b, c, r)
                    if key not in table: table[key] = rng.random() < p
                    return table[key]
                first = run(kinds, size, k, law, rng, limit)
                if first is None: on += 1; continue
                for _ in range(200):
                    if run(kinds, size, k, law, rng, limit) != first: differ += 1; break
                else: ok = False; print("  A LAW THAT STOPS AT ONE SET:", pairs, k, part, sorted(first)[:4])
            print(f"{pairs} pair(s), {k} of each, part {part}, {laws // 2} laws: first run goes past {limit} acts {on}, stop and the order decides {differ}")
    print("no law stops at one set, as Lean says" if ok else "MISMATCH"); sys.exit(0 if ok else 1)
