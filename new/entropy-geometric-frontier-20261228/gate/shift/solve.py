"""Exact fixed-panel optimization for three shared shift bits and the broad gate."""
from collections import Counter
from functools import cache
from itertools import combinations, product
import json
from pathlib import Path

assert __debug__
BASE = Path(__file__).resolve().parent
data = json.loads((BASE.parent / 'routes.json').read_text())
words = data["words"]
assert len(words) == 44
bank = data["layouts"][:270]
assert len(bank) == 270 and not any(d["special"] for d in bank)
H = (1, 2, 4, 7)


def signature(d):
    return tuple(sorted(min(m, m ^ 15) for i, m in enumerate(d['masks'])
                        if i != d['target'] and i not in d['slots']))


def extra(outer):
    return tuple(sorted(set(outer) - set(H) - {0}))


pairs = list(combinations(range(len(words)), 2))
# Branch on pairs with few separating cuts first.
pairs.sort(key=lambda ij: sum(a != b for a, b in zip(*(words[i]['v'] for i in ij))))
ALL = (1 << len(pairs)) - 1
OPPOSITE = sum((words[i]['z'] ^ words[j]['z']) << t for t, (i, j) in enumerate(pairs))


@cache
def difference(k, h):
    """Bitset of pairs distinguished by mask h at cut k."""
    return sum((((words[i]['v'][k] ^ words[j]['v'][k]) & h).bit_count() % 2) << t
               for t, (i, j) in enumerate(pairs))


@cache
def options(h):
    """Nonempty outer probes. Zero indexes a stationary shift comparison."""
    out = []
    for n in range(1, 6):
        for cuts in combinations((0, 1, 3, 5, 7), n):
            if n == 1 and cuts[0] != 0:       # sole read dominated by bare shift
                continue
            if n > 1 and (h == 0 or (h in H and cuts[0] == 0)):
                continue                     # constant mask, or use H after bare
            pivot = difference(cuts[0], h)
            survive = ALL
            for k in cuts[1:]:
                survive &= ~(pivot ^ difference(k, h))
            out.append((n, survive, pivot & survive, cuts))
    return out


def make_cover(menu):
    """Exact hitting cost for any residual set of word pairs."""
    probes = [(k, h) for k in range(1, 8) for h in H]
    probes.extend((k, h) for k in (2, 4, 6) for h in menu)
    choices = [[j for j, p in enumerate(probes) if (difference(*p) >> i) & 1]
               for i in range(len(pairs))]
    keep = [ALL ^ difference(*p) for p in probes]

    @cache
    def cost(active):
        if not active:
            return 0
        return 1 + min(cost(active & keep[j]) for j in choices[(active & -active).bit_length() - 1])

    def panel(active):
        while active:
            row = choices[(active & -active).bit_length() - 1]
            j = min(row, key=lambda j: cost(active & keep[j]))
            yield probes[j]
            active &= keep[j]
    return cost, panel


def solve(outer, cost, panel):
    result = {}
    for task, goal in [('sign', OPPOSITE), ('word', ALL)]:
        best = 100
        for (i, m, p, k), (j, n, q, l), (f, o, r, a) in product(*map(options, outer)):
            if i + j + f >= best:
                continue
            active = (goal | p | q | r) & m & n & o
            price = i + j + f + cost(active)
            if price < best:
                best = price
                receipt = dict(cost=best, groups=[k, l, a], pure=sorted(panel(active)))
        result[task] = receipt
    return result


if __name__ == '__main__':
    census = Counter(map(signature, bank))
    hist = Counter()
    rows = {}
    for menu in sorted(set(map(extra, census))):
        cost, panel = make_cover(menu)
        for outer in sorted(t for t in census if extra(t) == menu):
            opt = solve(outer, cost, panel)
            sign, word = opt['sign']['cost'], opt['word']['cost']
            hist[sign, word] += census[outer]
            m = set(outer)
            assert sign == (7 if 5 in m and m & {3, 6} else 9)
            assert word == (10 if m & {2, 5, 7} or {1, 4} <= m else 11)
            rows[''.join(map(str, outer))] = dict(layouts=census[outer], **opt)
        cost.cache_clear()
    assert hist == {(7, 10): 3, (9, 10): 241, (9, 11): 26}
    print(json.dumps(rows, sort_keys=True, indent=1))
