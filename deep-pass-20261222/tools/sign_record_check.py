"""Why the sign: what in the Core's signed words is forced by otherness, and what is chosen. Signed words multiplied by
the Core rule (Q156), n = 1, 2, 3 places. Checked:
 1. the comparison is the sign picked up by moving one word past another: a x a^-1 = (-1)^B(a,x) x for all words, so
    "conjugate, read the sign" is "compare"; the commutator a b a^-1 b^-1 is the central sign (-1)^B(a,b);
 2. the signs form the centre, and dividing it out leaves exactly the meaning space: the centre is {i^k}, and words
    with the same bits differ only by it (G / centre has 4^n elements, the profiles);
 3. the swap sign (-1)^B holds by definition once the sign is to record the comparison (not an independent result);
    the square sign is a quadratic form Q with
    Q(u + v) = Q(u) + Q(v) + B(u, v), and there are 4^n such forms in exactly two classes by their number of zeros
    (the Arf invariant): 2^(n-1)(2^n + 1) zeros (Arf 0) or 2^(n-1)(2^n - 1) (Arf 1). The Core's AND crossing gives
    Q(u) = z . x, of Arf 0, whose ones are the hyperbolic set (so family); the elliptic set (sp family) is the ones of
    an Arf 1 form. So the two quadratic families are the two possible choices of square sign for real words. The sign is
    fixed by the two meanings, so it encodes the comparison's value, not whether a comparison was performed (audit K).
Own code, Python 3."""
import itertools
def mul(a, b):
    (p, x, z), (q, x2, z2) = a, b
    return ((p + q + (2 if bin(z & x2).count('1') & 1 else 0)) % 4, x ^ x2, z ^ z2)
def inv(a, G):
    return next(b for b in G if mul(a, b) == (0, 0, 0))
def B(u, v): return (bin(u[0] & v[1]).count('1') + bin(u[1] & v[0]).count('1')) & 1
ok = True
for n in (1, 2, 3):
    m = 2 ** n
    G = [(p, x, z) for p in range(4) for x in range(m) for z in range(m)]
    words = [(0, x, z) for x in range(m) for z in range(m)]
    I = {a: inv(a, G) for a in G}
    conj = all(mul(mul(a, b), I[a]) == (((b[0] + 2 * B(a[1:], b[1:])) % 4,) + b[1:]) for a in words for b in words)
    comm = all(mul(mul(mul(a, b), I[a]), I[b]) == ((2 * B(a[1:], b[1:])) % 4, 0, 0) for a in words for b in words)
    centre = [c for c in G if all(mul(c, g) == mul(g, c) for g in G)]
    cen_ok = sorted(centre) == [(k, 0, 0) for k in range(4)] and len({g[1:] for g in G}) == 4 ** n
    # quadratic refinements of B on V = (x, z) pairs
    V = [(x, z) for x in range(m) for z in range(m)]
    basis = [(1 << i, 0) for i in range(n)] + [(0, 1 << i) for i in range(n)]
    def from_basis(vals):   # Q on basis -> Q everywhere via Q(u+v) = Q(u)+Q(v)+B(u,v)
        Q = {(0, 0): 0}
        for k, b in enumerate(basis):
            for u in list(Q):
                w = (u[0] ^ b[0], u[1] ^ b[1])
                if w not in Q: Q[w] = (Q[u] + vals[k] + B(u, b)) % 2
        return Q
    forms = [from_basis(v) for v in itertools.product((0, 1), repeat=2 * n)]
    refine = all(Q[(u[0] ^ v[0], u[1] ^ v[1])] == (Q[u] + Q[v] + B(u, v)) % 2 for Q in forms for u in V for v in V)
    zeros = sorted({sum(1 for u in V if Q[u] == 0) for Q in forms})
    arf0, arf1 = m // 2 * (m + 1), m // 2 * (m - 1)
    core_Q = {u: bin(u[0] & u[1]).count('1') & 1 for u in V}
    core_arf0 = sum(1 for u in V if core_Q[u] == 0) == arf0
    sq = all(mul(w, w)[0] == 2 * core_Q[w[1:]] for w in words)
    ell = {u: (core_Q[u] + (u[0] & 1) + (u[1] & 1)) % 2 for u in V}
    ell_arf1 = sum(1 for u in V if ell[u] == 0) == arf1
    two_classes = zeros == sorted({arf0, arf1}) and len(forms) == 4 ** n
    good = conj and comm and cen_ok and refine and two_classes and core_arf0 and sq and ell_arf1
    ok &= good
    print('n = %d: conjugation sign = (-1)^B %s; commutator = central sign %s; centre = {i^k}, quotient = profiles %s; %d square-sign forms refining B %s,'
          ' in two classes by zeros %s; Core square sign = z.x (Arf 0) %s; elliptic form Arf 1 %s' % (n, conj, comm, cen_ok, len(forms), refine, zeros, core_arf0 and sq, ell_arf1))
print(('PASS' if ok else 'FAIL') + ' the comparison value is the sign picked up by moving one word past another; signs are the centre, beside the meanings;'
      ' the square sign of real words is one of two classes of choice, giving the so and sp families')
