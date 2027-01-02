"""Local witnesses on the odd grids. See IMPULSE.md."""

from slowbasis import advanced, inverse, panels, np
from mirror import bar


def witness(n):
    # Endpoint coefficients on I, exterior normalized basis on E.
    r = n % 16
    if r in (5, 13):
        r = 5
    if r in (7, 15):
        r = 7
    l, r, a, b = {
        1: ("017111331004", "4440", "000204440004", "46"),
        9: ("017515771", "4440", "0006044", "42"),
        3: ("11355712", "04240", "44060046", "2067"),
        11: ("11351716", "04240", "44020042", "2067"),
        5: ("", "26601715", "", "640060"),
        7: ("", "40015752040", "", "400020446040"),
    }[r]

    def join(x, y):
        return np.array(
            list(map(int, x + "0" * (n - len(x) - len(y)) + y)), dtype="int64"
        )

    return join(l, r), join(a, b)


def wanted(n):
    z = np.zeros(n, dtype="int64")
    if n % 8 == 1:
        z[[0, 1, 6, 7]] = 1
    if n % 8 == 3:
        z[[0, 1, 6, 7, n - 3, n - 1]] = 1
    if n % 8 in (5, 7):
        z[[-5, -4]] = 1
    return z


def local(n):
    x, z = witness(n)
    S, T = advanced(n)
    B = S[:, n:]
    D = panels(n, 3, True)[2][n:, n:] // 8
    assert not np.any((B @ x - S[:, :n] @ z) % 8), ("read", n)
    y = T[:, n:] @ x - T[:, :n] @ z
    d = D @ x
    if n % 8 == 1:
        y[[0, 1]] -= 2
        y[-1] -= 4
        d[0] -= 2
        d[1] += 2
        e = np.zeros(n, dtype="int64")
        e[2:] = 3
        assert not np.any((B[:, 1] - e) % 4)
    else:
        assert np.any(x % 2)
    assert not np.any(y % 8), ("slope", n)
    assert not np.any(d % 2)
    J = d // 2 % 2
    # Check L B J using the mod-two prefix formula.
    f = B @ J % 2
    l = np.zeros_like(f)
    for k, v in enumerate((f[:-1] ^ f[1:]), 1):
        if v:
            assert k % 2 == 0
            l[:k] ^= 1
            if k % 4 == 2:
                l[k - 1 : k + 1] ^= 1
    assert np.array_equal((T[:, n:] @ J + l) % 2, wanted(n)), ("impulse", n)


def continued():
    s, _, p = bar(9, 5, 1)
    a, _, b = bar(9, 5, 9)
    assert not np.any(s[:, 0]) and not np.any(p[:, 0])
    assert np.array_equal(((a - s) // 8)[:, 0] % 2, [1] + [0] * 8)
    assert np.array_equal(((b - p) // 8)[:, 0] % 4, [3, 1] + [0] * 7)


def direct(n):
    from residual import make

    b = max(1, ((n - 1) & -(n - 1)).bit_length() - 2)
    L, B, D, U, v, vs = make(n, b + 5)
    w = (B @ D - L @ B) @ ((D @ v) % (2 ** (b + 1)))
    assert not np.any((D @ v) % 2**b)
    assert np.array_equal((w.ravel() >> b) % 2, wanted(n)), n


if __name__ == "__main__":
    continued()
    for n in range(41, 107, 2):
        local(n)
    for n in range(9, 42, 2):
        direct(n)
    print("Slow impulse, endpoint cuts and divided derivative verified")
