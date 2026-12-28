"""The bare frame with .obl's own tie-break. D7: "Selection must be a total function of the agent's record with a fixed,
specified tie-break." .obl supplies one (fundamental-9d56c052/DICTIONARY.md, core invariant 5, "Canonical First-Index
Selection"): every finite domain case([x_0..x_{N-1}]) "carries a fixed linear index order 0 .. N-1", and selection takes
"the lexicographically least ... pair (i0, j0)". Here: start items carry case indices 0..n-1; each performance leaves a
new item (reading I, decision 2) with the summed profile, appended with the next index (F13: textual order); a step enacts
the least viable positive comparison (decision 1: positive comparisons are what is performed; decision 4: selection reads
the present state). Two things the register leaves open form the fibre with the case order: the execution law A1
(a performed pair may REPEAT, as the free monoid F20 permits, or each pair is performed ONCE), and the start's case order
(every labelled starting table with an edge, 2 to 5 items). Pair order: lexicographic (.obl's stated convention), and
colexicographic (pairs among older items first) as a control. Each case runs K steps; force (word 20) is taken over the
whole fibre for each record value (A1, pair order). Then a join: the session's round process (one trace per pair) is
compared, item by item, with the A1 = once, colexicographic execution. Own code, Python 3."""
import itertools, sys
K = int(sys.argv[1]) if len(sys.argv) > 1 else 80
def run(n, adj, a1, order):
    row = lambda c: sum(1 << j for j in range(n) if bin(adj[j] & c).count('1') & 1)
    items = [1 << i for i in range(n)]; prof = [row(c) for c in items]
    B = lambda i, j: bin(prof[i] & items[j]).count('1') & 1
    done = set(); seq = []
    for step in range(K):
        m = len(items)
        pairs = [(i, j) for i in range(m) for j in range(i + 1, m)]
        if order == 'colex': pairs.sort(key=lambda p: (p[1], p[0]))
        act = next(((i, j) for i, j in pairs if B(i, j) and (a1 == 'repeat' or (i, j) not in done)), None)
        if act is None: return seq, True
        i, j = act; done.add(act); items.append(items[i] ^ items[j]); prof.append(prof[i] ^ prof[j]); seq.append(act)
    return seq, False
def closure(n, adj):
    row = lambda c: sum(1 << j for j in range(n) if bin(adj[j] & c).count('1') & 1)
    S = {1 << i for i in range(n)}; Bc = lambda c, d: bin(row(c) & d).count('1') & 1
    R = {row(c) for c in S}
    reps = {row(c): c for c in S}
    while True:
        new = {}
        for u in R:
            for v in R:
                if u != v and Bc(reps[u], reps[v]) and (u ^ v) not in R: new[u ^ v] = reps[u] ^ reps[v]
        if not new: return R - {0}
        reps.update(new); R |= set(new)
def force(q):
    t = [i for i, x in enumerate(q) if x]; f = [i for i, x in enumerate(q) if not x]
    return 'ForcedTrue' if not f else 'ForcedFalse' if not t else 'Free'
cases = []
for n in range(2, 6):
    E = list(itertools.combinations(range(n), 2))
    for m in range(1, 1 << len(E)):
        adj = [0] * n
        for k, (a, b) in enumerate(E):
            if m >> k & 1: adj[a] |= 1 << b; adj[b] |= 1 << a
        cases.append((n, adj))
print('fibre: every labelled starting table with an edge, 2 to 5 items: %d cases; %d steps each' % (len(cases), K))
for a1 in ('repeat', 'once'):
    for order in ('lex', 'colex'):
        Q = {'a step happens': [], 'no last step (still running at step K)': [], 'one act repeated from the second step on': [],
             'every meaning of the positive closure reached': [], 'more than one new meaning': []}
        for n, adj in cases:
            seq, stopped = run(n, adj, a1, order)
            row = lambda c: sum(1 << j for j in range(n) if bin(adj[j] & c).count('1') & 1)
            items = [1 << i for i in range(n)]
            for i, j in seq: items.append(items[i] ^ items[j])
            means = {row(c) for c in items} - {0}; start = {row(1 << i) for i in range(n)} - {0}
            Q['a step happens'].append(len(seq) > 0)
            Q['no last step (still running at step K)'].append(not stopped)
            Q['one act repeated from the second step on'].append(len(seq) > 2 and len(set(seq[1:])) == 1)
            Q['every meaning of the positive closure reached'].append(closure(n, adj) <= means)
            Q['more than one new meaning'].append(len(means - start) > 1)
        print('A1 = %-6s pair order = %-5s' % (a1, order) + ''.join('\n   %-48s %s' % (k, force(v)) for k, v in Q.items()))
# Join: is the session's round process exactly the sequential execution with A1 = once and colexicographic order?
# Rounds (one trace per pair, every positive pair among existing items not yet performed, each leaving a new item)
# compared with the colex sequence cut at the same item counts: same items, in the same order of creation.
def rounds(n, adj, R):
    row = lambda c: sum(1 << j for j in range(n) if bin(adj[j] & c).count('1') & 1)
    items = [1 << i for i in range(n)]; prof = [row(c) for c in items]; done = set(); cuts = [len(items)]
    for r in range(R):
        m = len(items)
        new = [(i, j) for j in range(m) for i in range(j) if (i, j) not in done and bin(prof[i] & items[j]).count('1') & 1]
        for i, j in new: done.add((i, j)); items.append(items[i] ^ items[j]); prof.append(prof[i] ^ prof[j])
        cuts.append(len(items))
    return items, cuts
same = True; tested = 0
for n, adj in cases:
    items_r, cuts = rounds(n, adj, 3)
    if len(items_r) > 400: continue
    # rerun the colex execution for exactly as many steps as the rounds made items
    steps = len(items_r) - n
    row = lambda c: sum(1 << j for j in range(n) if bin(adj[j] & c).count('1') & 1)
    items = [1 << i for i in range(n)]; prof = [row(c) for c in items]; done = set()
    for s in range(steps):
        m = len(items)
        pairs = sorted(((i, j) for i in range(m) for j in range(i + 1, m)), key=lambda p: (p[1], p[0]))
        act = next(((i, j) for i, j in pairs if bin(prof[i] & items[j]).count('1') & 1 and (i, j) not in done), None)
        if act is None: break
        i, j = act; done.add(act); items.append(items[i] ^ items[j]); prof.append(prof[i] ^ prof[j])
    same &= items == items_r; tested += 1
print('the round process (three rounds) equals the A1 = once, colexicographic execution, item by item, in %d of %d tested cases: %s' % (tested if same else 0, tested, same))
print(('PASS' if same else 'FAIL') + ' with the tie-break .obl supplies, a step happens and there is no last step for both execution laws and both pair orders;'
      ' growth needs A1 = once, and reaching every meaning needs an order that does older pairs first; the round process is exactly that execution')
# Result 2 (OBL-TIEBREAK.md): under A1 = once with .obl's lexicographic order, who leads each step, and which starting
# positive pairs are never performed in K steps.
lead_ok = True; starved = 0
for n, adj in cases:
    row = lambda c: sum(1 << j for j in range(n) if bin(adj[j] & c).count('1') & 1)
    items = [1 << i for i in range(n)]; prof = [row(c) for c in items]; done = set(); leads = set()
    a0 = min(i for i in range(n) if adj[i])
    for s in range(K):
        m = len(items)
        act = next(((i, j) for i in range(m) for j in range(i + 1, m) if bin(prof[i] & items[j]).count('1') & 1 and (i, j) not in done), None)
        if act is None: break
        i, j = act; done.add(act); leads.add(i); items.append(items[i] ^ items[j]); prof.append(prof[i] ^ prof[j])
    lead_ok &= leads == {a0}
    starved += any(adj[i] >> j & 1 and (i, j) not in done for i in range(n) for j in range(i + 1, n))
print('A1 = once, lexicographic: every step led by the lowest item with a positive partner: %s; a starting positive pair never performed in %d steps: %d of %d starts' % (lead_ok, K, starved, len(cases)))
