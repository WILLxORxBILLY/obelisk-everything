"""Does the list of step 208 give the register's own rules? Step 212, by trying. Agent-written, Dec 31, 2026 (Maldacena session).
Starts of 2 to 6 items, every table of who is other to whom up to 4 items and 300 drawn ones for 5 and 6. From each start all is made that two others make, by the sum, until nothing is new.
Looked at in each world: the turn (F18) changes no comparison and done twice does nothing; the crossing (F19); is any made thing other to everything (the constant), or other to just what two things are both other to (the paid step), or to what one or both are other to."""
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
rng = random.Random(7); starts = []
for n in (2, 3, 4): prs = list(itertools.combinations(range(n), 2)); starts += [(n, [e for e, x in zip(prs, v) if x]) for v in itertools.product((0, 1), repeat=len(prs)) if any(v)]
for n in (5, 6): prs = list(itertools.combinations(range(n), 2)); starts += [(n, [e for e in prs if rng.random() < .5] or [(0, 1)]) for _ in range(150)]
turn_bad = cross_bad = const = both = either = silent_new = pairs = 0; ok = True
for n, e in starts:
    K, B = world(n, e); row = {u: tuple(B(u, w) for w in K) for u in K}; rows = set(row.values()); T = lambda u, w: u ^ w if B(u, w) else w
    pick = K if len(K) <= 16 else rng.sample(K, 16)
    for u in pick:
        const += all(row[u])
        for v in pick:
            for w in pick:
                turn_bad += B(T(u, v), T(u, w)) != B(v, w) or T(u, T(u, w)) != w or T(u, v) not in row; cross_bad += T(u, T(v, w)) != T(T(u, v), T(u, w))
            if u < v:
                p = tuple(a & b for a, b in zip(row[u], row[v])); q = tuple(a | b for a, b in zip(row[u], row[v]))
                if B(u, v): pairs += 1; both += p in rows; either += q in rows
                elif row[u] != row[v] and any(p) and p in rows: silent_new += 1
print(len(starts), "starts; turn wrong", turn_bad, "times, crossing wrong", cross_bad, "times")
print("a thing other to everything:", const, "; for", pairs, "pairs of others: a thing for 'both'", both, ", a thing for 'one or both'", either)
print("pairs silent to each other, with different answers, and something both are other to: a thing for 'both' is there", silent_new, "times")
ok = turn_bad == cross_bad == const == both == either == 0; print("as proved" if ok else "NOT as proved")
