"""What does computing cost? Step 220, by trying. Agent-written, Dec 31, 2026 (Maldacena session).
1. In 139 starts (every table of 2 to 4 items, 60 drawn ones of 5, 8 of 6 with three pairs in them), all made by the sum: for sets of pairs (up to 400 drawn sets of each size in a start; three pairs only in the starts of 6, up to 60 sets, 6 drawn c) (a other to b, pairs silent to each other) and every x, x against x turned by a1, b1, a2, b2, ... is the sum of "a or b" (`inner`); and against what x makes of a fixed c by its turn (`in_place`).
2. The register's count. For m = 2: is p1 q1 + p2 q2 ever one product of two plain questions and a plain question (all 2^15 choices)? For m up to 5: does the sum of m products change along every direction by something that is not fixed? (Then, as in the step, it needs m products.)"""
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
rng = random.Random(11); starts = []
for n in (2, 3, 4): prs = list(itertools.combinations(range(n), 2)); starts += [(n, [e for e, x in zip(prs, v) if x]) for v in itertools.product((0, 1), repeat=len(prs)) if any(v)]
prs = list(itertools.combinations(range(5), 2)); starts += [(5, [e for e in prs if rng.random() < .5] or [(0, 1)]) for _ in range(60)]
prs = list(itertools.combinations(range(6), 2)); starts += [(6, [(0, 1), (2, 3), (4, 5)])] + [(6, [e for e in prs if rng.random() < .4] + [(0, 1), (2, 3), (4, 5)]) for _ in range(7)]
sets = checks = bad = most = 0
for n, ed in starts:
    K, B = world(n, ed); T = lambda u, w: u ^ w if B(u, w) else w
    P = [(a, b) for a, b in itertools.combinations(K, 2) if B(a, b)]
    for k in ((1, 2, 3) if n <= 4 else (1, 2) if n == 5 else (3,)):
        L = list(itertools.combinations(P, k)) if n <= 5 else [l for l in (tuple(rng.sample(P, 3)) for _ in range(20000)) if not any(B(p[i], q[j]) for p, q in itertools.combinations(l, 2) for i in (0, 1) for j in (0, 1))][:60]
        L = L if len(L) <= 400 else rng.sample(L, 400)
        for l in L:
            if any(B(p[i], q[j]) for p, q in itertools.combinations(l, 2) for i in (0, 1) for j in (0, 1)): continue
            sets += 1; most = max(most, k)
            for x in K:
                y = x
                for a, b in l: y = T(b, T(a, y))
                ors = sum(B(a, x) | B(b, x) for a, b in l) & 1
                bad += B(y, x) != ors; checks += 1
                for c in (K if n <= 5 else rng.sample(K, 6)): bad += B(y, T(x, c)) != B(y, c) ^ (B(x, c) & ors); checks += 1
print(len(starts), "starts;", sets, "sets of pairs (up to", most, "pairs);", checks, "comparings; not as `inner` and `in_place` say:", bad)
X = list(itertools.product((0, 1), repeat=4)); ip2 = [x[0] & x[1] ^ x[2] & x[3] for x in X]
aff = [[c ^ (w[0] & x[0]) ^ (w[1] & x[1]) ^ (w[2] & x[2]) ^ (w[3] & x[3]) for x in X] for c in (0, 1) for w in X]
one = sum(all(ip2[i] == (f[i] & g[i]) ^ h[i] for i in range(16)) for f in aff for g in aff for h in aff)
print("m = 2: choices of one product and a plain question that give p1 q1 + p2 q2:", one, "of", len(aff) ** 3)
fixed = 0
for m in range(1, 6):
    ip = lambda x: sum(x[2 * i] & x[2 * i + 1] for i in range(m)) & 1; Y = list(itertools.product((0, 1), repeat=2 * m))
    for u in Y[1:]:
        d = {ip(tuple(a ^ b for a, b in zip(x, u))) ^ ip(x) for x in Y}
        fixed += len(d) == 1
print("m = 1 to 5: directions along which the sum of m products changes by a fixed amount:", fixed)
print("as proved" if bad == one == fixed == 0 else "NOT as proved")
