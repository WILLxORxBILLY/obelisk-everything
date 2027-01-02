"""Why equal weight: invariant weightings of a family. For a family (a set of Paulis closed under anticommuting
products, i.e. the Pauli basis of a Lie algebra g), weight each basis operator P by w_P and form C = sum w_P P (x) P.
C commutes with every Q (x) 1 + 1 (x) Q, Q in the family (invariance under the group g generates), exactly for the
weightings in a linear space. Checked: its dimension equals the number of pieces of the family's comparison graph
(computed). That these pieces are the simple pieces of g is the standard decomposition; the expected count is typed in,
not derived. For the connected
families (full rank 4 and 6 = su(4), su(8); quadratic sets = so(8), sp(4), sp(8); edges on 5 marks = so(5)) it is 1,
spanned by equal weight: the invariant (split Casimir) tensor of the algebra. For the split 6-set at rank 4 (so(4) = su(2) + su(2), two silent
triangles) it is 2: one free weight per piece, so the algebra's continuous symmetry does not fix the balance between the
pieces (the finite comparison symmetries can: the whole orthogonal group of the 6-set leaves only equal weight; see
FROM-OTHERNESS-TO-LIE-ALGEBRAS.md, step 9). That is where the process lets the leading piece take all.
(corrected Dec 28, audits M4b-11 and M5-18: the PASS line said "equal weight (the Casimir)" and "one dimension per simple
piece", with the number of simple pieces typed in; the docstring said "the symmetry does not fix the balance".)
Own code, Python 3, numpy."""
import itertools, numpy as np
I2 = np.eye(2); X = np.array([[0, 1], [1, 0]], dtype=complex); Z = np.array([[1, 0], [0, -1]], dtype=complex)
def kron(ms):
    out = np.array([[1]], dtype=complex)
    for m in ms: out = np.kron(out, m)
    return out
def W(u, n):
    return kron([(1j ** (((u >> 2 * i) & 1) * ((u >> 2 * i + 1) & 1))) * np.linalg.matrix_power(X, (u >> 2 * i) & 1) @ np.linalg.matrix_power(Z, (u >> 2 * i + 1) & 1) for i in range(n)])
def B(u, v, n): return sum(((u >> 2 * i) & 1) * ((v >> 2 * i + 1) & 1) + ((u >> 2 * i + 1) & 1) * ((v >> 2 * i) & 1) for i in range(n)) & 1
def invariant_dim(F, n):
    d = 2 ** n; Id = np.eye(d)
    Ws = {u: W(u, n) for u in F}
    PP = [np.kron(Ws[u], Ws[u]) for u in F]
    rows = []
    for q in F:
        Gq = np.kron(Ws[q], Id) + np.kron(Id, Ws[q])
        cols = [(M @ Gq - Gq @ M).ravel() for M in PP]
        A = np.array(cols).T
        rows.append(np.vstack([A.real, A.imag]))
    A = np.vstack(rows)
    rank = np.linalg.matrix_rank(A, tol=1e-8)
    null = len(F) - rank
    # is equal weight in the null space?
    eq = np.ones(len(F))
    return null, np.allclose(A @ eq, 0, atol=1e-8)
def Qh(u, n): return sum(((u >> 2 * i) & 1) * ((u >> 2 * i + 1) & 1) for i in range(n)) & 1
def Qe(u, n): return (Qh(u, n) + (u & 1) + ((u >> 1) & 1)) & 1
fams = [('full rank 4 = su(4)', 2, list(range(1, 16)), 1), ('hyperbolic 6 at rank 4 = so(4) = su(2)+su(2)', 2, [u for u in range(1, 16) if Qh(u, 2)], 2),
        ('elliptic 10 at rank 4 = sp(4)', 2, [u for u in range(1, 16) if Qe(u, 2)], 1), ('full rank 6 = su(8)', 3, list(range(1, 64)), 1),
        ('hyperbolic 28 at rank 6 = so(8)', 3, [u for u in range(1, 64) if Qh(u, 3)], 1), ('elliptic 36 at rank 6 = sp(8)', 3, [u for u in range(1, 64) if Qe(u, 3)], 1)]
def pieces(F, n):
    # connected pieces of the comparison graph on the family (positive pairs join meanings)
    seen = set(); count = 0
    for s in F:
        if s in seen: continue
        count += 1; st = [s]
        while st:
            x = st.pop()
            if x in seen: continue
            seen.add(x); st += [y for y in F if B(x, y, n)]
    return count
ok = True
for name, n, F, expect in fams:
    closed = all((u ^ v) in set(F) for u in F for v in F if B(u, v, n))
    dim, eq = invariant_dim(F, n); comps = pieces(F, n)
    good = closed and dim == comps and comps == expect and eq; ok &= good
    print('%-46s %3d operators: invariant weightings form a space of dimension %d; pieces of the comparison graph %d (simple pieces,'
          ' typed in: %d); equal weight invariant: %s' % (name, len(F), dim, comps, expect, eq))
print(('PASS' if ok else 'FAIL') + ' the invariant weightings have one dimension per piece of the family\'s comparison graph (computed: 1 on the'
      ' five connected families, 2 on the split 6-set); that these pieces are the simple pieces of the algebra is the standard'
      ' decomposition, typed in, not derived; equal weight, which gives the invariant (split Casimir) tensor, is invariant on all six;'
      ' on the split so(4) the algebra\'s continuous symmetry leaves the balance between its pieces free')
