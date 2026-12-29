"""The record's six-step algorithm as the executor of a contract (Dec 29, open-questions/ALGORITHM-AS-EXECUTOR.md).
The record's steps (7-background/20261222-observatory-context-NOT-AUTHORITATIVE/Grand150/src/28): find two
possibilities that collide; determine whether they disagree on something required; derive the least additional
distinction that separates them; repeat after composition. Here the requirement is "every distinction among present
meanings is recorded" (M) or "every distinction among present items is recorded" (I). A required distinction not yet
recorded is taken as a collision; the least one is taken first (.obl core invariant 5: "Every collision refutation
selects the lexicographically least twin pair"); recording it performs `produce` on the pair and keeps the witness
(named ingredients: the act form and enlistment). Every start up to 6 items with an edge, up to isomorphism.
Checked: M ends, after as many acts as the closure has positive meaning pairs, with final counts "start count plus the
number of positive meaning pairs that produce the meaning"; under I the pair (j, a+j) made owed by the first act (a, j)
is never performed (every step is led by item a), within 300 acts. Own code, Python 3."""
import itertools
from collections import Counter
def graphs(n):
    E = list(itertools.combinations(range(n), 2)); seen = set(); perms = list(itertools.permutations(range(n)))
    for m in range(1, 1 << len(E)):
        es = [E[k] for k in range(len(E)) if m >> k & 1]
        key = min(tuple(sorted(tuple(sorted((p[a], p[b]))) for a, b in es)) for p in perms)
        if key not in seen: seen.add(key); yield es
total = 0; m_end = 0; m_acts = 0; m_counts = 0; i_starved = 0; i_led = 0
for n in range(2, 7):
    for es in graphs(n):
        total += 1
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
        clos = sorted(set(reps) - {0})
        pos_pairs = [(a, b) for a, b in itertools.combinations(clos, 2) if B(reps[a], reps[b])]
        pred = Counter(row(1 << i) for i in range(n))
        for a, b in pos_pairs: pred[a ^ b] += 1
        # M, least first
        items = [1 << i for i in range(n)]; mw = set(); acts = 0; ended = False
        while acts <= 10 * len(pos_pairs) + 10:
            m = len(items); act = None
            for i in range(m):
                for j in range(i + 1, m):
                    if B(items[i], items[j]):
                        key = tuple(sorted((row(items[i]), row(items[j]))))
                        if key not in mw: act = (i, j, key); break
                if act: break
            if act is None: ended = True; break
            mw.add(act[2]); items.append(items[act[0]] ^ items[act[1]]); acts += 1
        m_end += ended; m_acts += ended and acts == len(pos_pairs)
        m_counts += ended and Counter(row(c) for c in items) == pred
        # I, least first
        items = [1 << i for i in range(n)]; wit = set(); first = None; leaders = set()
        for t in range(300):
            m = len(items)
            o = next(((i, j) for i in range(m) for j in range(i + 1, m) if B(items[i], items[j]) and (i, j) not in wit), None)
            if o is None: break
            if first is None: first = o; tidx = m
            wit.add(o); leaders.add(o[0]); items.append(items[o[0]] ^ items[o[1]])
        a, j = first
        starved = B(items[j], items[tidx]) and (min(j, tidx), max(j, tidx)) not in wit
        i_starved += starved; i_led += leaders == {a}
print('starts up to 6 items: %d' % total)
print('M (meaning distinctions), least first: ends in %d; acts equal the number of positive meaning pairs of the closure in %d; final counts follow the formula in %d' % (m_end, m_acts, m_counts))
print('I (item distinctions), least first, 300 acts: every step led by the first actor in %d; the pair (j, a + j) owed after the first act is never performed in %d' % (i_led, i_starved))
print(('PASS' if m_end == m_acts == m_counts == total and i_starved == total and i_led == total else 'FAIL') +
      ' run least first, the meaning version always ends with forced counts; the item version starves a pair it owes, in every start')
