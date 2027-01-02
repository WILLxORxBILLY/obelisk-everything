import sys, math, json

def wfun(i, n, beta, cap):
    x = abs(1 - (i + 0.5) / n) ** beta
    return min(1.0, x) if cap else x

def build(n, mode, beta, cap, mean, full):
    R = 3 * n  # bands 0..3n-1, centre radius up to (3n-1/2)/n
    idx = {}; amt = []
    if full:
        for i in range(R):
            for j in range(min(i, n - 1) + 1):
                s = 0.5 if j == i else 1.0
                idx[(i, j)] = len(amt)
                amt.append(s * (i + 0.5) / n**3 if i <= n - 1 else 0.0)
    else:
        for i in range(R):
            idx[(i, 0)] = len(amt)
            amt.append((i + 0.5) if i < n else 0.0)
    tot = sum(amt); amt = [a / tot for a in amt]
    share = {}
    for (i, j) in idx:
        share[(i, j)] = (0.5 if (full and j == i) else 1.0)
    w = [wfun(i, n, beta, cap) if mode else 1.0 for i in range(R)]
    links = []  # (p, q, rate p->q, rate q->p, isface)
    for (i, j), p in idx.items():
        if (i + 1, j) in idx:
            q = idx[(i + 1, j)]
            ro = 2 * (i + 1) / (2 * i + 1); ri = 2 * (i + 1) / (2 * i + 3)
            if mode == 'links':
                if mean == 'harm':
                    f = 2 * w[i] * w[i + 1] / (w[i] + w[i + 1])
                else:
                    f = 0.5 * (w[i] + w[i + 1])
                ro *= f; ri *= f
            elif mode == 'places':
                ro *= w[i]; ri *= w[i + 1]
            ro /= share[(i, j)]; ri /= share[(i + 1, j)]
            links.append((p, q, ro, ri, i == n - 1))
        if full and (i, j + 1) in idx:
            q = idx[(i, j + 1)]
            a, b = 1.0, 1.0
            if mode == 'places':
                a *= w[i]; b *= w[i]
            a /= share[(i, j)]; b /= share[(i, j + 1)]
            links.append((p, q, a, b, False))
    crossmask = [1 if i >= n else 0 for (i, j) in idx]
    order = sorted(idx.items(), key=lambda kv: kv[1])
    crossmask = [1 if k[0] >= n else 0 for k, v in order]
    return amt, links, crossmask

def run(n, mode, beta, cap=True, mean='harm', full=True, dt=0.1, T=0.25):
    u, links, cm = build(n, mode, beta, cap, mean, full)
    steps = int(round(T * n * n / dt))
    P = [l[0] for l in links]; Q = [l[1] for l in links]
    A = [l[2] for l in links]; B = [l[3] for l in links]
    face = [k for k, l in enumerate(links) if l[4]]
    L = len(links)
    for _ in range(steps):
        du = [0.0] * len(u)
        for k in range(L):
            p = P[k]; q = Q[k]
            f = A[k] * u[p] - B[k] * u[q]
            du[p] -= f; du[q] += f
        u = [x + dt * d for x, d in zip(u, du)]
    crossed = sum(x for x, c in zip(u, cm) if c)
    flux = n * n * sum(A[k] * u[P[k]] - B[k] * u[Q[k]] for k in face)
    return crossed, flux, sum(u), min(u)

if __name__ == '__main__':
    cfg = json.loads(sys.argv[1])
    out = []
    for c in cfg:
        r = run(**c)
        out.append((c, r))
        print(json.dumps(c), "crossed=%.5g flux=%.5g tot=%.8f min=%.3g" % r, flush=True)
