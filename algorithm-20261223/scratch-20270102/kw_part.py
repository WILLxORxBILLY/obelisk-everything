# F01 / S13 midnight G01191 (09-sprint30e/Fork-S13-midnight-native-rate-reconstruction.md, lines 62 to 94): the ring duality
def kw_ok(n):
    N = 1 << n
    bit = lambda v, i: (v >> (i % n)) & 1
    dx = lambda x: sum(((bit(x, i) ^ bit(x, i + 1)) << i) for i in range(n))     # wire i between sites i and i+1
    H = np.array([[(-1) ** bin(y & dx(x)).count('1') for x in range(N)] for y in range(N)], dtype=np.int64)
    I = np.eye(N, dtype=np.int64)
    G = np.array([[1 if x2 == (x ^ (N - 1)) else 0 for x in range(N)] for x2 in range(N)], dtype=np.int64)
    Tm = np.array([[1 if x2 == sum(bit(x, i + 1) << i for i in range(n)) else 0 for x in range(N)] for x2 in range(N)], dtype=np.int64)
    Xi = lambda i: np.array([[1 if a == (b ^ (1 << i)) else 0 for b in range(N)] for a in range(N)], dtype=np.int64)
    Zi = lambda i: np.diag([(-1) ** bit(v, i) for v in range(N)]).astype(np.int64)
    s = 2 ** n      # D = 2^(-n/2) H, so D^T D = H^T H / 2^n and D^2 = H^2 / 2^n
    ok = np.array_equal(H.T @ H, s * (I + G)) and np.array_equal(H @ H.T, s * (I + G))
    ok &= np.array_equal(H @ G, H) and np.array_equal(G @ H, H)
    ok &= np.array_equal(H @ H, s * (Tm @ (I + G)))
    ok &= all(np.array_equal(Xi(i) @ H, H @ Zi(i) @ Zi((i + 1) % n)) and np.array_equal(H @ Xi(i), Zi((i - 1) % n) @ Zi(i) @ H) for i in range(n))
    return ok
report("F01 (S13 G01191): with H(y,x) = (-1)^(sum y_i (x_i + x_(i+1))) and D = 2^(-n/2) H on a ring, D^T D = D D^T = I + G, DG = GD = D, D^2 = T(I + G), X_i D = D Z_i Z_(i+1) and D X_i = Z_(i-1) Z_i D, exactly for n = 2 to 6",
       all(kw_ok(n) for n in range(2, 7)))
