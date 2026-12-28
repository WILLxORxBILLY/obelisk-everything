"""Second look, tracker #226: attack I8 (a) (an 'if and only if') on the reviewer's own random systems
(generator of ../test_I4_random.py), restricted to the setting of I4 (a): no move straight between O and I.
Counts each combination of (least number reached?) x (criterion holds?), and the half-criteria separately."""
import sys, os, random
from fractions import Fraction as F
sys.path.insert(0, os.path.join(os.path.dirname(os.path.abspath(__file__)), '..'))
from la import *
import test_I4_random as T   # runs its own small default search on import; harmless
seed = int(sys.argv[1]) if len(sys.argv) > 1 else 11
T.rng.seed(seed)
tab = {}
half = {'O_only': 0, 'I_only': 0}
for trial in range(int(sys.argv[2]) if len(sys.argv) > 2 else 3000):
    N, lab, rates, kind, has_straight = T.random_system()
    if has_straight or not irreducible(N, rates): continue
    O = [x for x in range(N) if lab[x] == 'O']; I = [x for x in range(N) if lab[x] == 'I']; S = [x for x in range(N) if lab[x] == 'S']
    if not (O and I and S): continue
    Q = generator(N, rates)
    DO = exit_radius(N, rates, O)[0]; DI = exit_radius(N, rates, I)[0]
    chiO = [F(int(lab[x] == 'O')) for x in range(N)]; chiI = [F(int(lab[x] == 'I')) for x in range(N)]
    f = [chiO]; g = [chiI]
    for k in range(DO + 2): f.append(rowmul(f[-1], Q))
    for k in range(DI + 2): g.append(rowmul(g[-1], Q))
    B = Basis(N)
    for v in f[1:DO + 2] + g[1:DI + 2]: B.add(v)
    cO = B.contains(f[DO + 2]); cI = B.contains(g[DI + 2])
    reached = len(krylov([chiO, chiI], Q)[0]) == DO + DI + 3
    key = (reached, cO and cI)
    tab[key] = tab.get(key, 0) + 1
    if cO and not cI: half['O_only'] += 1
    if cI and not cO: half['I_only'] += 1
    if reached != (cO and cI):
        print('COUNTEREXAMPLE', kind, lab, rates)
print('seed', seed, '(least reached, criterion holds) ->', tab, '; one half of the criterion only:', half)
