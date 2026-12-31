"""A cost is a cost on a source. Step 224, by trying. Agent-written, Dec 31, 2026 (Maldacena session).
Things are vectors of 2m bits, a_i and b_i the two bits of pair i; a is other to b by the usual form. A world is all that is made from a start by making (two others make their sum).
1. Which worlds do the starts make: one pair; m pairs alone; m pairs and links a_i + a_j?
2. The register's cost of the sum of the m products on each world's things (the sets of answers that occur): m = 2 exactly (0, 1 or 2); m = 3 by the test of step 220 (no direction along which it moves by a fixed amount, among pairs of things).
3. On the worlds of pairs alone: does x against x turned by a1, b1, ..., read yes for every thing? One pair: is every function of a thing a plain question and a constant?"""
import itertools
def form(m):
    def B(u, v): return sum(((u >> 2*i) & 1) & ((v >> 2*i+1) & 1) ^ ((u >> 2*i+1) & 1) & ((v >> 2*i) & 1) for i in range(m)) & 1
    return B
def world(start, B):
    K = list(dict.fromkeys(start)); seen = set(K); i = 0
    while i < len(K):
        for j in range(i):
            w = K[i] ^ K[j]
            if B(K[i], K[j]) and w not in seen: seen.add(w); K.append(w)
        i += 1
    return K
def cost2(D, f):
    aff = [(c, w) for c in (0, 1) for w in itertools.product((0, 1), repeat=4)]
    ev = lambda a, x: a[0] ^ (sum(p & q for p, q in zip(a[1], x)) & 1)
    plain = lambda r: any(all(ev(c, x) == y for x, y in zip(D, r)) for c in aff)
    if plain([f(x) for x in D]): return 0
    if any(plain([(ev(a, x) & ev(b, x)) ^ f(x) for x in D]) for a in aff for b in aff): return 1
    return 2
def moves_everywhere(D, f, n):
    S = set(D)
    for u in itertools.product((0, 1), repeat=n):
        if not any(u): continue
        d = {f(tuple(p ^ q for p, q in zip(x, u))) ^ f(x) for x in D if tuple(p ^ q for p, q in zip(x, u)) in S}
        if len(d) < 2: return False
    return True
ok = True
for m in (1, 2, 3, 4):
    B = form(m); a = [1 << 2*i for i in range(m)]; b = [1 << 2*i+1 for i in range(m)]; P = [v for i in range(m) for v in (a[i], b[i])]
    full = (1 << 2*m) - 1; links = [a[i] ^ a[j] for i in range(m) for j in range(i+1, m)]
    alone = world(P, B); linked = world(P + [a[i] ^ a[i+1] for i in range(m-1)], B)
    least = min(k for k in range(m) if any(len(world(P + list(c), B)) == full for c in itertools.combinations(links, k)))
    print(f"m = {m}: pairs alone make {len(alone)} things; with the {m-1} links a_i + a_(i+1), {len(linked)} of {full}; least number of links that make all: {least}")
    ok &= len(alone) == 3*m and len(linked) == full and least == m - 1
    ans = lambda x: tuple(B(p, x) for p in P); ip = lambda t: sum(t[2*i] & t[2*i+1] for i in range(m)) & 1
    T = lambda u, w: u ^ w if B(u, w) else w
    def turned(x):
        for i in range(m): x = T(b[i], T(a[i], x))
        return x
    reads = {B(turned(x), x) for x in alone}
    print(f"   on the world of the pairs alone, x against x turned reads {sorted(reads)}")
    ok &= reads == {1}
    if m == 1:
        D = sorted(set(ans(x) for x in alone)); aff = [(c, w1, w2) for c in (0, 1) for w1 in (0, 1) for w2 in (0, 1)]
        free = all(any(all(c ^ (w1 & x[0]) ^ (w2 & x[1]) == g[i] for i, x in enumerate(D)) for c, w1, w2 in aff) for g in itertools.product((0, 1), repeat=len(D)))
        print(f"   one pair: {len(D)} sets of answers; every function of a thing is a plain question and a constant: {free}"); ok &= free
    if m == 2:
        for nm, W in (("pairs alone", alone), ("linked", linked)):
            D = sorted(set(ans(x) for x in W)); c = cost2(D, ip); print(f"   {nm}: {len(D)} sets of answers; register's cost of p1q1 + p2q2: {c}"); ok &= c == (0 if nm == "pairs alone" else 2)
    if m == 3:
        D = sorted(set(ans(x) for x in linked)); mv = moves_everywhere(D, ip, 6)
        print(f"   linked: {len(D)} sets of answers; the sum of 3 products moves along every direction by something not fixed: {mv}"); ok &= mv
print("as proved" if ok else "NOT as proved")
