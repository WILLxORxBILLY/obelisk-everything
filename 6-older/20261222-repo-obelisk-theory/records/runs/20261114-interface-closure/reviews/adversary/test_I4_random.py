"""Adversarial random search against I4 (a), I4 (b), I4b and I8, from the statement sheet only.
tracker #226 reviewer. Exact rationals."""
import random, sys
from fractions import Fraction as F
from la import *

rng = random.Random(int(sys.argv[1]) if len(sys.argv) > 1 else 1)
TRIALS = int(sys.argv[2]) if len(sys.argv) > 2 else 3000

def rr():
    return F(rng.randint(1, 9), rng.randint(1, 4))

def random_system():
    kind = rng.choice(['sparse', 'dense', 'cycle', 'lumped', 'lumped', 'path', 'oneway'])
    straight = rng.random() < 0.4
    if kind == 'lumped':
        # levels O_a..O_0, S, I_0..I_b; equal totals between neighbouring groups (attains the bound)
        a, b = rng.randint(0, 3), rng.randint(0, 3)
        sizes = [rng.randint(1, 3) for _ in range(a + b + 3)]
        groups, N = [], 0
        for s in sizes:
            groups.append(list(range(N, N + s))); N += s
        lab = {}
        for g, cells in enumerate(groups):
            for x in cells:
                lab[x] = 'O' if g <= a else ('S' if g == a + 1 else 'I')
        rates = {}
        for g in range(len(groups)):
            for h in (g - 1, g + 1):
                if 0 <= h < len(groups):
                    w = rr()
                    for x in groups[g]:
                        parts = [rr() if rng.random() < 0.7 else F(0) for _ in groups[h]]
                        if not any(parts): parts[0] = F(1)
                        tot = sum(parts)
                        for y, p in zip(groups[h], parts):
                            if p: rates[(x, y)] = rates.get((x, y), 0) + w * p / tot
            for x in groups[g]:
                for y in groups[g]:
                    if x != y and rng.random() < 0.5:
                        rates[(x, y)] = rr()
        return N, lab, rates, kind, False
    N = rng.randint(3, 9)
    labs = ['O', 'S', 'I'] + [rng.choice('OSI') for _ in range(N - 3)]
    rng.shuffle(labs)
    lab = dict(enumerate(labs))
    rates = {}
    if kind in ('sparse', 'dense'):
        p = 0.25 if kind == 'sparse' else 0.7
        for x in range(N):
            for y in range(N):
                if x != y and rng.random() < p:
                    rates[(x, y)] = rr()
    elif kind == 'cycle':
        perm = list(range(N)); rng.shuffle(perm)
        for t in range(N):
            rates[(perm[t], perm[(t + 1) % N])] = rr()
        for _ in range(rng.randint(0, N)):
            x, y = rng.sample(range(N), 2); rates[(x, y)] = rr()
    elif kind == 'path':
        order = sorted(range(N), key=lambda x: ('OSI'.index(lab[x]), rng.random()))
        for t in range(N - 1):
            rates[(order[t], order[t + 1])] = rr(); rates[(order[t + 1], order[t])] = rr()
    else:  # oneway: a directed cycle through all, plus one-way chords
        order = sorted(range(N), key=lambda x: ('OSI'.index(lab[x]), rng.random()))
        for t in range(N - 1):
            rates[(order[t], order[t + 1])] = rr()
        rates[(order[-1], order[0])] = rr()
    if not straight:
        rates = {k: v for k, v in rates.items() if {lab[k[0]], lab[k[1]]} != {'O', 'I'}}
    has_straight = any(v > 0 and {lab[k[0]], lab[k[1]]} == {'O', 'I'} for k, v in rates.items())
    return N, lab, rates, kind, has_straight

stats = dict(tested=0, eq_a=0, eq_b=0, eq_4b=0, viol=0)
for trial in range(TRIALS):
    N, lab, rates, kind, has_straight = random_system()
    if not irreducible(N, rates):
        continue
    O = [x for x in range(N) if lab[x] == 'O']; I = [x for x in range(N) if lab[x] == 'I']
    S = [x for x in range(N) if lab[x] == 'S']
    if not O or not I or not S:
        continue
    Q = generator(N, rates)
    DO, distO = exit_radius(N, rates, O); DI, distI = exit_radius(N, rates, I)
    LO, _ = entry_radius(N, rates, O)
    chiO = [F(1) if lab[x] == 'O' else F(0) for x in range(N)]
    chiI = [F(1) if lab[x] == 'I' else F(0) for x in range(N)]
    B, K = krylov([chiO, chiI], Q)
    d = len(B)
    stats['tested'] += 1
    bound = DO + DI + 3 if not has_straight else max(DO, DI) + 2
    if d < bound:
        stats['viol'] += 1
        print('VIOLATION I4', kind, has_straight, N, lab, rates, d, bound); continue
    if d == bound and not has_straight:
        stats['eq_a'] += 1
        # I8: basis chi_O, f_1..f_{DO+1}, g_1..g_{DI+1}
        fs, h = [chiO], chiO
        for k in range(DO + 1):
            h = rowmul(h, Q); fs.append(h)
        h = chiI
        for k in range(DI + 1):
            h = rowmul(h, Q); fs.append(h)
        if rank(fs, N) != d or not all(B.contains(v) for v in fs):
            print('VIOLATION I8', lab, rates)
            stats['viol'] += 1
    if d == bound and has_straight:
        stats['eq_b'] += 1
    # I4b
    BO, KO = krylov([chiO], Q)
    b4 = max(DO + 1, LO) + 1
    off = [x for x in range(N) if lab[x] != 'O']
    roff = rank([[v[x] for x in off] for v in KO], len(off))
    if len(BO) < b4 or roff < LO:
        stats['viol'] += 1
        print('VIOLATION I4b', lab, rates, len(BO), b4, roff, LO)
    if len(BO) == b4:
        stats['eq_4b'] += 1
print(stats)
