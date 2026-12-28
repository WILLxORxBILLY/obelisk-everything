"""What "no adopted laws" forces, read literally as "nothing supplied" (Dec 28, open-questions/NOTHING-SUPPLIED.md).
The law steps are in bare_law_check.py (pair laws in the register's closed grammar, with and without the constant 1).
This script checks the steps about execution:
(1) Symmetry classes of admitted acts: for every start up to 6 items (up to isomorphism), the positive pairs (edges of
    the start's comparison graph) split into classes under the graph's symmetries. A step that takes some classes and
    not others needs a criterion that tells the classes apart.
(2) Order: the block of all positive pairs at the start, acted out as in-place turns (each pair in both directions,
    each turn rewriting its target, the actor read at the moment of the turn) in every order of its acts (at most 8
    acts, so at most 40,320 orders), against the same block acted out as `produce` (each act adds u + v).
(3) The constant 1 (.obl's `bit`): the law "everything" also performs silent pairs; under `produce` they add only the
    zero profile. Shares over the nonzero meanings are compared with the law "every positive pair" under repeat rounds.
Own code, Python 3."""
import itertools
def form(n, adj):
    row = lambda c: sum(1 << j for j in range(n) if bin(adj[j] & c).count('1') & 1)
    return row, (lambda c, d: bin(row(c) & d).count('1') & 1)
def graphs(n):
    E = list(itertools.combinations(range(n), 2)); seen = set(); perms = list(itertools.permutations(range(n)))
    for m in range(1, 1 << len(E)):
        es = [E[k] for k in range(len(E)) if m >> k & 1]
        key = min(tuple(sorted(tuple(sorted((p[a], p[b]))) for a, b in es)) for p in perms)
        if key not in seen: seen.add(key); yield es
# (1)
classes = {}; total = 0
for n in range(2, 7):
    perms = list(itertools.permutations(range(n)))
    for es in graphs(n):
        total += 1; S = set(es)
        auts = [p for p in perms if all(tuple(sorted((p[a], p[b]))) in S for a, b in es)]
        orbits = set()
        for e in es:
            orbits.add(min(tuple(sorted((p[e[0]], p[e[1]]))) for p in auts))
        classes[len(orbits)] = classes.get(len(orbits), 0) + 1
multi = sum(v for k, v in classes.items() if k > 1)
print('(1) starts up to 6 items (%d): number of symmetry classes of positive pairs -> starts: %s; %d starts have more than one class'
      % (total, dict(sorted(classes.items())), multi))
# (2)
dep = 0; small = 0; prod_dep = 0; ex = None
for n in range(2, 6):
    for es in graphs(n):
        adj = [0] * n
        for a, b in es: adj[a] |= 1 << b; adj[b] |= 1 << a
        row, B = form(n, adj)
        acts = [(a, b) for a, b in es] + [(b, a) for a, b in es]     # (actor, target)
        if len(acts) > 8: continue
        small += 1; outs = set(); pouts = set()
        for order in itertools.permutations(acts):
            x = [1 << i for i in range(n)]
            for a, t in order:
                if B(x[a], x[t]): x[t] ^= x[a]
            outs.add(tuple(sorted(row(c) for c in x)))
            items = [1 << i for i in range(n)]
            for a, t in order:
                if a < t: items.append((1 << a) ^ (1 << t))
            pouts.add(tuple(sorted(row(c) for c in items)))
        if len(outs) > 1:
            dep += 1
            if ex is None: ex = (n, es, len(outs))
        prod_dep += len(pouts) > 1
print('(2) starts whose block has at most 8 acts: %d; in-place turn blocks with an order-dependent outcome: %d; produce blocks with one: %d'
      % (small, dep, prod_dep))
print('    first example: %d items, edges %s: %d different outcomes over the orders of its in-place turns' % ex)
# (3)
def closure(n, adj):
    row, B = form(n, adj); reps = {}
    for i in range(n): reps.setdefault(row(1 << i), 1 << i)
    while True:
        new = {}
        for p, c in reps.items():
            for q, d in reps.items():
                if B(c, d) and (p ^ q) not in reps: new.setdefault(p ^ q, c ^ d)
        if not new: return reps
        reps.update(new)
def shares(n, edges, everything, R=12):
    adj = [0] * n
    for a, b in edges: adj[a] |= 1 << b; adj[b] |= 1 << a
    row, B = form(n, adj); reps = closure(n, adj); M = sorted(set(reps) | {0}); K = len(M); idx = {p: k for k, p in enumerate(M)}
    rep = dict(reps); rep[0] = 0
    cnt = [0] * K
    for i in range(n): cnt[idx[row(1 << i)]] += 1
    out = []
    for r in range(R):
        add = [0] * K
        for a in range(K):
            for b in range(a, K):
                pairs = cnt[a] * cnt[b] if a != b else cnt[a] * (cnt[a] - 1) // 2
                if not pairs: continue
                pos = B(rep[M[a]], rep[M[b]])
                if pos: add[idx[M[a] ^ M[b]]] += pairs
                elif everything: add[idx[0]] += pairs
        cnt = [x + y for x, y in zip(cnt, add)]
        nz = [cnt[k] for k in range(K) if M[k] != 0]; t = sum(nz); out.append([v / t for v in nz])
    return out
same = True
for name, n, edges in [('path of 3', 3, [(0, 1), (1, 2)]), ('path of 4', 4, [(0, 1), (1, 2), (2, 3)]), ('star of 4', 4, [(0, 1), (0, 2), (0, 3)])]:
    a = shares(n, edges, False); b = shares(n, edges, True)
    d = max(abs(x - y) for ra, rb in zip(a, b) for x, y in zip(ra, rb)); same &= d < 1e-12
    print('(3) %-10s shares over nonzero meanings, "every positive pair" against "everything", 12 rounds: largest difference %.1e' % (name, d))
# (4) one item per positive pair (produce) against two (a turn kept as a new item in each direction): repeat-rounds census
def connected(n, es):
    seen = {0}; stack = [0]
    while stack:
        a = stack.pop()
        for x, y in es:
            for u, v in ((x, y), (y, x)):
                if u == a and v not in seen: seen.add(v); stack.append(v)
    return len(seen) == n
def census(mult):
    tri = [0, 0]; big = [0, 0]
    for n in range(2, 7):
        for es in graphs(n):
            if not connected(n, es): continue
            adj = [0] * n
            for a, b in es: adj[a] |= 1 << b; adj[b] |= 1 << a
            row, B = form(n, adj); reps = closure(n, adj); M = sorted(reps); K = len(M); idx = {p: k for k, p in enumerate(M)}
            pos = [(a, b) for a in range(K) for b in range(a + 1, K) if B(reps[M[a]], reps[M[b]])]
            cnt = [0] * K
            for i in range(n): cnt[idx[row(1 << i)]] += 1
            eq = False
            for r in range(10):
                add = [0] * K
                for a, b in pos: add[idx[M[a] ^ M[b]]] += mult * cnt[a] * cnt[b]
                cnt = [x + y for x, y in zip(cnt, add)]
                eq = eq or len(set(cnt)) == 1
            x = [c / sum(cnt) for c in cnt]
            for r in range(40):
                q = [0.0] * K
                for a, b in pos: q[idx[M[a] ^ M[b]]] += x[a] * x[b]
                s = sum(q); x = [v / s for v in q]
            if K == 3: tri[0 if eq else 1] += 1
            elif K > 3: big[0 if max(abs(v - 1 / K) for v in x) < 1e-6 else 1] += 1
    return tri, big
c1 = census(1); c2 = census(2)
print('(4) repeat rounds over connected starts up to 6 items: one item per pair: 3-meaning %d exact 1/3, %d swing; more than 3 meanings %d equal weight, %d not;'
      ' two items per pair: 3-meaning %d exact, %d swing; more than 3 meanings %d equal weight, %d not' % (c1[0][0], c1[0][1], c1[1][0], c1[1][1], c2[0][0], c2[0][1], c2[1][0], c2[1][1]))
print(('PASS' if multi > 0 and dep > 0 and prod_dep == 0 and same and c1[1][1] == 0 and c2[1][1] == 0 else 'FAIL') +
      ' some starts have more than one symmetry class of positive pairs, so a partial step needs a criterion; in-place turn blocks depend on order in some starts,'
      ' produce blocks in none; with the constant 1, "everything" adds only zero-profile items and leaves the shares of the nonzero meanings unchanged; with one or two items per pair, every connected start up to 6 items with more than 3 meanings reaches equal weight')
