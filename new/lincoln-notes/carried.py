# Finster's demand "each question about a place is carried by a thing of that place", tried on every start pattern of 2 to 6 things
# (not only m things each two other). Question = comparing with a meaning; carried = some made thing gives the same comparisons,
# that is, equals the meaning up to a silent part (the radical). Made: start things, and acts of two made things that are other.
from itertools import combinations, permutations
def canon(n, E):
    return min(tuple(sorted(tuple(sorted((p[a], p[b]))) for a, b in E)) for p in permutations(range(n)))
def run(n, E):
    adj = [0] * n
    for a, b in E: adj[a] |= 1 << b; adj[b] |= 1 << a
    def om(u, v):
        s = 0
        for i in range(n):
            if u >> i & 1: s ^= bin(adj[i] & v).count('1') & 1
        return s
    rad = [v for v in range(1 << n) if all(om(v, 1 << i) == 0 for i in range(n))]
    cls = lambda v: min(v ^ r for r in rad)
    M = {1 << i for i in range(n)}; grew = True
    while grew:
        new = {u ^ v for u in M for v in M if om(u, v)} - M; grew = bool(new); M |= new
    nonsilent = {cls(v) for v in range(1, 1 << n)} - {cls(0)}
    reached = {cls(v) for v in M} - {cls(0)}
    return reached == nonsilent, len(reached), len(nonsilent), max(bin(a).count('1') for a in adj)
seen = {}
for n in range(2, 7):
    V = list(combinations(range(n), 2))
    for mask in range(1, 1 << len(V)):
        E = [V[i] for i in range(len(V)) if mask >> i & 1]
        # connected?
        s = {0}; t = [0]
        while t:
            u = t.pop()
            for a, b in E:
                for x, y in ((a, b), (b, a)):
                    if x == u and y not in s: s.add(y); t.append(y)
        if len(s) < n: continue
        k = canon(n, E)
        if k in seen: continue
        seen[k] = (n, run(n, E))
tot = {}; ok = {}
for k, (n, r) in seen.items():
    tot[n] = tot.get(n, 0) + 1
    if r[0]: ok.setdefault(n, []).append((k, r[3], r[1]))
for n in sorted(tot):
    L = ok.get(n, [])
    print(f'{n} things: {tot[n]} connected patterns; all questions carried in {len(L)}:', '; '.join(f'{len(k)} edges, most ways {d}, {c} classes' + (' (all other to all)' if len(k) == n*(n-1)//2 else '') for k, d, c in L))
