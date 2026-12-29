"""Contracts as obligations, and what each forces (Dec 29, open-questions/CONTRACTS.md).
A contract says which acts are owed by the present record. An execution satisfies it if it performs only owed acts,
one at a time, and every act that stays owed is eventually performed. Acts are `produce` on two items (adds u + v; a
named ingredient); derived items may act (a named ingredient: enlistment); the record keeps items, their derivations
and which pairs were witnessed.
  K1 existential witness (F2 read as an obligation): positive pairs of start items are owed until one is witnessed;
  K2 each distinction between start items, once;
  K3 each distinction between present items, once;
  K4 each distinction between present meanings, once (one act on any two items with those meanings witnesses it).
For each contract and each start (every comparison table up to 5 items with an edge, up to isomorphism), every
execution is generated where feasible (otherwise 300 random ones, each owed act chosen uniformly), and force (.obl
word 20) is taken over the executions for: does it end; how many acts; which meanings are reached; final counts per
meaning. Own code, Python 3."""
import itertools, random
from collections import Counter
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
    return row, B, set(reps) - {0}
def owed(kind, items, wit, n, row, B):
    m = len(items)
    if kind == 'K1':
        if wit: return []
        return [(i, j) for i in range(n) for j in range(i + 1, n) if B(items[i], items[j])]
    if kind == 'K2':
        return [(i, j) for i in range(n) for j in range(i + 1, n) if B(items[i], items[j]) and (i, j) not in wit]
    if kind == 'K3':
        return [(i, j) for i in range(m) for j in range(i + 1, m) if B(items[i], items[j]) and (i, j) not in wit]
    if kind == 'K4':
        out = []; seen = set()
        for i in range(m):
            for j in range(i + 1, m):
                if B(items[i], items[j]):
                    key = tuple(sorted((row(items[i]), row(items[j]))))
                    if key not in wit and key not in seen: seen.add(key); out.append((i, j))
        return out
def step(kind, items, wit, act, row):
    i, j = act; items = items + [items[i] ^ items[j]]
    key = tuple(sorted((row(items[i]), row(items[j])))) if kind == 'K4' else act
    return items, wit | {key}
def run(kind, n, row, B, pick, cap):
    items = [1 << i for i in range(n)]; wit = frozenset(); acts = 0
    while acts < cap:
        o = owed(kind, items, wit, n, row, B)
        if not o: return items, acts, True
        items, wit = step(kind, items, wit, pick(o), row); acts += 1
    return items, acts, False
def all_runs(kind, n, row, B, cap, limit=5000):
    out = []
    def rec(items, wit, acts):
        if len(out) > limit: return
        o = owed(kind, items, wit, n, row, B)
        if not o or acts == cap: out.append((items, acts, not o)); return
        for a in o:
            it2, w2 = step(kind, items, wit, a, row); rec(it2, w2, acts + 1)
    rec([1 << i for i in range(n)], frozenset(), 0)
    return out if len(out) <= limit else None
def verdict(values):
    s = set(values)
    return 'Forced' if len(s) == 1 else 'Free'
results = {k: Counter() for k in ('K1', 'K2', 'K3', 'K4')}
k4_formula = 0; k4_total = 0; k3_never_ends = 0; k3_reach = 0; k3_total = 0; starts = 0
for n in range(2, 6):
    for es in graphs(n):
        starts += 1; row, B, clos = setup(n, es)
        start_means = Counter(row(1 << i) for i in range(n))
        for kind in ('K1', 'K2', 'K4'):
            runs = all_runs(kind, n, row, B, cap=200)
            if runs is None:
                runs = [run(kind, n, row, B, random.choice, 200) for _ in range(300)]
            ends = verdict(r[2] for r in runs); nacts = verdict(r[1] for r in runs)
            reach = verdict(frozenset(row(c) for c in r[0]) - {0} for r in runs)
            counts = verdict(tuple(sorted(Counter(row(c) for c in r[0]).items())) for r in runs)
            results[kind][('ends ' + ends, 'acts ' + nacts, 'reach ' + reach, 'final counts ' + counts)] += 1
            if kind == 'K4':
                k4_total += 1
                pos = [(a, b) for a, b in itertools.combinations(sorted(clos), 2)]
                rep = {}
                for c in range(1, 1 << n): rep.setdefault(row(c), c)
                pred = Counter(start_means)
                for a, b in pos:
                    if B(rep[a], rep[b]): pred[a ^ b] += 1
                k4_formula += all(Counter(row(c) for c in r[0]) == pred for r in runs)
        # K3: never ends (it cannot), and random fair runs reach the closure
        k3_total += 1; ok_end = True; ok_reach = True
        for _ in range(30):
            items, acts, ended = run('K3', n, row, B, random.choice, 60)
            ok_end &= not ended
            ok_reach &= clos <= {row(c) for c in items}
        k3_never_ends += ok_end; k3_reach += ok_reach
print('starts up to 5 items: %d' % starts)
for kind in ('K1', 'K2', 'K4'):
    print('%s:' % kind)
    for key, v in sorted(results[kind].items(), key=lambda kv: -kv[1]): print('   %-80s %d starts' % (', '.join(key), v))
print('K4 final counts equal "start count + number of positive meaning pairs of the closure that produce the meaning" in %d of %d starts' % (k4_formula, k4_total))
print('K3: no run of 60 acts ended in %d of %d starts (30 random runs each); every run reached the whole closure within 60 acts in %d of %d starts' % (k3_never_ends, k3_total, k3_reach, k3_total))
ok = (results['K2'] and all(k[0] == 'ends Forced' and k[3] == 'final counts Forced' for k in results['K2']) and
      all(k[0] == 'ends Forced' and k[2] == 'reach Forced' and k[3] == 'final counts Forced' for k in results['K4']) and
      k4_formula == k4_total and k3_never_ends == k3_total)
print(('PASS' if ok else 'FAIL') + ' K2 and K4 always end with forced final counts, K4 reaches the whole closure and its final counts follow the formula; K3 never ends')
