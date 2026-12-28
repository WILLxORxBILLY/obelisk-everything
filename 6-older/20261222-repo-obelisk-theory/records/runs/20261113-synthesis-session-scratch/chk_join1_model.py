import math

class Model:
    """Independent implementation of the SPEC (lens join1).
    kind: 'trunk' (core only, no medium) or 'join1'."""
    def __init__(s, n, Rmax=6, share='file', split='even', kind='join1',
                 tau=None, kappa=None, lam=None, mu=None):
        s.n = n
        s.kind = kind
        s.tau = 36.0/n**2 if tau is None else tau
        s.kappa = 36.0/n**2 if kappa is None else kappa
        s.lam = 27.0/n**2 if lam is None else lam
        s.mu = 4.0/n**2 if mu is None else mu
        I = int(round(Rmax*n))
        if kind == 'trunk':
            I = n
        s.I = I
        places = []
        for i in range(I):
            for j in range(min(i, n-1)+1):
                places.append((i, j))
        s.places = places
        s.idx = {p: k for k, p in enumerate(places)}
        N = len(places); s.N = N
        def sh(i, j):
            if j < i: return 1.0
            if share == 'file': return 0.5
            return 0.5 + 1.0/(12.0*(i+0.5))
        s.sh = [sh(i, j) for (i, j) in places]
        s.a = [s.sh[k]*(i+0.5)/n**3 for k, (i, j) in enumerate(places)]
        s.d = [(i-j)/float(n) for (i, j) in places]
        s.core = [k for k, (i, j) in enumerate(places) if i < n]
        s.iscore = [i < n for (i, j) in places]
        # moves: list of (src, dst, rate, kindflag)
        moves = []
        if kind != 'trunk':
            for k, (i, j) in enumerate(places):
                y = s.idx.get((i+1, j))
                if y is not None:
                    P = 2.0*(i+1)/(2*i+1); Q = 2.0*(i+1)/(2*i+3)
                    moves.append((k, y, P/s.sh[k], 'out'))
                    moves.append((y, k, Q/s.sh[y], 'in'))
                y = s.idx.get((i, j+1))
                if y is not None:
                    moves.append((k, y, 1.0/s.sh[k], 'down'))
                    moves.append((y, k, 1.0/s.sh[y], 'up'))
        s.moves = moves
        s.omega = [(k+0.5)/n**2 for k in range(n)]
        # landing
        s.M = {}
        for k in s.core:
            i, j = places[k]
            if i == j: s.M[k] = [(i, 1.0)]
            elif split == 'even': s.M[k] = [(i, 0.5), (j, 0.5)]
            elif split == 'down': s.M[k] = [(i, 1.0)]
            elif split == 'across': s.M[k] = [(j, 1.0)]
        s.reach = [0.0]*n
        for k in s.core:
            for (b, w) in s.M[k]:
                s.reach[b] += s.a[k]*w
        s.gamma = 6.0

    def arr_of(s, u):
        n = s.n; arr = [0.0]*n
        for k in s.core:
            for (b, w) in s.M[k]:
                arr[b] += w*u[k]
        return [arr[b]/s.omega[b] for b in range(n)]

    def gvals(s, r, arr):
        sent = [r[k]*arr[k]*s.omega[k]/s.reach[k] for k in range(s.n)]
        g = {}
        for k in s.core:
            b = sum(w*sent[q] for (q, w) in s.M[k])
            g[k] = s.gamma*b/(1+b) if b > 0 else 0.0
        return g

    def deriv(s, u, sig):
        n = s.n
        r = [min(1.0, max(0.0, x)) for x in sig]
        arr = s.arr_of(u)
        g = s.gvals(r, arr)
        du = [0.0]*s.N
        for (x, y, rt, f) in s.moves:
            fl = rt*u[x]
            du[x] -= fl; du[y] += fl
        if s.kind == 'join1':
            for k in range(s.N): du[k] -= s.mu*u[k]
        for k in s.core:
            du[k] += s.tau*(s.a[k]*g[k] - u[k])
        dsig = [s.kappa*(1-r[k])*arr[k] - s.lam*sig[k] for k in range(n)]
        return du, dsig

    def measures(s, u):
        U = sum(u); Uc = sum(u[k] for k in s.core)
        G = sum(s.d[k]*u[k] for k in range(s.N))
        Gc = sum(s.d[k]*u[k] for k in s.core)
        out = {'U': U, 'Uc': Uc, 'M': G/U if U else 0, 'Mc': Gc/Uc if Uc else 0}
        n = s.n
        if s.kind == 'join1':
            lam = 0.0
            for (x, y, rt, f) in s.moves:
                xi = s.places[x][0]; yi = s.places[y][0]
                if xi == n-1 and yi == n: lam += rt*u[x]
                if xi == n and yi == n-1: lam -= rt*u[x]
            out['Lambda'] = lam
        r = None
        return out

    # ---------- rest-state solver via arr fixed point ----------
    def build_green(s):
        """Solve (-L) u = e_x for each core x, L = netFlow - mu - tau*core."""
        N = s.N; n = s.n
        bw = n+1
        # dense band: A[row][col-row+bw]
        A = [[0.0]*(2*bw+1) for _ in range(N)]
        def add(r, c, v):
            A[r][c-r+bw] += v
        # -L: diag + sum out + mu + tau_core ; offdiag -rate(y->x) at (x,y)
        for (x, y, rt, f) in s.moves:
            add(x, x, rt)       # out of x
            add(y, x, -rt)      # into y from x
        for k in range(N):
            if s.kind == 'join1': add(k, k, s.mu)
            if s.iscore[k]: add(k, k, s.tau)
        # LU without pivoting (column diagonally dominant)
        for p in range(N):
            piv = A[p][bw]
            for r in range(p+1, min(N, p+bw+1)):
                f = A[r][p-r+bw]
                if f == 0.0: continue
                f /= piv
                A[r][p-r+bw] = f
                for c in range(p+1, min(N, p+bw+1)):
                    A[r][c-r+bw] -= f*A[p][c-p+bw]
        s.LU = A; s.bw = bw
        s.green = {}
        for x in s.core:
            e = [0.0]*N; e[x] = 1.0
            s.green[x] = s.lusolve(e)

    def lusolve(s, b):
        A = s.LU; bw = s.bw; N = s.N
        y = b[:]
        for r in range(N):
            acc = y[r]
            for c in range(max(0, r-bw), r):
                acc -= A[r][c-r+bw]*y[c]
            y[r] = acc
        for r in range(N-1, -1, -1):
            acc = y[r]
            for c in range(r+1, min(N, r+bw+1)):
                acc -= A[r][c-r+bw]*y[c]
            y[r] = acc/A[r][bw]
        return y

    def u_of_arr(s, arr):
        r = [s.kappa*x/(s.lam+s.kappa*x) for x in arr]
        g = s.gvals(r, arr)
        if s.kind == 'trunk':
            u = [0.0]*s.N
            for k in s.core: u[k] = s.a[k]*g[k]
            return u, r
        u = [0.0]*s.N
        for x in s.core:
            S = s.tau*s.a[x]*g[x]
            if S == 0: continue
            G = s.green[x]
            for k in range(s.N): u[k] += S*G[k]
        return u, r

    def resid(s, arr):
        u, r = s.u_of_arr(arr)
        a2 = s.arr_of(u)
        return [a2[k]-arr[k] for k in range(s.n)], u, r

    def newton(s, arr0, tol=1e-13, maxit=60):
        arr = arr0[:]
        n = s.n
        for it in range(maxit):
            F, u, r = s.resid(arr)
            nf = max(abs(x) for x in F)
            if nf < tol*max(1.0, max(abs(x) for x in arr)):
                return arr, u, r, True
            J = [[0.0]*n for _ in range(n)]
            for c in range(n):
                h = 1e-7*max(1e-3, abs(arr[c]))
                a2 = arr[:]; a2[c] += h
                F2 = s.resid(a2)[0]
                for rr in range(n): J[rr][c] = (F2[rr]-F[rr])/h
            dx = solve_dense(J, [-x for x in F])
            if dx is None: return arr, u, r, False
            arr = [arr[k]+dx[k] for k in range(n)]
            if min(arr) < 0 or any(math.isnan(x) for x in arr):
                return arr, u, r, False
        return arr, u, r, False

def solve_dense(A, b):
    n = len(b)
    M = [row[:]+[b[i]] for i, row in enumerate(A)]
    for p in range(n):
        q = max(range(p, n), key=lambda r: abs(M[r][p]))
        if abs(M[q][p]) < 1e-300: return None
        M[p], M[q] = M[q], M[p]
        for r in range(p+1, n):
            f = M[r][p]/M[p][p]
            for c in range(p, n+1): M[r][c] -= f*M[p][c]
    x = [0.0]*n
    for r in range(n-1, -1, -1):
        x[r] = (M[r][n]-sum(M[r][c]*x[c] for c in range(r+1, n)))/M[r][r]
    return x

def top_arr(m, E):
    return [E*m.reach[k]/m.omega[k] for k in range(m.n)]

def lit_rest(m, gamma, guess=None):
    m.gamma = gamma
    if guess is None:
        E = gamma
        guess = top_arr(m, E)
    arr, u, r, ok = m.newton(guess)
    return arr, u, r, ok

def least_gain(m, g0=6.0, step=0.2, minstep=2e-5):
    arr, u, r, ok = lit_rest(m, g0)
    assert ok
    g = g0
    while step > minstep:
        g2 = g - step
        a2, u2, r2, ok2 = lit_rest(m, g2, arr)
        if ok2 and sum(u2) > 1e-3*sum(u):
            g, arr, u = g2, a2, u2
        else:
            step /= 2
    return g-2*minstep if False else (g-step*2, g), arr

def rk4(m, u, sig, dt, T, stop=None):
    t = 0.0
    while t < T - 1e-12:
        k1u, k1s = m.deriv(u, sig)
        u2 = [u[i]+0.5*dt*k1u[i] for i in range(m.N)]; s2 = [sig[i]+0.5*dt*k1s[i] for i in range(m.n)]
        k2u, k2s = m.deriv(u2, s2)
        u3 = [u[i]+0.5*dt*k2u[i] for i in range(m.N)]; s3 = [sig[i]+0.5*dt*k2s[i] for i in range(m.n)]
        k3u, k3s = m.deriv(u3, s3)
        u4 = [u[i]+dt*k3u[i] for i in range(m.N)]; s4 = [sig[i]+dt*k3s[i] for i in range(m.n)]
        k4u, k4s = m.deriv(u4, s4)
        u = [u[i]+dt/6*(k1u[i]+2*k2u[i]+2*k3u[i]+k4u[i]) for i in range(m.N)]
        sig = [sig[i]+dt/6*(k1s[i]+2*k2s[i]+2*k3s[i]+k4s[i]) for i in range(m.n)]
        t += dt
        if stop is not None:
            res = stop(m, u, sig, t)
            if res is not None: return res, u, sig, t
    return None, u, sig, t

def euler(m, u, sig, dt, T, stop=None):
    t = 0.0
    while t < T - 1e-12:
        du, ds = m.deriv(u, sig)
        u = [u[i]+dt*du[i] for i in range(m.N)]
        sig = [sig[i]+dt*ds[i] for i in range(m.n)]
        t += dt
        if stop is not None:
            res = stop(m, u, sig, t)
            if res is not None: return res, u, sig, t
    return None, u, sig, t
