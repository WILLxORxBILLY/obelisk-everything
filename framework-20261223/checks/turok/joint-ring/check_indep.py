"""Independent replay of Common_17_Ring (gen19.py), another method: the name changes span a subgroup G of Z_m^L (the moves
of single places); two assignments are in one orbit iff their difference lies in G.  G is listed by closing the span of the
place moves under addition; an orbit is named by the least member of the coset x + G, then renumbered by first appearance in
the same order as gen19.  The product, the real change and link 1 are recomputed from the signs in the case name."""
import itertools, json
def span(gens, m, L):
    S = {tuple([0] * L)}; frontier = list(S)
    while frontier:
        new = []
        for a in frontier:
            for g in gens:
                b = tuple((u + v) % m for u, v in zip(a, g))
                if b not in S: S.add(b); new.append(b)
        frontier = new
    return S
def moves(n, m, closed):
    L = n if closed else n - 1; out = []
    for i in range(n):
        v = [0] * L
        if i < L: v[i] = (v[i] - 1) % m
        j = i - 1 if i > 0 else (n - 1 if closed else None)
        if j is not None and j < L: v[j] = (v[j] + 1) % m
        out.append(tuple(v))
    return out, L
R = json.load(open('replay.json')); want = dict(zip(R['cases'], R['rows'])); bad = seen = 0
for m in (2, 3):
    for n in range(3, 9):
        G, L = moves(n, m, True); S = span(G, m, L)
        Go, Lo = moves(n, m, False); So = span(Go, m, Lo)
        rep = lambda x, S, m: min(tuple((a + b) % m for a, b in zip(x, g)) for g in S)
        num, numo = {}, {}
        for x in itertools.product(range(m), repeat=n):
            k = num.setdefault(rep(x, S, m), len(num)); c = numo.setdefault(rep(x[:-1], So, m), len(numo))
            h = sum(x) % m; hf = (h + 1) % m
            row = {'z3': int(m == 3), 'h0': h & 1, 'h1': h >> 1, 'hf0': hf & 1, 'hf1': hf >> 1, 'o0': k & 1, 'o1': k >> 1 & 1,
                   'o2': k >> 2 & 1, 'c0': c & 1, 'c1': c >> 1 & 1, 'n0': (n - 3) & 1, 'n1': (n - 3) >> 1 & 1, 'n2': (n - 3) >> 2 & 1,
                   's1': int(x[0] != 0)}
            r = want[f'z{m}n{n}_' + ''.join(map(str, x))]; seen += 1
            bad += any(r[key] != v for key, v in row.items())
        bad += len(num) != m or len(numo) != 1
print(seen, 'cases (of', len(R['cases']), '); mismatches:', bad + (seen != len(R['cases'])))
