"""Exact odd residual from the unchanged host. See RESIDUAL.md."""

from period import panels
from slowbasis import inverse
from carry import Grid, decompose, np, here, json
from wedge import smith


def section(A, q):
    m = 2**q
    h, w = A.shape
    A = A.copy() % m
    F = np.eye(h, dtype="int64")
    V = np.eye(w, dtype="int64")
    vals = []
    for i in range(h):
        B = A[i:, i:]
        s = B & -B
        s[s == 0] = m
        u, v = np.unravel_index(s.argmin(), s.shape)
        e = int(s[u, v])
        vals.append(e)
        assert e <= 4
        u += i
        v += i
        for X in (A, F):
            X[[u, i]] = X[[i, u]]
        for X in (A, V):
            X[:, [i, v]] = X[:, [v, i]]
        b = pow(int(A[i, i] // e), -1, m)
        col = A[:, i : i + 1] // e
        col[i] = 0
        for X in (A, F):
            X[i] = b * X[i] % m
            X[:] = (X - col * X[i : i + 1]) % m
        row = A[i : i + 1] // e
        row[0, i] = 0
        for X in (A, V):
            X[:] = (X - X[:, i : i + 1] * row) % m
    return V[:, :h] @ ((4 // np.array(vals))[:, None] * F) % m, V[:, h:], vals


def make(n, q):
    m = 2**q
    a = n.bit_length() - 1
    S, T, G = panels(n, q + a, True)
    E = S[:, :n]
    B = S[:, n:] % m
    D = G[n:, n:] // 8 % m
    assert not np.any(G[n:, n:] % 8)
    k = np.arange(1, n + 1)[:, None]
    w = k & -k
    cuts = np.vstack(
        [np.diff(np.eye(n, dtype="int64"), axis=0), np.eye(n, dtype="int64")[-1:]]
    )
    Z = cuts @ E // w
    R = inverse(Z, 2 ** (q + a))
    L = T[:, :n] @ R % 2 ** (q + a)
    assert not np.any(L % w.T)
    L = L // w.T @ cuts % m
    assert not np.any((L @ E - T[:, :n]) % m)
    M = (B @ D - L @ B) % m
    U, v, vs = section(M[:-1], q)
    assert np.array_equal(M[:-1] @ U % m, 4 * np.eye(n - 1)) and not np.any(M @ v % m)
    return L, B, D, U, v, vs


def prepare(g, q):
    n = g.n
    L, B, D, U, v, vs = make(n, q + 2)
    H = []
    W = []
    m = 2**q
    j = 2
    X = B
    Y = B
    while 3 * (j - 2) < q:
        if j == 2:
            X = X @ D % m
            Y = L @ Y % m
        X = X @ D % m
        Y = L @ Y % m
        Q = (X - Y) % m
        H.append(2 * Q @ U % m * 8 ** (j - 2) % m)
        W.append(Q @ v % m * 8 ** (j - 2) % m)
        j += 1

    def high(x, feed=True):
        y = g.trace(x)
        if feed:
            b = (y[1] - 8 * L @ y[0]) % m
            a = y[0]
            for j, h in enumerate(H):
                if j == 0:
                    a = 8 * L @ a % m
                a = 8 * L @ a % m
                y[j + 2] = (y[j + 2] - a - h @ b[:-1]) % m
        return y[2:]

    T = np.zeros((n, n, 1), dtype="int64")
    T[: len(W)] = W
    return high, T, vs, H


def val(x, q=40):
    a = int(np.bitwise_or.reduce(x.ravel()))
    return (a & -a).bit_length() - 1 if a else q


def complete(g, high, T, bits, save=False):
    n = g.n
    mod = 1 << bits
    # Off-diagonal columns are a complement of the slow graph.
    y = high(g.E)
    assert not np.any(y % 2)
    r, bad = g.repair((y // 2) % 2)
    assert not bad.any()
    X = g.E + 2 * r
    Y = high(X)
    assert not np.any(Y % 4)
    Y = Y // 4 % mod
    # Binary quotient of the enlarged high lattice. The row pivots in
    # the path section are implicit and do not require a host-sized stack.
    r, A = g.repair(Y % 2)
    J, K, L = decompose(A)
    eta = K.shape[1]
    assert L.shape[0] == eta
    if not eta:
        return dict(n=n, eta=0)
    # Deterministic test complement in the high *codomain*. Zero totals.
    rng = np.random.default_rng(20270102 + n)
    for attempt in range(64):
        Z = rng.integers(0, 2, (n, n, eta), dtype="int64")
        Z[:, -1] = -Z[:, :-1].sum(axis=1)
        P = L @ g.repair(Z % 2)[1] % 2
        if decompose(P)[1].shape[1] == 0:
            break
    else:
        # Deterministic fallback. Coordinate differences span the codomain.
        Z = np.zeros((n, n, 0), dtype="int64")
        P = np.zeros((eta, 0), dtype="int64")
        for k in range(n * (n - 1)):
            a, b = divmod(k, n - 1)
            probe = np.zeros((n, n, 1), dtype="int64")
            probe[a, b] = 1
            probe[a, -1] = -1
            test = np.hstack([P, L @ g.repair(probe % 2)[1] % 2])
            if not decompose(test)[1].shape[1]:
                P = test
                Z = np.concatenate([Z, probe], axis=2)
            if P.shape[1] == eta:
                break
    Q = inverse(P, 2) @ L % 2

    def reduce(y):
        # Keep the selected codomain complement unchanged at all digits.
        y = y.copy() % mod
        R = np.zeros((eta, y.shape[2]), dtype="int64")
        for i in range(bits):
            d = (y >> i) & 1
            c = Q @ g.repair(d)[1] % 2
            R += c << i
            t = (d - (Z @ c)) % 2
            j = J @ g.repair(t)[1] % 2
            u, err = g.repair((t - Y @ j) % 2)
            assert not err.any()
            y = (y - ((Z @ c + Y @ j + high(u)) << i)) % mod
            assert not np.any(y % (2 ** (i + 1)))
        assert not y.any()
        return R

    v = val(T)
    from impulse import wanted

    assert v == max(1, ((n - 1) & -(n - 1)).bit_length() - 2)
    assert g.mod >= mod * (1 << v)
    assert np.array_equal((T[0, :, 0] >> v) % 2, wanted(n))
    assert not np.any((T[1:] >> v) % 2)
    R = reduce(np.concatenate([Y @ K, T >> v], axis=2))
    assert not np.any(R[:, :eta] % 2)
    S = R.copy()
    S[:, :eta] //= 2
    ranks = smith(S, mod // 2)
    first = eta - decompose(S % 2)[2].shape[0]
    out = dict(
        n=n,
        eta=eta,
        slow_division=v,
        modulus=mod // 2,
        matrix=(S % (mod // 2)).tolist(),
        first_rank=first,
        smith=ranks,
    )
    if save:
        return out, (X, K, Z, Q, J, Y)
    return out


def certificate(n, bits=7, save=False):
    assert n >= 9 and n % 2
    prec = bits + max(3, (n - 1 & -(n - 1)).bit_length())
    assert prec + n.bit_length() + 2 <= 28
    g = Grid(n, prec)
    high, T, vs, H = prepare(g, prec)
    assert val(H[0]) >= 2 and val(T) >= 1
    return complete(g, high, T, bits, save)


if __name__ == "__main__":
    records = []
    for n in [9, 15, 25, 27, 33, 35, 39, 45, 49, 51, 63, 81, 105, 121, 125]:
        rec = certificate(n)
        if n <= 49:
            from transfer import defect

            assert rec["eta"] == defect(n)
        if rec["eta"]:
            assert len(rec["smith"]) == rec["eta"]
        records.append(rec)
        print(rec, flush=True)
    (here / "residual.json").write_text(json.dumps(records, indent=1) + "\n")
