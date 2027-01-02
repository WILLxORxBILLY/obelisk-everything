# Independent implementation of Join 2 (join2 lens checker). Pure Python.
import math

class Model:
    def __init__(self, n, Rmax=6, share='file', tau=1.0, kappa=1.0, lam=0.75, mu=1/9,
                 alpha=1.0, rs=1.0, landing='both'):
        self.n = n; self.I = int(round(Rmax * n))
        self.tau, self.kappa, self.lam, self.mu, self.alpha, self.rs = tau, kappa, lam, mu, alpha, rs
        places = []
        for i in range(self.I):
            for j in range(min(i, n - 1) + 1):
                places.append((i, j))
        self.places = places
        self.idx = {p: q for q, p in enumerate(places)}
        def sh(i, j):
            if j < i: return 1.0
            return 0.5 if share == 'file' else 0.5 + 1.0 / (12 * (i + 0.5))
        self.share = [sh(i, j) for (i, j) in places]
        self.a = [self.share[q] * (i + 0.5) / n**3 for q, (i, j) in enumerate(places)]
        self.d = [(i - j) / n for (i, j) in places]
        self.core = [q for q, (i, j) in enumerate(places) if i < n]
        self.outside = [q for q, (i, j) in enumerate(places) if i >= n]
        self.surf = [self.idx[(k, k)] for k in range(n)]
        self.omega = [(k + 0.5) / n**2 for k in range(n)]
        P = lambda i: 2 * (i + 1) / (2 * i + 1)
        Q = lambda i: 2 * (i + 1) / (2 * i + 3)
        moves = []
        for (i, j), q in self.idx.items():
            if (i + 1, j) in self.idx:
                q2 = self.idx[(i + 1, j)]
                moves.append((q, q2, P(i) / self.share[q]))
                moves.append((q2, q, Q(i) / self.share[q2]))
            if (i, j + 1) in self.idx:
                q2 = self.idx[(i, j + 1)]
                moves.append((q, q2, 1 / self.share[q]))
                moves.append((q2, q, 1 / self.share[q2]))
        self.moves = moves
        self.outrate = [0.0] * len(places)
        for s, t, r in moves: self.outrate[s] += r
        # landing
        self.M = {}
        for q in self.core:
            i, j = places[q]
            if i == j: self.M[q] = [(i, 1.0)]
            elif landing == 'both': self.M[q] = [(i, 0.5), (j, 0.5)]
            elif landing == 'down': self.M[q] = [(i, 1.0)]
            else: self.M[q] = [(j, 1.0)]
        self.reach = [0.0] * n
        for q in self.core:
            for k, w in self.M[q]: self.reach[k] += self.a[q] * w
        self.face_moves = [(self.idx[(n - 1, j)], self.idx[(n, j)]) for j in range(n)] if self.I > n else []

    def rhs(self, u, sig, gamma):
        n = self.n; al = self.alpha
        r = [min(1.0, max(0.0, s)) for s in sig]
        sent = [self.rs * r[k] * al * u[self.surf[k]] / self.reach[k] for k in range(n)]
        du = [-(self.outrate[q] + self.mu) * u[q] for q in range(len(u))]
        for s, t, rt in self.moves:
            du[t] += rt * u[s]
        made = 0.0
        for q in self.core:
            b = 0.0
            for k, w in self.M[q]: b += w * sent[k]
            g = gamma * b / (1 + b) if b > 0 else 0.0
            m = self.tau * self.a[q] * g
            du[q] += m; made += m
        take = 0.0
        dsig = [0.0] * n
        for k in range(n):
            T = (1 - r[k]) * al * u[self.surf[k]]
            du[self.surf[k]] -= T; take += T
            arr = al * u[self.surf[k]] / self.omega[k]
            dsig[k] = self.kappa * (1 - r[k]) * arr - self.lam * sig[k]
        return du, dsig, made, take

    def measures(self, u, sig, gamma):
        du, dsig, made, take = self.rhs(u, sig, gamma)
        U = sum(u); Uc = sum(u[q] for q in self.core)
        G = sum(self.d[q] * u[q] for q in range(len(u)))
        Gc = sum(self.d[q] * u[q] for q in self.core)
        P = lambda i: 2 * (i + 1) / (2 * i + 1)
        Q = lambda i: 2 * (i + 1) / (2 * i + 3)
        n = self.n
        Lam = 0.0
        for j, (qa, qb) in enumerate(self.face_moves):
            Lam += P(n - 1) / self.share[qa] * u[qa] - Q(n - 1) / self.share[qb] * u[qb]
        return dict(U=U, Uc=Uc, Mc=Gc / Uc if Uc else 0, M=G / U if U else 0, Lam=Lam,
                    take=take, made=made, muU=self.mu * U, sig=list(sig),
                    res=max(max(abs(x) for x in du), max(abs(x) for x in dsig)))

    def rk4(self, u, sig, gamma, dt, steps):
        N = len(u); n = self.n
        for _ in range(steps):
            k1u, k1s, _, _ = self.rhs(u, sig, gamma)
            u2 = [u[q] + 0.5 * dt * k1u[q] for q in range(N)]; s2 = [sig[k] + 0.5 * dt * k1s[k] for k in range(n)]
            k2u, k2s, _, _ = self.rhs(u2, s2, gamma)
            u3 = [u[q] + 0.5 * dt * k2u[q] for q in range(N)]; s3 = [sig[k] + 0.5 * dt * k2s[k] for k in range(n)]
            k3u, k3s, _, _ = self.rhs(u3, s3, gamma)
            u4 = [u[q] + dt * k3u[q] for q in range(N)]; s4 = [sig[k] + dt * k3s[k] for k in range(n)]
            k4u, k4s, _, _ = self.rhs(u4, s4, gamma)
            u = [u[q] + dt / 6 * (k1u[q] + 2 * k2u[q] + 2 * k3u[q] + k4u[q]) for q in range(N)]
            sig = [sig[k] + dt / 6 * (k1s[k] + 2 * k2s[k] + 2 * k3s[k] + k4s[k]) for k in range(n)]
        return u, sig

    def heun(self, u, sig, gamma, dt, steps):
        N = len(u); n = self.n
        for _ in range(steps):
            k1u, k1s, _, _ = self.rhs(u, sig, gamma)
            u2 = [u[q] + dt * k1u[q] for q in range(N)]; s2 = [sig[k] + dt * k1s[k] for k in range(n)]
            k2u, k2s, _, _ = self.rhs(u2, s2, gamma)
            u = [u[q] + 0.5 * dt * (k1u[q] + k2u[q]) for q in range(N)]
            sig = [sig[k] + 0.5 * dt * (k1s[k] + k2s[k]) for k in range(n)]
        return u, sig

    # ---------- direct rest solve: eliminate the linear outside exactly ----------
    def build_outside(self):
        n = self.n; out = self.outside
        No = len(out); pos = {q: p for p, q in enumerate(out)}
        bw = n + 1
        # dense-band matrix A (No x No) stored as dict rows; small enough to store full rows in band
        A = [dict() for _ in range(No)]
        for p, q in enumerate(out):
            A[p][p] = -(self.outrate[q] + self.mu)
        for s, t, rt in self.moves:
            if t in pos and s in pos:
                A[pos[t]][pos[s]] = A[pos[t]].get(pos[s], 0.0) + rt
        # rhs columns: core face sources
        cols = []
        for j, (qa, qb) in enumerate(self.face_moves):
            rt = [rr for (s, t, rr) in self.moves if s == qa and t == qb][0]
            b = [0.0] * No; b[pos[qb]] = -rt
            cols.append(b)
        X = self._band_solve(A, cols, No, bw)
        self.Xout = X  # X[j][p]: outside value per unit u(n-1,j)
        self.opos = out

    def _band_solve(self, A, cols, N, bw):
        # Gaussian elimination without pivoting (matrix is column diagonally dominant)
        A = [dict(r) for r in A]; B = [list(c) for c in cols]
        for k in range(N):
            piv = A[k][k]
            for r in range(k + 1, min(N, k + bw + 1)):
                if k in A[r]:
                    f = A[r][k] / piv
                    del A[r][k]
                    for c, v in A[k].items():
                        if c > k: A[r][c] = A[r].get(c, 0.0) - f * v
                    for b in B: b[r] -= f * b[k]
        X = []
        for b in B:
            x = [0.0] * N
            for k in range(N - 1, -1, -1):
                s = b[k]
                for c, v in A[k].items():
                    if c > k: s -= v * x[c]
                x[k] = s / A[k][k]
            X.append(x)
        return X

    def full_from_core(self, ucore):
        u = [0.0] * len(self.places)
        for p, q in enumerate(self.core): u[q] = ucore[p]
        n = self.n
        for j in range(n):
            v = u[self.idx[(n - 1, j)]]
            if v != 0.0:
                X = self.Xout[j]
                for p, q in enumerate(self.opos): u[q] += X[p] * v
        return u

    def reduced(self, z, gamma=None, target=None):
        # z = [gamma?] + sig + ucore
        n = self.n; off = 0
        if target is not None:
            gamma = z[0]; off = 1
        sig = z[off:off + n]; uc = z[off + n:]
        u = self.full_from_core(uc)
        du, ds, _, _ = self.rhs(u, sig, gamma)
        F = list(ds) + [du[q] for q in self.core]
        if target is not None: F.append(sum(uc) - target)
        return F

    def newton(self, z, gamma=None, target=None, tol=1e-12, maxit=40):
        for it in range(maxit):
            F = self.reduced(z, gamma, target)
            nf = max(abs(x) for x in F)
            if nf < tol: return z, True
            N = len(z); J = [[0.0] * N for _ in range(N)]
            for c in range(N):
                h = 1e-7 * max(1.0, abs(z[c]))
                zz = list(z); zz[c] += h
                F2 = self.reduced(zz, gamma, target)
                for r in range(N): J[r][c] = (F2[r] - F[r]) / h
            dz = solve(J, [-x for x in F])
            if dz is None: return z, False
            z = [z[c] + dz[c] for c in range(N)]
            if any(x != x for x in z): return z, False
        F = self.reduced(z, gamma, target)
        return z, max(abs(x) for x in F) < 1e-8

def solve(A, b):
    N = len(b); A = [list(r) + [b[i]] for i, r in enumerate(A)]
    for k in range(N):
        p = max(range(k, N), key=lambda r: abs(A[r][k]))
        if abs(A[p][k]) < 1e-300: return None
        A[k], A[p] = A[p], A[k]
        for r in range(k + 1, N):
            f = A[r][k] / A[k][k]
            if f:
                Ar = A[r]; Ak = A[k]
                for c in range(k, N + 1): Ar[c] -= f * Ak[c]
    x = [0.0] * N
    for k in range(N - 1, -1, -1):
        s = A[k][N] - sum(A[k][c] * x[c] for c in range(k + 1, N))
        x[k] = s / A[k][k]
    return x
