"""S15 from the statement sheet alone; own code (tracker #226, closing wording review)."""
import sys
from fractions import Fraction as Fr
from mylin import kernel, rank, mv
H = Fr(1, 2)

def board(n):
    cells = [(i, j) for i in range(n) for j in range(n)]
    links = []
    for (i, j) in cells:
        for (a, b) in ((i+1, j), (i-1, j), (i, j+1), (i, j-1)):
            if 0 <= a < n and 0 <= b < n:
                links.append(((i, j), (a, b)))
    return cells, links

def side(x):
    return 'S' if x[0] == x[1] else ('O' if x[0] > x[1] else 'I')

def count(n, name, cells):
    rows = []
    def tally(half, k, surf_w):
        return [ (H*((i == k) + (j == k)) if side((i, j)) == half else (surf_w if (i == j == k) else Fr(0)))
                 for (i, j) in cells]
    if name == 'D':
        rows = [tally('O', k, H) for k in range(n)] + [tally('I', k, H) for k in range(n)]
    elif name == 'E':
        rows = [tally('O', k, 0) for k in range(n)] + [tally('I', k, 0) for k in range(n)] + \
               [[Fr(1) if (i == j == k) else Fr(0) for (i, j) in cells] for k in range(n)]
    elif name == 'F':
        rows = [tally('O', k, 1) for k in range(n)] + [tally('I', k, 0) for k in range(n)]
    return rows

def closing(n, name, removal):
    cells, links = board(n)
    idx = {x: t for t, x in enumerate(cells)}
    Lam = count(n, name, cells)
    N = kernel(Lam, len(cells))
    unknowns = [('r', l) for l in links] + ([('k', x) for x in cells] if removal else [])
    cols = []
    for u in unknowns:
        # column of generator applied to each kernel vector, then Lam
        col = []
        for c in N:
            de = [Fr(0)] * len(cells)
            if u[0] == 'r':
                x, y = u[1]
                de[idx[y]] += c[idx[x]]; de[idx[x]] -= c[idx[x]]
            else:
                de[idx[u[1]]] -= c[idx[u[1]]]
            col.extend(mv(Lam, de))
        cols.append(col)
    rows = [[cols[c][r] for c in range(len(cols))] for r in range(len(cols[0]))]
    K = kernel(rows, len(unknowns))
    return unknowns, K

def alive(unknowns, K):
    return {u for t, u in enumerate(unknowns) if any(v[t] != 0 for v in K)}

def claim(n, name, links):
    if name in 'DE':
        return {('r', l) for l in links if side(l[1]) == 'S'}
    return {('r', l) for l in links if {side(l[0]), side(l[1])} == {'S', 'I'}}

if __name__ == '__main__':
    out = []
    for n in range(3, 7):
        cells, links = board(n)
        for name in 'DEF':
            for removal in (False, True):
                if removal and n == 6 and False: continue
                U, K = closing(n, name, removal)
                al = alive(U, K)
                cl = claim(n, name, links)
                bad = sorted(l for (_, l) in (cl & al))
                line = (f"n={n} {name} removal={removal}: dim {len(K)}; claimed-zero rates {len(cl)}; "
                        f"of them non-zero in some closing law: {len(bad)}" + (f" e.g. {bad[:4]}" if bad else ""))
                print(line, flush=True); out.append(line)
