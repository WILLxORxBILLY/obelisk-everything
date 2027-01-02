#!/usr/bin/env python3
"""Exact finite examples for OPERATIONAL-CLOSURE.md; standard library only."""
from fractions import Fraction as F
from itertools import product
from pathlib import Path
import json


def dot(a, b):
    return sum(x*y for x, y in zip(a, b))


def mv(a, x):
    return [dot(row, x) for row in a]


def rm(v, a):
    return [dot(v, col) for col in zip(*a)]


def mm(a, b):
    return [rm(row, b) for row in a]


def diag(e):
    return [[F(e[i]) if i == j else F(0) for j in range(len(e))]
            for i in range(len(e))]


def likelihoods(e):
    return [diag(e), diag([1-x for x in e])]


def rref(rows):
    a = [list(map(F, row)) for row in rows]
    pivots = []
    for col in range(len(a[0])):
        k = len(pivots)
        pivot = next((i for i in range(k, len(a)) if a[i][col]), None)
        if pivot is None:
            continue
        a[k], a[pivot] = a[pivot], a[k]
        c = a[k][col]
        a[k] = [x/c for x in a[k]]
        for i in range(len(a)):
            if i != k:
                c = a[i][col]
                a[i] = [x-c*y for x, y in zip(a[i], a[k])]
        pivots.append(col)
        if len(pivots) == len(a):
            break
    return a, pivots


def basis(rows):
    out = []
    for row in rows:
        if len(rref(out + [row])[1]) > len(out):
            out.append(list(map(F, row)))
    return out


def coordinates(v, c):
    # Solve C^T alpha = v with independent basis rows C.
    rows = [list(col)+[F(y)] for col, y in zip(zip(*c), v)]
    reduced, pivots = rref(rows)
    assert pivots == list(range(len(c))), (pivots, len(c))
    a = [reduced[i][-1] for i in range(len(c))]
    assert rm(a, c) == list(v)
    return a


def closure(operators, terminal=None):
    n = len(operators[0])
    c = basis([[F(1)]*n] + (terminal or []))
    dimensions = [len(c)]
    while True:
        expanded = basis(c + [rm(row, b) for b in operators for row in c])
        if len(expanded) == len(c):
            break
        c = expanded
        dimensions.append(len(c))
    matrices = [[coordinates(rm(row, b), c) for row in c] for b in operators]
    for b, m in zip(operators, matrices):
        assert mm(c, b) == mm(m, c)
    return c, matrices, dimensions


def conditioned(s, m):
    updated = mv(m, s)
    if updated[0] == 0:
        raise ValueError('Zero-probability outcome')
    return [x/updated[0] for x in updated]


def verify_words(operators, c, matrices, laws, horizon):
    count = 0
    for p in laws:
        for length in range(horizon+1):
            for word in product(range(len(operators)), repeat=length):
                full, reduced = p[:], mv(c, p)
                for a in word:
                    full = mv(operators[a], full)
                    reduced = mv(matrices[a], reduced)
                    assert mv(c, full) == reduced
                assert sum(full) == reduced[0]
                if reduced[0]:
                    expected = mv(c, [x/sum(full) for x in full])
                    assert expected == [x/reduced[0] for x in reduced]
                count += 1
    return count


def permutation(images):
    n = len(images)
    assert sorted(images) == list(range(n))
    return [[F(images[j] == i) for j in range(n)] for i in range(n)]


def main():
    checks = {}
    e = [F(i, 6) for i in range(1, 6)]
    c, matrices, dimensions = closure(likelihoods(e))
    assert dimensions == [1, 2, 3, 4, 5]
    checks['soft_probe_full_closure'] = {'dimensions': dimensions,
        'words_checked': verify_words(likelihoods(e), c, matrices,
                                     [[F(1, 5)]*5], 5)}

    operators = likelihoods([0, 0, 1, 1])
    c, matrices, dimensions = closure(operators)
    assert dimensions == [1, 2]
    try:
        conditioned(mv(c, [F(1), F(0), F(0), F(0)]), matrices[0])
    except ValueError:
        rejected = True
    else:
        rejected = False
    assert rejected
    checks['deterministic_contrast'] = {'dimensions': dimensions,
                                       'impossible_condition_rejected': rejected}

    x1, x2 = [F(0), F(0), F(1), F(1)], [F(0), F(1), F(0), F(1)]
    p, q = [F(1, 4)]*4, [F(9, 20), F(1, 20), F(1, 20), F(9, 20)]
    assert [dot(x1, p), dot(x2, p)] == [dot(x1, q), dot(x2, q)] == [F(1, 2)]*2
    cross = [a*b for a, b in zip(x1, x2)]
    conditionals = [dot(cross, law)/dot(x1, law) for law in [p, q]]
    assert conditionals == [F(1, 2), F(9, 10)]
    _, _, dimensions = closure(likelihoods(x1)+likelihoods(x2), [x1, x2])
    assert dimensions == [3, 4]
    checks['fair_marginals_need_cross_moment'] = {'dimensions': dimensions,
        'conditional_probabilities': list(map(str, conditionals))}

    e = [F(1, 4), F(1, 2), F(3, 4)]
    p, q = [F(1, 4), F(1, 2), F(1, 4)], [F(3, 8), F(1, 4), F(3, 8)]
    assert dot(e, p) == dot(e, q) == F(1, 2)
    second = [dot([x*x for x in e], law) for law in [p, q]]
    assert second == [F(9, 32), F(19, 64)]
    checks['repeat_same_latent_vs_fresh'] = {'same_latent_second_success':
        [str(x/F(1, 2)) for x in second], 'fresh_second_success': '1/2'}

    states = list(product(range(2), repeat=4))
    contrasts = [[F((x[0]+x[1]) % 2) for x in states],
                 [F((x[1]+x[2]) % 2) for x in states]]
    operators = sum((likelihoods(v) for v in contrasts), [])
    c, matrices, dimensions = closure(operators)
    assert dimensions == [1, 3, 4]
    dependent = [F(int(a+b) % 2) for a, b in zip(*contrasts)]
    c_dep, _, _ = closure(operators+likelihoods(dependent))
    c_ind, _, _ = closure(operators+likelihoods([F(x[3]) for x in states]))
    assert len(c_dep) == 4 and len(c_ind) == 8
    checks['parity_quotient'] = {'configurations': 16, 'dimensions': dimensions,
        'dependent_added_dimension': len(c_dep), 'independent_added_dimension': len(c_ind),
        'words_checked': verify_words(operators, c, matrices, [[F(1, 16)]*16], 3)}

    # A transition flips the first bit with probability 1/3. Likelihoods depend
    # only on that bit, so an arbitrary distribution over four states reduces
    # exactly to its first-bit distribution, also after every outcome.
    k = [[F(i == j)*F(2, 3)+F(i == (j ^ 2))*F(1, 3)
          for j in range(4)] for i in range(4)]
    operators = [mm(k, d) for d in likelihoods([F(1, 4)]*2+[F(3, 4)]*2)]
    assert [sum(a+b for a, b in zip(col0, col1))
            for col0, col1 in zip(zip(*operators[0]), zip(*operators[1]))] == [1]*4
    c, matrices, dimensions = closure(operators)
    assert dimensions == [1, 2]
    laws = [[F(1, 10), F(2, 10), F(3, 10), F(4, 10)],
            [F(2, 10), F(1, 10), F(4, 10), F(3, 10)]]
    assert mv(c, laws[0]) == mv(c, laws[1])
    checks['dynamic_reduced_updates'] = {'dimensions': dimensions,
        'words_checked': verify_words(operators, c, matrices, laws, 6)}

    # Swapping the two bits makes the previously hidden bit observable.
    expanded = operators+[permutation([0, 2, 1, 3])]
    c_expanded, m_expanded, dimensions = closure(expanded)
    assert len(c_expanded) == 4
    assert mv(c_expanded, laws[0]) != mv(c_expanded, laws[1])
    checks['new_operation_breaks_quotient'] = {'dimensions': dimensions,
        'words_checked': verify_words(expanded, c_expanded, m_expanded, laws, 4)}

    # Repeated likelihood values give only a quotient, even for a soft probe.
    e = [F(1, 5), F(1, 5), F(3, 5), F(3, 5), F(4, 5)]
    c, _, dimensions = closure(likelihoods(e))
    assert dimensions == [1, 2, 3]
    assert mv(c, [F(1, 5)]*5) == mv(c, [F(3, 10), F(1, 10), F(1, 10), F(3, 10), F(1, 5)])
    checks['soft_probe_level_set_quotient'] = {'dimensions': dimensions}

    result = {'status': 'PASS', 'check_groups': len(checks),
              'arithmetic': 'exact rational', 'checks': checks,
              'scope': 'Finite examples; no acquired data or performance claim.'}
    output = Path(__file__).with_name('operational-closure-checks.json')
    output.write_text(json.dumps(result, indent=2)+'\n')
    print(json.dumps(result, indent=2))


if __name__ == '__main__':
    main()
