"""An attempt to force the dynamics from "no adopted laws" read as "nothing supplied" (reading N), and the
counterexamples that refute it (Dec 28, open-questions/NOTHING-SUPPLIED.md, corrected after audit N2).
(1) Symmetry classes of positive pairs at the start (every start up to 6 items, up to isomorphism), and whether a
    first-order condition with no names or constants (the endpoint-degree signature of a pair) splits the block.
(2) In-place turns acted out one after another (each pair in both directions, each turn rewriting its target): does the
    outcome depend on the order? (starts whose block has at most 8 acts)
(3) The same turns all at once, each read from the state before the block (order-free by definition): does the run stop
    (no positive pair left) or cycle?
(4) Repeat rounds (every positive pair of present items each round), one or two items per pair: equal weight on
    connected starts with more than 3 meanings; on 3 meanings, exact 1/3 or a lasting two-round cycle (tested).
(5) Acting once per positive pair of present meanings each round, which a law reading only profiles cannot tell apart
    from acting per item pair by anything supplied: shares on connected starts.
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
def connected(n, es):
    seen = {0}; stack = [0]
    while stack:
        a = stack.pop()
        for x, y in es:
            for u, v in ((x, y), (y, x)):
                if u == a and v not in seen: seen.add(v); stack.append(v)
    return len(seen) == n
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
ALL = [(n, es) for n in range(2, 7) for es in graphs(n)]
# (1)
multi = 0; split = 0
for n, es in ALL:
    perms = list(itertools.permutations(range(n))); S = set(es)
    auts = [p for p in perms if all(tuple(sorted((p[a], p[b]))) in S for a, b in es)]
    orbits = {min(tuple(sorted((p[e[0]], p[e[1]]))) for p in auts) for e in es}
    if len(orbits) > 1:
        multi += 1
        deg = [sum(1 for e in es if v in e) for v in range(n)]
        if len({tuple(sorted((deg[a], deg[b]))) for a, b in es}) > 1: split += 1
print('(1) %d starts up to 6 items; %d have more than one symmetry class of positive pairs; in %d of these the endpoint-degree signature (a first-order condition with no names or constants) splits the block'
      % (len(ALL), multi, split))
# (2)
small = 0; dep = 0
for n, es in ALL:
    acts = [(a, b) for a, b in es] + [(b, a) for a, b in es]
    if len(acts) > 8: continue
    adj = [0] * n
    for a, b in es: adj[a] |= 1 << b; adj[b] |= 1 << a
    row, B = form(n, adj); small += 1; outs = set()
    for order in itertools.permutations(acts):
        x = [1 << i for i in range(n)]
        for a, t in order:
            if B(x[a], x[t]): x[t] ^= x[a]
        outs.add(tuple(sorted(row(c) for c in x)))
    dep += len(outs) > 1
print('(2) in-place turns one after another: %d of %d small starts give an order-dependent outcome' % (dep, small))
# (3)
stops = 0; cycles = 0
for n, es in ALL:
    adj = [0] * n
    for a, b in es: adj[a] |= 1 << b; adj[b] |= 1 << a
    row, B = form(n, adj); x = tuple(1 << i for i in range(n)); seen = set()
    while True:
        if not any(B(x[i], x[j]) for i in range(n) for j in range(i + 1, n)): stops += 1; break
        if x in seen: cycles += 1; break
        seen.add(x)
        y = list(x)
        for t in range(n):
            for a in range(n):
                if a != t and B(x[a], x[t]): y[t] ^= x[a]
        x = tuple(y)
print('(3) in-place turns all at once, read from the state before the block: %d starts stop, %d cycle' % (stops, cycles))
# (4)
def repeat_census(mult):
    tri = {'exact': 0, 'cycle': 0, 'other': 0}; big = [0, 0]
    for n, es in ALL:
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
            cnt = [x + y for x, y in zip(cnt, add)]; eq = eq or len(set(cnt)) == 1
        hist = [[c / sum(cnt) for c in cnt]]
        for r in range(60):
            x = hist[-1]; q = [0.0] * K
            for a, b in pos: q[idx[M[a] ^ M[b]]] += x[a] * x[b]
            s = sum(q); hist.append([v / s for v in q])
        if K == 3:
            if eq: tri['exact'] += 1
            elif max(abs(a - b) for a, b in zip(hist[-1], hist[-3])) < 1e-12 and max(abs(a - b) for a, b in zip(hist[-1], hist[-2])) > 1e-6: tri['cycle'] += 1
            else: tri['other'] += 1
        elif K > 3: big[0 if max(abs(v - 1 / K) for v in hist[-1]) < 1e-6 else 1] += 1
    return tri, big
r1 = repeat_census(1); r2 = repeat_census(2)
print('(4) repeat rounds, connected starts: one item per pair: 3-meaning %s, more than 3 meanings %d equal weight, %d not; two items per pair: 3-meaning %s, more than 3 meanings %d equal weight, %d not'
      % (r1[0], r1[1][0], r1[1][1], r2[0], r2[1][0], r2[1][1]))
# (5)
mp = [0, 0]
for n, es in ALL:
    if not connected(n, es): continue
    adj = [0] * n
    for a, b in es: adj[a] |= 1 << b; adj[b] |= 1 << a
    row, B = form(n, adj); reps = closure(n, adj); M = sorted(reps); K = len(M); idx = {p: k for k, p in enumerate(M)}
    pos = [(a, b) for a in range(K) for b in range(a + 1, K) if B(reps[M[a]], reps[M[b]])]
    cnt = [0] * K
    for i in range(n): cnt[idx[row(1 << i)]] += 1
    for r in range(3000):
        add = [0] * K
        for a, b in pos:
            if cnt[a] and cnt[b]: add[idx[M[a] ^ M[b]]] += 1
        cnt = [x + y for x, y in zip(cnt, add)]
    t = sum(cnt); mp[0 if max(abs(c / t - 1 / K) for c in cnt) < 1e-3 else 1] += 1
print('(5) once per positive pair of present meanings each round, connected starts: %d within 1e-3 of equal weight after 3000 rounds, %d not' % tuple(mp))
print('NOTE: a produce block gives the same items in every order by construction, and the constant 1 adds only zero-profile items under produce; neither is tested here.')
print(('PASS' if split > 0 and dep > 0 and cycles > 0 and r1[1][1] == 0 and r2[1][1] == 0 and r1[0]['other'] == 0 and r2[0]['other'] == 0 else 'FAIL') +
      ' first-order conditions with no names split the block in some starts; in-place turns one after another depend on order, while all at once they are order-free and cycle in some starts;'
      ' repeat rounds bring every connected start with more than 3 meanings to equal weight, with one or two items per pair, and 3-meaning starts reach exactly 1/3 or a lasting two-round cycle')
