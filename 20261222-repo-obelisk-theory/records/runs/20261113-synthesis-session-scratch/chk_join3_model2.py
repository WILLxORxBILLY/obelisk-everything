import sys, math, json

def build(n, Rmax, share_kind='file'):
    I = int(round(Rmax * n))
    places = []
    for i in range(I):
        for j in range(min(i, n - 1) + 1):
            places.append((i, j))
    idx = {p: q for q, p in enumerate(places)}
    def share(i, j):
        if j < i: return 1.0
        if share_kind == 'file': return 0.5
        return 0.5 + 1.0 / (12 * (i + 0.5))
    a = [share(i, j) * (i + 0.5) / n**3 for (i, j) in places]
    d = [(i - j) / n for (i, j) in places]
    core = [q for q, (i, j) in enumerate(places) if i < n]
    edges = []  # (src, dst, rate, kind) kind: None, 'across', 'down'
    for (i, j) in places:
        if (i + 1, j) in idx:
            s, t = idx[(i, j)], idx[(i + 1, j)]
            P = 2 * (i + 1) / (2 * i + 1); Q = 2 * (i + 1) / (2 * i + 3)
            edges.append((s, t, P / share(i, j), None))
            edges.append((t, s, Q / share(i + 1, j), 'across' if i + 1 < n else None))
        if (i, j + 1) in idx:
            s, t = idx[(i, j)], idx[(i, j + 1)]
            edges.append((s, t, 1.0 / share(i, j), 'down' if i < n else None))
            edges.append((t, s, 1.0 / share(i, j + 1), None))
    return dict(n=n, I=I, places=places, idx=idx, a=a, d=d, core=core, edges=edges, share=share)

def landing(L, mode='split'):
    n = L['n']; Ml = []  # (x, k, w)
    for x in L['core']:
        i, j = L['places'][x]
        if i == j: Ml.append((x, i, 1.0))
        elif mode == 'split': Ml += [(x, i, 0.5), (x, j, 0.5)]
        elif mode == 'down': Ml.append((x, i, 1.0))
        else: Ml.append((x, j, 1.0))
    reach = [0.0] * n
    for x, k, w in Ml: reach[k] += L['a'][x] * w
    omega = [(k + 0.5) / n**2 for k in range(n)]
    return Ml, reach, omega

def make_rhs(L, Ml, reach, omega, gamma, kappa, lam, mu, theta, pull='both', always_on=False):
    n = L['n']; N = len(L['places'])
    plain = []; mult = []
    for (s, t, r, kind) in L['edges']:
        on = kind is not None and theta != 0 and (pull == 'both' or pull == kind)
        (mult if on else plain).append((s, t, r))
    core = L['core']
    Mx = {x: [] for x in core}
    for x, k, w in Ml: Mx[x].append((k, w))
    Mxl = [(x, Mx[x]) for x in core]
    def rhs(u, sig):
        S = [0.0] * n
        for x, k, w in Ml: S[k] += w * u[x]
        r = [min(1.0, max(0.0, s)) for s in sig]
        dsig = [kappa * (1 - r[k]) * S[k] / omega[k] - lam * sig[k] for k in range(n)]
        fac = [1.0] * N
        if mult:
            if always_on:
                for x in core: fac[x] = 1 + theta * gamma
            else:
                sent = [r[k] * S[k] / reach[k] for k in range(n)]
                for x, lst in Mxl:
                    b = 0.0
                    for k, w in lst: b += w * sent[k]
                    g = gamma * b / (1 + b) if b > 0 else 0.0
                    fac[x] = 1 + theta * g
        du = [-mu * v for v in u] if mu else [0.0] * N
        for s, t, rt in plain:
            f = rt * u[s]; du[s] -= f; du[t] += f
        for s, t, rt in mult:
            f = rt * u[s] * fac[s]; du[s] -= f; du[t] += f
        return du, dsig
    return rhs

def run(n=6, Rmax=20, gamma=4.0, kappa=1.0, lam=0.75, mu=0.0, theta=0.0, pull='both',
        always_on=False, E0=50.0, h=0.02, ts=(0.05, 0.25, 1, 5, 20), method="rk4", landing_mode="split", sig0=0.0):
    L = build(n, Rmax)
    Ml, reach, omega = landing(L, landing_mode)
    rhs = make_rhs(L, Ml, reach, omega, gamma, kappa, lam, mu, theta, pull, always_on)
    N = len(L['places']); core = L['core']; a = L['a']; dd = L['d']
    u = [0.0] * N
    for x in core: u[x] = E0 * a[x]
    sig = [sig0] * n
    U0 = sum(u)
    # face edges for Lambda
    idx = L['idx']; face = []
    for j in range(n):
        if (n, j) in idx:
            i = n - 1
            P = 2 * (i + 1) / (2 * i + 1); Q = 2 * (i + 1) / (2 * i + 3)
            face.append((idx[(n - 1, j)], idx[(n, j)], P / L['share'](n - 1, j), Q / L['share'](n, j)))
    def lam_of(u): return sum(p * u[s] - q * u[t] for s, t, p, q in face)
    mend = max(ts) * n * n
    nsteps = int(round(mend / h))
    out = {}; m = 0.0
    tsm = {int(round(t * n * n / h)): t for t in ts}
    Uc_prev = sum(u[x] for x in core) / U0
    thalf = tten = None; cumL = 0.0; lam_prev = lam_of(u)
    def record(t):
        Uc = sum(u[x] for x in core); U = sum(u)
        Mc = sum(dd[x] * u[x] for x in core) / Uc if Uc > 0 else float('nan')
        G = sum(dd[q] * u[q] for q in range(N))
        out[t] = dict(share=Uc / U0, Mcore=Mc, U=U / U0, M=G / U, cumL=cumL / U0,
                      u00=u[idx[(0, 0)]] / U0, sig=list(sig))
    for step in range(1, nsteps + 1):
        if method == 'rk4':
            k1u, k1s = rhs(u, sig)
            u2 = [x + 0.5 * h * y for x, y in zip(u, k1u)]; s2 = [x + 0.5 * h * y for x, y in zip(sig, k1s)]
            k2u, k2s = rhs(u2, s2)
            u3 = [x + 0.5 * h * y for x, y in zip(u, k2u)]; s3 = [x + 0.5 * h * y for x, y in zip(sig, k2s)]
            k3u, k3s = rhs(u3, s3)
            u4 = [x + h * y for x, y in zip(u, k3u)]; s4 = [x + h * y for x, y in zip(sig, k3s)]
            k4u, k4s = rhs(u4, s4)
            u = [x + h / 6 * (p + 2 * q + 2 * r + s) for x, p, q, r, s in zip(u, k1u, k2u, k3u, k4u)]
            sig = [x + h / 6 * (p + 2 * q + 2 * r + s) for x, p, q, r, s in zip(sig, k1s, k2s, k3s, k4s)]
        elif method == 'heun':
            k1u, k1s = rhs(u, sig)
            u2 = [x + h * y for x, y in zip(u, k1u)]; s2 = [x + h * y for x, y in zip(sig, k1s)]
            k2u, k2s = rhs(u2, s2)
            u = [x + h / 2 * (p + q) for x, p, q in zip(u, k1u, k2u)]
            sig = [x + h / 2 * (p + q) for x, p, q in zip(sig, k1s, k2s)]
        m = step * h
        lnow = lam_of(u); cumL += 0.5 * h * (lam_prev + lnow); lam_prev = lnow
        Uc = sum(u[x] for x in core) / U0
        if thalf is None and Uc <= 0.5:
            thalf = ((m - h) + h * (Uc_prev - 0.5) / (Uc_prev - Uc)) / n**2
        if tten is None and Uc <= 0.1:
            tten = ((m - h) + h * (Uc_prev - 0.1) / (Uc_prev - Uc)) / n**2
        Uc_prev = Uc
        if step in tsm: record(tsm[step])
    return dict(out=out, thalf=thalf, tten=tten)

if __name__ == '__main__':
    kw = json.loads(sys.argv[1])
    res = run(**kw)
    print(json.dumps(dict(args=kw, thalf=res['thalf'], tten=res['tten'],
          out={str(t): {k: (round(v, 6) if isinstance(v, float) else [round(z, 4) for z in v]) for k, v in o.items()}
               for t, o in sorted(res['out'].items())})))
