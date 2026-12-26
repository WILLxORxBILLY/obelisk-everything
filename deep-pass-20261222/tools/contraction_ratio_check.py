"""The contraction ratio of equal weight, family by family. At equal weight on a family where every meaning has m
positive pairs, a departure e moves to (1/m) A e, with A[w][u] = 1 when B(u, w) = 1 and u + w is in the family; the ratio
is the largest |eigenvalue| of that map on departures summing to zero.
 - full family of rank 2k: A is the comparison graph on the nonzero meanings (eigenvalues 2^(2k-1), +-2^(k-1)),
   m = 2^(2k-2), so the ratio is 2^(1-k);
 - edges on d marks: A is the triangular graph T(d) (pairs sharing one mark; eigenvalues 2(d-2), d-4, -2), m = d-2,
   so the ratio is max(d-4, 2)/(d-2) for d >= 5: it rises toward 1 (corrected after audit I-03);
 - quadratic sets (ones of a quadratic form refining B): besides 2m the graph has eigenvalues -2^(k-1), +2^(k-2)
   (elliptic) or +2^(k-1), -2^(k-2) (hyperbolic), checked at ranks 4 to 8; so the ratio is 2^(k-1)/m, which is
   2/(2^(k-1) + 1) (elliptic) or 2/(2^(k-1) - 1) (hyperbolic);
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
        S = set(F); A = np.array([[1.0 if (u != w and B(u, w) and (u ^ w) in S) else 0 for u in F] for w in F])
        ev = np.round(np.linalg.eigvalsh(A), 6); vals = sorted(set(ev)); m = A.sum(1)[0] / 2
        r = ratio(F, B) if len(F) > 6 else float('nan')
        sign = 1 if name == 'elliptic' else -1
        expect = 2 / (2 ** (k - 1) + sign) if len(F) > 6 else None
        fits = expect is None or abs(r - expect) < 1e-9
        nontriv = sorted(v for v in vals if abs(v - 2 * m) > 1e-6)
        spec = nontriv == sorted([-sign * 2.0 ** (k - 1), sign * 2.0 ** (k - 2)]) if len(F) > 6 else True
        ok &= fits and spec
        print('quadratic set, %s form, rank %d (%d meanings): m = %g positive pairs per meaning; eigenvalues %s; ratio %s%s' % (name, 2 * k, len(F), m, vals,
              'n/a (splits into silent pieces)' if expect is None else '%.4f = 2/(2^(k-1) %s 1)' % (r, '+' if sign > 0 else '-'), '' if fits and spec else ' MISMATCH'))
print(('PASS' if ok else 'FAIL') + ' the full-family ratio is 2^(1-k), the edges ratio max(d-4,2)/(d-2), and the quadratic ratio 2/(2^(k-1) +- 1), as the graph spectra give')
