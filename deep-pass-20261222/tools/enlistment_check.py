"""Enlistment: may a derived item act, and what does the anonymous law do (Dec 28, open-questions/ENLISTMENT.md).
(a) Admission rules for an unordered pair of occurrences that read the comparison bit and the origin of each end
    (both original, one derived, both derived): 2 x 3 inputs, 64 rules. Conditions from the collection's Permission
    theorem (3-studies/otherness/A-Theorem-01a267c5/A-Theorem.md, l.316): anonymous (here: the same value whatever the
    origins, as the implementation edition's pair-locality theorem puts it, "the same function of the internal
    comparison table"), a positive prerequisite (silent pairs never admitted), and one grant (some positive pair of
    original items admitted). Question: is a positive pair with a derived end admitted?
(b) Is "each pair once" a function of the present profiles? Every run of up to 3 acts (each pair at most once) from
    every labelled starting table with an edge, 2 to 4 items; configurations are grouped by the multiset of present
    profiles; the menu is the multiset of meaning pairs still to perform. Same for "every positive pair, repeats
    allowed".
(c) The anonymous law with no tie-break: every positive pair of present items, every round, repeats included
    ("repeat rounds"; produce acts commute, so a round is order-free). Shares per meaning over rounds, and the late
    per-round contraction against the spectral ratio max|mu|/m (m positive pairs per meaning; as in
    contraction_ratio_check.py). Own code, Python 3 (numpy for eigenvalues)."""
import itertools
import numpy as np
def form(n, adj):
    row = lambda c: sum(1 << j for j in range(n) if bin(adj[j] & c).count('1') & 1)
    return row, (lambda c, d: bin(row(c) & d).count('1') & 1)
def tables(nmin, nmax):
    for n in range(nmin, nmax + 1):
        E = list(itertools.combinations(range(n), 2))
        for m in range(1, 1 << len(E)):
            adj = [0] * n
            for k, (a, b) in enumerate(E):
                if m >> k & 1: adj[a] |= 1 << b; adj[b] |= 1 << a
            yield n, adj
# (a)
inputs = [(c, o) for c in (0, 1) for o in ('oo', 'od', 'dd')]
rules = [dict(zip(inputs, bits)) for bits in itertools.product((0, 1), repeat=6)]
cond = lambda P: all(P[(0, o)] == 0 for o in ('oo', 'od', 'dd')) and P[(1, 'oo')] == 1
anon = lambda P: all(P[(c, 'oo')] == P[(c, 'od')] == P[(c, 'dd')] for c in (0, 1))
A = [P for P in rules if cond(P) and anon(P)]; N = [P for P in rules if cond(P)]
childA = {P[(1, 'od')] for P in A}; childN = {P[(1, 'od')] for P in N}
print('NOTE (a), by definition, not a test: of the 64 rules, %d have the positive prerequisite and a grant; the %d among them that reads no origin admits a positive pair with a derived end;'
      ' of the %d, %d admit it and %d refuse it, and all agree on every pair of original items. The general result is the Palomar internal admission theorem'
      ' (7-background/20261222-observatory-context-NOT-AUTHORITATIVE/Grand150/src/17 l.14275; reports/S-sessions-018.md, claims 042 to 046)'
      % (len(N), len(A), len(N), sum(P[(1, 'od')] for P in N), sum(1 - P[(1, 'od')] for P in N)))
# (b)
viol = 0; viol_starts = 0; starts = 0; rep_viol = 0; example = None
for n, adj in tables(2, 4):
    row, B = form(n, adj); starts += 1; groups = {}; rgroups = {}
    def mp(x, y):
        a, b = row(x), row(y)
        return (a, b) if a <= b else (b, a)
    def visit(items, done, depth, hist):
        global example
        key = tuple(sorted(row(c) for c in items)); m = len(items)
        once = tuple(sorted(mp(items[i], items[j]) for i in range(m) for j in range(i + 1, m) if B(items[i], items[j]) and (i, j) not in done))
        rep = tuple(sorted(mp(items[i], items[j]) for i in range(m) for j in range(i + 1, m) if B(items[i], items[j])))
        groups.setdefault(key, {}).setdefault(once, hist)
        rgroups.setdefault(key, set()).add(rep)
        if depth == 3: return
        for i in range(m):
            for j in range(i + 1, m):
                if B(items[i], items[j]) and (i, j) not in done:
                    visit(items + [items[i] ^ items[j]], done | {(i, j)}, depth + 1, hist + ((i, j),))
    visit([1 << i for i in range(n)], frozenset(), 0, ())
    v = [(k, g) for k, g in groups.items() if len(g) > 1]
    viol += len(v); viol_starts += bool(v); rep_viol += sum(1 for s in rgroups.values() if len(s) > 1)
    for k, g in v:
        (m1, h1), (m2, h2) = list(g.items())[:2]
        if example is None or (n, len(k)) < (example[0], len(example[2])):
            from collections import Counter
            d1 = Counter(m1) - Counter(m2); d2 = Counter(m2) - Counter(m1)
            example = (n, adj, k, h1, sorted(d1.elements()), h2, sorted(d2.elements()))
print('(b) "each pair once": %d configurations where the same present profiles give different menus, in %d of %d starts' % (viol, viol_starts, starts))
print('NOTE (b), a fact, not a test: "every positive pair, repeats allowed" depends only on the present profiles, since comparison depends only on profiles (%d differing configurations)' % rep_viol)
n, adj, k, h1, l1, h2, l2 = example
print('    an example (fewest items first): start of %d items with neighbour masks %s, present profiles %s: after acts %s the menu still holds the meaning pairs %s; after acts %s it holds %s instead'
      % (n, adj, list(k), list(h1), l1, list(h2), l2))
ok_b = viol > 0
# (c)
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
def repeat_rounds(n, edges, R):
    adj = [0] * n
    for a, b in edges: adj[a] |= 1 << b; adj[b] |= 1 << a
    row, B = form(n, adj); reps = closure(n, adj); M = sorted(reps); K = len(M); idx = {p: k for k, p in enumerate(M)}
    pos = [(a, b) for a in range(K) for b in range(a + 1, K) if B(reps[M[a]], reps[M[b]])]
    Amat = np.zeros((K, K))
    for a, b in pos: Amat[idx[M[a] ^ M[b]], a] += 1; Amat[idx[M[a] ^ M[b]], b] += 1
    mper = [sum(1 for a, b in pos if idx[M[a] ^ M[b]] == w) for w in range(K)]
    cnt = [0] * K
    for i in range(n): cnt[idx[row(1 << i)]] += 1
    shares = []
    for r in range(R):
        add = [0] * K
        for a, b in pos: add[idx[M[a] ^ M[b]]] += cnt[a] * cnt[b]
        cnt = [x + y for x, y in zip(cnt, add)]; tot = sum(cnt); shares.append([x / tot for x in cnt])
    ratio = None
    if len(set(mper)) == 1 and mper[0] > 0:
        ev = np.linalg.eigvals(Amat / mper[0]); ev = sorted(ev.real, key=lambda x: -abs(x))
        top = max(ev); rest = [abs(x) for x in ev]; rest.remove(abs(top)); ratio = max(rest)
    return K, mper, ratio, shares
ok_c = True
print('(c) repeat rounds (every positive pair of present items, every round):')
fams = [('one qubit', 2, [(0, 1)]), ('triangle', 3, [(0, 1), (1, 2), (0, 2)]), ('path of 3', 3, [(0, 1), (1, 2)]),
        ('star of 4', 4, [(0, 1), (0, 2), (0, 3)]), ('square', 4, [(0, 1), (1, 2), (2, 3), (3, 0)]),
        ('path of 4', 4, [(0, 1), (1, 2), (2, 3)]), ('complete 4', 4, list(itertools.combinations(range(4), 2))),
        ('path of 5', 5, [(0, 1), (1, 2), (2, 3), (3, 4)]), ('path of 6', 6, [(0, 1), (1, 2), (2, 3), (3, 4), (4, 5)])]
for name, n, edges in fams:
    K, mper, ratio, sh = repeat_rounds(n, edges, 22)
    u = 1 / K; dev = [max(abs(x - u) for x in s) for s in sh]
    if ratio is not None and ratio < 0.999:
        meas = (dev[-1] / dev[-3]) ** 0.5 if dev[-3] > 0 else 0.0
        good = dev[-1] < 1e-3 and (dev[-3] == 0 or abs(meas - ratio) < 0.05)
        ok_c &= good
        print('   %-11s %3d meanings, %s positive pairs per meaning, spectral ratio %.4f; after 22 rounds max deviation from equal weight %.1e, measured late ratio %.4f'
              % (name, K, mper[0], ratio, dev[-1], meas))
    else:
        cyc = max(abs(a - b) for a, b in zip(sh[-1], sh[-3])); amp = max(abs(a - b) for a, b in zip(sh[-1], sh[-2]))
        exact = dev[-1] < 1e-12 and dev[0] < 1e-12
        recip = [1 / x for x in sh[-2]]; sr = sum(recip); recip = [x / sr for x in recip]
        rec_ok = max(abs(a - b) for a, b in zip(recip, sh[-1])) < 1e-9
        ok_c &= (cyc < 1e-9) and (exact or amp > 0.01) and rec_ok
        print('   %-11s %3d meanings, %s positive pairs per meaning, spectral ratio %s; %s'
              % (name, K, mper[0] if len(set(mper)) == 1 else mper, '%.4f' % ratio if ratio is not None else '-',
                 'exactly 1/%d from round 1' % K if exact else 'a permanent two-round swing: rounds 21 and 22 %s / %s; round 22 is the reciprocal of round 21, renormalized: %s'
                 % (' '.join('%.4f' % x for x in sh[-2]), ' '.join('%.4f' % x for x in sh[-1]), rec_ok)))
# census over every start up to 6 items, up to isomorphism (the 202 graphs with an edge)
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
def run_shares(n, es, exact_rounds=10, float_rounds=40):
    adj = [0] * n
    for a, b in es: adj[a] |= 1 << b; adj[b] |= 1 << a
    row, B = form(n, adj); reps = closure(n, adj); M = sorted(reps); K = len(M); idx = {p: k for k, p in enumerate(M)}
    pos = [(a, b) for a in range(K) for b in range(a + 1, K) if B(reps[M[a]], reps[M[b]])]
    cnt = [0] * K
    for i in range(n): cnt[idx[row(1 << i)]] += 1
    equal_at = None; hist = []
    for r in range(exact_rounds):
        add = [0] * K
        for a, b in pos: add[idx[M[a] ^ M[b]]] += cnt[a] * cnt[b]
        cnt = [x + y for x, y in zip(cnt, add)]
        if equal_at is None and len(set(cnt)) == 1: equal_at = r + 1
        tot = sum(cnt); hist.append([x / tot for x in cnt])
    x = hist[-1]
    for r in range(float_rounds):
        q = [0.0] * K
        for a, b in pos: q[idx[M[a] ^ M[b]]] += x[a] * x[b]
        s = sum(q); x = [v / s for v in q]; hist.append(x)
    return K, equal_at, hist
tri = {'exact': 0, 'swing': 0}; big = {'equal': 0, 'not': 0}; split_big = 0; total = 0
for n in range(2, 7):
    for es in graphs(n):
        total += 1
        K, equal_at, hist = run_shares(n, es)
        if K == 3 and connected(n, es):
            tri['exact' if equal_at else 'swing'] += 1
        elif K > 3 and connected(n, es):
            big['equal' if max(abs(v - 1 / K) for v in hist[-1]) < 1e-6 else 'not'] += 1
        elif K > 3: split_big += 1
print('census, repeat rounds, every start up to 6 items up to isomorphism (%d): 3-meaning connected starts: %d reach exactly 1/3 (their counts become equal), %d swing;'
      ' connected starts with more than 3 meanings: %d reach equal weight (within 1e-6 after 50 rounds), %d do not; %d starts with more than 3 meanings and a split start graph not examined'
      % (total, tri['exact'], tri['swing'], big['equal'], big['not'], split_big))
K, equal_at, hist = run_shares(3, [(0, 1), (1, 2)], exact_rounds=8, float_rounds=0)
corr = []
for r in range(5):
    rec = [1 / v for v in hist[r]]; s = sum(rec); rec = [v / s for v in rec]
    corr.append(max(abs(a - b) for a, b in zip(rec, hist[r + 1])))
print('path of 3: distance between round r+1 and the normalized reciprocal of round r, r = 1 to 5: %s (the reciprocal cycle is exact only in the limit; MEASURE-FROM-THE-PROCESS.md l.244 already has it exact for its own map)'
      % ', '.join('%.2g' % c for c in corr))
ok_census = big['not'] == 0 and tri['exact'] > 0 and tri['swing'] > 0 and all(corr[k + 1] < corr[k] for k in range(4))
print(('PASS' if ok_b and ok_c and ok_census else 'FAIL') + ' "each pair once" is not a function of the present profiles; under repeat rounds the families with spectral ratio below 1 reach equal weight at about that ratio per round,'
      ' and the 3-meaning families (ratio 1) sit at exactly 1/3 or swing for ever between shares and their reciprocals; over every start up to 6 items, every connected start with more than 3 meanings reaches equal weight, and 3-meaning starts reach exactly 1/3 or swing')
