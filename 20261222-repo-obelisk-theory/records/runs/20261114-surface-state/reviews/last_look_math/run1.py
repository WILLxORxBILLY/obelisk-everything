"""tracker #226. Item 1: components, closure with paces constant/non-constant on components, S15 rates with removal."""
from fractions import Fraction as Fr
import random
from board import *
random.seed(5)
def desc(g):
    s = {side(x) for x in g}
    return '+'.join(sorted(s)) + f' ({len(g)} cells)'
for n in (4, 5, 6):
    for name in 'DEF':
        comps, K, C = components(n, name)
        # no circuit crosses i<j / i>=j : every component on one side of that split
        cross = any(len({x[0] < x[1] for x in g}) > 1 for g, _ in comps)
        summ = sorted(f'{desc(g)}:{k}' for g, k in comps if len(g) > 1 or k != 'coloop')
        singles = [g[0] for g, k in comps if len(g) == 1]
        # closure: pace constant on components (distinct values per component) -> closed
        ok_const = True
        for trial in range(3):
            tau = {}
            for g, _ in comps:
                v = Fr(random.randint(1, 50), random.randint(1, 7))
                for x in g: tau[x] = v
            ok_const &= closes_no_trade(K, C, tau)
        # failure: change the pace of one cell inside each non-singleton component
        fails = []
        for g, _ in comps:
            if len(g) < 2: continue
            tau = {x: Fr(1) for x in C}; tau[g[0]] = Fr(3)
            fails.append(not closes_no_trade(K, C, tau))
        print(f'n={n} {name}: crosses={cross} comps={summ} singletons={len(singles)} {sorted(set(side(x) for x in singles))}'
              f' | closed with paces constant on comps: {ok_const} | one cell changed in each comp breaks closure: {fails}')
