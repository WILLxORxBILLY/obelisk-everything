import sys; sys.dont_write_bytecode = True
exec(open('helpers_snapshot.py').read())
# (1) (1+2i)/sqrt5 is not a root of unity: (1+2i)^n = +-(1-2i)^n never holds (non-associate Gaussian primes); check n <= 2000 exactly
def gmul(a, b): return (a[0]*b[0]-a[1]*b[1], a[0]*b[1]+a[1]*b[0])
z = (1, 0); zc = (1, 0); ok_root = True
for n in range(1, 2001):
    z = gmul(z, (1, 2)); zc = gmul(zc, (1, -2))
    if z in (zc, (-zc[0], -zc[1]), (-zc[1], zc[0]), (zc[1], -zc[0])): ok_root = False
print("1: (1+2i)^n is never a unit times (1-2i)^n for n <= 2000, so (1+2w)/sqrt5 = exp(theta w) has theta/pi irrational and its powers fill the circle:", ok_root)
res = []
for cname, Jr in (('H+H', [2, 1, 8, 4]), ('K4', [14, 13, 11, 7]), ('J6', [36, 20, 11, 4, 2, 1])):
    nn = len(Jr); S = structures(Jr, nn)
    for c in ([0, 1, 3, 7, 15] if nn == 4 else [0, 63, 5, 17]):
        qv = S[c]; g, m = real_generators(Jr, nn, qv); d = 2 ** m
        odd = [g[v] for v in range(1, 1 << nn) if qv[v] == 1]; even = [g[v] for v in range(1, 1 << nn) if qv[v] == 0]
        unit_odd = all(np.allclose((np.eye(d) + 2 * w) @ (np.eye(d) + 2 * w).conj().T, 5 * np.eye(d)) for w in odd)
        unit_even = any(np.allclose((np.eye(d) + 2 * w) @ (np.eye(d) + 2 * w).conj().T, 5 * np.eye(d)) for w in even)
        def vec(A): return np.concatenate([A.real.ravel(), A.imag.ravel()])
        M = np.array([vec(w) for w in odd]); rk = np.linalg.matrix_rank(M)
        comm = [a @ b - b @ a for a in odd for b in odd]
        rk2 = np.linalg.matrix_rank(np.vstack([M, np.array([vec(x) for x in comm])]))
        a_ = arf(qv, nn); want = d * (d - 1) // 2 if a_ == 0 else d * (d + 1) // 2
        J, sign, null = theta_J(g, nn, m)
        fix = all(np.allclose(J @ ((np.eye(d) + 2 * w) / np.sqrt(5)).conj() @ np.linalg.inv(J), (np.eye(d) + 2 * w) / np.sqrt(5)) for w in odd)
        res.append((cname, c, a_, rk, rk2, want, unit_odd, not unit_even, fix))
ok = all(r[3] == r[4] == r[5] and r[6] and r[7] and r[8] for r in res)
print("2: for odd words w (q = 1) the element (1+2w)/sqrt5 is unitary and commutes with Theta; for even words it is not unitary; the real span of the odd words is already closed under commutators and equals dim so(2^m) (Arf 0) or usp(2^m) (Arf 1):", ok)
for r in res: print("   ", r)
