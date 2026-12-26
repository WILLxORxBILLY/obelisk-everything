"""The Core's signed words, reproduced (the Core itself states and proves this; audit K): they are the Pauli group. Core (Dec 13) multiplies signed words (phase, x, z): bits
combine by XOR and the phase follows "phase: (phase + right.phase + (z.dot(right.x) ? 2 : 0)) % 4" (Q156). Implemented
exactly as written, for n = 1, 2, 3 places. Checked:
 1. it is a group (associative, identity, inverses);
 2. swapping two words changes the phase by 2 exactly when the profiles are other: w_u w_v = (-1)^B(u,v) w_v w_u, so
    "other" is "anticommute" by the Core's own rule, agreeing with the register's proposed reading (Q158); this is
    consistency of two collection sources, not an outside source-check;
 3. a real word's (phase 0) square has phase 2 (z . x), so the real words squaring to -1 are those with odd z . x:
    exactly the hyperbolic quadratic set (the so(2^n) family); with quarter-turn phases other words square to -1 too;
 4. the map (phase, x, z) -> i^phase X^x Z^z is a faithful homomorphism onto the Pauli group: the Core's signed words
    are the Pauli group (4 * 4^n elements; its irreducible form has size 2^n, finite Stone-von Neumann, standard);
 5. "both" squares to -1 exactly for other pairs: for any two words a, b that each square to +1, (ab)^2 = (-1)^B(a,b).
    So the F5 "both" of a positively related pair, realised as the product, is a quarter turn (square -1), and the four
    distinctions neither, is, isn't, both are 1, e1, e2, e1 e2: the basis of the plane's Clifford algebra.
Own code, Python 3, numpy."""
import itertools, numpy as np
def mul(a, b, n):
    (p, x, z), (q, x2, z2) = a, b
    dot = bin(z & x2).count('1') & 1
    return ((p + q + (2 if dot else 0)) % 4, x ^ x2, z ^ z2)
def B(u, v):            # u, v = (x, z) bitmasks; B = x.z' + z.x'
    return (bin(u[0] & v[1]).count('1') + bin(u[1] & v[0]).count('1')) & 1
X = np.array([[0, 1], [1, 0]], dtype=complex); Z = np.array([[1, 0], [0, -1]], dtype=complex)
def mat(w, n):
    p, x, z = w; M = np.array([[1]], dtype=complex)
    for i in range(n):
        M = np.kron(M, np.linalg.matrix_power(X, (x >> i) & 1))
    Zm = np.array([[1]], dtype=complex)
    for i in range(n):
        Zm = np.kron(Zm, np.linalg.matrix_power(Z, (z >> i) & 1))
    return (1j ** p) * M @ Zm
ok = True
for n in (1, 2, 3):
    G = [(p, x, z) for p in range(4) for x in range(2 ** n) for z in range(2 ** n)]
    e = (0, 0, 0)
    T = G if n <= 2 else G[::7]          # every triple for n = 1, 2; a sample for n = 3
    assoc = all(mul(mul(a, b, n), c, n) == mul(a, mul(b, c, n), n) for a, b, c in itertools.product(T, T, G))
    inv = all(any(mul(a, b, n) == e for b in G) for a in G)
    comm = all(mul(a, b, n)[0] == (mul(b, a, n)[0] + 2 * B(a[1:], b[1:])) % 4 and mul(a, b, n)[1:] == mul(b, a, n)[1:] for a in G[:4 ** n] for b in G[:4 ** n])
    sq = all(mul(a, a, n) == ((2 * (bin(a[1] & a[2]).count('1') & 1)) % 4, 0, 0) for a in G if a[0] == 0)
    hyp = {(x, z) for x in range(2 ** n) for z in range(2 ** n) if (x or z) and bin(x & z).count('1') & 1}
    minus = {(a[1], a[2]) for a in G if a[0] == 0 and mul(a, a, n) == (2, 0, 0)}
    Ms = {a: mat(a, n) for a in G}
    hom = all(np.allclose(Ms[mul(a, b, n)], Ms[a] @ Ms[b]) for a in G for b in (G if n <= 2 else G[::3]))
    faithful = len({Ms[a].round(9).tobytes() for a in G}) == len(G)
    plus = [a for a in G if mul(a, a, n) == e]
    both = all(mul(mul(a, b, n), mul(a, b, n), n) == ((2 * B(a[1:], b[1:])) % 4, 0, 0) for a in plus for b in plus)
    good = assoc and inv and comm and sq and minus == hyp and hom and faithful and both
    ok &= good
    print('n = %d: group %s; swap sign = (-1)^B %s; square sign = (-1)^(z.x) %s; squaring to -1 = hyperbolic set (%d) %s; faithful map onto Paulis (%d elements) %s;'
          ' (ab)^2 = (-1)^B for all words squaring to +1 (%d of them) %s' % (n, assoc and inv, comm, sq, len(hyp), minus == hyp, len(G), hom and faithful, len(plus), both))
print(('PASS' if ok else 'FAIL') + ' the Core signed words are the Pauli group: otherness is anticommutation, the square sign is the quadratic form of the so family, and the both of an other pair is a quarter turn')
