# tracker #175. Agent-written (session e13cf057, 2026-11-12). The check run before the brief was written.
# Cheap tests B1, B2 (pure python): the cone with a hardening store beneath every patch.
# Patch: store rests at s = kI/(kI+lam), share = s, sends back s*I. Place answers g(b) = gam*b/(1+b).
import random, math
def lattice(n):
    pl = [(i, j) for i in range(n) for j in range(i + 1)]
    tri = [1.0 if j < i else 0.5 for i, j in pl]; mid = [(k + 0.5) / n for k in range(n)]
    return pl, tri, mid
def send(pl, a, w, p, n, kap, lam, gam, e):
    arr = [0.0] * n
    for x, (i, j) in enumerate(pl):
        t = a[x] * e[x]; arr[i] += p * t; arr[j] += (1 - p) * t
    I = [w[k] * arr[k] for k in range(n)]
    back = [kap * I[k] ** 2 / (kap * I[k] + lam) for k in range(n)]
    out = []
    for (i, j) in pl:
        b = p * back[i] + (1 - p) * back[j]; out.append(gam * b / (1 + b))
    return out, I
def run(pl, a, w, p, n, kap, lam, gam, e, iters=20000, tol=1e-11):
    for _ in range(iters):
        e2, I = send(pl, a, w, p, n, kap, lam, gam, e)
        d = max(abs(u - v) for u, v in zip(e, e2)); e = e2
        if d < tol: break
    return e, I
def flat(n):
    pl, tri, mid = lattice(n); return pl, tri, [1.0 / n] * n
def axis(n):
    pl, tri, mid = lattice(n)
    return pl, [tri[x] * mid[pl[x][0]] / n**2 for x in range(len(pl))], [n / mid[k] for k in range(n)]
kap, lam = 1.0, 0.25
fold = 2 + 4 * math.sqrt(lam / kap)
print(f"B1 FLAT slice, even split, kap={kap} lam={lam}: fold gain {fold}")
random.seed(7)
for n in (4, 8):
    pl, a, w = flat(n)
    for gam in (fold * 1.05, fold * 1.5, fold * 3):
        up = (gam / 2 - 1 + math.sqrt((gam / 2 - 1) ** 2 - 4 * lam / kap)) / 2 * 2  # level upper state u (u/2 solves the family)
        found = {}
        starts = [[gam] * len(pl)]
        for _ in range(60): starts.append([random.choice([0.0, random.uniform(0, gam)]) for _ in pl])
        for c in range(n): starts.append([gam if i >= c else 0.0 for (i, j) in pl])
        for c in range(n): starts.append([gam if j <= c else 0.0 for (i, j) in pl])
        for c in range(n): starts.append([gam if i <= c else 0.0 for (i, j) in pl])
        for s in starts:
            e, I = run(pl, a, w, 0.5, n, kap, lam, gam, s)
            key = tuple(round(x, 5) for x in e)
            found[key] = found.get(key, 0) + 1
        kinds = []
        for key, c in found.items():
            mx, mn = max(key), min(key)
            kinds.append(("silence" if mx < 1e-6 else ("level" if mx - mn < 1e-4 else f"NOT level: min={mn:.3f} max={mx:.3f} lit={sum(1 for x in key if x>1e-6)}/{len(key)}"), c))
        print(f" n={n} gam={gam:.3f}: upper level u={up:.5f}; resting states reached: {sorted(set(kinds), key=str)}")
print("B2 ROUND THE AXIS (arrivals as density per unit area), even split: least gain with a lit resting state, against bands")
for p in (0.5, 0.8):
  for n in (5, 10, 20, 40):
    pl, a, w = axis(n)
    lo, hi = 0.0, 50.0
    for _ in range(40):
        g = (lo + hi) / 2
        e, I = run(pl, a, w, p, n, kap, lam, g, [g] * len(pl), iters=4000, tol=1e-10)
        if max(e) > 1e-6: hi = g
        else: lo = g
    c = (1 - p) ** 2; kp = kap * (1 - p)
    pred = (1 / (n * c)) * (1 + 2 * math.sqrt(lam * c / kp))
    e, I = run(pl, a, w, p, n, kap, lam, hi * 1.05, [hi * 1.05] * len(pl), iters=4000)
    col0 = [e[x] for x, (i, j) in enumerate(pl) if j == 0]; rest = [e[x] for x, (i, j) in enumerate(pl) if j != 0] or [0]
    print(f" p={p} n={n}: fold gain ~ {hi:.4f}  (n*gain={n*hi:.3f}; column estimate {pred:.4f}); just above: e on places casting across to the band at A mean={sum(col0)/len(col0):.3f}, elsewhere max={max(rest):.3g}")
