import itertools
from rounds import form
def meaning_rounds(start, m, D):
    B = form(m); M = [set(start)]; Nn = set(start)
    for d in range(1, D + 1):
        new = {u ^ v for u in Nn for v in M[-1] if B(u, v)}
        M.append(M[-1] | new); Nn = new
    return M, B
def cost(f, X, nbits):
    X = sorted(X); idx = {x: i for i, x in enumerate(X)}
    def mask(g): return sum(1 << i for i, x in enumerate(X) if g(x))
    par = lambda v: bin(v).count("1") & 1
    aff = set(mask(lambda x, a=a, c=c: par(x & a) ^ c) for a in range(1 << nbits) for c in (0, 1))
    affl = sorted(aff); F = mask(f)
    if F in aff: return 0
    if any((F ^ (a & b)) in aff for a in affl for b in affl): return 1
    return 2  # f is two products, so at most 2
for name, m, start in [("two pairs alone", 2, [1, 2, 4, 8]), ("two pairs, one link", 2, [1, 2, 4, 8, 5])]:
    M, B = meaning_rounds(start, m, 4)
    f = lambda x, B=B: (B(x, 1) & B(x, 2)) ^ (B(x, 4) & B(x, 8))
    print(name, [(d, len(X), cost(f, X, 4)) for d, X in enumerate(M)])
# three pairs with two links: meanings by depth, and the cost of p1q1+p2q2+p3q3 (3 products) -- check 0/1/2 only
M, B = meaning_rounds([1, 2, 4, 8, 16, 32, 5, 20], 3, 5)
print("three pairs, two links: meanings by depth", [len(X) for X in M])
M2, _ = meaning_rounds([1, 2, 4, 8, 16, 32], 3, 4); print("three pairs alone:", [len(X) for X in M2])
