"""Enumerate deterministic three-future predictors using only the nine records.

Build from all 3^9 possible labeled transition functions. Impose each measured
bit directly. Reduce duplicates from relabeling predictor states. Lift each
remaining predictor to raw states using all eight initial answer rows.
"""
from collections import Counter
from itertools import product, permutations
from pathlib import Path
import json
import sys
if not __debug__:
    raise RuntimeError("Keep assertions enabled")
Q = range(3)
names = 'XZY'
rows = list(product((0, 1), repeat=3))
trials = [((i, i), (0,)) for i in Q]
trials += [((i, j, k, i), (1, 1, 0)) for i, j, k in permutations(Q)]


def tables():
    for entries in product(Q, repeat=9):
        T = tuple(entries[j:j+3] for j in (0, 3, 6))
        D = [None]*27
        ok = True
        for word, changes in trials:
            p = 0
            for i, j, a in zip(word, word[1:], changes):
                position = 9*p + 3*i + j
                if D[position] not in (None, a):
                    ok = False
                    break
                D[position] = a
                p = T[p][i]
            if not ok:
                break
        if not ok:
            continue
        # Unique normalization of the two non-initial names.
        assert 0 not in T[0]
        if T[0].count(1) < 2:
            continue
        holes = [j for j, a in enumerate(D) if a is None]
        assert holes == [9, 13, 17, 18, 22, 26]
        for diag in product((0, 1), repeat=len(holes)):
            for j, a in zip(holes, diag):
                D[j] = a
            yield T, tuple(tuple(tuple(D[9*r+3*i:9*r+3*i+3]) for i in Q)
                          for r in Q), diag


def closure(start, step):
    seen = {start}
    stack = [start]
    while stack:
        p = stack.pop()
        for q in Q:
            u = step(p, q)
            if u not in seen:
                seen.add(u)
                stack.append(u)
    return seen


def geometry(T, D):
    assert closure(0, lambda p, i: T[p][i]) == set(Q)
    for a, b in permutations(Q, 2):
        reached = closure((a, b), lambda ab, i: (T[ab[0]][i], T[ab[1]][i]))
        assert any(D[p] != D[r] for p, r in reached)
    images = closure(frozenset(Q), lambda P, i: frozenset(T[p][i] for p in P))
    rank = min(map(len, images))
    bits = []
    for t in ((0, x, y) for x, y in product((0, 1), repeat=2)):
        if all(len({t[p] ^ t[T[p][i]] for p in Q}) == 1 for i in Q):
            bits.append(t)
    assert (rank, len(bits)) in ((1, 1), (2, 2), (3, 1))
    return rank-1


def cost(T, D, row):
    def step(state, i):
        p, answers = state
        return T[p][i], tuple(answers[i] ^ bit for bit in D[p][i])
    return len(closure((0, row), step))


def catalogue():
    out = []
    for T, D, diag in tables():
        kind = 'all' if T[0] == (1, 1, 1) else ''.join(names[i] for i in Q if T[0][i] == 1)
        dest = ''.join('ABC'[p] for p in T[2])
        if kind == 'all':
            assert T[1] == (2, 2, 2)
        else:
            assert all(T[1][i] == 3-T[0][i] and (T[0][i] == 2 or T[2][i] == 2) for i in Q)
        sizes = [cost(T, D, b) for b in rows]
        assert sizes == sizes[::-1]
        out.append(dict(kind=kind, dest=dest, diag=''.join(map(str, diag)),
                        cost=min(sizes), persist=geometry(T, D)))
    assert len(out) == len({(e['kind'], e['dest'], e['diag']) for e in out}) == 2304
    return out


def main():
    laws = catalogue()
    source = 'const LAWS=' + json.dumps(laws, separators=(',', ':')) + ';\n'
    path = Path(__file__).with_name('laws.js')
    if '--write' in sys.argv:
        path.write_text(source)
    assert path.read_text() == source
    for group in [laws, [e for e in laws if e['diag'] == '000000']]:
        print('Predictors', len(group))
        print('  By raw minimum', sorted(Counter(e['cost'] for e in group).items()))
        print('  By outcome (0 reset, 1 one bit, 2 no mergers)')
        for code in Q:
            joint = [e['cost'] for e in group if e['persist'] == code]
            print('   ',code, 'count',len(joint),'min',min(joint),'max',max(joint))
    assert min(e['cost'] for e in laws) == 6
    assert min(e['cost'] for e in laws if e['diag']=='000000') == 11
    print('PASS. All three-future predictors, every starting row and all continuations by closure.')


if __name__ == '__main__':
    main()
