"""Independent check of I9 (a), (b), (c), (d) from the statement sheet.  tracker #226 adversary."""
import random, sys
from fractions import Fraction as F
from la import *
from board_mine import *
rng = random.Random(9)

def level(n, c):
    i, j = c if c[0] > c[1] else (c[1], c[0])
    D = (n - 2) // 2
    return min(i - j - 1, D - min(j, n - 1 - i))

def group(n, c):
    s = sector(c)
    return 'S' if s == 'S' else (s, level(n, c))

# (a) and the D_O >= D of (c), by search, n = 3..40
ok = True
for n in range(3, 41):
    D = (n - 2) // 2
    C = cells(n)
    out = [c for c in C if sector(c) == 'O']
    lv = {c: level(n, c) for c in out}
    ok &= set(lv.values()) == set(range(D + 1))
    ok &= all(c[0] - c[1] in (1, 2) for c in out if lv[c] == 0)
    for c in out:
        nb = [e for e in neighbours(n, c, True) if sector(e) == 'O']
        if lv[c] >= 1: ok &= any(lv[e] == lv[c] - 1 for e in nb)
        if lv[c] < D: ok &= any(lv[e] == lv[c] + 1 for e in nb)
    for k in range(n):
        ok &= any(sector(e) == 'O' and lv[e] == 0 for e in neighbours(n, (k, k), True))
    # D_O with every move except straight across at a positive rate: exactly D (so D_O >= D for every law)
    rates = {(idx(n, c), idx(n, e)): F(1) for c in C for e in neighbours(n, c, True) if not straight(c, e)}
    DO = exit_radius(n * n, rates, [idx(n, c) for c in out])[0]
    ok &= DO == D
print('I9 (a) and D_O = D for the full support, n = 3..40:', ok)

def built_law(n, seed):
    r = random.Random(seed)
    C = cells(n)
    g = {c: group(n, c) for c in C}
    def joined(a, b):
        if a == 'S' or b == 'S':
            o = b if a == 'S' else a
            return o != 'S' and o[1] == 0
        return a[0] == b[0] and abs(a[1] - b[1]) == 1
    w = {}
    rates = {}
    for c in C:
        nb = neighbours(n, c, True)
        targets = {}
        for e in nb:
            targets.setdefault(g[e], []).append(e)
        for B2, es in targets.items():
            if B2 == g[c]:
                for e in es: rates[(idx(n, c), idx(n, e))] = F(1)
            elif joined(g[c], B2):
                key = (g[c], B2)
                if key not in w: w[key] = F(r.randint(1, 9), r.randint(1, 3))
                for e in es: rates[(idx(n, c), idx(n, e))] = w[key] / len(es)
    # every joined pair must be served by every cell of the group
    for c in C:
        for B2 in set(g.values()):
            if B2 != g[c] and joined(g[c], B2):
                assert any(g[e] == B2 for e in neighbours(n, c, True)), (c, B2)
    return rates, g

for n in range(3, 9):
    D = (n - 2) // 2
    rates, g = built_law(n, n)
    N = n * n
    Q = generator(N, rates)
    names = sorted(set(g.values()), key=str)
    rows = [[F(1) if g[c] == b else F(0) for c in cells(n)] for b in names]
    chiO = indicator(n, lambda c: sector(c) == 'O'); chiI = indicator(n, lambda c: sector(c) == 'I')
    d = len(krylov([chiO, chiI], Q)[0])
    st = any(r > 0 and straight(cells(n)[x], cells(n)[y]) for (x, y), r in rates.items())
    print(f'I9 (b) n={n}: groups {len(rows)} = 2D+3 = {2*D+3}: {len(rows) == 2*D+3}; closed {is_closed(rows, Q)}; irreducible '
          f'{irreducible(N, rates)}; straight across {st}; least observation for both masses {d}')

# (d) laws unchanged by exchanging the indices, straight across at positive rates, every move random: >= 2D+3
worst = {}
for trial in range(60):
    n = rng.choice([4, 5, 6])
    C = cells(n)
    R = lambda c: (c[1], c[0])
    rates = {}
    for c in C:
        for e in neighbours(n, c, True):
            if rng.random() < rng.choice([0.4, 0.8, 1.0]) or straight(c, e):
                v = F(rng.randint(1, 6))
                rates[(idx(n, c), idx(n, e))] = v
                rates[(idx(n, R(c)), idx(n, R(e)))] = v
    if not irreducible(n * n, rates): continue
    Q = generator(n * n, rates)
    d = len(krylov([indicator(n, lambda c: sector(c) == 'O'), indicator(n, lambda c: sector(c) == 'I')], Q)[0])
    worst[n] = min(worst.get(n, 999), d)
print('I9 (d) symmetric laws with straight across, smallest seen:', worst, 'vs 2D+3:', {n: 2 * ((n - 2) // 2) + 3 for n in worst})
