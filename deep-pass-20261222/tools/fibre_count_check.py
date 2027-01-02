"""Counting under conventions (Dec 28; rewritten Dec 28 after audits M1, M2 and M5). Used by
open-questions/NO-ADOPTED-LAW.md, section 5. The register gives no measure on runs, so every share below rests on a
supplied counting convention. It also rests on a supplied law: produce on a positively comparing pair of present items
(pairs of items, so k copies of a meaning count k times), each act leaving a new item with the summed profile.
Unless a variant says otherwise, the new item may act later (enlistment) and a pair may be performed again.
Conventions, all at the same lengths (share = expected number of items with the meaning / number of items):
  C1 counting runs: every run of item pairs counted once (the statistic used before Dec 28);
  C2 runs of meaning pairs: every sequence of positive pairs of present meanings counted once;
  C3 last-act share: counting runs as in C1, the share of runs whose last act makes the meaning;
  C4 per-step uniform choice: at each configuration every admitted item pair is equally likely.
Variants on F2's minimal pair and on the path of 3, counting runs: without enlistment (only start items act, repeats
allowed); each pair once (derived items act); each pair once without enlistment. On F2's minimal pair also two other
readings of the act: the F18 turn replacing its target (no new item), and two items per performed pair.
Also, counting runs on three 3-meaning starts (path of 3, star of 4, square; others not run) to 400 acts; and each pair once on
F2's minimal pair and the path of 3 to 400 acts, by counts of meanings. Counts are enough there: every two distinct
meanings compare positively and make the third, so the pairs already performed between two meanings are the items of
the third meaning made so far. This count is checked against the item-level count for the first acts.
Exact fractions on F2's minimal pair and the triangle. Elsewhere exact integer counts, printed as decimals, except
floats for the per-step uniform choice on the larger starts and for the 400-act runs. Own code, Python 3."""
from fractions import Fraction
par = lambda v: bin(v).count('1') & 1
def form(n, adj):
    R = [0] * (1 << n)
    for c in range(1, 1 << n):
        low = c & -c; R[c] = R[c ^ low] ^ adj[low.bit_length() - 1]
    return R, (lambda c, d: par(R[c] & d))
def family(n, edges):
    adj = [0] * n
    for a, b in edges: adj[a] |= 1 << b; adj[b] |= 1 << a
    R, B = form(n, adj); reps = {}
    for i in range(n): reps.setdefault(R[1 << i], 1 << i)
    while True:
        new = {}
        for p, c in reps.items():
            for q, d in reps.items():
                if B(c, d) and (p ^ q) not in reps: new.setdefault(p ^ q, c ^ d)
        if not new: break
        reps.update(new)
    M = sorted(reps); K = len(M); idx = {p: k for k, p in enumerate(M)}
    pairs = [(a, b, idx[M[a] ^ M[b]]) for a in range(K) for b in range(a + 1, K) if B(reps[M[a]], reps[M[b]])]
    s = [0] * K
    for i in range(n): s[idx[R[1 << i]]] += 1
    start = [idx[R[1 << i]] for i in range(n)]  # meaning of each start item
    return K, pairs, tuple(s), start
def conventions(n, edges, L, exact):
    """C1, C2, C3 (exact integer weights) and C4 (exact fractions if exact, else floats), shares after every act"""
    K, pairs, s, _ = family(n, edges)
    out = {c: [] for c in ('C1', 'C2', 'C3', 'C4')}
    for conv in ('C1', 'C2', 'C4'):
        W = {s: (Fraction(1) if exact else 1.0) if conv == 'C4' else 1}
        for step in range(1, L + 1):
            W2 = {}; last = [0] * K
            for st, w in W.items():
                mv = [(t, st[a] * st[b] if conv != 'C2' else 1) for a, b, t in pairs if st[a] and st[b]]
                tot = sum(m for _, m in mv)
                for t, m in mv:
                    u = list(st); u[t] += 1; u = tuple(u)
                    x = w * m / tot if conv == 'C4' else w * m
                    W2[u] = W2.get(u, 0) + x
                    if conv == 'C1': last[t] += x
            W = W2; tot = sum(W.values()); items = n + step
            if conv == 'C4' and not exact: out[conv].append([sum(w * st[k] for st, w in W.items()) / (tot * items) for k in range(K)])
            else: out[conv].append([Fraction(sum(w * st[k] for st, w in W.items()), tot * items) for k in range(K)])
            if conv == 'C1': out['C3'].append([Fraction(last[k], tot) for k in range(K)])
    return K, out
def variant(n, edges, L, enlist, once):
    """counting runs at the level of items (who acts depends on which item it is); shares after each act,
    and the lengths at which runs stop"""
    K, pairs, s, start = family(n, edges)
    pos = {(a, b) for a, b, t in pairs} | {(b, a) for a, b, t in pairs}; prod = {}
    for a, b, t in pairs: prod[(a, b)] = prod[(b, a)] = t
    S = {(tuple(start), frozenset()): 1}; out = []; stops = set()
    for step in range(1, L + 1):
        S2 = {}
        for (items, done), w in S.items():
            m = len(items) if enlist else n
            acts = [(i, j) for i in range(m) for j in range(i + 1, m) if (items[i], items[j]) in pos and (i, j) not in done]
            if not acts: stops.add(step - 1); continue
            for i, j in acts:
                key = (items + (prod[(items[i], items[j])],), done | {(i, j)} if once else done)
                S2[key] = S2.get(key, 0) + w
        if not S2: break
        S = S2; tot = sum(S.values())
        out.append([Fraction(sum(w * it.count(k) for (it, d), w in S.items()), tot * (n + step)) for k in range(K)])
    return out, stops
def qubit_turn(L):
    """F2's minimal pair, the F18 turn replacing its target: two items, an act on a positive ordered pair (actor, target)
    replaces the target by target + actor; meanings 0, 1 and 2 = 0 + 1; counting runs"""
    runs = {(0, 1): 1}; out = []
    for step in range(1, L + 1):
        nxt = {}
        for cfg, w in runs.items():
            for t in range(2):
                u, v = cfg[1 - t], cfg[t]
                if u == v: continue
                new = list(cfg); new[t] = 3 - u - v; new = tuple(new); nxt[new] = nxt.get(new, 0) + w
        runs = nxt; tot = sum(runs.values())
        out.append([Fraction(sum(w * cfg.count(k) for cfg, w in runs.items()), 2 * tot) for k in range(3)])
    return out
def qubit_two(L):
    """F2's minimal pair, two items per performed pair; counting runs"""
    W = {(1, 1, 0): 1}; out = []
    for step in range(1, L + 1):
        W2 = {}
        for st, w in W.items():
            for a, b in ((0, 1), (0, 2), (1, 2)):
                if st[a] * st[b]:
                    u = list(st); u[3 - a - b] += 2; u = tuple(u); W2[u] = W2.get(u, 0) + w * st[a] * st[b]
        W = W2; tot = sum(W.values())
        out.append([Fraction(sum(w * st[k] for st, w in W.items()), tot * (2 + 2 * step)) for k in range(3)])
    return out
def counting_runs_float(n, edges, L):
    """C1 with floats, normalised after every act; shares after L acts"""
    K, pairs, s, _ = family(n, edges); W = {s: 1.0}
    for step in range(1, L + 1):
        W2 = {}
        for st, w in W.items():
            for a, b, t in pairs:
                m = st[a] * st[b]
                if m: u = list(st); u[t] += 1; u = tuple(u); W2[u] = W2.get(u, 0.0) + w * m
        tot = sum(W2.values()); W = {u: v / tot for u, v in W2.items()}
    return [sum(w * st[k] for st, w in W.items()) / (n + L) for k in range(K)]
def once_by_counts(n, edges, L):
    """each pair once (derived items act), counting runs, by counts of meanings, for a start with 3 meanings; floats,
    normalised after every act; shares after every act"""
    K, pairs, s, _ = family(n, edges)
    assert K == 3 and len(pairs) == 3 and sorted(t for a, b, t in pairs) == [0, 1, 2]
    W = {s: 1.0}; out = []
    for step in range(1, L + 1):
        W2 = {}
        for st, w in W.items():
            for a, b, t in pairs:
                m = st[a] * st[b] - (st[t] - s[t])  # pairs of a and b not yet performed
                if m > 0: u = list(st); u[t] += 1; u = tuple(u); W2[u] = W2.get(u, 0.0) + w * m
        tot = sum(W2.values()); W = {u: v / tot for u, v in W2.items()}
        out.append([sum(w * st[k] for st, w in W.items()) / (n + step) for k in range(K)])
    return out
f4 = lambda v: ' '.join('%.4f' % float(x) for x in v)
third = Fraction(1, 3); ok = True

QUBIT = ("F2's minimal pair", 2, [(0, 1)]); PATH3 = ('path of 3', 3, [(0, 1), (1, 2)])
for name, n, edges in [QUBIT, ('triangle', 3, [(0, 1), (1, 2), (0, 2)])]:
    K, out = conventions(n, edges, 12, True)
    eq = {c: all(x == third for sh in out[c] for x in sh) for c in ('C1', 'C2', 'C4')}
    last = all(x == third for sh in out['C3'][1:] for x in sh)
    ok &= all(eq.values()) and last
    print('%s: %d meanings; every share exactly 1/3 after every act from 1 to 12: counting runs %s, meaning pairs %s, per-step uniform %s'
          % (name, K, eq['C1'], eq['C2'], eq['C4']))
    print('   last-act share after act 1: %s; exactly 1/3 after every act from 2 to 12: %s' % (' '.join(str(x) for x in out['C3'][0]), last))
differ = True
for name, n, edges, L in [PATH3 + (30,), ('star of 4', 4, [(0, 1), (0, 2), (0, 3)], 20),
                          ('square', 4, [(0, 1), (1, 2), (2, 3), (3, 0)], 20), ('path of 4', 4, [(0, 1), (1, 2), (2, 3)], 14)]:
    K, out = conventions(n, edges, L, False)
    print('%s: %d meanings, after %d acts:' % (name, K, L))
    for c, label in (('C1', 'counting runs'), ('C2', 'runs of meaning pairs'), ('C3', 'last-act share'), ('C4', 'per-step uniform choice')):
        print('   %-24s %s   (from %.4f to %.4f)' % (label, f4(out[c][-1]), min(out[c][-1]), max(out[c][-1])))
    differ &= max(abs(float(x - y)) for x, y in zip(out['C1'][-1], out['C2'][-1])) > 1e-3
    if K == 10:
        _, pairs, _, _ = family(n, edges)
        partners = [sum(1 for a, b, t in pairs if k in (a, b)) for k in range(K)]
        producers = [sum(1 for a, b, t in pairs if t == k) for k in range(K)]
        p4 = partners == [6] * K and producers == [3] * K
        print('   positive partners per meaning %s; positive meaning pairs producing each meaning %s' % (partners, producers))
ok &= differ and p4
near = True
for name, n, edges in [PATH3, ('star of 4', 4, [(0, 1), (0, 2), (0, 3)]), ('square', 4, [(0, 1), (1, 2), (2, 3), (3, 0)])]:
    sh = counting_runs_float(n, edges, 400); near &= max(abs(x - 1 / 3) for x in sh) < 1e-4
    print('%s, counting runs, after 400 acts: %s' % (name, ' '.join('%.5f' % x for x in sh)))
ok &= near
print('variants, counting runs (derived items kept in every variant):')
for name, n, edges in [QUBIT, PATH3]:
    _, pairs, s, start = family(n, edges)
    E = sum(1 for i in range(n) for j in range(i + 1, n) for a, b, t in pairs if {a, b} == {start[i], start[j]})
    out, stops = variant(n, edges, 30, False, False)
    # closed form: each run of starting positive pairs adds one item per act, with the products of the starting pairs
    f = [Fraction(0)] * len(s)
    for i in range(n):
        for j in range(i + 1, n):
            for a, b, t in pairs:
                if {a, b} == {start[i], start[j]}: f[t] += Fraction(1, E)
    closed = all(out[l - 1] == [(s[k] + l * f[k]) / (n + l) for k in range(len(s))] for l in range(1, 31))
    ok &= closed and not stops
    print('   %s, only start items act, repeats allowed: after 1, 10, 30 acts: %s | %s | %s; equals (start count + acts x share of'
          ' starting pairs) / items at every act: %s' % (name, f4(out[0]), f4(out[9]), f4(out[29]), closed))
    Lmax = 7 if name == QUBIT[0] else 6
    out, stops = variant(n, edges, Lmax, True, True)
    print('   %s, each pair once: after acts 1 to %d: %s' % (name, Lmax, ' | '.join(f4(x) for x in out)))
    if name == QUBIT[0]:
        exact = [x[2] for x in out]
        print('      share of the produced meaning, exact: %s' % ', '.join(str(x) for x in exact))
        ok &= exact[1:4] == [Fraction(1, 4), Fraction(4, 15), Fraction(13, 45)]
    bc = once_by_counts(n, edges, 400)
    agree = all(abs(float(x) - y) < 1e-12 for l in range(Lmax) for x, y in zip(out[l], bc[l]))
    close = max(abs(x - 1 / 3) for x in bc[-1]) < 1e-4
    ok &= agree and close
    print('      by counts of meanings: agrees with the item-level count for acts 1 to %d: %s; after 100, 400 acts: %s | %s'
          % (Lmax, agree, ' '.join('%.5f' % x for x in bc[99]), ' '.join('%.5f' % x for x in bc[399])))
    out, stops = variant(n, edges, 12, False, True)
    print('   %s, each pair once, only start items act: every run stops after %s acts (starting positive pairs: %d); shares then: %s'
          % (name, sorted(stops), E, f4(out[-1])))
    ok &= stops == {E}
tq = qubit_turn(12); tw = qubit_two(8)
closed_turn = all(tq[l - 1][2] == (1 - Fraction(-1, 2) ** l) / 3 for l in range(1, 13))
down_two = all(tw[l][2] < tw[l - 1][2] for l in range(1, 8)) and all(x[2] > third for x in tw)
ok &= closed_turn and down_two
print("   F2's minimal pair, the turn replacing its target: share of the third meaning after acts 1 to 6: %s; equals (1 - (-1/2)^L)/3"
      ' for L = 1 to 12: %s' % (', '.join(str(x[2]) for x in tq[:6]), closed_turn))
print("   F2's minimal pair, two items per performed pair: share of the third meaning after acts 1 to 8: %s; above 1/3 and"
      ' falling at every act: %s' % (', '.join('%.4f' % float(x[2]) for x in tw), down_two))
print(('PASS' if ok else 'FAIL') + " F2's minimal pair and the triangle give exactly 1/3 after every act from 1 to 12, counting runs,"
      ' runs of meaning pairs and per-step uniform choice, and after every act from 2 to 12 as last-act share; on the path of 3, the star of 4, the square and the path of 4, counting'
      ' runs and counting meaning pairs give different shares; counting runs, the shares on the path of 3, the star of 4 and'
      ' the square are within 0.0001 of 1/3 after 400 acts; on the path of 4 every meaning has 6 partners and is produced by'
      " exactly 3 positive meaning pairs; on F2's minimal pair and the path of 3, without enlistment the shares follow the closed"
      " form, with each pair once the shares are within 0.0001 of 1/3 after 400 acts, and with each pair once and no enlistment"
      " every run stops after its starting positive pairs; on F2's minimal pair, each pair once gives the produced meaning 1/4,"
      ' 4/15, 13/45 after 2, 3 and 4 acts, the turn replacing its target gives (1 - (-1/2)^L)/3, and two items per pair give'
      ' shares above 1/3 that fall at every act from 1 to 8')
