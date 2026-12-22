"""Self-contained verification of the 22-variable, 7-equation witness.

Paste-ready: only stdlib + numpy.  Call check_sharp_witness(); it raises
AssertionError on any failure and returns a dict of the verified facts.
"""
import numpy as np
from itertools import combinations


def check_sharp_witness(verbose=False):
    # Equations: 1-based variable numbers, last entry is the sign bit b,
    # meaning the product of the row is (-1)^b I.
    rows = [
        ([1, 2, 3, 4, 5, 6, 7, 8, 9], 0),
        ([1, 10, 11, 12, 13, 14, 15, 16, 17], 0),
        ([2, 3, 4, 10, 11, 18, 19, 20, 21], 0),
        ([5, 6, 12, 13, 14, 18, 19, 20, 22], 0),
        ([7, 8, 9, 15, 16, 17, 21, 22], 1),
        ([3, 8, 13, 16, 18, 20, 21, 22], 1),
        ([4, 6, 9, 11, 14, 17, 19, 20], 1),
    ]
    nvar, nq = 22, 8
    # Operator of variable k: i^p * prod_q X_q^{a_q} * prod_q Z_q^{c_q}, with
    # a_q = bit 2q and c_q = bit 2q+1 of w (all X factors to the left).
    words = [(0, 1), (0, 4), (0, 20), (0, 80), (0, 256), (0, 1280), (0, 5444),
             (0, 17492), (0, 21841), (0, 512), (0, 2560), (0, 8), (0, 40),
             (0, 160), (0, 35464), (0, 10408), (0, 43681), (0, 2), (0, 36866),
             (0, 24578), (2, 63554), (2, 62594)]
    # Every signed Pauli word is a monomial matrix (one nonzero entry per row,
    # entries in {+1,-1,+i,-i}).  Products are computed exactly by the
    # monomial rule (M N)[r,:] = M[r,c_r] N[c_r,:], so no floating-point
    # summation (and no BLAS) is involved; the full 256 x 256 matrices are
    # nevertheless formed and compared entrywise.
    def kron_all(ms):
        out = np.ones((1, 1), dtype=complex)
        for m in ms:
            out = np.kron(out, m)        # entries stay in {0,+-1}: exact
        return out

    def col_of(M):
        nz = M != 0
        assert np.all(nz.sum(axis=1) == 1), "not monomial"
        return nz.argmax(axis=1)

    def mul(M, N):
        c = col_of(M)
        return M[np.arange(M.shape[0]), c][:, None] * N[c, :]

    I2 = np.eye(2, dtype=complex)
    Xm = np.array([[0, 1], [1, 0]], dtype=complex)
    Zm = np.array([[1, 0], [0, -1]], dtype=complex)

    def op(p, w):
        xs = kron_all([Xm if (w >> (2 * q)) & 1 else I2 for q in range(nq)])
        zs = kron_all([Zm if (w >> (2 * q + 1)) & 1 else I2 for q in range(nq)])
        return [1, 1j, -1, -1j][p % 4] * mul(xs, zs)

    dim = 2 ** nq
    Id = np.eye(dim, dtype=complex)
    A = [op(p, w) for p, w in words]
    for M in A:
        assert set(np.unique(M)) <= {0, 1, -1, 1j, -1j}
        assert np.array_equal(M, M.conj().T), "not Hermitian"
        assert np.array_equal(mul(M, M), Id), "not an involution"
    for vs, b in rows:
        idx = [v - 1 for v in vs]
        for a, c in combinations(idx, 2):
            assert np.array_equal(mul(A[a], A[c]), mul(A[c], A[a])), ("row noncommuting", vs)
        prod = Id
        for a in idx:
            prod = mul(prod, A[a])
        assert np.array_equal(prod, (-1) ** b * Id), ("row product", vs)
    # Not a classical solution in disguise: some pair of variables anticommutes.
    assert any(np.array_equal(mul(A[a], A[c]), -mul(A[c], A[a]))
               for a, c in combinations(range(nvar), 2))

    # Incidence matrix over GF(2): rank, dependencies, classical consistency.
    inc = [sum(1 << (v - 1) for v in vs) for vs, _ in rows]
    signs = [b for _, b in rows]

    def gf2_rank(vecs):
        basis = {}
        for v in vecs:
            while v:
                h = v.bit_length() - 1
                if h in basis:
                    v ^= basis[h]
                else:
                    basis[h] = v
                    break
        return len(basis)

    rank = gf2_rank(inc)
    deps = [S for S in range(1, 1 << 7)
            if not np.bitwise_xor.reduce([inc[i] for i in range(7) if S >> i & 1])]
    assert rank == 6 and deps == [0b0011111], (rank, deps)
    assert sum(signs[:5]) % 2 == 1          # the unique dependency is odd
    # Hence no classical +-1 assignment exists: augmented rank exceeds rank.
    aug = [v | (b << nvar) for v, b in zip(inc, signs)]
    assert gf2_rank(aug) == rank + 1
    # Each variable occurs exactly twice in rows 1-5 (the pentagram circuit).
    occ = [sum(1 for vs, _ in rows[:5] if k in vs) for k in range(1, nvar + 1)]
    assert set(occ) == {2}
    facts = dict(dimension=dim, variables=nvar, equations=len(rows),
                 incidence_rank=rank, dependencies=deps, signs=signs)
    if verbose:
        print(facts)
    return facts


if __name__ == "__main__":
    print(check_sharp_witness(verbose=False))
    print("PASS")
