"""Where does the paid step come from? Step 216, by trying. Agent-written, Dec 31, 2026 (Maldacena session).
Starts of 2 to 4 items (every table) and 60 drawn ones of 5. From each start all is made that two others make, by the sum. x runs over every thing there is.
1. x turns a. Has a's answer to b changed just when a and b are both other to x?
2. x used once: compared with a fixed thing (fixed turns before it change nothing: that is again one fixed thing). Is "both" a sum of such readings, without a constant, and with one?
3. x used more than once: x turns the last of a list, that turns the one before it, and so on; then it is compared. Do these readings add up to every function of the answers to x?"""
import itertools, random
def world(n, edges):
    adj = [0]*n
    for a, b in edges: adj[a] |= 1 << b; adj[b] |= 1 << a
    def B(u, v): return sum(bin(adj[i] & v).count('1') for i in range(n) if u >> i & 1) & 1
    K = [1 << i for i in range(n)]; seen = set(K); i = 0
    while i < len(K):
        for j in range(i + 1):
            w = K[i] ^ K[j]
            if w and w not in seen and B(K[i], K[j]): seen.add(w); K.append(w)
        i += 1
    return K, B
def reduce(rows, v):
    for p, r in rows:
        if v >> p & 1: v ^= r
    return v
def basis(vs):
    rows = []
    for v in vs:
        v = reduce(rows, v)
        if v: rows.append((v.bit_length() - 1, v))
    return rows
rng = random.Random(7); starts = []
for n in (2, 3, 4): prs = list(itertools.combinations(range(n), 2)); starts += [(n, [e for e, x in zip(prs, v) if x]) for v in itertools.product((0, 1), repeat=len(prs)) if any(v)]
prs = list(itertools.combinations(range(5), 2)); starts += [(5, [e for e in prs if rng.random() < .5] or [(0, 1)]) for _ in range(60)]
paid = pairs = wrong = sums = sums1 = small = short = 0; most = 0
for n, ed in starts:
    K, B = world(n, ed); T = lambda u, w: u ^ w if B(u, w) else w; vec = lambda f: sum(f(x) << i for i, x in enumerate(K))
    ones = (1 << len(K)) - 1; once = basis(vec(lambda x: B(b, x)) for b in K); once1 = basis([ones] + [r for _, r in once])
    flat3 = len({tuple(B(u, w) for w in K) for u in K}) == 3
    for a, b in itertools.combinations(K, 2):
        both = vec(lambda x: B(a, x) & B(b, x)); paid += 1; wrong += vec(lambda x: B(T(x, a), b) ^ B(a, b)) != both
        if B(a, b):
            pairs += 1; sums += reduce(once, both) == 0
            if reduce(once1, both) == 0: sums1 += 1; small += flat3
    items = [1 << i for i in range(n)]; pats = {tuple(B(a, x) for a in items) for x in K}; vs = [ones]
    for k in range(n):
        for l in itertools.permutations(items, k):
            for b in items:
                def at(x):
                    w = x
                    for a in reversed(l): w = T(w, a)
                    return B(w, b)
                vs.append(vec(at))
    most = max(most, len(pats)); short += len(basis(vs)) != len(pats)
print(len(starts), "starts;", paid, "pairs a, b: 'both' is not what x's turn of a shows,", wrong, "times")
print(pairs, "pairs of others: 'both' is a sum of readings that use x once", sums, "times; with a constant", sums1, "times, of these in a world of three kinds", small)
print("readings that use x more than once miss some function of the answers in", short, "starts (up to", most, "sets of answers, so 2 to the", most, "functions)")
X = list(itertools.product((0, 1), repeat=3)); bit = lambda f: sum(f(x) << i for i, x in enumerate(X)); lin = [bit(lambda x: 1)] + [bit(lambda x, i=i: x[i]) for i in range(3)]
sums_of = {0}
for v in lin: sums_of |= {s ^ v for s in sums_of}
pq = bit(lambda x: x[0] & x[1]); pr = bit(lambda x: x[0] & x[2])
one = any(reduce(R, pq) == reduce(R, pr) == 0 for a in sums_of for b in sums_of for R in [basis(lin + [a & b])])
print("cost: 'p and q' together with 'p and r', by one product and sums:", "possible" if one else "not possible", "(one turn by x shows both)")
print("as proved" if not one and wrong == sums == short == 0 and sums1 == small else "NOT as proved")
