"""Single runs under a supplied order (Dec 28; corrected Dec 28 after audits M1, M2 and M5). Used by
open-questions/OBL-TIEBREAK.md. Nothing here is the register's selection or .obl's. Each ingredient is supplied:
- the law: produce on a positively comparing pair of present items. Each act leaves a new item with the summed
  profile, and the new item may act later (enlistment). The new item takes the next index (a convention);
- an obligation to act: while some act is admitted, one is performed;
- a selection: the least admitted pair in a fixed order. D7 asks any admitted selection for "a fixed, specified
  tie-break", a requirement "to be imposed when they are admitted". .obl's core invariant 5 fixes index orders for
  collision refutations, forcing splits, decoders, quotients and derive. Reading it as the act tie-break is a reading.
The fibre: the execution law A1 (REPEAT: a performed pair may be performed again; ONCE: each pair once), and the
start's case order (every labelled starting table with an edge, 2 to 5 items, 1,094 cases). Four pair orders:
lexicographic (the order .obl states for twin pairs), colexicographic (pairs among older items first), least index sum
(i + j, then i: fair, not older-pairs-first), and newest pairs first (largest j, then least i). Each case runs K steps,
and force (.obl word 20) is taken over the cases for each (A1, order). Also: who leads every step under ONCE with the
lexicographic order; the step at which ONCE with the least index sum first reaches the whole positive closure (up to
400 steps); and a join of the session's round process with the ONCE, colexicographic execution. Own code, Python 3."""
import itertools, sys, heapq
from collections import Counter
K = int(sys.argv[1]) if len(sys.argv) > 1 else 80
par = lambda v: bin(v).count('1') & 1
ORDERS = [('lexicographic', lambda i, j: (i, j)), ('colexicographic', lambda i, j: (j, i)),
          ('least index sum', lambda i, j: (i + j, i)), ('newest first', lambda i, j: (-j, i))]
KEY = dict(ORDERS)
def form(n, adj):
    R = [0] * (1 << n)
    for c in range(1, 1 << n):
        low = c & -c; R[c] = R[c ^ low] ^ adj[low.bit_length() - 1]
    return R
def closure(n, R):
    reps = {}
    for i in range(n): reps.setdefault(R[1 << i], 1 << i)
    while True:
        new = {}
        for p, c in reps.items():
            for q, d in reps.items():
                if par(R[c] & d) and (p ^ q) not in reps: new.setdefault(p ^ q, c ^ d)
        if not new: return set(reps) - {0}
        reps.update(new)
def run(n, R, a1, key, steps, clos=None):
    """the least admitted pair in the order, while one is admitted; returns the acts, the items, whether the run
    stopped, and, if clos is given, the step at which every meaning of clos is first present (the run ends there)"""
    items = [1 << i for i in range(n)]; heap = []
    for j in range(n):
        for i in range(j):
            if par(R[items[i]] & items[j]): heap.append((key(i, j), i, j))
    heapq.heapify(heap); seq = []; means = {R[c] for c in items}
    if clos is not None and clos <= means: return seq, items, False, 0
    first = None
    for step in range(steps):
        if not heap: return seq, items, True, first
        _, i, j = heap[0] if a1 == 'REPEAT' else heapq.heappop(heap)
        t = len(items); items.append(items[i] ^ items[j]); seq.append((i, j))
        for k in range(t):
            if par(R[items[k]] & items[t]): heapq.heappush(heap, (key(k, t), k, t))
        if first is None and clos is not None:
            means.add(R[items[t]])
            if clos <= means:
                first = step + 1; break
    return seq, items, False, first
def force(answers):
    return 'Free' if True in answers and False in answers else 'ForcedTrue' if True in answers else 'ForcedFalse'
cases = []
for n in range(2, 6):
    E = list(itertools.combinations(range(n), 2))
    for m in range(1, 1 << len(E)):
        adj = [0] * n
        for k, (a, b) in enumerate(E):
            if m >> k & 1: adj[a] |= 1 << b; adj[b] |= 1 << a
        cases.append((n, adj))
N = len(cases)
print('fibre: every labelled starting table with an edge, 2 to 5 items: %d cases; %d steps each' % (N, K))
Q = ['no last step (still running at step K)', 'one act repeated from the second step on',
     'every meaning of the positive closure reached by step K', 'more than one new meaning by step K']
verdicts = {}; grow = {}; lexmiss = 0; nonew = 0; reach_lex = {}
for a1 in ('REPEAT', 'ONCE'):
    for oname, key in ORDERS:
        ans = {q: [] for q in Q}; g = 0
        for n, adj in cases:
            R = form(n, adj); clos = closure(n, R)
            seq, items, stopped, _ = run(n, R, a1, key, K)
            means = {R[c] for c in items} - {0}; start = {R[1 << i] for i in range(n)} - {0}
            newm = len(means - start) > 1
            ans[Q[0]].append(not stopped); ans[Q[1]].append(len(seq) > 2 and len(set(seq[1:])) == 1)
            ans[Q[2]].append(clos <= means); ans[Q[3]].append(newm); g += newm
            if a1 == 'ONCE' and oname == 'lexicographic':
                lexmiss += len(clos - start) >= 2 and len(means - start) <= 1; nonew += len(clos - start) == 0
                reach_lex[(n, tuple(adj))] = clos <= means
        verdicts[(a1, oname)] = {q: force(v) for q, v in ans.items()}; grow[(a1, oname)] = g
        print('A1 = %-6s pair order = %-15s' % (a1, oname) + ''.join('\n   %-56s %s' % (q, v) for q, v in verdicts[(a1, oname)].items())
              + '\n   %-56s %d of %d' % ('starts with more than one new meaning by step K', g, N))
print('starts whose positive closure has no new meaning: %d' % nonew)
print('ONCE, lexicographic: starts whose closure has two or more new meanings but the run makes at most one by step K: %d' % lexmiss)
# The same verdict per unlabelled table: does reaching the closure (ONCE, lexicographic) depend on the case order?
def canon(n, adj):
    return min(tuple(sorted((min(p[a], p[b]), max(p[a], p[b])) for a in range(n) for b in range(a + 1, n) if adj[a] >> b & 1))
               for p in itertools.permutations(range(n)))
by_table = {}
for (n, adj), v in reach_lex.items(): by_table.setdefault((n, canon(n, list(adj))), set()).add(v)
dep = sum(len(v) == 2 for v in by_table.values())
print('ONCE, lexicographic, reaching the closure by step K: unlabelled tables %d; always %d; never %d; depends on the case order %d'
      % (len(by_table), sum(v == {True} for v in by_table.values()), sum(v == {False} for v in by_table.values()), dep))
# ONCE with the least index sum (fair, by the proof in OBL-TIEBREAK.md): when does it first reach the whole positive
# closure, and do its acts differ from those of the colexicographic order?
firsts = []; differs = 0
for n, adj in cases:
    R = form(n, adj); firsts.append(run(n, R, 'ONCE', KEY['least index sum'], 400, closure(n, R))[3])
    differs += run(n, R, 'ONCE', KEY['least index sum'], K)[0] != run(n, R, 'ONCE', KEY['colexicographic'], K)[0]
reached = [f for f in firsts if f is not None]
print('ONCE, least index sum: whole positive closure reached in %d of %d starts within 400 steps; latest first step %d;'
      ' starts needing more than K = %d steps: %d; its acts differ from the colexicographic order\'s within K steps in %d starts'
      % (len(reached), N, max(reached), K, sum(f > K for f in reached), differs))
# Result 2: under ONCE with the lexicographic order, who leads each step, and which starting positive pairs are performed
lead_ok = True; starved = 0; closed_form = 0; same_starts = True
for n, adj in cases:
    R = form(n, adj); seq, items, stopped, _ = run(n, R, 'ONCE', KEY['lexicographic'], K)
    a0 = min(i for i in range(n) if adj[i])
    lead_ok &= {i for i, j in seq} == {a0}
    st = any(adj[i] >> j & 1 and (i, j) not in seq for i in range(n) for j in range(i + 1, n))
    cf = any(adj[i] >> j & 1 for i in range(n) for j in range(i + 1, n) if a0 not in (i, j))
    starved += st; closed_form += cf; same_starts &= st == cf
print('ONCE, lexicographic: every step led by the lowest item a0 with a positive partner: %s; a starting positive pair not performed'
      ' in %d steps: %d of %d starts; starts with an edge not touching a0: %d; the same starts: %s' % (lead_ok, K, starved, N, closed_form, same_starts))
# Join: the session's round process (each round performs every positive pair among the items present at its start that
# has not been performed, each leaving a new item that acts from the next round on), three rounds, against the ONCE,
# colexicographic execution cut at the same item counts. Inside a round the process has no order; three are tried.
INROUND = [('colexicographic', lambda m: [(i, j) for j in range(m) for i in range(j)]),
           ('lexicographic', lambda m: [(i, j) for i in range(m) for j in range(i + 1, m)]),
           ('reverse colexicographic', lambda m: [(i, j) for j in reversed(range(m)) for i in reversed(range(j))])]
def rounds(n, R, pairs_of, r_count):
    items = [1 << i for i in range(n)]; done = set(); cuts = [n]
    for r in range(r_count):
        new = [(i, j) for i, j in pairs_of(len(items)) if (i, j) not in done and par(R[items[i]] & items[j])]
        for i, j in new: done.add((i, j)); items.append(items[i] ^ items[j])
        cuts.append(len(items))
    return items, cuts
tested = 0; skipped = 0; multiset_ok = {o: 0 for o, _ in INROUND}; item_ok = {o: 0 for o, _ in INROUND}
for n, adj in cases:
    R = form(n, adj)
    base, cuts = rounds(n, R, INROUND[0][1], 3)
    if len(base) > 400: skipped += 1; continue
    tested += 1
    seq, ex, stopped, _ = run(n, R, 'ONCE', KEY['colexicographic'], len(base) - n)
    for oname, pairs_of in INROUND:
        items, c = rounds(n, R, pairs_of, 3)
        multiset_ok[oname] += c == cuts and all(Counter(items[c[r]:c[r + 1]]) == Counter(ex[c[r]:c[r + 1]]) for r in range(3))
        item_ok[oname] += items == ex
print('round process (three rounds) against the ONCE, colexicographic execution: %d starts tested, %d skipped (more than 400 items)' % (tested, skipped))
for oname, _ in INROUND:
    print('   order inside a round %-24s same items per round as multisets: %d of %d; item by item: %d of %d'
          % (oname + ':', multiset_ok[oname], tested, item_ok[oname], tested))
ok_nolast = all(v[Q[0]] == 'ForcedTrue' for v in verdicts.values())
ok_sum = len(reached) == N and differs > 0
ok_grow = grow[('REPEAT', 'newest first')] > 0
ok_lead = lead_ok and same_starts
ok_join = tested > 0 and all(v == tested for v in multiset_ok.values()) and item_ok['colexicographic'] == tested
print(('PASS' if ok_nolast and ok_sum and ok_grow and ok_lead and ok_join else 'FAIL') +
      ' with a supplied order, an obligation to act and derived items acting, no run stopped within %d steps, under REPEAT and'
      ' ONCE and all four orders; ONCE with the least index sum, whose acts differ from the colexicographic order\'s in %d'
      ' starts, reaches every meaning of the positive closure in all %d starts, by step %d at the latest; REPEAT with newest'
      ' pairs first makes more than one new meaning in %d starts; under ONCE with the lexicographic order one item leads every step, and a starting positive pair'
      ' goes unperformed in exactly the %d starts with an edge not touching that item; the round process equals the ONCE,'
      ' colexicographic execution as multisets of items per round for three orders inside a round, and item by item when'
      ' each round takes its pairs in colexicographic order (%d starts tested, %d skipped as over 400 items)'
      % (K, differs, N, max(reached), grow[('REPEAT', 'newest first')], closed_form, tested, skipped))
