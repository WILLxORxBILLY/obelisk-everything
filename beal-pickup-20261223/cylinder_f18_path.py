"""(1) the cylinder's radial chain is the square-shell reading of the walk on an n x n grid;
(2) is the n-step path (uniform, unit rates) an average of F18 turns, with blocks = the top
bits of the case?  If yes for n, the whole n-cylinder generator is one, on three copies:
grid walk on n^3 = path (+) path (+) path, read through (max(x, y), z).
"""
from fractions import Fraction as Fr
import numpy as np, time, io, contextlib, importlib.util
from f18_mixture import simplex
spec = importlib.util.spec_from_file_location("ctm", "cylinder_two_mirror.py"); mod = importlib.util.module_from_spec(spec)
with contextlib.redirect_stdout(io.StringIO()): spec.loader.exec_module(mod)

print("== 1. radial chain = shell max(x, y) of the n x n grid walk")
for n in (2, 3, 4, 5, 8):
    Lp = np.zeros((n, n))
    for i in range(n - 1): Lp[i, i+1] = Lp[i+1, i] = 1; Lp[i, i] -= 1; Lp[i+1, i+1] -= 1
    Lg = np.kron(Lp, np.eye(n)) + np.kron(np.eye(n), Lp)          # grid walk, uniform law
    shell = [max(x, y) for x in range(n) for y in range(n)]
    sz = [shell.count(i) for i in range(n)]
    C = np.zeros((n, n))                                          # compression: rate shell s -> shell t
    for a in range(n * n):
        for b in range(n * n):
            if a != b: C[shell[b], shell[a]] += Lg[b, a] / sz[shell[a]]
    for s in range(n): C[s, s] = -sum(C[t, s] for t in range(n) if t != s)
    r = [(2*i+1)/(2*n) for i in range(n)]; Lr = np.zeros((n, n))
    for i in range(n - 1):
        c = (i + 1) / n
        Lr[i, i+1] += c / r[i+1]; Lr[i+1, i] += c / r[i]; Lr[i, i] -= c / r[i]; Lr[i+1, i+1] -= c / r[i+1]
    print(f" n={n}: shell sizes {sz} (= 2i+1); difference from the cylinder's radial chain: {np.abs(C - Lr).max():.1e}")

def path_as_f18(m, n, labels, label):
    N = 1 << (2 * m)
    def Bf(x, y):
        s = 0
        for i in range(m): s ^= ((x >> 2*i) & 1) & ((y >> (2*i+1)) & 1) ^ ((x >> (2*i+1)) & 1) & ((y >> 2*i) & 1)
        return s
    blk = [labels(x) for x in range(N)]
    size = N // n
    assert all(blk.count(b) == size for b in range(n))
    cols, who = [], []
    for v in range(1, N):
        cnt = [0] * (n - 1); ok = True
        for x in range(N):
            if Bf(v, x) == 0: continue
            y = x ^ v
            if y < x: continue
            a, b = blk[x], blk[y]
            if a != b:
                if abs(a - b) != 1: ok = False; break
                cnt[min(a, b)] += 1
        if ok and any(cnt): cols.append(cnt); who.append(v)
    if not cols or any(all(c[i] == 0 for c in cols) for i in range(n - 1)):
        print(f" {label}: no valid actor set covers every link"); return None
    A = [[Fr(c[i]) for c in cols] for i in range(n - 1)]
    r = simplex(A, [Fr(size)] * (n - 1), [Fr(1)] * len(cols))
    if r[0] != 'optimal':
        print(f" {label}: {len(cols)} valid actors, no exact law"); return None
    law = [(who[i], r[1][i]) for i in range(len(who)) if r[1][i]]
    print(f" {label}: FOUND, total rate {r[2]} (half-mass bound {Fr(4*(n-1), n)}); law {[(format(v, f'0{2*m}b'), str(w)) for v, w in law]}")
    return law

print("\n== 2. the n-step path as an average of F18 turns")
gray = lambda x: x ^ (x >> 1)
inv_gray = {}
for b in range(64): inv_gray[gray(b)] = b
for m, n in ((1, 2), (2, 4), (3, 8), (4, 16)):
    top = 2 * m - (n.bit_length() - 1)
    path_as_f18(m, n, lambda x, t=top: x >> t, f"n={n}, GF(2)^{2*m}, blocks = top bits")
    path_as_f18(m, n, lambda x, t=top: inv_gray[x >> t], f"n={n}, GF(2)^{2*m}, blocks = top bits in Gray order")
    low = n.bit_length() - 1
    path_as_f18(m, n, lambda x, l=low: x & ((1 << l) - 1), f"n={n}, GF(2)^{2*m}, blocks = low bits")
