"""Join 1 rest states, built from SPEC sections 1-5.
Rest-state reduction: at rest the stores are sigma_k = kappa arr/(lambda + kappa arr) (<1, no clamp).
Given sent s_k (n numbers) the u-equation is linear: A u = -f(s),  A = L - mu - tau*[core], f = tau a g(b(s)) on core.
So S_k = sum_x M(x,k) u(x) = -(Y^T f)_k with A^T Y = C (C = landing matrix). Solve n equations s = h(S(s)).
"""
import math, sys

class Model:
    def __init__(self, n, Rmax=6, mu_t=4.0, true_share=False, wd=0.5, wa=0.5):
        self.n = n; self.I = int(round(Rmax * n)); self.wd = wd; self.wa = wa
        self.tau = 36.0 / n**2; self.kappa = 36.0 / n**2; self.lam = 27.0 / n**2; self.mu = mu_t / n**2
        self.true_share = true_share
        n_ = n
        self.places = []; self.idx = {}
        for i in range(self.I):
            for j in range(min(i, n_ - 1) + 1):
                self.idx[(i, j)] = len(self.places); self.places.append((i, j))
        N = self.N = len(self.places)
        self.a = [self.share(i, j) * (i + 0.5) / n**3 for (i, j) in self.places]
        self.d = [(i - j) / n for (i, j) in self.places]
        self.core = [k for k, (i, j) in enumerate(self.places) if i < n]
        # links: list of (x, y, rate x->y, rate y->x)
        self.links = []
        for (i, j), x in self.idx.items():
            if (i + 1, j) in self.idx:
                y = self.idx[(i + 1, j)]
                P = 2 * (i + 1) / (2 * i + 1); Q = 2 * (i + 1) / (2 * i + 3)
                self.links.append((x, y, P / self.share(i, j), Q / self.share(i + 1, j)))
            if (i, j + 1) in self.idx:
                y = self.idx[(i, j + 1)]
                self.links.append((x, y, 1 / self.share(i, j), 1 / self.share(i, j + 1)))
        # landing weights: list per core place of (k, w)
        self.land = {}
        for x in self.core:
            i, j = self.places[x]
            self.land[x] = [(i, 1.0)] if i == j else [(i, wd), (j, wa)]
        self.omega = [(k + 0.5) / n**2 for k in range(n)]
        self.reach = [0.0] * n
        for x in self.core:
            for k, w in self.land[x]: self.reach[k] += self.a[x] * w
        self._buildY()

    def share(self, i, j):
        if j < i: return 1.0
        return 0.5 + (1.0 / (12 * (i + 0.5)) if self.true_share else 0.0)

    def band(self, transpose):
        N = self.N; bw = self.n + 1
        B = [[0.0] * (2 * bw + 1) for _ in range(N)]
        def add(r, c, v):
            if transpose: r, c = c, r
            B[r][c - r + bw] += v
        for x in range(N): add(x, x, -self.mu)
        for x in self.core: add(x, x, -self.tau)
        for (x, y, rxy, ryx) in self.links:
            add(x, x, -rxy); add(y, x, rxy)   # flow x->y
            add(y, y, -ryx); add(x, y, ryx)
        return B, bw

    def _buildY(self):
        B, bw = self.band(True); N = self.N
        for k in range(N):
            piv = B[k][bw]; rowk = B[k]
            for i in range(k + 1, min(N, k + bw + 1)):
                l = B[i][k - i + bw]
                if l == 0.0: continue
                l /= piv; B[i][k - i + bw] = l; rowi = B[i]; off = i - k
                for c in range(1, bw + 1):
                    if k + c >= N: break
                    rowi[bw + c - off] -= l * rowk[bw + c]
        self.LU = (B, bw)
        n = self.n
        self.Y = []  # Y[k] : vector over all places, A^T y = C[:,k]
        for k in range(n):
            rhs = [0.0] * N
            for x in self.core:
                for kk, w in self.land[x]:
                    if kk == k: rhs[x] += w
            self.Y.append(self.lusolve(rhs))
        self.Yc = [[Yk[x] for x in self.core] for Yk in self.Y]

    def lusolve(self, rhs):
        B, bw = self.LU; N = self.N; z = rhs[:]
        for i in range(N):
            s = z[i]
            for c in range(1, bw + 1):
                k = i - c
                if k < 0: break
                s -= B[i][bw - c] * z[k]
            z[i] = s
        for i in range(N - 1, -1, -1):
            s = z[i]
            for c in range(1, bw + 1):
                if i + c >= N: break
                s -= B[i][bw + c] * z[i + c]
            z[i] = s / B[i][bw]
        return z

    def solve_A(self, f):
        """u with A u = -f  (needs non-transposed factor)"""
        if not hasattr(self, 'LUn'):
            saveLU = self.LU
            B, bw = self.band(False); N = self.N
            for k in range(N):
                piv = B[k][bw]; rowk = B[k]
                for i in range(k + 1, min(N, k + bw + 1)):
                    l = B[i][k - i + bw]
                    if l == 0.0: continue
                    l /= piv; B[i][k - i + bw] = l; rowi = B[i]; off = i - k
                    for c in range(1, bw + 1):
                        if k + c >= N: break
                        rowi[bw + c - off] -= l * rowk[bw + c]
            self.LUn = (B, bw); self.LU = saveLU
        save = self.LU; self.LU = self.LUn
        u = self.lusolve([-v for v in f]); self.LU = save
        return u

    # rest map
    def h(self, k, S):
        arr = S / self.omega[k]; r = self.kappa * arr / (self.lam + self.kappa * arr)
        return r * S / self.reach[k]
    def dh(self, k, S):
        c = self.kappa / self.lam / self.omega[k]  # r = c S/(1+c S)
        # h = c S^2/((1+cS) reach)
        return (2 * c * S + c * c * S * S) / (1 + c * S)**2 / self.reach[k]

    def bvec(self, s):
        return [sum(w * s[k] for k, w in self.land[x]) for x in self.core]

    def S_of(self, s, gam):
        b = self.bvec(s)
        f = [self.tau * self.a[x] * gam * bb / (1 + bb) for x, bb in zip(self.core, b)]
        S = [-sum(Yk[c] * f[c] for c in range(len(f))) for Yk in self.Yc]
        return S, b, f

    def residual_jac(self, s, gam):
        n = self.n; S, b, f = self.S_of(s, gam)
        R = [s[k] - self.h(k, S[k]) for k in range(n)]
        # dS_k/ds_l = -sum_c Y[k][c] tau a g'(b) M(c,l); g' = gam/(1+b)^2
        J = [[0.0] * (n + 1) for _ in range(n)]
        gp = [self.tau * self.a[x] * gam / (1 + bb)**2 for x, bb in zip(self.core, b)]
        dg = [self.tau * self.a[x] * bb / (1 + bb) for x, bb in zip(self.core, b)]
        for k in range(n):
            Yk = self.Yc[k]; dhk = self.dh(k, S[k])
            row = [0.0] * n
            for c, x in enumerate(self.core):
                v = Yk[c] * gp[c]
                if v == 0.0: continue
                for l, w in self.land[x]: row[l] -= v * w
            for l in range(n): J[k][l] = (1.0 if k == l else 0.0) - dhk * row[l]
            dSg = -sum(Yk[c] * dg[c] for c in range(len(dg)))
            J[k][n] = -dhk * dSg
        return R, J, S

def gsolve(A, bvec):
    m = len(bvec); M = [row[:] + [bvec[i]] for i, row in enumerate(A)]
    for k in range(m):
        p = max(range(k, m), key=lambda i: abs(M[i][k])); M[k], M[p] = M[p], M[k]
        for i in range(k + 1, m):
            l = M[i][k] / M[k][k]
            if l:
                for j in range(k, m + 1): M[i][j] -= l * M[k][j]
    x = [0.0] * m
    for i in range(m - 1, -1, -1):
        x[i] = (M[i][m] - sum(M[i][j] * x[j] for j in range(i + 1, m))) / M[i][i]
    return x

def solve_fixed_gamma(mod, gam, s0, tol=1e-13, it=60):
    s = s0[:]; n = mod.n
    for _ in range(it):
        R, J, S = mod.residual_jac(s, gam)
        Jm = [row[:n] for row in J]
        ds = gsolve(Jm, [-r for r in R])
        lamb = 1.0
        s = [si + lamb * d for si, d in zip(s, ds)]
        if max(abs(d) for d in ds) < tol * (1 + max(abs(x) for x in s)): break
    return s

def solve_fixed_P(mod, P, s0, g0, tol=1e-13, it=80):
    """unknowns s, gam ; constraint log(sum s) = log P"""
    s = s0[:]; gam = g0; n = mod.n
    for _ in range(it):
        R, J, S = mod.residual_jac(s, gam)
        tot = sum(s)
        R2 = R + [tot - P]
        J2 = [row[:] for row in J] + [[1.0] * n + [0.0]]
        dx = gsolve(J2, [-r for r in R2])
        # damp to keep positivity
        lamb = 1.0
        while any(si + lamb * d <= 0 for si, d in zip(s, dx[:n])) and lamb > 1e-4: lamb *= 0.5
        s = [si + lamb * d for si, d in zip(s, dx[:n])]; gam += lamb * dx[n]
        if max(abs(d) for d in dx[:n]) < tol * max(s) and abs(dx[n]) < tol * abs(gam): break
    return s, gam

def measures(mod, s, gam):
    S, b, f = mod.S_of(s, gam)
    fu = [0.0] * mod.N
    for c, x in enumerate(mod.core): fu[x] = f[c]
    u = mod.solve_A(fu)
    n = mod.n
    U = sum(u); Uc = sum(u[x] for x in mod.core)
    M = sum(mod.d[x] * u[x] for x in range(mod.N)) / U
    Mc = sum(mod.d[x] * u[x] for x in mod.core) / Uc
    Lam = 0.0
    for j in range(n):
        x = mod.idx[(n - 1, j)]; y = mod.idx[(n, j)]
        P = 2 * n / (2 * n - 1); Q = 2 * n / (2 * n + 1)
        Lam += P / mod.share(n - 1, j) * u[x] - Q / mod.share(n, j) * u[y]
    made = sum(f)
    return dict(U=U, Uc=Uc, M=M, Mc=Mc, Lam_t=Lam * n * n, Lam_m=Lam, made=made,
                budget_made=mod.tau * Uc + mod.mu * U, budget_Lam=mod.mu * (U - Uc), u=u, S=S)
