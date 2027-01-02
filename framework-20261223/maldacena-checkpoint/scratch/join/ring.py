import itertools
from fractions import Fraction
def det(M):
    n = len(M); M = [[Fraction(x) for x in r] for r in M]; d = Fraction(1)
    for c in range(n):
        p = next((r for r in range(c, n) if M[r][c] != 0), None)
        if p is None: return 0
        if p != c: M[c], M[p] = M[p], M[c]; d = -d
        d *= M[c][c]
        for r in range(c + 1, n):
            f = M[r][c] / M[c][c]
            for k in range(c, n): M[r][k] -= f * M[c][k]
    return d
for L in range(3, 11):
    best = {}; vals = {}
    for s in itertools.product((1, -1), repeat=L):
        A = [[0] * L for _ in range(L)]
        for k in range(L):
            i, j = k, (k + 1) % L; A[i][j] = s[k]; A[j][i] = -s[k]
        D = det([[int(i == j) + A[i][j] for j in range(L)] for i in range(L)])
        flux = 1
        for x in s: flux *= x
        hol236 = (-1) ** L * flux        # step 236: product of (-a b) = (-1)^L times the product of the link signs ab
        vals.setdefault(hol236, set()).add(D)
    print(L, {h: sorted(v) for h, v in vals.items()})
