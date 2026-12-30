"""The Dec 18 six steps run as an executor: what holds after audit N5 (Dec 29; rewritten Dec 30,
open-questions/ALGORITHM-AS-EXECUTOR.md). Version 1's framing is withdrawn; this checks only the facts that hold, with
every ingredient named: the owed set is the positive comparisons between present meanings (M) or present items (I),
each owed once; an owed pair is taken as "a collision" (a reading); recording it performs `produce` on the pair
(reading W and the act form); new items may act (enlistment) and take the next index (a convention); the start is
finite. Orders of owed pairs: lexicographic (least first index, then second), colexicographic (least second index,
then first) and least index sum. Every start up to 6 items with an edge, up to isomorphism. Checked: M, lexicographic,
ends after as many acts as the closure has positive meaning pairs, with final counts "start count plus the number of
positive meaning pairs that produce the meaning" (that these are the same in every order is proved in CONTRACTS.md,
K4); I, lexicographic: every step is led by the first actor a and the pair (j, a + j), owed after the first act
(a, j), is never performed within 300 acts; I, colexicographic and least index sum: that pair, and every positive
pair of start items, are performed. Own code, Python 3."""
import itertools
from collections import Counter
def graphs(n):
    E = list(itertools.combinations(range(n), 2)); seen = set(); perms = list(itertools.permutations(range(n)))
    for m in range(1, 1 << len(E)):
        es = [E[k] for k in range(len(E)) if m >> k & 1]
        key = min(tuple(sorted(tuple(sorted((p[a], p[b]))) for a, b in es)) for p in perms)
        if key not in seen: seen.add(key); yield es
def first_owed(order, items, wit, B):
    m = len(items)
    if order == 'lex':
        gen = ((i, j) for i in range(m) for j in range(i + 1, m))
    elif order == 'colex':
        gen = ((i, j) for j in range(1, m) for i in range(j))
    else:
        gen = ((i, s - i) for s in range(1, 2 * m - 2) for i in range(max(0, s - m + 1), (s + 1) // 2) if i < s - i)
    return next((a for a in gen if (a not in wit) and B(items[a[0]], items[a[1]])), None)
total = 0; m_end = m_acts = m_counts = 0; i_led = i_starved = 0; other = {'colex': [0, 0, 0], 'isum': [0, 0, 0]}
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
        # M, lexicographic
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
        # I, three orders
        start_pos = {(i, j) for i in range(n) for j in range(i + 1, n) if B(1 << i, 1 << j)}
        for order in ('lex', 'colex', 'isum'):
            items = [1 << i for i in range(n)]; wit = set(); first = None; leaders = set(); done_at = None
            for t in range(300):
                o = first_owed(order, items, wit, B)
                if first is None: first = o; tidx = len(items)
                wit.add(o); leaders.add(o[0]); items.append(items[o[0]] ^ items[o[1]])
                target = (min(first[1], tidx), max(first[1], tidx))
                if order != 'lex' and target in wit and start_pos <= wit: done_at = t + 1; break
            if order == 'lex':
                a, j = first
                i_led += leaders == {a}
                i_starved += B(items[j], items[tidx]) and (min(j, tidx), max(j, tidx)) not in wit
            else:
                other[order][0] += target in wit; other[order][1] += start_pos <= wit
                if done_at: other[order][2] = max(other[order][2], done_at)
print('starts up to 6 items: %d' % total)
print('M (meaning pairs), lexicographic: ends in %d; acts equal the number of positive meaning pairs of the closure in %d; final counts follow the formula in %d' % (m_end, m_acts, m_counts))
print('I (item pairs), lexicographic, 300 acts: every step led by the first actor in %d; the pair (j, a + j) owed after the first act is never performed in %d' % (i_led, i_starved))
for order, name in (('colex', 'colexicographic'), ('isum', 'least index sum')):
    print('I, %s: the pair (j, a + j) performed in %d; every positive pair of start items performed in %d; both by act %d at the latest' % (name, other[order][0], other[order][1], other[order][2]))
ok = (m_end == m_acts == m_counts == total and i_led == i_starved == total and
      all(other[o][0] == other[o][1] == total for o in other))
print(('PASS' if ok else 'FAIL') + ' run lexicographically, the meaning version ends with counts equal to the formula and the item version starves a pair it owes, in every start; the colexicographic and least-index-sum orders perform that pair')
