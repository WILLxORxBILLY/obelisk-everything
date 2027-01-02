"""Curie's principle for the bare frame (Dec 29, open-questions/CURIE.md).
Claim tested: a rule that supplies nothing (a deterministic function of the record that commutes with every
isomorphism of records) keeps every symmetry of the start in every later record; a rule with a supplied order need not.
Starts: every comparison table up to 6 items with an edge, up to isomorphism (202). The symmetries of a start are the
permutations of its items that keep its comparisons; they act on derived items (sums of start items) linearly.
Rules that supply nothing (records are multisets of items, each item a sum of start items):
  R1 repeat rounds: every positive pair of present items adds an item u + v (4 rounds);
  R2 once per positive pair of present item classes (6 rounds);
  R3 all in-place turns at once: each item x becomes x + (sum of the present items positive with x) (6 rounds);
  R4 shared partner: every positive pair whose ends share a positive partner adds u + v (4 rounds);
  R5 nothing.
Rule with a supplied order:
  L  lexicographic order on items by creation, each pair once, one act per step (12 steps).
For each start and rule, after every step: is the record carried to itself by every symmetry of the start?
Own code, Python 3."""
import itertools
from collections import Counter
def graphs(n):
    E = list(itertools.combinations(range(n), 2)); seen = set(); perms = list(itertools.permutations(range(n)))
    for m in range(1, 1 << len(E)):
        es = [E[k] for k in range(len(E)) if m >> k & 1]
        key = min(tuple(sorted(tuple(sorted((p[a], p[b]))) for a, b in es)) for p in perms)
        if key not in seen: seen.add(key); yield es
def make(n, es):
    adj = [0] * n
    for a, b in es: adj[a] |= 1 << b; adj[b] |= 1 << a
    row = lambda c: sum(1 << j for j in range(n) if bin(adj[j] & c).count('1') & 1)
    B = lambda c, d: bin(row(c) & d).count('1') & 1
    return B
def act(g, c):
    return sum(1 << g[i] for i in range(len(g)) if c >> i & 1)
def invariant(state, auts):
    return all(Counter(act(g, c) for c in state.elements()) == state for g in auts)
def R1(state, B):
    items = list(state.items()); add = Counter()
    for (a, na), (b, nb) in itertools.combinations(items, 2):
        if B(a, b): add[a ^ b] += na * nb
    return state + add
def R2(state, B):
    items = [a for a in state]; add = Counter()
    for a, b in itertools.combinations(items, 2):
        if B(a, b): add[a ^ b] += 1
    return state + add
def R3(state, B):
    new = Counter()
    for x, nx in state.items():
        s = 0
        for a, na in state.items():
            if a != x and B(a, x) and na % 2: s ^= a
        new[x ^ s] += nx
    return new
def R4(state, B):
    items = list(state.items()); add = Counter(); keys = [a for a, _ in items]
    for (a, na), (b, nb) in itertools.combinations(items, 2):
        if B(a, b) and any(B(a, w) and B(b, w) for w in keys if w not in (a, b)): add[a ^ b] += na * nb
    return state + add
rules = {'R1 repeat rounds': (R1, 4), 'R2 once per item class pair': (R2, 6), 'R3 all in-place turns at once': (R3, 6),
         'R4 shared partner': (R4, 4), 'R5 nothing': (lambda s, B: s, 3)}
broken = {k: 0 for k in rules}; total = 0; symmetric = 0; lex_broken = 0
for n in range(2, 7):
    for es in graphs(n):
        total += 1; B = make(n, es); S = set(es)
        auts = [p for p in itertools.permutations(range(n)) if all(tuple(sorted((p[a], p[b]))) in S for a, b in es)]
        nontrivial = len(auts) > 1; symmetric += nontrivial
        start = Counter(1 << i for i in range(n))
        for name, (rule, T) in rules.items():
            state = start; ok = True
            for t in range(T):
                state = rule(state, B)
                if sum(state.values()) > 4000: break
                if not invariant(state, auts): ok = False; break
            broken[name] += not ok
        # supplied order
        items = [1 << i for i in range(n)]; done = set(); ok = True
        for t in range(12):
            m = len(items)
            pick = next(((i, j) for i in range(m) for j in range(i + 1, m) if B(items[i], items[j]) and (i, j) not in done), None)
            if pick is None: break
            done.add(pick); items.append(items[pick[0]] ^ items[pick[1]])
            if not invariant(Counter(items), auts): ok = False; break
        lex_broken += nontrivial and not ok
# how far symmetry alone forces equal weight: symmetry classes of the closure's meanings under the start's symmetries
def closure_meanings(n, es):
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
        if not new: return set(reps) - {0}
        reps.update(new)
transitive = 0
for n in range(2, 7):
    for es in graphs(n):
        S = set(es); M = closure_meanings(n, es)
        auts = [p for p in itertools.permutations(range(n)) if all(tuple(sorted((p[a], p[b]))) in S for a, b in es)]
        m0 = min(M)
        transitive += {act(g, m0) for g in auts} == M
print('starts up to 6 items: %d; with a nontrivial symmetry: %d' % (total, symmetric))
for name in rules: print('   %-32s records not carried to themselves by some symmetry of the start: %d starts' % (name, broken[name]))
print('   L  supplied lexicographic order   breaks a symmetry of the start in %d of the %d symmetric starts (with this labelling of items)' % (lex_broken, symmetric))
print('symmetry alone makes every meaning of the closure one class (so forces full equal weight) in %d of %d starts' % (transitive, total))
print('NOTE: the zeros above are the theorem for records that keep every item and its derivation, with acts that need no order; they test the code, and cannot fail otherwise. R1 stops early on large records (over 4000 items).')
print(('PASS' if all(v == 0 for v in broken.values()) and lex_broken > 0 and 0 < transitive < total else 'FAIL') +
      ' the five symmetric rules keep every start symmetry as the theorem says; the supplied lexicographic order breaks one in some starts; symmetry alone forces full equal weight in only a few starts')
