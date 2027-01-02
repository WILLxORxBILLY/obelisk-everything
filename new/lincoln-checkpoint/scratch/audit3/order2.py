"""Audit 3, part 2, own code. Which starts does N4 cover? For a start c0 and a first step (a,b), the SMALLEST law that "more company never forbids"
and that uses no names is: (u,v) is allowed in company c iff some comparison-keeping map g has g(a)=u, g(b)=v and c(g x) >= c0(x) for every x.
If even this law performs every positive pair in the end, so does every such law. If not, it is a counterexample."""
import itertools
def B(u, v): return ((u & 1) & (v >> 1 & 1)) ^ ((u >> 1 & 1) & (v & 1)) ^ ((u >> 2 & 1) & (v >> 3 & 1)) ^ ((u >> 3 & 1) & (v >> 2 & 1))
nm = lambda m: '+'.join(c for i, c in enumerate('abcd') if m >> i & 1)
def group(n):                                    # all comparison-keeping maps on n bits, as tables
    N = 1 << n; out = []
    def rec(im):
        k = len(im)
        if k == n:
            t = [0]*N
            for x in range(N):
                for i in range(n):
                    if x >> i & 1: t[x] ^= im[i]
            out.append(tuple(t)); return
        for v in range(1, N):
            if all(B(im[i], v) == B(1 << i, 1 << k) for i in range(k)): rec(im + [v])
    rec([]); return [t for t in out if len(set(t)) == N]
def final(G, N, c0, a, b):
    K = max(c0) if max(c0) > 1 else 1
    need = {}
    supp = [x for x in range(N) if c0[x]]
    for g in G: need.setdefault((g[a], g[b]), set()).add(tuple(sorted((g[x], c0[x]) for x in supp)))
    ok = lambda c, u, v: any(all(c[x] >= k for x, k in q) for q in need.get((u, v), ()))
    c = list(c0)
    while True:
        P = [(u, v) for u in range(1, N) for v in range(1, N) if c[u] and c[v] and B(u, v) and ok(c, u, v)]
        d = list(c0)
        for u, v in P: d[u ^ v] = min(K, d[u ^ v] + c[u]*c[v])
        d = [max(x, y) for x, y in zip(c, d)]
        if d == c: break
        c = d
    left = [(u, v) for u in range(1, N) for v in range(1, N) if c[u] and c[v] and B(u, v) and (u, v) not in P]
    return c, left
G1, G2 = group(2), group(4); print('comparison-keeping maps: one pair', len(G1), ', two pairs', len(G2))
print('R. One pair, every start with up to 6 items (copies allowed), every first step:')
bad = {}
for n in range(2, 7):
    for st in itertools.combinations_with_replacement((1, 2, 3), n):
        c0 = [0]*4
        for m in st: c0[m] += 1
        for a, b in itertools.permutations((1, 2, 3), 2):
            if c0[a] and c0[b]:
                c, left = final(G1, 4, c0, a, b)
                if left: bad.setdefault(n, []).append((tuple(c0[1:]), nm(a), nm(b), [(nm(u), nm(v)) for u, v in left]))
for n in range(2, 7): print(f'   {n} items: failures', len(bad.get(n, [])), bad.get(n, [])[:2])
print('S. Two pairs, starts of different meanings, every first step:')
def tag(st): return '{' + ', '.join(map(nm, st)) + '}'
for n in (2, 3, 4):
    tot = f = 0; ex = []
    for st in itertools.combinations(range(1, 16), n):
        c0 = [int(x in st) for x in range(16)]
        for a, b in itertools.permutations(st, 2):
            if B(a, b):
                tot += 1; c, left = final(G2, 16, c0, a, b)
                if left:
                    f += 1
                    if len(ex) < 2: ex.append((tag(st), nm(a), nm(b), [(nm(u), nm(v)) for u, v in left][:2]))
    print(f'   {n} items: {tot} start-and-step cases, failures {f}', ex)
print('T. Two pairs, three items, copies allowed:')
f = 0; ex = []
for st in itertools.combinations_with_replacement(range(1, 16), 3):
    c0 = [st.count(x) for x in range(16)]
    for a, b in itertools.permutations(sorted(set(st)), 2):
        if B(a, b):
            c, left = final(G2, 16, c0, a, b)
            if left: f += 1; ex.append((tag(st), nm(a), nm(b)))
print('   failures', f, ex[:3])
print('U. Starts the project itself runs (MEASURE-FROM-THE-PROCESS.md, start_memory_check.py):')
for name, st in {'{a,b}': (1, 2), 'triangle {a,b,a+b}': (1, 2, 3), '{a,b,c}': (1, 2, 4), 'basis {a,b,c,d}': (1, 2, 4, 8), '{a,b,a+c}': (1, 2, 5), 'every meaning': tuple(range(1, 16))}.items():
    c0 = [int(x in st) for x in range(16)]; r = [bool(final(G2, 16, c0, a, b)[1]) for a, b in itertools.permutations(st, 2) if B(a, b)][:40]
    print(f'   {name}: steps tried {len(r)}, failures {sum(r)}')
allbases = [st for st in itertools.combinations(range(1, 16), 4) if len({x ^ y for x in (0, st[0], st[1], st[0] ^ st[1]) for y in (0, st[2], st[3], st[2] ^ st[3])}) == 16]
fb = 0
for st in allbases:
    c0 = [int(x in st) for x in range(16)]
    fb += any(final(G2, 16, c0, a, b)[1] for a, b in itertools.permutations(st, 2) if B(a, b))
print(f'   all {len(allbases)} bases on two pairs: a first step exists that does not force the rest in', fb)
