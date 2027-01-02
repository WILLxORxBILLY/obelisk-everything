# tracker #226. Are the computed closing spaces of D, E, F (conserving, n = 5, 6) exactly the
# families described in S15's last paragraph?  Families built from the words of S15 alone.
from fractions import Fraction as Fr
from closing import closing_space, board, count_D, count_E, count_F
from xla import rank

def surf(c): return c[0] == c[1]
def side(c): return 'S' if c[0] == c[1] else ('O' if c[0] > c[1] else 'I')
def band_pair(x, y):
    # the pair of neighbouring bands k, k+1 between which the changing index moves
    if x[0] != y[0]:
        return min(x[0], y[0])
    return min(x[1], y[1])

def fam_D(n, moves, surface_out_same=True):
    gens = []
    for k in range(n - 1):
        g = {}
        for (x, y) in moves:
            if surf(y):
                continue
            if surf(x) and not surface_out_same:
                continue
            if band_pair(x, y) == k:
                g[(x, y)] = Fr(1)
        gens.append(g)
    if not surface_out_same:
        for (x, y) in moves:
            if surf(x):
                gens.append({(x, y): Fr(1)})
    return gens

def fam_E(n, moves):
    gens = []
    for s in ('O', 'I'):
        for k in range(n - 1):
            g = {}
            for (x, y) in moves:
                if side(x) == s and side(y) == s and band_pair(x, y) == k:
                    g[(x, y)] = Fr(1)
            gens.append(g)
    for (x, y) in moves:
        if surf(x):
            gens.append({(x, y): Fr(1)})
    return gens

def fam_F(n, moves):
    gens = []
    # S1 at w = 1/2 on cells i >= j: parameters p_k (k=0..n-2), q_k (k=1..n-1), theta_j (j=0..n-2)
    def s1(par, idx):
        g = {}
        for (x, y) in moves:
            (i, j) = x
            if i < j or y[0] < y[1]:
                continue
            val = Fr(0)
            if i == j:
                if y == (i + 1, j) and par == 'p' and idx == i: val = Fr(2)
                if y == (i, j - 1) and par == 'q' and idx == j: val = Fr(2)
            else:
                if y == (i + 1, j) and par == 'p' and idx == i: val = Fr(1)
                if y == (i, j - 1) and par == 'q' and idx == j: val = Fr(1)
                if i >= j + 2:
                    if y == (i - 1, j) and par == 'q' and idx == i: val = Fr(1)
                    if y == (i, j + 1) and par == 'p' and idx == j: val = Fr(1)
                else:  # i == j+1
                    if y == (j, j):
                        if par == 'q' and idx == j + 1: val = Fr(1)
                        if par == 't' and idx == j: val = Fr(1, 2)
                    if y == (j + 1, j + 1):
                        if par == 'p' and idx == j: val = Fr(1)
                        if par == 't' and idx == j: val = Fr(1, 2)
            if val:
                g[(x, y)] = val
        return g
    for k in range(n - 1):
        gens.append(s1('p', k))
    for k in range(1, n):
        gens.append(s1('q', k))
    for j in range(n - 1):
        gens.append(s1('t', j))
    for k in range(n - 1):
        g = {}
        for (x, y) in moves:
            if side(x) == 'I' and side(y) == 'I' and band_pair(x, y) == k:
                g[(x, y)] = Fr(1)
        gens.append(g)
    return gens

def compare(n, name, cnt, gens):
    cells, moves = board(n)
    B, labels = closing_space(cells, moves, cnt(n), False)
    U = len(labels)
    li = {l: u for u, l in enumerate(labels)}
    G = []
    for g in gens:
        v = [Fr(0)] * U
        for (x, y), val in g.items():
            v[li[('r', x, y)]] = val
        G.append(v)
    dB = rank(B, U); dG = rank(G, U); dBG = rank(B + G, U)
    return dB, dG, dBG

if __name__ == '__main__':
    for n in (4, 5, 6):
        cells, moves = board(n)
        for name, cnt, gens in (('D (surface out at s_k)', count_D, fam_D(n, moves, True)),
                                ('D (surface out free)', count_D, fam_D(n, moves, False)),
                                ('E', count_E, fam_E(n, moves)),
                                ('F', count_F, fam_F(n, moves))):
            dB, dG, dBG = compare(n, name, cnt, gens)
            print(f"n={n} {name}: dim closing={dB}, dim family={dG}, dim sum={dBG}  "
                  f"-> {'EQUAL' if dB == dG == dBG else ('family inside' if dBG == dB else 'family NOT inside')}")
