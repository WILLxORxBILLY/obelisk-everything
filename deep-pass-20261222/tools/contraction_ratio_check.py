"""The contraction ratio of equal weight, family by family. At equal weight on a family where every meaning has m
positive pairs, a departure e moves to (1/m) A e, with A[w][u] = 1 when B(u, w) = 1 and u + w is in the family; the ratio
is the largest |eigenvalue| of that map on departures summing to zero.
 - full family of rank 2k: A is the comparison graph on the nonzero meanings (eigenvalues 2^(2k-1), +-2^(k-1)),
   m = 2^(2k-2), so the ratio is 2^(1-k);
 - edges on d marks: A is the triangular graph T(d) (pairs sharing one mark; eigenvalues 2(d-2), d-4, -2), m = d-2,
   so the ratio is max(d-4, 2)/(d-2) for d >= 5: it rises toward 1 (corrected after audit I-03);
 - quadratic sets (nonsingular vectors of a quadratic form polarising to B): computed.
Own code, Python 3, numpy."""
import itertools, numpy as np
def ratio(F, B):
    N = len(F); idx = {x: i for i, x in enumerate(F)}; S = set(F)
    A = np.zeros((N, N)); m = np.zeros(N)
    for w in F:
        for u in F:
            if u != w and B(u, w) and (u ^ w) in S: A[idx[w], idx[u]] = 1
    m = A.sum(1) / 2
    assert len(set(m)) == 1
    P = np.eye(N) - 1.0 / N
    return max(abs(np.linalg.eigvals(P @ (A / m[0]) @ P)))
def Bk(k):
    return lambda u, v: sum(((u >> 2 * i) & 1) * ((v >> 2 * i + 1) & 1) + ((u >> 2 * i + 1) & 1) * ((v >> 2 * i) & 1) for i in range(k)) & 1
ok = True
for k in (1, 2, 3, 4):
    r = ratio(list(range(1, 4 ** k)), Bk(k)); good = abs(r - 2.0 ** (1 - k)) < 1e-9; ok &= good
    print('full family, rank %d (%d meanings): ratio %.4f, 2^(1-k) = %.4f %s' % (2 * k, 4 ** k - 1, r, 2.0 ** (1 - k), 'ok' if good else 'MISMATCH'))
for d in range(5, 11):
    F = list(itertools.combinations(range(d), 2))
    # edges as meanings: sum = symmetric difference, comparison = share exactly one mark
    N = len(F); A = np.array([[1.0 if len(set(a) & set(b)) == 1 else 0 for b in F] for a in F])
    P = np.eye(N) - 1.0 / N; r = max(abs(np.linalg.eigvals(P @ (A / (d - 2)) @ P)))
    good = abs(r - max(d - 4, 2) / (d - 2)) < 1e-9; ok &= good
    print('edges on %d marks (%d meanings): ratio %.4f, max(d-4,2)/(d-2) = %.4f %s' % (d, N, r, max(d - 4, 2) / (d - 2), 'ok' if good else 'MISMATCH'))
for k in (2, 3, 4):
    B = Bk(k)
    for name, extra in (('hyperbolic', 0), ('elliptic', 1)):
        def Q(x, extra=extra):
            q = sum(((x >> 2 * i) & 1) * ((x >> 2 * i + 1) & 1) for i in range(k))
            if extra: q += (x & 1) + ((x >> 1) & 1)
            return q & 1
        F = [x for x in range(1, 4 ** k) if Q(x)]
        print('quadratic set, %s form, rank %d (%d meanings): ratio %.4f' % (name, 2 * k, len(F), ratio(F, B)))
print(('PASS' if ok else 'FAIL') + ' the full-family ratio is 2^(1-k) and the edges ratio is max(d-4,2)/(d-2), as the graph spectra give')
