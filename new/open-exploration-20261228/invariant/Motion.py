"""Finite verification of Motion.md. Pure Python, no imports from the archive."""
from collections import Counter
from itertools import product


def span(rows):
    out = {0}
    for r in rows:
        if r not in out:
            out |= {x ^ r for x in out}
    return out


def laws(n):
    # Binary symplectic coordinates. The first basis vector is the unit.
    def cyclic(i, j, k):
        return min((i, j, k), (j, k, i), (k, i, j))

    triples = list(product(range(n), repeat=3))
    free = sorted({cyclic(*t) for t in triples if min(t)})
    for bits in product((0, 1), repeat=len(free)):
        form = dict(zip(free, bits))
        constants = [[0] * n for _ in range(n)]
        for i, j, k in triples:
            a, b, c = key = cyclic(i, j, k)
            if (form[key] if a else b ^ 1 == c):
                constants[i][j] |= 1 << (k ^ 1)
        # Associativity on basis triples.
        for i, j, k in triples:
            difference = 0
            for r in range(n):
                if constants[i][j] >> r & 1:
                    difference ^= constants[r][k]
                if constants[j][k] >> r & 1:
                    difference ^= constants[i][r]
            if difference:
                break
        else:
            yield constants, 1, 2


def cycle(m, laps):
    assert laps % 2 == 1
    length = m * laps
    size = (length + 1) * m
    c = [[0] * size for _ in range(size)]
    for i, j in product(range(size), repeat=2):
        k, start = divmod(i, m)
        l, other = divmod(j, m)
        if (start+k) % m == other and k+l <= length:
            c[i][j] = 1 << ((k+l)*m + start)
    return c, (1 << m)-1, ((1 << m)-1) << (m*length)


def join(x, y):
    c, e, w = x
    d, f, z = y
    n = len(c)
    a = [r+[0]*len(d) for r in c]+[[0]*n+[k << n for k in r] for r in d]
    return a, e | (f << n), w | (z << n)


def check(c, e, lam):
    n = len(c)
    basis = [1 << i for i in range(n)]
    A = set(range(1 << n))

    def mul(x, y):
        z = 0
        for i, j in product(range(n), repeat=2):
            if x >> i & y >> j & 1:
                z ^= c[i][j]
        return z

    table = [[mul(x, y) for y in range(len(A))] for x in range(len(A))]

    def m(x, y):
        return table[x][y]

    B = lambda x, y: (m(x, y) & lam).bit_count() % 2
    assert all(m(e,x) == m(x,e) == x and not B(x,x) for x in A)
    assert all(B(x,y)==B(y,x) for x in A for y in A)
    assert all(any(B(x,y) for y in basis) for x in A-{0})
    assert all(m(m(x,y),z)==m(x,m(y,z)) for x,y,z in product(basis, repeat=3))

    def ideal(rows, R):
        return span(m(m(a,t),b) for t in rows for a in R for b in R)

    # Split by central idempotents and classify without using the live graph.
    def predict(R, unit):
        for p in R-{0,unit}:
            if m(p,p)==p and all(m(p,x)==m(x,p) for x in R):
                S = predict({m(p,x) for x in R},p)
                Q = predict({m(p^unit,x) for x in R},p^unit)
                return {a^b for a in S for b in Q}
        U = {x for x in R if any(m(x,y)==unit for y in R)}
        T = ideal([unit ^ u for u in U],R)
        sq = span(m(x,y) for x in T for y in T)
        power = T
        for _ in range(n):
            power = span(m(x,y) for x in power for y in T)
        if power != {0} or len(T)**2 != len(sq)*len(R):
            return U
        # Component of d in each right coordinate of T/T² must be nonzero.
        coords = [p for p in R if m(p,p)==p and
                  len({m(p,x)^y for x in R for y in T})==2*len(T)]
        extra = {d for d in T if all(m(d,p) not in sq for p in coords)}
        assert extra and len(extra)==len(sq)
        return U | extra

    # Compare full and reduced alphabets. Delete letters greedily while the
    # remaining alphabet still generates all states as words from the unit.
    def reachable(letters):
        R = {e}
        while True:
            new = {m(x,a) for x in R for a in letters}
            if new <= R:
                return R
            R |= new

    def live(letters):
        R = A
        while True:
            W = {x for x in R if any(m(x,a) in R-{x} for a in letters)}
            if W == R:
                return R
            R = W

    letters = A.copy()
    for a in sorted(A):
        if reachable(letters-{a}) == A:
            letters.remove(a)
    moving = live(A)
    assert moving == live(letters)
    U = {x for x in A if e in table[x]}
    T = ideal([e^u for u in U], A)
    assert T == span(e^u for u in U)
    assert moving == {x for x in A if any(B(x,u)!=B(x,e) for u in U)}
    assert A-moving == {x for x in A if not any(B(x,y) for y in T)}
    protected = set()
    lack = {}
    for d in A:
        I = set(table[d])
        count = sum(m(x,d)==0 for x in moving)
        lack[d] = count
        assert count == len(A)//len(I) - len(A)//len(span(I | T))
        assert (count==0) == (T<=I)
        if not count:
            protected.add(d)
        for y in I:
            assert (d in table[y]) == (I == set(table[y]))
    assert protected == predict(A,e)
    for d in A:
        assert all(lack[y]>=2*lack[d] for y in table[d] if d not in table[y])
    reports = len(A)//len(span(A-protected))
    if any(m(p,p)==p for p in A-{0,e}):
        assert reports==1
    else:
        assert span(A-protected)==A-protected
        assert reports==len(A)//len(A-protected)
    return len(A),len(moving),len(protected),len(protected-U),reports


if __name__ == '__main__':
    for n in (2,4):
        counts = Counter(check(*case) for case in laws(n))
        assert sum(counts.values()) == (2 if n==2 else 80)
        print('dimension',n,'checked',sum(counts.values()),'laws')
    print('sizes (total, live, protected differences, protected nonunits, common report)')
    for m,q in [(1,1),(1,3),(2,1)]:
        print('cycle',m,q,check(*cycle(m,q)))
    for j in (1,3):
        print('product of cycles (1,1) and (1,%s)' % j,
              check(*join(cycle(1,1),cycle(1,j))))
