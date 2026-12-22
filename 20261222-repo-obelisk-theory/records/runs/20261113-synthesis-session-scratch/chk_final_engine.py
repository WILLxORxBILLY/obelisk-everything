"""Independent rebuild of the SPEC (chk_final). Pure Python, fixed-step RK4."""
import math


class Model:
    def __init__(self, n, Rmax, join, gamma, kappa=1.0, lam=0.75, mu=1/9, tau=1.0,
                 alpha=1.0, theta=0.0, across=True, down=True):
        self.n = n; self.join = join; self.gamma = gamma; self.kappa = kappa
        self.lam = lam; self.mu = mu; self.tau = tau; self.alpha = alpha
        self.theta = theta; self.across = across; self.down = down
        I = int(round(Rmax * n)); self.I = I
        idx = {}; places = []
        for i in range(I):
            for j in range(min(i, n - 1) + 1):
                idx[(i, j)] = len(places); places.append((i, j))
        self.idx = idx; self.places = places; N = len(places); self.N = N
        sh = lambda i, j: 1.0 if j < i else 0.5
        self.a = [sh(i, j) * (i + 0.5) / n**3 for (i, j) in places]
        self.d = [(i - j) / n for (i, j) in places]
        self.core = [x for x, (i, j) in enumerate(places) if i < n]
        self.iscore = [i < n for (i, j) in places]
        P = lambda i: 2 * (i + 1) / (2 * i + 1)
        Q = lambda i: 2 * (i + 1) / (2 * i + 3)
        # radius links: (x, y, rate x->y, rate y->x, y core?)
        self.rad = []
        self.dep = []
        for x, (i, j) in enumerate(places):
            if (i + 1, j) in idx:
                y = idx[(i + 1, j)]
                self.rad.append((x, y, P(i) / sh(i, j), Q(i) / sh(i + 1, j), i + 1 < n))
            if (i, j + 1) in idx:
                y = idx[(i, j + 1)]
                self.dep.append((x, y, 1 / sh(i, j), 1 / sh(i, j + 1), i < n))
        self.omega = [(k + 0.5) / n**2 for k in range(n)]
        # landing
        self.land = {}
        for x in self.core:
            i, j = places[x]
            self.land[x] = [(i, 1.0)] if i == j else [(i, 0.5), (j, 0.5)]
        self.reach = [0.0] * n
        for x in self.core:
            for k, w in self.land[x]:
                self.reach[k] += self.a[x] * w
        self.face = [(idx[(n - 1, j)], idx[(n, j)], P(n - 1) / sh(n - 1, j), Q(n - 1) / sh(n, j))
                     for j in range(n)] if I > n else []
        self.surf = [idx[(k, k)] for k in range(n)]

    def g(self, b):
        return self.gamma * b / (1 + b) if b > 0 else 0.0

    def aux(self, u, s):
        n = self.n
        r = [min(1.0, max(0.0, v)) for v in s]
        if self.join == 2:
            arr = [self.alpha * u[self.surf[k]] / self.omega[k] for k in range(n)]
        else:
            S = [0.0] * n
            for x in self.core:
                for k, w in self.land[x]:
                    S[k] += w * u[x]
            arr = [S[k] / self.omega[k] for k in range(n)]
        sent = [r[k] * arr[k] * self.omega[k] / self.reach[k] for k in range(n)]
        gb = {}
        for x in self.core:
            b = 0.0
            for k, w in self.land[x]:
                b += w * sent[k]
            gb[x] = self.g(b)
        return r, arr, gb

    def deriv(self, u, s):
        n = self.n
        r, arr, gb = self.aux(u, s)
        ds = [self.kappa * (1 - r[k]) * arr[k] - self.lam * s[k] for k in range(n)]
        du = [-self.mu * v for v in u]
        th = self.theta if self.join == 3 else 0.0
        ac = self.across and th != 0.0; dn = self.down and th != 0.0
        for (x, y, rxy, ryx, ycore) in self.rad:
            if ac and ycore:
                ryx = ryx * (1 + th * gb[y])
            f = rxy * u[x] - ryx * u[y]
            du[x] -= f; du[y] += f
        for (x, y, rxy, ryx, xcore) in self.dep:
            if dn and xcore:
                rxy = rxy * (1 + th * gb[x])
            f = rxy * u[x] - ryx * u[y]
            du[x] -= f; du[y] += f
        if self.join == 1:
            for x in self.core:
                du[x] += self.tau * (self.a[x] * gb[x] - u[x])
        elif self.join == 2:
            for x in self.core:
                du[x] += self.tau * self.a[x] * gb[x]
            for k in range(n):
                y = self.surf[k]
                du[y] -= (1 - r[k]) * self.alpha * u[y]
        return du, ds

    def step(self, u, s, h):
        k1u, k1s = self.deriv(u, s)
        u2 = [a + 0.5 * h * b for a, b in zip(u, k1u)]; s2 = [a + 0.5 * h * b for a, b in zip(s, k1s)]
        k2u, k2s = self.deriv(u2, s2)
        u3 = [a + 0.5 * h * b for a, b in zip(u, k2u)]; s3 = [a + 0.5 * h * b for a, b in zip(s, k2s)]
        k3u, k3s = self.deriv(u3, s3)
        u4 = [a + h * b for a, b in zip(u, k3u)]; s4 = [a + h * b for a, b in zip(s, k3s)]
        k4u, k4s = self.deriv(u4, s4)
        un = [a + h / 6 * (p + 2 * q + 2 * w + z) for a, p, q, w, z in zip(u, k1u, k2u, k3u, k4u)]
        sn = [a + h / 6 * (p + 2 * q + 2 * w + z) for a, p, q, w, z in zip(s, k1s, k2s, k3s, k4s)]
        return un, sn

    # measures
    def U(self, u): return sum(u)
    def Ucore(self, u): return sum(u[x] for x in self.core)
    def G(self, u): return sum(a * b for a, b in zip(u, self.d))
    def Mcore(self, u): return sum(u[x] * self.d[x] for x in self.core) / self.Ucore(u)
    def Lam(self, u): return sum(p * u[x] - q * u[y] for x, y, p, q in self.face)
    def made(self, u, s):
        r, arr, gb = self.aux(u, s)
        return sum(self.tau * self.a[x] * gb[x] for x in self.core)
    def taking(self, u, s):
        r = [min(1.0, max(0.0, v)) for v in s]
        return sum((1 - r[k]) * self.alpha * u[self.surf[k]] for k in range(self.n))

    def even_start(self, E0):
        u = [E0 * self.a[x] if self.iscore[x] else 0.0 for x in range(self.N)]
        return u, [0.0] * self.n

    def top_start(self, E):
        return [E * v for v in self.a], [1.0] * self.n
