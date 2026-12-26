"""If constructed terms count as items (D1: one kind of expression; D3: every other-tree is a query; F8: comparison
extends to generated queries; reading I: derivations are items), weigh all terms with n leaves drawn from the start U
equally. Reading a term by a probe p is the parity of its leaves' readings (F8 bilinearity), so the share reading 1 is
exactly (1 - (1 - 2r)^n) / 2, with r the share of U that p reads as 1 (the piling-up rule for XOR). Checked exactly for
several starts and n. The share tends to 1/2 exactly when 0 < r < 1. A probe with r = 1 (it reads every start item as 1)
alternates 1, 0, 1, 0 for ever; one with r = 0 stays 0. Every basis start has a probe with r = 1, so fairness of all
readings needs a start where no probe reads all of it alike (corrected 2026-12-26 after audit H-01: the first version
tested only r > 0). Own code, Python 3, exact fractions."""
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
            limit &= 0 < r < 1
    fair = 'full start' in name
    check(' %-42s formula exact for every probe, n = 1..12; %s' % (name, 'every probe has 0 < r < 1, so every reading tends to 1/2' if fair else
          'some probe has r = 0 or r = 1, so its reading stays 0 or alternates 1, 0: not every reading tends to 1/2'), exact and (limit == fair))
print('ALL PASS' if ok else 'SOME FAIL')
