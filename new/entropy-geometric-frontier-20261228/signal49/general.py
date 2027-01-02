"""Exact all-rank formula controls and exhaustive small hyperbolic banks."""
from fractions import Fraction as Q

assert __debug__
for m in range(3, 11):
    s = 1 << m
    N = s*(s-1)//2
    k = s*(s-2)//4
    D = (s-2)*(s-1)//6
    assert k + s//2*D == s//4*(N-1-D)
    assert (s-2)*(s-1) == 6*D
    assert 4*N == 2*s*(s-1)
    assert 4*k+s == s*(s-1)
    assert N - (s-1) == 3*D
    assert (4*N*N - 4*(s-1)*k*s - (s-1)*s*s) == 0
    a, b2 = Q(1, s-1), Q(4*D, (s-1)**2)
    assert (1-a)*Q(2, 3) == b2
    assert b2 >= Q(4, 7) and D >= 7
    assert Q(s, 2*(s-2)) == Q(1, 2) + Q(s, 4*k)
    assert Q(N, 3*D) != 1  # dropping the all-ones correction changes the diagonal
    print('rank', 2*m, 'sites', N, 'degree', k, 'positive mode', D,
          'nominal', a*a, 'zero-miss limit', a*a+b2)
    if m > 5:
        continue

    def q(i):
        return ((i >> m) & i).bit_count() & 1

    def B(i, j):
        return (((i >> m) & j) ^ ((j >> m) & i)).bit_count() & 1

    bank = [i for i in range(s*s) if q(i)]
    assert len(bank) == N
    neighbors = {i: sum(B(i, j) << r for r, j in enumerate(bank)) for i in bank}
    assert all(h.bit_count() == k for h in neighbors.values())
    for i in bank:
        for j in bank:
            common = (neighbors[i] & neighbors[j]).bit_count()
            assert 8*common == s*s*(i == j) + 2*s*B(i, j) + s*(s-4)
            assert q(i ^ j) == B(i, j)
    for d in range(1, s*s):
        negatives = sum(B(j, d) << r for r, j in enumerate(bank))
        zsum = N - 2*negatives.bit_count()
        assert zsum == (2*q(d)-1)*s//2
        # Multiply 3 N P+ against the entire sign vector by bit intersections.
        # Result is -3 N s P+ e_d on charged d, and 0 on singular d.
        for j in bank:
            Az = k - 2*(neighbors[j] & negatives).bit_count()
            value = 2*(s-1)*Az + N*(1-2*B(j, d)) - (s-1)*zsum
            column = 2*(s-1)*B(j, d) + N*(j == d) - (s-1)
            assert value == -s*column*q(d)
    print('hyperbolic pair checks', N*N, 'signed component checks', N*(s*s-1))
