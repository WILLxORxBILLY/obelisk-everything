# tracker #226. The paragraph "Row sums and column sums of each side" (counts A, B, C), checked with
# the reviewer's own code.  Encodings (the checker's, re-implemented): A = row and column sums of the
# cells i >= j and of the cells i < j; B = row and column sums of i > j and of i < j, plus e(k,k);
# C = row and column sums of i >= j and of i <= j, each with a surface cell at weight 1/2.
from fractions import Fraction as Fr
import random
from closing import closing_space, board
from xla import rank, in_span

def side(c): return 'S' if c[0] == c[1] else ('O' if c[0] > c[1] else 'I')

def count(n, name):
    lam = {}
    for i in range(n):
        for j in range(n):
            v = [Fr(0)] * (4 * n + (n if name == 'B' else 0))
            def add(block, k, w): v[block * n + k] += Fr(w)
            if name == 'A':
                if i >= j: add(0, i, 1); add(1, j, 1)
                else: add(2, i, 1); add(3, j, 1)
            elif name == 'B':
                if i > j: add(0, i, 1); add(1, j, 1)
                elif i < j: add(2, i, 1); add(3, j, 1)
                else: add(4, i, 1)
            elif name == 'C':
                w = Fr(1, 2) if i == j else Fr(1)
                if i >= j: add(0, i, w); add(1, j, w)
                if i <= j: add(2, i, w); add(3, j, w)
            lam[(i, j)] = v
    return lam

def alive(B, labels):
    return {l for u, l in enumerate(labels) if l[0] == 'r' and any(b[u] != 0 for b in B)}

def reach_exact(n, cells, moves, B, labels, removal, seed=1):
    """random rational member of the closing space; does an amount starting on the outside reach
    the inside (some power of Q has a non-zero inside<-outside entry)?  and the reverse."""
    rnd = random.Random(seed)
    coef = [Fr(rnd.randint(-9, 9), rnd.randint(1, 5)) for _ in B]
    mem = [sum((c * b[u] for c, b in zip(coef, B)), Fr(0)) for u in range(len(labels))]
    idx = {c: i for i, c in enumerate(cells)}
    N = len(cells)
    Q = [[Fr(0)] * N for _ in range(N)]
    for u, l in enumerate(labels):
        if l[0] == 'r':
            x, y = l[1], l[2]
            Q[idx[y]][idx[x]] += mem[u]; Q[idx[x]][idx[x]] -= mem[u]
        else:
            Q[idx[l[1]]][idx[l[1]]] -= mem[u]
    O = [idx[c] for c in cells if side(c) == 'O']; I = [idx[c] for c in cells if side(c) == 'I']
    P = [[Fr(int(a == b)) for b in range(N)] for a in range(N)]
    o2i = i2o = False
    for k in range(1, 2 * N):
        P = [[sum((Q[a][c] * P[c][b] for c in range(N) if Q[a][c]), Fr(0)) for b in range(N)] for a in range(N)]
        if any(P[a][b] for a in I for b in O): o2i = True
        if any(P[a][b] for a in O for b in I): i2o = True
        if o2i and i2o: break
    return o2i, i2o

if __name__ == '__main__':
    for removal in (False, True):
        for n in (4, 5, 6):
            cells, moves = board(n)
            corner = {(1, 0), (n - 1, n - 2), (0, 1), (n - 2, n - 1)}
            for name in 'ABC':
                lam = count(n, name)
                B, labels = closing_space(cells, moves, lam, removal)
                al = alive(B, labels)
                into = {(x, y) for (x, y) in [(l[1], l[2]) for l in al] if side(y) == 'S'}
                s2i = {(x, y) for (x, y) in [(l[1], l[2]) for l in al] if side(x) == 'S' and side(y) == 'I'}
                i2s = {(x, y) for (x, y) in [(l[1], l[2]) for l in al] if side(x) == 'I' and side(y) == 'S'}
                line = f"removal={removal} n={n} {name}: dim={rank(B, len(labels))}; "
                if name in 'BC':
                    src = {x for (x, y) in into}
                    line += f"senders into surface = {sorted(src)} (corner set? {src <= corner}, count {len(into)} rates); "
                else:
                    line += f"surface->inside alive = {sorted(s2i)}; inside->surface senders = {sorted({x for x, y in i2s})}; "
                if n <= 5:
                    o2i, i2o = reach_exact(n, cells, moves, B, labels, removal)
                    line += f"random member: outside->inside {o2i}, inside->outside {i2o}"
                print(line, flush=True)
    # Lemma B hypothesis at the corner cells: is lambda_x in W (span over deep cells of the region)?
    for n in (5, 6):
        cells, moves = board(n)
        nb = {c: [y for (x, y) in moves if x == c] for c in cells}
        for name, regions in (('A', {'O+S': lambda c: c[0] >= c[1], 'I': lambda c: c[0] < c[1]}),
                              ('B', {'O': lambda c: c[0] > c[1], 'I': lambda c: c[0] < c[1]}),
                              ('C', {'O': lambda c: c[0] > c[1], 'I': lambda c: c[0] < c[1]})):
            lam = count(n, name); m = len(lam[(0, 0)])
            for rn, reg in regions.items():
                sig = [c for c in cells if reg(c)]
                deep = [c for c in sig if all(reg(y) for y in nb[c])]
                W = [lam[c] for c in deep]
                notW = sorted(c for c in sig if not in_span(lam[c], W, m))
                print(f"n={n} count {name} region {rn}: cells of the region with lambda_x NOT in W: {notW}")
