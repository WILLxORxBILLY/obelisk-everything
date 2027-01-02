"""If a comparison's outcome is kept as one bit that composes with `other`, what group results? Every one-bit record
rule beta (bilinear, beta(u, v) + beta(v, u) = B(u, v), so the commutator records the comparison) defines a group on
(bit, profile) with (s, u)(t, v) = (s + t + beta(u, v), u + v). Enumerated for n = 1 place (all 8 rules) and n = 2
(all 1024 rules). Checked: each is a group of order 2 * 4^n with the record bit as its centre, quotient the profiles,
and commutator (-1)^B; and they fall into exactly two isomorphism types, told apart by how many elements square to the
record bit (elements of order 4): the two extraspecial types, matching the two Arf classes of the square sign. At one
place the two types are the dihedral group of the square (real X, Z) and the quaternion group (i, j, k all squaring
to -1; i j = k is "both"). The Core counts the phase in quarter turns (mod 4), and its one-place group contains both
types, so with quarter turns the square-sign choice is absorbed. Own code, Python 3."""
import itertools
def Bform(u, v, n):   # u = (x, z) bitmasks
    return (bin(u[0] & v[1]).count('1') + bin(u[1] & v[0]).count('1')) & 1
ok = True
for n in (1, 2):
    m = 2 ** n
    V = [(x, z) for x in range(m) for z in range(m)]
    basis = [(1 << i, 0) for i in range(n)] + [(0, 1 << i) for i in range(n)]
    k = 2 * n
    Bm = [[Bform(basis[i], basis[j], n) for j in range(k)] for i in range(k)]
    coords = {}
    for u in V:
        c = [((u[0] >> i) & 1) for i in range(n)] + [((u[1] >> i) & 1) for i in range(n)]; coords[u] = c
    free = [(i, j) for i in range(k) for j in range(k) if i <= j]
    types = {}
    allgood = True
    for bits in itertools.product((0, 1), repeat=len(free)):
        b = [[0] * k for _ in range(k)]
        for (i, j), v in zip(free, bits): b[i][j] = v
        for i in range(k):
            for j in range(i): b[i][j] = (b[j][i] + Bm[i][j]) % 2
        beta = lambda u, v: sum(coords[u][i] * b[i][j] * coords[v][j] for i in range(k) for j in range(k)) % 2
        G = [(s, u) for s in (0, 1) for u in V]
        mul = lambda a, c: ((a[0] + c[0] + beta(a[1], c[1])) % 2, (a[1][0] ^ c[1][0], a[1][1] ^ c[1][1]))
        e = (0, (0, 0))
        inv = {a: next(c for c in G if mul(a, c) == e) for a in G}
        assoc = all(mul(mul(a, c), d) == mul(a, mul(c, d)) for a in G[::3] for c in G[::2] for d in G)
        comm = all(mul(mul(mul(a, c), inv[a]), inv[c]) == (Bform(a[1], c[1], n), (0, 0)) for a in G for c in G)
        centre = sorted(a for a in G if all(mul(a, g) == mul(g, a) for g in G)) == [(0, (0, 0)), (1, (0, 0))]
        allgood &= assoc and comm and centre
        order4 = sum(1 for a in G if mul(a, a) == (1, (0, 0)))
        types[order4] = types.get(order4, 0) + 1
    two = len(types) == 2
    ok &= allgood and two
    print('n = %d: %d one-bit record rules, all groups of order %d with the bit as centre and commutator (-1)^B: %s; isomorphism types by elements squaring to the bit: %s'
          % (n, sum(types.values()), 2 * 4 ** n, allgood, dict(sorted(types.items()))))
print('(at n = 1: 2 elements squaring to the bit = the dihedral group of the square; 6 = the quaternion group, i, j, k and their negatives)')
# the Core counts phase in quarter turns (mod 4): its one-place group holds both types
def cmul(a, b):
    (p, x, z), (q, x2, z2) = a, b
    return ((p + q + (2 if z & x2 else 0)) % 4, x ^ x2, z ^ z2)
real = [(p, x, z) for p in (0, 2) for x in (0, 1) for z in (0, 1)]
quat = [(0, 0, 0), (2, 0, 0)] + [((p + (1 if (x or z) else 0) + (1 if (x and z) else 0)) % 4, x, z) for p in (0, 2) for x, z in ((1, 0), (0, 1), (1, 1))]
closed = lambda S: all(cmul(a, b) in S for a in S for b in S)
sq_m1 = lambda S: sum(1 for a in S if cmul(a, a) == (2, 0, 0))
both = closed(real) and closed(quat) and sq_m1(real) == 2 and sq_m1(quat) == 6
ok &= both
print('the Core group at one place (phase in quarter turns) contains the dihedral type (real words: %d square to -1) and the quaternion type (%d square to -1): %s'
      % (sq_m1(real), sq_m1(quat), both))
print(('PASS' if ok else 'FAIL') + ' keeping the comparison outcome as one bit that composes with other gives exactly two groups: the two extraspecial types (dihedral or quaternion at one place);'
      ' counting the phase in quarter turns, as the Core does, holds both')
