"""Signed residents through the excursion (supplied convention, stated).  Charge algebra on F2^8 with
commutation form b (the actual rows): e_x e_y = (-1)^beta(x,y) e_(x xor y), beta(x,y) = sum_{i>j} x_i y_j B_ij.
A resident is i^k e_x, square-positive (k = beta(x,x) mod 2), i.e. +-(i^beta(x,x) e_x).
Signed turn T(i,j,eps): G_j <- eps * i * G_i * G_j (square-positive again since G_i, G_j anticommute);
its inverse is T(i,j,-eps).  Conventions tested:
  A: every turn eps = +1;
  B: install turns eps = +1, undo turns eps = -1 (so the exact reverse restores signs).
For every excursion from excursion_census.py, the final sign vector (which of the nine residents changed sign)."""
import json, itertools, collections
from excursion_census import b, ROWS, H, BANKS, installs, undos
Bm = [[ROWS[i] >> j & 1 for j in range(8)] for i in range(8)]
def beta(x, y):
    s = 0
    for i in range(8):
        if x >> i & 1:
            for j in range(i):
                if y >> j & 1 and Bm[i][j]: s ^= 1
    return s
def mul(a, c):   # (k1, x), (k2, y) -> i^k1 e_x * i^k2 e_y
    (k1, x), (k2, y) = a, c
    return ((k1 + k2 + 2 * beta(x, y)) % 4, x ^ y)
def sq_pos(g):
    k, x = g; return (2 * k + 2 * beta(x, x)) % 4 == 0
def turn(G, i, j, eps):
    k, x = mul((1, 0), mul(G[i], G[j]))           # i * G_i * G_j
    if eps < 0: k = (k + 2) % 4
    G = list(G); G[j] = (k, x); assert sq_pos(G[j]); return G
def start_signed(R):
    return [(beta(x, x) % 2, x) for x in R]          # +(i^beta(x,x) e_x)
def main():
    out = {}
    for conv in ("A", "B"):
        for bank, R in BANKS.items():
            for h in H:
                start = R + [h]; G0 = start_signed(start)
                traces = collections.Counter(); rev_trace = set()
                for path, V in installs(start):
                    G = G0
                    for (i, j) in path: G = turn(G, i, j, +1)
                    for u in undos(V, start):
                        Gu = G
                        for (i, j) in u: Gu = turn(Gu, i, j, +1 if conv == "A" else -1)
                        assert [x for _, x in Gu] == start
                        flips = tuple(int(Gu[t][0] != G0[t][0]) for t in range(9))
                        traces[flips] += 1
                        if u == tuple(reversed(path)): rev_trace.add(flips)
                out[f"{conv}:{bank}{h}"] = {"excursions": sum(traces.values()), "distinct final sign vectors": len(traces),
                                           "excursions that restore every sign": traces.get((0,) * 9, 0),
                                           "sign vectors after the exact reverse": sorted(rev_trace),
                                           "largest class": max(traces.values())}
                print(conv, bank, h, {k: v for k, v in out[f"{conv}:{bank}{h}"].items() if k != "sign vectors after the exact reverse"},
                      "| exact reverse leaves", sorted({sum(t) for t in rev_trace}), "flips", flush=True)
    json.dump(out, open("excursion_signs.json", "w"), indent=1)
if __name__ == '__main__': main()
