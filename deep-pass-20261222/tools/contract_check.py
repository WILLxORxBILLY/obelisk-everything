"""Contracts as obligations, and what each forces (Dec 29, open-questions/CONTRACTS.md; corrected Dec 30 after audit N4).
A contract says which acts the present record owes. An execution satisfies it if it performs only owed acts, one at a
time, and no act stays owed for ever without being performed (the fairness clause). Ingredients, each named: the act
is `produce` on two items (adds u + v); reading I (the new item may act later: enlistment); the record keeps items,
their derivations and which pairs were witnessed.
  K1 reading W as an obligation: positive pairs of start items are owed until one is witnessed;
  K2 each distinction between start items, once;
  K3 each distinction between present items, once (OBL-TIEBREAK's ONCE law as a contract);
  K4 each distinction between present meanings, once (one act on any two items with those meanings witnesses it).
For K1, K2 and K4 every order of owed acts is generated where feasible (K4 with one item pair per meaning pair),
otherwise 300 random runs; force (.obl word 20) is taken over the runs. Weights need a counting convention: shown both
as counts of all items per meaning (S2, start items included) and as counts of the items the acts add (witnesses).
Every start up to 5 items with an edge, up to isomorphism. Own code, Python 3."""
import itertools, random
from collections import Counter, deque
from fractions import Fraction as Fr
random.seed(20261229)
def graphs(n):
    E = list(itertools.combinations(range(n), 2)); seen = set(); perms = list(itertools.permutations(range(n)))
    for m in range(1, 1 << len(E)):
        es = [E[k] for k in range(len(E)) if m >> k & 1]
        key = min(tuple(sorted(tuple(sorted((p[a], p[b]))) for a, b in es)) for p in perms)
        if key not in seen: seen.add(key); yield es
def setup(n, es):
    adj = [0] * n
    for a, b in es: adj[a] |= 1 << b; adj[b] |= 1 << a
    row = lambda c: sum(1 << j for j in range(n) if bin(adj[j] & c).count('1') & 1)
    B = lambda c, d: bin(row(c) & d).count('1') & 1
    reps = {}
    for i in range(n): reps.setdefault(row(1 << i), 1 << i)
    while True:
        new = {}
        for p, c in reps.items():
            for q, d in reps.items():
                if B(c, d) and (p ^ q) not in reps: new.setdefault(p ^ q, c ^ d)
        if not new: break
        reps.update(new)
    return row, B, set(reps) - {0}, reps
def owed(kind, items, wit, n, row, B):
    m = len(items)
    if kind == 'K1':
        return [] if wit else [(i, j) for i in range(n) for j in range(i + 1, n) if B(items[i], items[j])]
    if kind == 'K2':
        return [(i, j) for i in range(n) for j in range(i + 1, n) if B(items[i], items[j]) and (i, j) not in wit]
    if kind == 'K3':
        return [(i, j) for i in range(m) for j in range(i + 1, m) if B(items[i], items[j]) and (i, j) not in wit]
    out = []; seen = set()
    for i in range(m):
        for j in range(i + 1, m):
            if B(items[i], items[j]):
                key = tuple(sorted((row(items[i]), row(items[j]))))
                if key not in wit and key not in seen: seen.add(key); out.append((i, j))
    return out
def step(kind, items, wit, act, row):
    i, j = act; items = items + [items[i] ^ items[j]]
    return items, wit | {tuple(sorted((row(items[i]), row(items[j])))) if kind == 'K4' else act}
def all_runs(kind, n, row, B, cap=200, limit=5000):
    out = []
    def rec(items, wit, acts):
        if len(out) > limit: return
        o = owed(kind, items, wit, n, row, B)
        if not o or acts == cap: out.append((items, acts, not o)); return
        for a in o: rec(*step(kind, items, wit, a, row), acts + 1)
    rec([1 << i for i in range(n)], frozenset(), 0)
    return out if len(out) <= limit else None
def rand_run(kind, n, row, B, cap=200):
    items = [1 << i for i in range(n)]; wit = frozenset(); acts = 0
    while acts < cap:
        o = owed(kind, items, wit, n, row, B)
        if not o: return items, acts, True
        items, wit = step(kind, items, wit, random.choice(o), row); acts += 1
    return items, acts, False
def verdict(vals): return 'Forced' if len(set(vals)) == 1 else 'Free'
res = {k: Counter() for k in ('K1', 'K2', 'K4')}
k4_formula = k4_wit_uniform = k4_all_uniform = 0; fifo_max = 0; starts = 0; k4_exhaustive = 0
for n in range(2, 6):
    for es in graphs(n):
        starts += 1; row, B, clos, reps = setup(n, es)
        start_count = Counter(row(1 << i) for i in range(n))
        pred = Counter(start_count)
        for a, b in itertools.combinations(sorted(clos), 2):
            if B(reps[a], reps[b]): pred[a ^ b] += 1
        for kind in ('K1', 'K2', 'K4'):
            runs = all_runs(kind, n, row, B)
            if kind == 'K4' and runs is not None: k4_exhaustive += 1
            if runs is None: runs = [rand_run(kind, n, row, B) for _ in range(300)]
            res[kind][('ends ' + verdict(r[2] for r in runs), 'acts ' + verdict(r[1] for r in runs),
                       'reach ' + verdict(frozenset(row(c) for c in r[0]) - {0} for r in runs),
                       'final counts ' + verdict(tuple(sorted(Counter(row(c) for c in r[0]).items())) for r in runs))] += 1
            if kind == 'K4':
                k4_formula += all(Counter(row(c) for c in r[0]) == pred for r in runs)
                wit = {m: pred[m] - start_count[m] for m in clos}
                comp = {}; k = 0
                for m in sorted(clos):
                    if m in comp: continue
                    comp[m] = k; stack = [m]
                    while stack:
                        x = stack.pop()
                        for y in clos:
                            if y not in comp and B(reps[x], reps[y]): comp[y] = k; stack.append(y)
                    k += 1
                k4_wit_uniform += all(len({wit[m] for m in clos if comp[m] == c}) == 1 for c in range(k))
                k4_all_uniform += len({pred[m] for m in clos}) == 1
        # K3: a fair execution (first owed, first performed) and the acts it needs to reach the closure
        items = [1 << i for i in range(n)]; wit = set(); queue = deque(); queued = set(); acts = 0
        while not clos <= {row(c) for c in items}:
            for a in owed('K3', items, wit, n, row, B):
                if a not in queued: queued.add(a); queue.append(a)
            a = queue.popleft(); wit.add(a); items.append(items[a[0]] ^ items[a[1]]); acts += 1
        fifo_max = max(fifo_max, acts)
print('starts up to 5 items: %d' % starts)
for kind in ('K1', 'K2', 'K4'):
    print('%s:' % kind)
    for key, v in sorted(res[kind].items(), key=lambda kv: -kv[1]): print('   %-80s %d starts' % (', '.join(key), v))
print('NOTE K1: with the fairness clause read as "no act stays owed for ever", K1 forces exactly one act')
print('NOTE K2: forced by definition: its owed acts and their outputs are fixed by the start')
print('NOTE K3: never stuck (after an act on (i, j) the pair (i, i + j) is owed; OBL-TIEBREAK l.45), so under the fairness clause no execution stops; a fair first-in-first-out execution reaches the whole closure within %d acts in every start' % fifo_max)
print('K4 (all orders generated in %d starts, 300 random runs in the rest): final counts equal "start count + number of positive meaning pairs of the closure that produce the meaning" in %d of %d starts' % (k4_exhaustive, k4_formula, starts))
print('K4 weights, counting only the items the acts add (witnesses): equal on every meaning of each piece of the closure in %d of %d starts' % (k4_wit_uniform, starts))
print('K4 weights, counting all items per meaning (S2, start items included): equal in %d of %d starts' % (k4_all_uniform, starts))
print('K4 final shares (all items; witnesses only) for named starts:')
for name, n, es in [("one qubit (F2's minimal pair)", 2, [(0, 1)]), ('triangle', 3, [(0, 1), (1, 2), (0, 2)]), ('path of 3', 3, [(0, 1), (1, 2)]),
                    ('star of 4', 4, [(0, 1), (0, 2), (0, 3)]), ('path of 4', 4, [(0, 1), (1, 2), (2, 3)]),
                    ('complete 4', 4, list(itertools.combinations(range(4), 2))), ('path of 5', 5, [(0, 1), (1, 2), (2, 3), (3, 4)])]:
    row, B, clos, reps = setup(n, es)
    sc = Counter(row(1 << i) for i in range(n)); wit = Counter()
    for a, b in itertools.combinations(sorted(clos), 2):
        if B(reps[a], reps[b]): wit[a ^ b] += 1
    tot_all = sum(sc[m] + wit[m] for m in clos); tot_w = sum(wit[m] for m in clos)
    sh_all = Counter(str(Fr(sc[m] + wit[m], tot_all)) for m in clos); sh_w = Counter(str(Fr(wit[m], tot_w)) for m in clos)
    print('   %-30s %2d meanings, %3d items at the end; all items %s; witnesses %s' % (name, len(clos), tot_all, dict(sh_all), dict(sh_w)))
ok = k4_formula == starts and k4_wit_uniform == starts and k4_all_uniform < starts
print(('PASS' if ok else 'FAIL') + ' K4 final counts follow the formula in every start; its witnesses are spread equally over each piece of the closure in every start, while counting all items gives equal shares only in some')
