"""Independent exact checks of S13 and S14 (tracker #226 recheck). Own row reduction; reads only STATEMENTS.md definitions."""
from fractions import Fraction as Fr
import itertools, random, sys

def rref_rank(rows, ncols):
    M = [list(r) for r in rows]
    piv = []; r = 0
    for c in range(ncols):
        p = next((i for i in range(r, len(M)) if M[i][c] != 0), None)
        if p is None: continue
        M[r], M[p] = M[p], M[r]
        pv = M[r][c]; M[r] = [x / pv for x in M[r]]
        for i in range(len(M)):
            if i != r and M[i][c] != 0:
                f = M[i][c]; M[i] = [a - f * b for a, b in zip(M[i], M[r])]
        piv.append(c); r += 1
        if r == len(M): break
    return M[:r], piv

def nullspace(rows, ncols):
    R, piv = rref_rank(rows, ncols)
    free = [c for c in range(ncols) if c not in piv]
    basis = []
    for f in free:
        v = [Fr(0)] * ncols; v[f] = Fr(1)
        for i, c in enumerate(piv): v[c] = -R[i][f]
        basis.append(v)
    return basis

def rank(rows, ncols):
    return len(rref_rank(rows, ncols)[0]) if rows else 0

def board(n):
    cells = [(i, j) for i in range(n) for j in range(n)]
    idx = {c: t for t, c in enumerate(cells)}
    moves = []
    for (i, j) in cells:
        for lab, (di, dj) in (('i+', (1, 0)), ('i-', (-1, 0)), ('j+', (0, 1)), ('j-', (0, -1))):
            y = (i + di, j + dj)
            if y in idx: moves.append(((i, j), lab, y))
    return cells, idx, moves

def readings(n, cells, which):
    rows = []
    if which in ('rowcol', 'row'):
        for k in range(n): rows.append([Fr(1) if c[0] == k else Fr(0) for c in cells])
    if which in ('rowcol', 'col'):
        for k in range(n): rows.append([Fr(1) if c[1] == k else Fr(0) for c in cells])
    if which == 'T':
        for k in range(n): rows.append([Fr((c[0] == k) + (c[1] == k), 2) for c in cells])
    return rows

def conditions(Lam, cells, idx, moves):
    N = len(cells)
    K = nullspace(Lam, N)
    m = len(Lam)
    cols = []
    for (x, lab, y) in moves:
        xi, yi = idx[x], idx[y]
        col = []
        for a in range(m):
            d = Lam[a][yi] - Lam[a][xi]
            for k in K: col.append(d * k[xi])
        cols.append(col)
    # matrix rows = conditions, columns = rate variables
    nr = len(cols[0]) if cols else 0
    return [[cols[v][r] for v in range(len(moves))] for r in range(nr)]

def closing(n, which):
    cells, idx, moves = board(n)
    C = conditions(readings(n, cells, which), cells, idx, moves)
    return moves, nullspace(C, len(moves)), C

def in_space(C, vec):
    return all(sum(a * b for a, b in zip(row, vec)) == 0 for row in C)

def s13_family(n, moves):
    g = []
    for i in range(n - 1): g.append([Fr(1) if (lab == 'i+' and x[0] == i) else Fr(0) for x, lab, y in moves])
    for i in range(1, n): g.append([Fr(1) if (lab == 'i-' and x[0] == i) else Fr(0) for x, lab, y in moves])
    for j in range(n - 1): g.append([Fr(1) if (lab == 'j+' and x[1] == j) else Fr(0) for x, lab, y in moves])
    for j in range(1, n): g.append([Fr(1) if (lab == 'j-' and x[1] == j) else Fr(0) for x, lab, y in moves])
    return g

def s14_rate(n, x, lab, p, q, sh_up, sh_dn, th_lo, th_hi):
    """Rates exactly as worded in STATEMENTS.md S14 (parameterised; free shares and the free value
    r->(j,j) - q_{j+1} on each side)."""
    i, j = x
    if abs(i - j) >= 2:
        return {'i+': p[i] if i < n-1 else None, 'i-': q[i] if i > 0 else None,
                'j+': p[j] if j < n-1 else None, 'j-': q[j] if j > 0 else None}[lab]
    if i == j:
        k = i
        if lab == 'i+': return 2 * p[k] * sh_up[k]
        if lab == 'j+': return 2 * p[k] * (1 - sh_up[k])
        if lab == 'i-': return 2 * q[k] * sh_dn[k]
        if lab == 'j-': return 2 * q[k] * (1 - sh_dn[k])
    if i == j + 1:   # lower side, cell (j+1, j)
        if lab == 'i+': return p[j + 1]
        if lab == 'j-': return q[j]
        if lab == 'i-': return q[j + 1] + th_lo[j]        # to (j, j)
        if lab == 'j+': return p[j] + th_lo[j]            # to (j+1, j+1)
    if j == i + 1:   # upper side, cell (i, i+1) = (j', j'+1) with j' = i
        jj = i
        if lab == 'j+': return p[jj + 1]
        if lab == 'i-': return q[jj]
        if lab == 'j-': return q[jj + 1] + th_hi[jj]       # to (jj, jj)
        if lab == 'i+': return p[jj] + th_hi[jj]           # to (jj+1, jj+1)
    raise ValueError

def s14_family(n, moves):
    """Generators of the S14 family: differentiate the rate map in each parameter (it is affine-linear)."""
    names = [('p', k) for k in range(n - 1)] + [('q', k) for k in range(1, n)]
    gens = []
    def build(p, q, su, sd, tl, th):
        return [s14_rate(n, x, lab, p, q, su, sd, tl, th) for x, lab, y in moves]
    Z = lambda: [Fr(0)] * n
    # p, q with shares 1/2 and theta 0 (shares enter bilinearly with p, so parameterise share by
    # the rate of the i-move at the surface directly)
    for k in range(n - 1):
        p = Z(); p[k] = Fr(1); gens.append(build(p, Z(), [Fr(1, 2)] * n, [Fr(1, 2)] * n, Z(), Z()))
    for k in range(1, n):
        q = Z(); q[k] = Fr(1); gens.append(build(Z(), q, [Fr(1, 2)] * n, [Fr(1, 2)] * n, Z(), Z()))
    # share directions: at surface (k,k), +1 on i+, -1 on j+ (sum fixed); likewise down
    for k in range(n - 1):
        gens.append([Fr(1) if (x == (k, k) and lab == 'i+') else Fr(-1) if (x == (k, k) and lab == 'j+') else Fr(0) for x, lab, y in moves])
    for k in range(1, n):
        gens.append([Fr(1) if (x == (k, k) and lab == 'i-') else Fr(-1) if (x == (k, k) and lab == 'j-') else Fr(0) for x, lab, y in moves])
    for j in range(n - 1):
        t = Z(); t[j] = Fr(1); gens.append(build(Z(), Z(), [Fr(1, 2)] * n, [Fr(1, 2)] * n, t, Z()))
        gens.append(build(Z(), Z(), [Fr(1, 2)] * n, [Fr(1, 2)] * n, Z(), t))
    return gens

def same_space(basis, gens, N):
    rb, rg = rank(basis, N), rank(gens, N)
    return rb == rg == rank(basis + gens, N), rb, rg

if __name__ == '__main__':
    random.seed(7)
    out = []
    for n in range(2, 6):
        moves, B, C = closing(n, 'rowcol')
        ok, rb, rg = same_space(B, s13_family(n, moves), len(moves))
        out.append(f"S13 n={n}: closing dim {rb}, family dim {rg}, equal spaces {ok}, 4(n-1)={4*(n-1)}")
    for n in range(2, 6):
        moves, B, C = closing(n, 'T')
        ok, rb, rg = same_space(B, s14_family(n, moves), len(moves))
        out.append(f"S14 n={n}: closing dim {rb}, family dim {rg}, equal spaces {ok}, 6(n-1)={6*(n-1)}")
    print("\n".join(out))
