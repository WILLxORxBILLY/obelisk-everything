"""The two-anchor spectral compass encoder (UNIFIED-MODEL §7.7). Agent-written 2026-11-09 on Billy's order of about
15:56 CST, from the bridge session's COMPASS-ENCODER.md (E3 to E5, E8, E10) and PROOFS-FOR-THEORY.md T8, rebuilt here
in the standard library and checked against this folder's law (py/test_compass_spectral.py). Nothing is fitted: the
encoder is read in closed form from the eigenvectors of a matrix that commutes with the ring's shift once the
channels are in compass order.

Conventions (the law's): n = 24 cells, cell j at angle 15 j degrees; cell i is driven by cell i + 1 with weight
w_f = w_S + w_K and by cell i - 1 with w_b = w_S - w_K, so activity moves toward decreasing j (loop order) when w_K > 0.

  ring_coupling      W = w_f T + w_b T^T in compass order, (T v)_i = v_(i+1): a circulant (E3)
  predictor          K = C_1 C_0^+ from a channel record, the lag-1 linear predictor (E8; windows, E10)
  compass_mode       the eigenvector of largest real part, positive imaginary part, after the constant mode is set aside
  place              two anchors, not equal and not opposite (E4, T8): channel angles, cells, and the direction (E5)
  circulation        the second read of the direction, sum_i (J[i, i+1] - J[i+1, i]) = 2 n w_K (E5)

The linear algebra (Jacobi for symmetric matrices, Householder-Hessenberg and shifted QR for the general complex
eigenvalue problem, inverse iteration for eigenvectors) is written out because this folder uses the standard library
only. It was checked against numpy once (LAW-AS-NETWORK §11.3); numpy is not needed to run anything here.
"""
import cmath
import math

DEG = math.pi / 180.0


# ------------------------------------------------------------------------------------------ small linear algebra
def matmul(A, B):
    Bt = list(zip(*B))
    return [[sum(a * b for a, b in zip(row, col)) for col in Bt] for row in A]


def sym_eig(S, tol=1e-14, sweeps=100):
    """Cyclic Jacobi for a real symmetric matrix: (eigenvalues, eigenvectors as columns of V)."""
    n = len(S)
    A = [list(map(float, r)) for r in S]
    V = [[1.0 if i == j else 0.0 for j in range(n)] for i in range(n)]
    for _ in range(sweeps):
        off = sum(A[i][j] ** 2 for i in range(n) for j in range(n) if i != j)
        if off < tol * tol * max(1.0, sum(A[i][i] ** 2 for i in range(n))):
            break
        for p in range(n - 1):
            for q in range(p + 1, n):
                if abs(A[p][q]) < 1e-300:
                    continue
                th = (A[q][q] - A[p][p]) / (2 * A[p][q])
                t = (1.0 if th >= 0 else -1.0) / (abs(th) + math.sqrt(th * th + 1))
                c = 1 / math.sqrt(t * t + 1)
                s = t * c
                for k in range(n):
                    akp, akq = A[k][p], A[k][q]
                    A[k][p], A[k][q] = c * akp - s * akq, s * akp + c * akq
                for k in range(n):
                    apk, aqk = A[p][k], A[q][k]
                    A[p][k], A[q][k] = c * apk - s * aqk, s * apk + c * aqk
                for k in range(n):
                    vkp, vkq = V[k][p], V[k][q]
                    V[k][p], V[k][q] = c * vkp - s * vkq, s * vkp + c * vkq
    return [A[i][i] for i in range(n)], V


def pinv_sym(S, rcond=1e-10):
    """Moore-Penrose pseudo-inverse of a symmetric positive semidefinite matrix."""
    vals, V = sym_eig(S)
    top = max(abs(v) for v in vals)
    n = len(S)
    inv = [1.0 / v if abs(v) > rcond * top else 0.0 for v in vals]
    return [[sum(V[i][k] * inv[k] * V[j][k] for k in range(n)) for j in range(n)] for i in range(n)]


def _hessenberg(A):
    n = len(A)
    H = [[complex(x) for x in r] for r in A]
    for k in range(n - 2):
        x = [H[i][k] for i in range(k + 1, n)]
        alpha = math.sqrt(sum(abs(c) ** 2 for c in x))
        if alpha == 0.0:
            continue
        ph = x[0] / abs(x[0]) if abs(x[0]) > 0 else 1.0
        v = list(x)
        v[0] = x[0] + ph * alpha
        vn = math.sqrt(sum(abs(c) ** 2 for c in v))
        v = [c / vn for c in v]
        m = len(v)
        for j in range(n):
            s = sum(v[i].conjugate() * H[k + 1 + i][j] for i in range(m))
            for i in range(m):
                H[k + 1 + i][j] -= 2 * v[i] * s
        for i in range(n):
            s = sum(H[i][k + 1 + j] * v[j] for j in range(m))
            for j in range(m):
                H[i][k + 1 + j] -= 2 * s * v[j].conjugate()
    return H


def eigvals(A, tol=1e-14, maxit=100000):
    """All eigenvalues of a square real or complex matrix: Hessenberg form, then single-shift QR with Wilkinson
    shifts and deflation, working on the active block only."""
    H = _hessenberg(A)
    out, hi, it = [], len(H) - 1, 0
    while hi >= 0:
        if hi == 0:
            out.append(H[0][0])
            break
        lo = hi
        while lo > 0 and abs(H[lo][lo - 1]) > tol * (abs(H[lo][lo]) + abs(H[lo - 1][lo - 1]) + 1e-300):
            lo -= 1
        if lo == hi:
            out.append(H[hi][hi])
            hi, it = hi - 1, 0
            continue
        it += 1
        if it > maxit:
            raise RuntimeError("QR did not converge")
        a, b, c, d = H[hi - 1][hi - 1], H[hi - 1][hi], H[hi][hi - 1], H[hi][hi]
        disc = cmath.sqrt((a - d) * (a - d) / 4 + b * c)
        m1, m2 = (a + d) / 2 + disc, (a + d) / 2 - disc
        mu = m1 if abs(m1 - d) <= abs(m2 - d) else m2
        if it % 17 == 0:
            mu = d + abs(H[hi][hi - 1]) * (1 + 1j)            # exceptional shift
        for i in range(lo, hi + 1):
            H[i][i] -= mu
        rots = []
        for k in range(lo, hi):
            x, y = H[k][k], H[k + 1][k]
            r = math.sqrt(abs(x) ** 2 + abs(y) ** 2)
            cs, sn = (1.0, 0.0) if r == 0 else (x / r, y / r)
            rots.append((cs, sn))
            for j in range(k, hi + 1):                           # rows k, k+1 times G = [[cs*, sn*], [-sn, cs]]
                p, q = H[k][j], H[k + 1][j]
                H[k][j] = cs.conjugate() * p + sn.conjugate() * q
                H[k + 1][j] = -sn * p + cs * q
        for idx, k in enumerate(range(lo, hi)):                  # columns k, k+1 times G^H: R Q
            cs, sn = rots[idx]
            for i in range(lo, min(k + 2, hi) + 1):
                p, q = H[i][k], H[i][k + 1]
                H[i][k] = p * cs + q * sn
                H[i][k + 1] = -p * sn.conjugate() + q * cs.conjugate()
        for i in range(lo, hi + 1):
            H[i][i] += mu
    return out


def _solve(A, b):
    """Complex Gaussian elimination with partial pivoting."""
    n = len(A)
    M = [list(A[i]) + [b[i]] for i in range(n)]
    for k in range(n):
        p = max(range(k, n), key=lambda i: abs(M[i][k]))
        M[k], M[p] = M[p], M[k]
        piv = M[k][k]
        if abs(piv) < 1e-300:
            piv = M[k][k] = 1e-300
        for i in range(k + 1, n):
            f = M[i][k] / piv
            if f != 0:
                for j in range(k, n + 1):
                    M[i][j] -= f * M[k][j]
    x = [0j] * n
    for i in range(n - 1, -1, -1):
        x[i] = (M[i][n] - sum(M[i][j] * x[j] for j in range(i + 1, n))) / M[i][i]
    return x


def eigvec(A, lam, iters=3):
    """Unit eigenvector of A for an eigenvalue lam, by inverse iteration with a tiny offset."""
    n = len(A)
    scale = max(1.0, max(abs(complex(x)) for r in A for x in r))
    shift = lam + 1e-10 * scale * (1 + 1j)
    B = [[complex(A[i][j]) - (shift if i == j else 0) for j in range(n)] for i in range(n)]
    v = [complex(1.0 + 0.1 * math.sin(i + 1), 0.05 * math.cos(3 * i)) for i in range(n)]
    for _ in range(iters):
        v = _solve(B, v)
        nv = math.sqrt(sum(abs(c) ** 2 for c in v))
        v = [c / nv for c in v]
    return v


# ------------------------------------------------------------------------------------------ the encoder
def ring_coupling(n=24, wS=1.0, wK=0.5):
    W = [[0.0] * n for _ in range(n)]
    for i in range(n):
        W[i][(i + 1) % n] += wS + wK
        W[i][(i - 1) % n] += wS - wK
    return W


def permute(J, sigma):
    """Channels in unknown order: channel c is cell sigma[c]; J'[c][d] = J[sigma[c]][sigma[d]]."""
    return [[J[sigma[c]][sigma[d]] for d in range(len(sigma))] for c in range(len(sigma))]


def predictor(X, lag=1):
    """K = C_lag C_0^+ from a record X[s][c] (moments or windows by channels): the least-squares lag predictor, so
    C_0 and C_lag are taken over the same moments s = 0 .. T - lag - 1 (with C_0 over all T, a single front's
    predictor is not exactly the shift; CE5 caught that in the first draft)."""
    T, n = len(X), len(X[0])
    m = [sum(X[s][c] for s in range(T)) / T for c in range(n)]
    Z = [[X[s][c] - m[c] for c in range(n)] for s in range(T)]
    C0 = [[sum(Z[s][a] * Z[s][b] for s in range(T - lag)) / (T - lag) for b in range(n)] for a in range(n)]
    C1 = [[sum(Z[s + lag][a] * Z[s][b] for s in range(T - lag)) / (T - lag) for b in range(n)] for a in range(n)]
    return matmul(C1, pinv_sym(C0))


def compass_mode(K):
    """(eigenvalue, eigenvector) used by the encoder: set aside the eigenvector nearest the constant vector, then take
    the largest real part among eigenvalues with positive imaginary part (E3, E8)."""
    n = len(K)
    vals = eigvals(K)
    pairs = []
    for lam in vals:
        u = eigvec(K, lam)
        cos1 = abs(sum(u)) / math.sqrt(n)
        pairs.append((lam, u, cos1))
    const = max(range(len(pairs)), key=lambda k: pairs[k][2])
    rest = [p for k, p in enumerate(pairs) if k != const and p[0].imag > 1e-12]
    lam, u, _ = max(rest, key=lambda p: p[0].real)
    return lam, u


def _wrap(x):
    return (x + 180.0) % 360.0 - 180.0


def place(u, anchors, n=24, tie=1e-6):
    """Two anchors {channel: compass angle in degrees}, not equal and not opposite. Turn the eigenvector's angles so
    the first anchor sits at its angle; compare the second as read and as mirrored about the first; keep the closer.
    Returns dict(angles, cells, mirrored, misfit, other_misfit, ambiguous). ambiguous is True when both placements fit
    the second anchor equally well: exactly when the anchors are equal or opposite (E4, T8)."""
    (a, ta), (b, tb) = list(anchors.items())[:2]
    phi = [math.degrees(cmath.phase(z)) for z in u]
    read = [_wrap(p - phi[a]) + ta for p in phi]
    mirr = [-_wrap(p - phi[a]) + ta for p in phi]
    e_read, e_mirr = abs(_wrap(read[b] - tb)), abs(_wrap(mirr[b] - tb))
    mirrored = e_mirr < e_read
    ang = [x % 360.0 for x in (mirr if mirrored else read)]
    cells = [int(round(x / (360.0 / n))) % n for x in ang]
    return dict(angles=ang, cells=cells, mirrored=mirrored, misfit=min(e_read, e_mirr),
                other_misfit=max(e_read, e_mirr), ambiguous=abs(e_read - e_mirr) < tie)


def direction(lam, placed):
    """E5: +1 for loop order (w_K > 0), -1 for the reverse: the sign of the eigenvalue's imaginary part, reversed if
    the placement had to be mirrored."""
    s = 1 if lam.imag > 0 else -1
    return -s if placed["mirrored"] else s


def circulation(J, cells):
    """E5's second read on placed channels: J in cell order, sum_i (J[i, i+1] - J[i+1, i]) (= 2 n w_K for the law)."""
    n = len(cells)
    at = {c: k for k, c in enumerate(cells)}
    if len(at) < n:
        return None
    return sum(J[at[i]][at[(i + 1) % n]] - J[at[(i + 1) % n]][at[i]] for i in range(n))
