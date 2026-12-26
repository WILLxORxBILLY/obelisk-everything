"""Why every connected family has the same number of positive pairs per meaning (ForcedTrue over the whole fibre in
whole_fibre_check.py), now with a reason. For a basis operator P of a family, the Killing form K(P, P) is the trace of
Q -> [P, [P, Q]] on the family's span. Commuting twice with P sends Q to 4Q if Q anticommutes with P and to 0 if not,
so K(P, P) = 4 x (number of family members other to P) = 4 x 2m(P). On a simple Lie algebra the Killing form is a
fixed multiple of the trace form (Schur, standard), and every Pauli has the same trace norm, so m(P) is the same for
every P. Checked: K(P, P) computed from the ad matrices equals 4 x (number of partners) for every P; it is constant on
each connected family; on the split so(4) it is constant on each piece. So equal weight is a fixed point of the share
map on every simple family. Own code, Python 3, numpy."""
import numpy as np
I2 = np.eye(2); X = np.array([[0, 1], [1, 0]], dtype=complex); Z = np.array([[1, 0], [0, -1]], dtype=complex)
def kron(ms):
    out = np.array([[1]], dtype=complex)
    for m in ms: out = np.kron(out, m)
    return out
def W(u, n):
    return kron([(1j ** (((u >> 2 * i) & 1) * ((u >> 2 * i + 1) & 1))) * np.linalg.matrix_power(X, (u >> 2 * i) & 1) @ np.linalg.matrix_power(Z, (u >> 2 * i + 1) & 1) for i in range(n)])
def B(u, v, n): return sum(((u >> 2 * i) & 1) * ((v >> 2 * i + 1) & 1) + ((u >> 2 * i + 1) & 1) * ((v >> 2 * i) & 1) for i in range(n)) & 1
def Qh(u, n): return sum(((u >> 2 * i) & 1) * ((u >> 2 * i + 1) & 1) for i in range(n)) & 1
def Qe(u, n): return (Qh(u, n) + (u & 1) + ((u >> 1) & 1)) & 1
def killing_diag(F, n):
    d = 2 ** n; Ws = {u: 1j * W(u, n) for u in F}          # i * Hermitian Paulis span the real Lie algebra
    basis = [Ws[u] for u in F]
    M = np.array([b.ravel() for b in basis]).T               # coordinates by least squares (basis is orthogonal)
    def coords(A): return np.linalg.lstsq(M, A.ravel(), rcond=None)[0]
    out = {}
    for u in F:
        ad = np.array([coords(Ws[u] @ b - b @ Ws[u]) for b in basis]).T
        out[u] = float(np.real(np.trace(ad @ ad)))
    return out
ok = True
fams = [('full rank 4 = su(4)', 2, list(range(1, 16))), ('elliptic 10 = sp(4)', 2, [u for u in range(1, 16) if Qe(u, 2)]),
        ('split 6 = so(4) = su(2)+su(2)', 2, [u for u in range(1, 16) if Qh(u, 2)]), ('hyperbolic 28 = so(8)', 3, [u for u in range(1, 64) if Qh(u, 3)]),
        ('elliptic 36 = sp(8)', 3, [u for u in range(1, 64) if Qe(u, 3)])]
for name, n, F in fams:
    K = killing_diag(F, n)
    partners = {u: sum(1 for v in F if B(u, v, n)) for u in F}
    ident = all(abs(-K[u] - 4 * partners[u]) < 1e-6 for u in F)     # K(P, P) = -4 x partners for anti-Hermitian iP
    const = len({round(K[u], 6) for u in F}) == 1
    ok &= ident and const
    print('%-32s K(P,P) = -4 x (partners other to P) for every P: %s; constant over the family: %s (partners %s)' % (name, ident, const, sorted(set(partners.values()))))
print(('PASS' if ok else 'FAIL') + ' the number of partners, hence of positive pairs per meaning, is the Killing form over 4: constant on each simple family (Schur), so equal weight is a fixed point there')
