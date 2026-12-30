"""The turns move any meaning of a connected closure to any other (Dec 30, open-questions/CONTRACTS.md section 4).
Setting: a comparison table on n start items (a graph); an item is a subset c of the start items; its meaning is its
comparison row; B(c, d) is the comparison (F8), and it depends only on meanings. The closure S is the set of meanings
reached from the start meanings by `produce` on positive pairs (p, q -> p + q when B(p, q) = 1). The turn of a meaning
q is T_q(x) = x + B(x, q) q (F18). Checked over every start up to 6 items with an edge, up to isomorphism:
 (1) S equals the set of meanings reached from the start meanings by the turns of the start meanings alone;
 (2) for a connected start, the turns of the start meanings carry one start meaning to every meaning of S (one orbit);
 (3) for a connected start, every meaning of S has the same number of positive partners in S (deg), and the number of
     positive pairs of S that produce it is deg / 2;
 (4) for a start in pieces, (3) holds within each piece of S, and not always across pieces;
 (5) contrast: the symmetries of the start (graph automorphisms) make S one class in far fewer starts.
Proof of (2), for the record: if start items i and j are adjacent, T_{s_j} T_{s_i} carries s_j to s_i; a connected
start links all start meanings this way; each turn maps S onto S and keeps B and addition, so G = <T_s> carries s_0 to
every meaning of S = G(start meanings). Then (3) holds because the number of partners is kept by every element of G,
and p + q = m with B(p, q) = 1 holds exactly when q = p + m and B(p, m) = 1. Own code, Python 3."""
import itertools
def graphs(n):
    E = list(itertools.combinations(range(n), 2)); seen = set(); perms = list(itertools.permutations(range(n)))
    for m in range(1, 1 << len(E)):
        es = [E[k] for k in range(len(E)) if m >> k & 1]
        key = min(tuple(sorted(tuple(sorted((p[a], p[b]))) for a, b in es)) for p in perms)
        if key not in seen: seen.add(key); yield es
def connected(n, es):
    seen = {0}; stack = [0]
    while stack:
        a = stack.pop()
        for x, y in es:
            for u, v in ((x, y), (y, x)):
                if u == a and v not in seen: seen.add(v); stack.append(v)
    return len(seen) == n
tot = conn = 0; same_set = 0; one_orbit = 0; regular = 0; half = 0; split = 0; split_reg_piece = 0; split_reg_all = 0
start_sym_one_class = 0; sizes = {}
for n in range(2, 7):
    for es in graphs(n):
        tot += 1
        adj = [0] * n
        for a, b in es: adj[a] |= 1 << b; adj[b] |= 1 << a
        row = lambda c: sum(1 << j for j in range(n) if bin(adj[j] & c).count('1') & 1)
        Bi = lambda c, d: bin(row(c) & d).count('1') & 1
        # closure by produce, with one item per meaning
        reps = {}
        for i in range(n): reps.setdefault(row(1 << i), 1 << i)
        while True:
            new = {}
            for p, c in reps.items():
                for q, d in reps.items():
                    if Bi(c, d) and (p ^ q) not in reps: new.setdefault(p ^ q, c ^ d)
            if not new: break
            reps.update(new)
        S = set(reps) - {0}
        gens = [1 << i for i in range(n) if row(1 << i)]
        def orbit(seeds):
            seen = {row(c): c for c in seeds}; stack = list(seeds)
            while stack:
                c = stack.pop()
                for g in gens:
                    d = c ^ g if Bi(c, g) else c
                    if row(d) not in seen: seen[row(d)] = d; stack.append(d)
            return set(seen)
        same_set += orbit(gens) == S
        om = lambda p, q: Bi(reps[p], reps[q])
        deg = {m: sum(om(m, p) for p in S) for m in S}
        prod = {m: 0 for m in S}
        for p, q in itertools.combinations(sorted(S), 2):
            if om(p, q): prod[p ^ q] += 1
        half += all(2 * prod[m] == deg[m] for m in S)
        if connected(n, es):
            conn += 1; sizes[len(S)] = sizes.get(len(S), 0) + 1
            one_orbit += orbit([gens[0]]) == S
            regular += len(set(deg.values())) == 1
        else:
            split += 1
            comp = {}; k = 0
            for m in sorted(S):
                if m in comp: continue
                comp[m] = k; stack = [m]
                while stack:
                    x = stack.pop()
                    for y in S:
                        if y not in comp and om(x, y): comp[y] = k; stack.append(y)
                k += 1
            split_reg_piece += all(len({deg[m] for m in S if comp[m] == c}) == 1 for c in range(k))
            split_reg_all += len(set(deg.values())) == 1
        # symmetries of the start, acting on meanings
        E = set(es)
        auts = [p for p in itertools.permutations(range(n)) if all(tuple(sorted((p[a], p[b]))) in E for a, b in es)]
        act = lambda g, m: sum(1 << g[j] for j in range(n) if m >> j & 1)
        m0 = min(S)
        start_sym_one_class += {act(g, m0) for g in auts} == S
print('starts up to 6 items: %d (connected %d, in pieces %d)' % (tot, conn, split))
print('(1) the closure equals the set reached by the turns of the start meanings: %d of %d' % (same_set, tot))
print('(2) connected starts: the turns carry one start meaning to every closure meaning: %d of %d' % (one_orbit, conn))
print('(3) connected starts: every closure meaning has the same number of positive partners: %d of %d; positive pairs producing a meaning = partners / 2 for every meaning, all starts: %d of %d' % (regular, conn, half, tot))
print('(4) starts in pieces: same number of partners within each piece: %d of %d; across the whole closure: %d of %d' % (split_reg_piece, split, split_reg_all, split))
print('(5) contrast: the symmetries of the start make the closure one class in %d of %d starts' % (start_sym_one_class, tot))
print('closure sizes of connected starts: %s' % dict(sorted(sizes.items())))
ok = (same_set == tot and one_orbit == conn and regular == conn and half == tot and split_reg_piece == split
      and split_reg_all < split and start_sym_one_class < tot)
print(('PASS' if ok else 'FAIL') + ' the turns make every connected closure one orbit, so every meaning in it has the same number of partners and of producing pairs; across pieces this can fail, and the start symmetries alone rarely give one class')
