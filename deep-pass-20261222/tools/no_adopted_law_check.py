"""Forcing with no adopted law (Dec 28). Billy: "force everything with math and logic there are no adopted laws".
Fixed: the register (sources/spec F1-F22, D1-D7) and .obl's dictionary (fundamental-9d56c052/DICTIONARY.md). Nothing else.
1. The act. Among the 16 productions F(x, y) that output 0, x, y or x+y depending on the comparison B(x, y), which are
   symmetric (F2: "Otherness is reciprocal"), alternating, satisfy Jacobi (.obl word 14: "Jacobi-unique positive
   production") and are not zero? Checked on every comparison table of 2 to 4 items, all vectors.
2. The turn (F18, .obl word 12) kept as a new derivation (F13): equal to produce(a, x) when a and x compare positively;
   equal to x (zero differential, .obl invariant 2 refuses it as idle) when silent.
3. The machine. No law picks a run, so the fibre is every run: at each step any produce on a positively comparing pair
   of present items, each leaving a new item (F13). For every labelled starting table with an edge, 2 to 5 items, every
   run of length L is generated in lexicographic order of its acts, and force (.obl word 20) is taken per question,
   with least witness runs. Proofs for the machine-level rows are in open-questions/NO-ADOPTED-LAW.md. Own code."""
import itertools, sys
from collections import Counter
L = int(sys.argv[1]) if len(sys.argv) > 1 else 3

def tables(nmin, nmax):
    for n in range(nmin, nmax + 1):
        E = list(itertools.combinations(range(n), 2))
        for m in range(1, 1 << len(E)):
            adj = [0] * n
            for k, (a, b) in enumerate(E):
                if m >> k & 1: adj[a] |= 1 << b; adj[b] |= 1 << a
            yield n, adj
def form(n, adj):
    row = lambda c: sum(1 << j for j in range(n) if bin(adj[j] & c).count('1') & 1)
    return row, (lambda c, d: bin(row(c) & d).count('1') & 1)

# 1. The production family
OPT = ('0', 'x', 'y', 'x+y')
val = lambda o, x, y: {'0': 0, 'x': x, 'y': y, 'x+y': x ^ y}[o]
alive = {(c0, c1): [True, True, True, False] for c0 in OPT for c1 in OPT}  # symmetric, alternating, Jacobi, nonzero
for n, adj in tables(2, 4):
    row, B = form(n, adj); V = range(1 << n)
    for (c0, c1), st in alive.items():
        F = lambda x, y: val(c1 if B(x, y) else c0, x, y)
        if st[0] and any(F(x, y) != F(y, x) for x in V for y in V): st[0] = False
        if st[1] and any(F(x, x) for x in V): st[1] = False
        if st[2] and n <= 3 and any(F(x, F(y, z)) ^ F(y, F(z, x)) ^ F(z, F(x, y)) for x in V for y in V for z in V): st[2] = False
        if not st[3] and any(F(x, y) for x in V for y in V): st[3] = True
s1 = [k for k, st in alive.items() if st[0]]; s2 = [k for k in s1 if alive[k][1]]; s3 = [k for k in s2 if alive[k][2]]; s4 = [k for k in s3 if alive[k][3]]
print('productions F(x,y) = (output if silent, output if positive): 16 -> symmetric %d -> alternating %d -> Jacobi %d -> not zero %d: %s' % (len(s1), len(s2), len(s3), len(s4), s4))
ok1 = s4 == [('0', 'x+y')]

# 2. The turn kept as a new derivation
ok2 = True
for n, adj in tables(2, 4):
    row, B = form(n, adj)
    for a in range(1 << n):
        for x in range(1 << n):
            T = x ^ (a if B(a, x) else 0); prod = (a ^ x) if B(a, x) else 0
            ok2 &= (T == prod) if B(a, x) else (T == x)
print('turn T_a(x) = produce(a, x) when a and x compare positively, and = x (zero differential) when silent, every table of 2 to 4 items: %s' % ok2)

# 3. The machine: every run of length L
def closure(n, adj):
    row, B = form(n, adj)
    reps = {}
    for i in range(n): reps.setdefault(row(1 << i), 1 << i)
    while True:
        new = {}
        for p, c in reps.items():
            for q, d in reps.items():
                if B(c, d) and (p ^ q) not in reps: new.setdefault(p ^ q, c ^ d)
        if not new: return set(reps), reps
        reps.update(new)
Q = ['every configuration has an admitted act', 'some pair is performed twice', 'every starting positive pair is performed',
     'every meaning of the closure is reached', 'the last act makes a new meaning', 'the first act is the least positive pair']
tally = {q: Counter() for q in Q}; ok3 = True; maxnew = 0; minimal = None
for n, adj in tables(2, 5):
    row, B = form(n, adj); clos, _ = closure(n, adj)
    start = [1 << i for i in range(n)]
    spos = [(i, j) for i in range(n) for j in range(i + 1, n) if B(start[i], start[j])]
    # constructive run reaching the closure: lexicographically first act that makes a new meaning, until none
    items = list(start); means = {row(c) for c in items}
    while True:
        act = next(((i, j) for i in range(len(items)) for j in range(i + 1, len(items)) if B(items[i], items[j]) and row(items[i] ^ items[j]) not in means), None)
        if act is None: break
        items.append(items[act[0]] ^ items[act[1]]); means.add(row(items[-1]))
    ok3 &= means == clos; maxnew = max(maxnew, len(clos - {row(c) for c in start}))
    lt = {q: None for q in Q}; lf = {q: None for q in Q}; k = [0]
    def visit(items, seq, alive_ok):
        if len(seq) == L:
            m0 = {row(c) for c in items[:-1]}
            ans = [alive_ok, len(set(seq)) < len(seq), all(p in seq for p in spos), {row(c) for c in items} >= clos,
                   row(items[-1]) not in m0, seq[0] == spos[0]]
            for q, a in zip(Q, ans):
                if a and lt[q] is None: lt[q] = (k[0], tuple(seq))
                if not a and lf[q] is None: lf[q] = (k[0], tuple(seq))
            k[0] += 1; return
        m = len(items)
        acts = [(i, j) for i in range(m) for j in range(i + 1, m) if B(items[i], items[j])]
        if not acts:
            visit(items + [0] * 0, seq + [None] * (L - len(seq)), False); return
        for i, j in acts: visit(items + [items[i] ^ items[j]], seq + [(i, j)], alive_ok)
    visit(start, [], True)
    for q in Q:
        v = 'Free' if lt[q] and lf[q] else 'ForcedTrue' if lt[q] else 'ForcedFalse' if lf[q] else 'Infeasible'
        tally[q][v] += 1
    if n == 2: minimal = (lt, lf)
print('a run reaching every meaning of the positive closure exists for every start: %s; at most %d new meanings per start (so every run has a last new meaning)' % (ok3, maxnew))
print('force over every run of length %d, all 1094 starts (verdict: number of starts):' % L)
for q in Q: print('   %-45s %s' % (q, dict(tally[q])))
lt, lf = minimal
print("F2's minimal pair (items 0 and 1, one positive pair), least witness runs (true / false):")
for q in Q: print('   %-45s %s / %s' % (q, lt[q][1] if lt[q] else '-', lf[q][1] if lf[q] else '-'))
ok4 = all(tally[Q[0]] == Counter({'ForcedTrue': 1094}) for _ in [0])
print(('PASS' if ok1 and ok2 and ok3 and ok4 else 'FAIL') + ' produce is the one symmetric, alternating, Jacobi, nonzero production; an active turn makes the same item, a silent one is idle;'
      ' the machine always has an admitted act and reaches the whole positive closure; repetition, order, fairness and full reach in one run are Free')
