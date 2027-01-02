# Minimal exact signed-Pauli arithmetic and symplectic realization.
# A word is (p, x, z): i^p * X^x * Z^z  (all X factors left of all Z factors),
# x, z are bit masks over qubits.
def pc(v): return bin(v).count('1')
def mul(a, b):
    p, x, z = a; q, u, w = b
    return ((p + q + 2 * pc(z & u)) % 4, x ^ u, z ^ w)
def dag(a):
    p, x, z = a
    # (i^p X^x Z^z)^dagger = i^{-p} Z^z X^x = i^{-p} (-1)^{x.z} X^x Z^z
    return ((-p + 2 * pc(x & z)) % 4, x, z)
def comm(a, b):
    return (pc(a[1] & b[2]) + pc(a[2] & b[1])) % 2 == 0
def herm(x, z):
    return (pc(x & z) % 4, x, z)   # i^{x.z} X^x Z^z is Hermitian
def is_invol(a):
    return mul(a, a) == (0, 0, 0)
def is_scalar(a):
    return a[1] == 0 and a[2] == 0
def tensor(a, b, nb):
    # a on high qubits, b on the low nb qubits
    return ((a[0] + b[0]) % 4, (a[1] << nb) | b[1], (a[2] << nb) | b[2])
I = (0, 0, 0)
def prod(ws):
    r = I
    for w in ws: r = mul(r, w)
    return r

def realize(K):
    """K: list of n row bitmasks of a symmetric zero-diagonal binary matrix.
    Returns (q, labels) with labels[i] = (x_i, z_i) on q qubits such that the
    symplectic form of labels i, j equals K[i][j]; the radical maps to 0."""
    n = len(K)
    def B(u, v):   # bilinear form on F_2^n vectors given as masks
        s = 0
        for i in range(n):
            if u >> i & 1: s ^= pc(K[i] & v) & 1
        return s
    pairs = []
    # candidate vectors: unit vectors, made orthogonal to chosen pairs
    def proj(w):
        for (u, v) in pairs:
            a, b = B(w, v), B(w, u)
            if a: w ^= u
            if b: w ^= v
        return w
    rem = [1 << i for i in range(n)]
    while True:
        rem = [proj(w) for w in rem]
        found = None
        for s in range(len(rem)):
            for t in range(s + 1, len(rem)):
                if B(rem[s], rem[t]):
                    found = (s, t); break
            if found: break
        if not found: break
        s, t = found
        pairs.append((rem[s], rem[t]))
    q = len(pairs)
    labels = []
    for i in range(n):
        w = 1 << i; x = z = 0
        for k, (u, v) in enumerate(pairs):
            if B(w, v): x |= 1 << k
            if B(w, u): z |= 1 << k
        labels.append((x, z))
    # verify
    for i in range(n):
        for j in range(n):
            om = (pc(labels[i][0] & labels[j][1]) + pc(labels[i][1] & labels[j][0])) % 2
            assert om == (K[i] >> j & 1), "realize failed"
    return q, labels

def gf2rank(rows):
    B = {}
    for v in rows:
        while v:
            h = v.bit_length() - 1
            if h in B: v ^= B[h]
            else: B[h] = v; break
    return len(B)
