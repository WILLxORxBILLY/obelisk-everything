"""Counting the machine (Dec 28, open-questions/NO-ADOPTED-LAW.md section 3). Every run counted once, no selection:
after L acts, the expected share of each meaning over all runs of length L. An act is any positively comparing pair of
present items (pairs of items, so k copies of a meaning count k times); each leaves a new item with the summed profile
(produce, .obl word 14; F13). Exact dynamic programming over meaning-count vectors. Own code, Python 3."""
from fractions import Fraction
def form(n, adj):
    row = lambda c: sum(1 << j for j in range(n) if bin(adj[j] & c).count('1') & 1)
    return row, (lambda c, d: bin(row(c) & d).count('1') & 1)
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
def shares(n, edges, L, exact):
    adj = [0] * n
    for a, b in edges: adj[a] |= 1 << b; adj[b] |= 1 << a
    row, B = form(n, adj); reps = closure(n, adj); M = sorted(reps); K = len(M); idx = {p: k for k, p in enumerate(M)}
    prod = [[idx[M[a] ^ M[b]] if B(reps[M[a]], reps[M[b]]) else None for b in range(K)] for a in range(K)]
    deg = [sum(1 for b in range(K) if prod[a][b] is not None) for a in range(K)]
    s = [0] * K
    for i in range(n): s[idx[row(1 << i)]] += 1
    W = {tuple(s): 1}; out = []
    for step in range(1, L + 1):
        W2 = {}
        for st, w in W.items():
            for a in range(K):
                for b in range(a + 1, K):
                    if prod[a][b] is None or not st[a] or not st[b]: continue
                    t = list(st); t[prod[a][b]] += 1; t = tuple(t)
                    W2[t] = W2.get(t, 0) + w * st[a] * st[b]
        W = W2; tot = sum(W.values()); items = n + step
        f = (lambda k: Fraction(sum(w * st[k] for st, w in W.items()), tot * items)) if exact else (lambda k: sum(w * st[k] for st, w in W.items()) / (tot * items))
        out.append([f(k) for k in range(K)])
    return K, deg, out
ok = True
for name, n, edges, L in [("F2's minimal pair (one qubit)", 2, [(0, 1)], 12), ('triangle', 3, [(0, 1), (1, 2), (0, 2)], 12)]:
    K, deg, out = shares(n, edges, L, True)
    allthird = all(x == Fraction(1, 3) for sh in out for x in sh)
    ok &= allthird
    print('%s: %d meanings; every share is exactly 1/3 after every act from 1 to %d: %s' % (name, K, L, allthird))
for name, n, edges, L in [('path of 3', 3, [(0, 1), (1, 2)], 30), ('star of 4', 4, [(0, 1), (0, 2), (0, 3)], 20),
                          ('square', 4, [(0, 1), (1, 2), (2, 3), (3, 0)], 20), ('path of 4', 4, [(0, 1), (1, 2), (2, 3)], 20)]:
    K, deg, out = shares(n, edges, L, False)
    print('%s: %d meanings, positive partners per meaning %s' % (name, K, deg))
    for step in sorted({5, L // 2, L}):
        print('   after %2d acts: %s' % (step, ' '.join('%.4f' % x for x in out[step - 1])))
    if K == 3: ok &= max(abs(x - 1 / 3) for x in out[-1]) < 0.01
print(('PASS' if ok else 'FAIL') + ' counting every run once: one qubit and triangle exactly 1/3 at every step; the other 3-meaning families within 0.01 of 1/3; path of 4 reported, not settled')
