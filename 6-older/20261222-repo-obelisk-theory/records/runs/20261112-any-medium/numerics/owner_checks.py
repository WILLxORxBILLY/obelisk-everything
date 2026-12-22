# tracker #181. Agent-written (alpha-trion, session e13cf057, 2026-11-12). Float checks of the
# encoding only (no data): the bounds proved in AnyMedium.lean, evaluated on small lattices.
import math
def lattice(n):
    pl = [(i, j) for i in range(n) for j in range(i + 1)]
    tri = [1.0 if j < i else 0.5 for i, j in pl]
    return pl, tri
def top(M, iters=6000):
    n = len(M); v = [1.0] * n; lam = 0
    for _ in range(iters):
        w = [sum(M[k][l] * v[l] for l in range(n)) for k in range(n)]; lam = max(w); v = [x / lam for x in w]
    return lam
def trip(n, K, pl, tri):
    M = [[0.0] * n for _ in range(n)]
    for x in range(len(pl)):
        nz = [(k, a) for k, a in enumerate(K[x]) if a != 0.0]
        for k, a in nz:
            for l, b in nz: M[k][l] += tri[x] * a * b / n
    arr = [sum(tri[x] * K[x][k] for x in range(len(pl))) / n for k in range(n)]
    return M, arr
for n in (1, 2, 3, 4, 8, 16, 32):
    pl, tri = lattice(n)
    for name, K in [("sharp 0.7", [[(0.7 if k == i else 0) + (0.3 if k == j else 0) for k in range(n)] for (i, j) in pl]),
                    ("smear", [[(1.0 / (i - j + 1) if j <= k <= i else 0.0) for k in range(n)] for (i, j) in pl])]:
        M, arr = trip(n, K, pl, tri); lam = top(M)
        cs = sum(a * a for a in arr) / sum(arr)
        line = f"n={n:2d} {name:9s} mean={sum(arr)/n:.6f} CS-lower={cs:.4f} mu={lam:.4f} greatest={max(arr):.4f}"
        if name == "smear":
            H = sum(1.0 / (i + 1) for i in range(n))
            bound = math.log(2) + (1 + math.log(n)) / n
            line += f" arr0={arr[0]:.4f} (H_n-1/2)/n={(H-0.5)/n:.4f} bound ln2+(1+ln n)/n={bound:.4f} ok={max(arr) <= bound + 1e-12}"
        else:
            p = 0.7; g = 0.5 + abs(2*p-1)*(n-1)/(2*n); csf = 0.5 + (2*p-1)**2*(n*n-1)/(6*n*n)
            line += f" greatest formula={g:.4f} CS formula={csf:.4f}"
        print(line)
for n in (1, 2, 4, 8):
    vol = sum((1.0 if j < i else 0.5) * (i + 0.5) / n / n**2 for i in range(n) for j in range(i + 1))
    area = sum((k + 0.5) / n / n for k in range(n))
    print(f"axis n={n}: total volume={vol:.6f} formula={1/3 - 1/(12*n*n):.6f}; total area={area:.6f}; mean={vol/area:.6f} formula={2/3 - 1/(6*n*n):.6f}")
