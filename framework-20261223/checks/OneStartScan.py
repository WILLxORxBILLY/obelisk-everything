"""Which worlds hold copies of which? Step 180, by numbers. Agent-written, Dec 30, 2026 (Maldacena session).
A start is a graph: items, and which are other to each other. Its world holds a copy of another start's world if that start's items can be given kinds that are made here, with the same otherness.
1. Every connected start of 2 to 5 items, and a sample of 6 and 7: its number of pairs and of different kinds (told apart by comparison).
2. For one start of each sort: which holds which. And two starts of one sort hold each other (sample).
3. At one depth: from some depth on every kind has things of just that depth, more and more. (So copies can be made of things none of which is built from the others.)"""
import itertools, random, collections
random.seed(180)
def adj(n, m):
    A = [0] * n
    for k, (i, j) in enumerate(itertools.combinations(range(n), 2)):
        if m >> k & 1: A[i] |= 1 << j; A[j] |= 1 << i
    return A
def joined(A):
    s = {0}; t = [0]
    while t:
        a = t.pop()
        for b in range(len(A)):
            if A[a] >> b & 1 and b not in s: s.add(b); t.append(b)
    return len(s) == len(A)
def oth(A, a, b): return sum(bin(A[i] & b).count("1") for i in range(len(A)) if a >> i & 1) & 1
def world(A):
    n = len(A); K = {1 << i for i in range(n)}; t = list(K)
    while t:
        a = t.pop()
        for b in list(K):
            if oth(A, a, b) and a ^ b not in K: K.add(a ^ b); t.append(a ^ b)
    rep = {}
    for a in sorted(K): rep.setdefault(tuple(oth(A, a, 1 << i) for i in range(n)), a)
    return sorted(rep.values())
def pairs(A):
    r = list(A); k = 0
    for c in range(len(A)):
        p = next((i for i in range(k, len(r)) if r[i] >> c & 1), None)
        if p is None: continue
        r[k], r[p] = r[p], r[k]; r = [x ^ r[k] if i != k and x >> c & 1 else x for i, x in enumerate(r)]; k += 1
    return k // 2
def holds(H, G):
    """can G's items be given kinds of H's world with the same otherness?"""
    K = world(H); T = {(a, b): oth(H, a, b) for a in K for b in K}; n = len(G)
    order = [0]
    while len(order) < n: order.append(next(i for i in range(n) if i not in order and any(G[i] >> j & 1 for j in order)))
    def go(k, at):
        if k == n: return True
        i = order[k]
        return any(all(T[c, at[j]] == (G[i] >> j & 1) for j in at) and go(k + 1, {**at, i: c}) for c in (K if k else K))
    return go(0, {})
sorts = collections.defaultdict(list)
for n in (2, 3, 4, 5): 
    for m in range(1 << n * (n - 1) // 2):
        A = adj(n, m)
        if joined(A): sorts[pairs(A), len(world(A))].append(A)
for n, many in ((6, 500), (7, 500)):
    for _ in range(many):
        A = adj(n, random.getrandbits(n * (n - 1) // 2))
        if joined(A): sorts[pairs(A), len(world(A))].append(A)
for s in sorted(sorts): print(f"pairs {s[0]}, different kinds {s[1]}: {len(sorts[s])} starts, smallest has {min(map(len, sorts[s]))} items")
one = {s: min(v, key=len) for s, v in sorts.items()}; ok = len([s for s in one if s[0] == 1]) == 1
print("holds a copy (row holds column):", sorted(one))
for h in sorted(one): print("  ", h, "".join(" yes" if holds(one[h], one[g]) else "  - " for g in sorted(one)))
bad = 0
for s, v in sorts.items():
    for A in random.sample(v, min(6, len(v))): bad += not (holds(one[s], A) and holds(A, one[s]))
print("starts of one sort that do not hold each other (sample):", bad); ok &= bad == 0 and all(holds(one[h], one[(1, 3)]) for h in one)
def by_depth(A, top=9):
    n = len(A); K = {1 << i for i in range(n)}; t = list(K)
    while t:
        a = t.pop()
        for b in list(K):
            if oth(A, a, b) and a ^ b not in K: K.add(a ^ b); t.append(a ^ b)
    old = {a: 0 for a in K}; new = {a: int(a in [1 << i for i in range(n)]) for a in K}; out = []
    for d in range(top):
        mk = {a: sum(new[b] * new[a ^ b] + 2 * new[b] * old[a ^ b] for b in K if oth(A, a, b)) for a in K}
        old = {a: old[a] + new[a] for a in K}; new = mk; out.append(min(new.values()))
    return out
for s in sorted(one): d = by_depth(one[s]); ok &= d[-1] > 10 ** 6 and all(a <= b for a, b in zip(d[3:], d[4:])); print("least number of things of one kind at just depth 1 to 7:", s, d[:7])
print("as said" if ok else "NOT as said")
