"""If constructed terms count as items (D1: one kind of expression; D3: every other-tree is a query; F8: comparison
extends to generated queries; reading I: derivations are items), weigh all terms with n leaves drawn from the start U
equally. Reading a term by a probe p is the parity of its leaves' readings (F8 bilinearity), so the share reading 1 is
exactly (1 - (1 - 2r)^n) / 2, with r the share of U that p reads as 1 (the piling-up rule for XOR). Checked exactly for
several starts and n; and for any start that spans a nondegenerate space every nonzero probe has r > 0, so the share
tends to 1/2. Own code, Python 3, exact fractions."""
from fractions import Fraction as Fr
def space(k):
    def B(u, v):
        s = 0
        for i in range(k):
            a, b = (u >> 2 * i) & 1, (u >> 2 * i + 1) & 1
            c, d = (v >> 2 * i) & 1, (v >> 2 * i + 1) & 1
            s ^= (a & d) ^ (b & c)
        return s
    return list(range(2 ** (2 * k))), B
def dist(U, n):
    cur = {0: 1}
    for _ in range(n):
        nxt = {}
        for v, c in cur.items():
            for u in U: nxt[v ^ u] = nxt.get(v ^ u, 0) + c
        cur = nxt
    tot = sum(cur.values()); return {v: Fr(c, tot) for v, c in cur.items()}
ok = True
def check(name, c):
    global ok
    ok &= c; print(('PASS ' if c else 'FAIL ') + name)
cases = [(1, 'rank 2, minimal start', [1, 2]), (1, 'rank 2, full start', [1, 2, 3]), (2, 'rank 4, symplectic basis', [1, 2, 4, 8]),
         (2, 'rank 4, generic basis', [1, 2, 4, 9]), (2, 'rank 4, a degenerate start (spans 3 dims)', [1, 2, 4, 6]), (2, 'rank 4, full start', list(range(1, 16)))]
for k, name, U in cases:
    P, B = space(k)
    exact = True; limit = True
    for n in range(1, 13):
        d = dist(U, n)
        for p in P[1:]:
            r = Fr(sum(B(p, u) for u in U), len(U))
            share = sum(c for v, c in d.items() if B(p, v))
            exact &= share == (1 - (1 - 2 * r) ** n) / 2
            limit &= r > 0
    if 'degenerate' in name:
        check(' %-26s the formula holds exactly, but some probe reads all of the start as 0 (r = 0), so its share stays 0: the start must span' % name, exact and not limit)
    else:
        check(' %-26s share reading 1 = (1 - (1 - 2r)^n)/2 exactly for every probe and n = 1..12; every probe has r > 0, so it tends to 1/2' % name, exact and limit)
print('ALL PASS' if ok else 'SOME FAIL')
