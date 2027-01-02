"""Corollary (d): tied groups of the counts D, E, F as landings, n = 5; own code via fundamental circuits."""
from fractions import Fraction as Fr
from mylin import rref, rank
from s15 import board, count, side
n = 5
cells, _ = board(n)
out = []
for name in 'DEF':
    L = count(n, name, cells)
    cols = [[L[r][t] for r in range(len(L))] for t in range(len(cells))]
    # basis by greedy; fundamental circuit of each non-basis column
    basis = []
    for t in range(len(cells)):
        if rank([cols[b] for b in basis] + [cols[t]], len(L)) > len(basis): basis.append(t)
    parent = list(range(len(cells)))
    def find(a):
        while parent[a] != a: a = parent[a]
        return a
    for t in range(len(cells)):
        if t in basis: continue
        if all(v == 0 for v in cols[t]): continue
        # solve cols[t] = sum a_b cols[b]
        A = [[cols[b][r] for b in basis] + [cols[t][r]] for r in range(len(L))]
        R, piv = rref(A, len(basis) + 1)
        coef = {basis[pc]: row[-1] for row, pc in zip(R, piv)}
        for b, a in coef.items():
            if a != 0: parent[find(b)] = find(t)
    groups = {}
    for t in range(len(cells)): groups.setdefault(find(t), []).append(cells[t])
    desc = sorted(''.join(sorted({side(x) for x in g})) + f'({len(g)})' for g in groups.values() if len(g) > 1)
    singles = sum(1 for g in groups.values() if len(g) == 1)
    s = f"count {name}: tied groups of two or more cells: {desc}; cells tied to nothing: {singles}"
    print(s); out.append(s)
open('tied_output.txt', 'w').write('\n'.join(out) + '\n')
