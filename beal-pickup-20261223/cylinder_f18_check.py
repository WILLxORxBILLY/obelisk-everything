"""Independent check of the n = 2 result, and what each actor does."""
import numpy as np
from fractions import Fraction as Fr
import importlib.util, io, contextlib
_spec = importlib.util.spec_from_file_location("ctm", "cylinder_two_mirror.py"); _mod = importlib.util.module_from_spec(_spec)
with contextlib.redirect_stdout(io.StringIO()): _spec.loader.exec_module(_mod)
cylinder = _mod.cylinder
m, N = 2, 16
def Bf(x, y):
    s = 0
    for i in range(m): s ^= ((x >> 2*i) & 1) & ((y >> (2*i+1)) & 1) ^ ((x >> (2*i+1)) & 1) & ((y >> 2*i) & 1)
    return s
T = lambda v, x: x ^ (v if Bf(v, x) else 0)
blk = {}
for s, xs in {"A": [1, 2], "B": [3, 5], "C": [0, 4, 6, 7, 8, 11], "D": [9, 10, 12, 13, 14, 15]}.items():
    for x in xs: blk[x] = s
site = {"A": (0, 0), "B": (0, 1), "C": (1, 0), "D": (1, 1)}
sites, idx, pi, W, Wo, Ro = cylinder(2)
Wf = np.zeros((4, 4))                       # exact compression of (T_7 + T_9)/2, as fractions
Wfr = [[Fr(0)] * 4 for _ in range(4)]
size = {s: sum(1 for x in blk if blk[x] == s) for s in "ABCD"}
for v in (7, 9):
    for x in range(N):
        a, b = idx[site[blk[x]]], idx[site[blk[T(v, x)]]]
        Wfr[b][a] += Fr(1, 2) / size[blk[x]]
print("cylinder n = 2 tick from hosts.py, columns = from (0,0), (0,1), (1,0), (1,1):")
print(np.round(W, 6))
print("average of the F18 turns 7 and 9, compressed to the sites:", [[str(x) for x in row] for row in Wfr])
print("equal:", np.allclose(np.array(Wfr, dtype=float), W))
print("weights of the blocks equal the stationary law:", [Fr(size[s], N) for s in "ABCD"], "vs", np.round(pi, 6).tolist())
print("B(7, 9) =", Bf(7, 9), "(0: the two actors are silent to each other, so the two turns commute)")
for v in (7, 9):
    moves = {}
    for x in range(N):
        y = T(v, x)
        if y != x and x < y:
            k = tuple(sorted((blk[x], blk[y]))); moves[k] = moves.get(k, 0) + 1
    print(f" actor {v:04b}: swaps", moves)
