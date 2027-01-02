"""The operator form as a proof tool exists for every otherness table, with nothing adopted. For a random starting
table (a graph on 2 to 8 items), the meanings are the rows (F7) with comparison B = c^T D c' (F8). A symplectic basis
e1, f1, ..., ek, fk of the meaning space is built by the standard Gram-Schmidt procedure over GF(2) (B(e_i, f_i) = 1,
all other pairs 0). Sending e_i -> X on qubit i and f_i -> Z on qubit i, and each meaning to the product of its basis
words, gives operators that anticommute exactly when the meanings are other, for every pair of meanings. So a
statement about the meaning space and its comparison alone (positive closure, the families as sets, partners per
meaning) proved with operators is a theorem about otherness; weight results still rest on the session's process
premises S0 to S6 (PREMISE-LEDGER.md). The operator form is an interpretation ("items are operators"), never needed as
a premise. Not new: the collection's obelisk-local notes (3-studies/apps-and-tools/obelisk-local/docs/logic.md) already
lift any comparison table this way, by symplectic elimination, checking every comparison against the commutator; this
script re-checks it (corrected Dec 28, audit L3-12, L3-13). Own code, Python 3, numpy."""
import random, itertools, numpy as np
X = np.array([[0, 1], [1, 0]], dtype=complex); Z = np.array([[1, 0], [0, -1]], dtype=complex); I2 = np.eye(2)
def kron(ms):
    out = np.array([[1]], dtype=complex)
    for m in ms: out = np.kron(out, m)
    return out
random.seed(20261226); ok = True; tested = 0; ranks = {}; sampled = 0
for t in range(60):
    n = random.randint(2, 8)
    adj = [0] * n
    for a, b in itertools.combinations(range(n), 2):
        if random.random() < 0.5: adj[a] |= 1 << b; adj[b] |= 1 << a
    if not any(adj): continue
    row = lambda c: sum(1 << j for j in range(n) if bin(adj[j] & c).count('1') & 1)
    Bc = lambda c, d: bin(row(c) & d).count('1') & 1          # on coefficient vectors
    # meanings: rows; represent each meaning by one coefficient vector
    reps = {}
    for c in range(1 << n): reps.setdefault(row(c), c)
    reps.pop(0, None)
    # symplectic Gram-Schmidt on coefficient vectors spanning the meanings
    pool = [reps[m] for m in reps]; basis = []
    def reduce(v):
        for e, f in basis:
            if Bc(v, f): v ^= e
            if Bc(v, e): v ^= f
        return v
    while True:
        pool = [v for v in (reduce(v) for v in pool) if row(v) != 0]
        if not pool: break
        e = pool[0]; f = next((w for w in pool if Bc(e, w)), None)
        if f is None: ok = False; break
        basis.append((e, f))
    k = len(basis); ranks[2 * k] = ranks.get(2 * k, 0) + 1
    def coords(v):     # v = sum a_i e_i + b_i f_i: a_i = B(v, f_i), b_i = B(e_i, v)
        return [Bc(v, f) for e, f in basis], [Bc(e, v) for e, f in basis]
    def op(v):
        a, b = coords(v)
        return kron([np.linalg.matrix_power(X, a[i]) @ np.linalg.matrix_power(Z, b[i]) for i in range(k)])
    ms = list(reps.values())
    if k > 4: ms = random.sample(ms, 40); sampled += 1
    Ops = {v: op(v) for v in ms}
    good = all(np.allclose(Ops[u] @ Ops[v], (-1) ** Bc(u, v) * Ops[v] @ Ops[u]) for u in ms for v in ms)
    ok &= good; tested += 1
print('random starting tables tested: %d; meaning-space ranks found: %s; tables where meanings were sampled (rank above 8): %d'
      % (tested, dict(sorted(ranks.items())), sampled))
# (corrected Dec 28, audit M5-17: the PASS line said "for every table", but the script computes 51 random tables)
print(('PASS' if ok else 'FAIL') + ' on the %d random tables of 2 to 8 items (every pair of meanings checked in %d of them), a symplectic'
      ' basis exists and its Pauli images anticommute exactly when the meanings are other. For every table this is a standard'
      ' theorem, not shown here. The operator form is available as a proof tool, with nothing adopted' % (tested, tested - sampled))
