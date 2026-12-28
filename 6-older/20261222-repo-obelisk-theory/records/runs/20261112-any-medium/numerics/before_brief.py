# tracker #181. Agent-written (session e13cf057, 2026-11-12). The check run before the brief was written.
# Cheap test: in a flat slice, for ANY medium that spreads a place's cast over surface cells without loss,
# is the round trip's largest value between the mean arrival (1/2) and the greatest arrival?
import random, math
def lattice(n):
    pl = [(i, j) for i in range(n) for j in range(i + 1)]
    tri = [1.0 if j < i else 0.5 for i, j in pl]
    return pl, tri
def top(M, iters=4000):
    n = len(M); v = [1.0] * n; lam = 0
    for _ in range(iters):
        w = [sum(M[k][l] * v[l] for l in range(n)) for k in range(n)]; lam = max(w); v = [x / lam for x in w]
    return lam, v
def trip(n, K, pl, tri):
    M = [[0.0] * n for _ in range(n)]
    for x in range(len(pl)):
        row = K[x]; nz = [(k, a) for k, a in enumerate(row) if a != 0.0]
        for k, a in nz:
            for l, b in nz: M[k][l] += tri[x] * a * b / n
    arr = [sum(M[k]) for k in range(n)]
    return M, arr
random.seed(11)
for n in (8, 16, 32):
    pl, tri = lattice(n)
    media = {}
    media["sharp, even split"] = [[(0.5 if k == i else 0) + (0.5 if k == j else 0) for k in range(n)] for (i, j) in pl]
    media["sharp, split 0.7"] = [[(0.7 if k == i else 0) + (0.3 if k == j else 0) for k in range(n)] for (i, j) in pl]
    media["even smearing over the strip"] = [[(1.0 / (i - j + 1) if j <= k <= i else 0.0) for k in range(n)] for (i, j) in pl]
    rnd = []
    for (i, j) in pl:
        w = [random.random() if j <= k <= i else 0.0 for k in range(n)]; s = sum(w); rnd.append([a / s for a in w])
    media["random spread over the strip"] = rnd
    rnd2 = []
    for (i, j) in pl:
        w = [random.random() ** 4 for k in range(n)]; s = sum(w); rnd2.append([a / s for a in w])
    media["random spread over the whole surface"] = rnd2
    for name, K in media.items():
        M, arr = trip(n, K, pl, tri); lam, v = top(M)
        print(f" n={n} {name}: mean arrival={sum(arr)/n:.6f}, greatest arrival={max(arr):.4f}, largest value={lam:.4f}, between: {sum(arr)/n - 1e-9 <= lam <= max(arr) + 1e-9}; threshold gain x share = {1/lam:.4f}")
print("ln 2 =", math.log(2))
