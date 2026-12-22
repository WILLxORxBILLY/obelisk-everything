"""Exact finite instrument fixtures. No I/O on import; no empirical claims."""
from fractions import Fraction as Q
from itertools import product


def sign(x):
    return (x > 0) - (x < 0)


def euclidean(u, p):
    return sum(a * b for a, b in zip(u, p))


def beta(u, p):
    return u[0] * p[0] + u[1] * p[1] - u[2] * p[2]


def normalize_spacelike(p, norm):
    if norm <= 0 or beta(p, p) != norm * norm:
        raise ValueError('positive exact spacelike norm required')
    return tuple(x / norm for x in p)


def consensus(xs):
    if not xs:
        return 'empty_class'
    if any(x is None for x in xs):
        return 'missing'
    return {frozenset({1}): 'positive', frozenset({-1}): 'negative',
            frozenset({0}): 'zero'}.get(frozenset(sign(x) for x in xs), 'unidentified')


def require(condition, message):
    # Unlike assert, these scientific checks remain active under python -O.
    if not condition:
        raise ValueError(message)


def geometry():
    vals = [Q(-1, 2), Q(-1, 4), Q(0), Q(1, 4), Q(1, 2)]
    us = [u for u in product(vals, vals, [Q(1, 2), Q(1)])
          if u[0]**2 + u[1]**2 < u[2]**2]
    ps = [p for p in product(vals + [Q(1)], vals + [Q(1)], [Q(1, 4), Q(1, 2)])
          if p[0]**2 + p[1]**2 > p[2]**2]
    n = 0
    for u, p in product(us, ps):
        cut = p[0] * u[0] / u[2] + p[1] * u[1] / u[2] + p[2]
        require(euclidean(u, p) == beta((u[0], u[1], -u[2]), p), 'reflection pairing')
        require(euclidean(u, p) == u[2] * cut, 'Klein affine incidence')
        require(sign(euclidean(u, p)) == sign(cut), 'positive-sheet sign')
        n += 1
    pn = normalize_spacelike((Q(1), Q(0), Q(3, 5)), Q(4, 5))
    require(beta(pn, pn) == 1, 'de Sitter normalization')
    null = (Q(1, 2), Q(0), Q(1, 2))
    require(beta(null, null) == 0, 'null witness')
    try:
        normalize_spacelike(null, Q(0))
    except ValueError:
        pass
    else:
        raise ValueError('null normalization accepted')
    u, p = (Q(0), Q(0), Q(1, 2)), (Q(1), Q(0), Q(1, 2))
    require(euclidean(u, p) > 0 and beta(u, p) < 0, 'naive swap counterexample')
    cases = [([], 'empty_class'), ([Q(1, 2), Q(1, 3)], 'positive'),
             ([Q(-1)], 'negative'), ([Q(-1), Q(1)], 'unidentified'),
             ([Q(0), Q(1)], 'unidentified'), ([Q(0), Q(0)], 'zero'),
             ([None, Q(1)], 'missing')]
    for xs, expected in cases:
        require(consensus(xs) == expected, 'sign qualification')
    return {'pairing_and_klein_cases': n, 'sign_consensus_cases': len(cases),
            'spacelike_normalization': [str(x) for x in pn],
            'null_normalization_excluded': True, 'naive_pairing_swap_changes_cut': True}


def preservation_kernel(transitions, allowed):
    """Greatest controlled invariant; existential action, universal successors.

    Empty-successor actions and dead ends cannot preserve an infinite process.
    """
    kernel = set(allowed)
    while True:
        smaller = {s for s in kernel if any(
            successors and set(successors) <= kernel
            for successors in transitions.get(s, {}).values())}
        if smaller == kernel:
            return kernel
        kernel = smaller


def policy_oracle(transitions, allowed):
    """Independent oracle: enumerate total stationary policies and graph reachability."""
    states = sorted(transitions)
    options = [list(transitions[s]) or [None] for s in states]
    safe = set()
    count = 0
    for choices in product(*options):
        policy = dict(zip(states, choices))
        count += 1
        for start in allowed:
            frontier, reached, valid = [start], set(), True
            while frontier:
                s = frontier.pop()
                if s in reached:
                    continue
                reached.add(s)
                successors = transitions.get(s, {}).get(policy.get(s), ())
                if s not in allowed or not successors:
                    valid = False
                    break
                frontier.extend(successors)
            if valid:
                safe.add(start)
    return safe, count


def composition():
    fixtures = [
        ('conflict', {'s': {'left': ['a'], 'right': ['b']},
                      'a': {'stay': ['a']}, 'b': {'stay': ['b']}},
         {'s', 'a'}, {'s', 'b'}, set()),
        ('compatible', {'s': {'left': ['a'], 'right': ['b'], 'hold': ['s']},
                         'a': {'stay': ['a']}, 'b': {'stay': ['b']}},
         {'s', 'a'}, {'s', 'b'}, {'s'}),
        ('nondeterministic', {'s': {'risky': ['s', 'bad'], 'safe': ['t']},
                              't': {'stay': ['t']}, 'bad': {'stay': ['bad']}},
         {'s', 't'}, {'s', 't'}, {'s', 't'}),
        ('cascade_dead_end', {'s': {'go': ['t']}, 't': {'go': ['dead']}, 'dead': {}},
         {'s', 't', 'dead'}, {'s', 't', 'dead'}, set()),
        ('empty_successors', {'s': {'empty': []}}, {'s'}, {'s'}, set()),
    ]
    rows = []
    for name, transitions, a, b, expected in fixtures:
        kernels, policies = [], 0
        for allowed in (a, b, a & b):
            kernel = preservation_kernel(transitions, allowed)
            oracle, count = policy_oracle(transitions, allowed)
            require(kernel == oracle, name + ': policy oracle disagreement')
            kernels.append(kernel)
            policies += count
        require(kernels[2] == expected, name + ': incorrect joint kernel')
        require(kernels[2] <= kernels[0] & kernels[1], 'joint containment')
        if name == 'conflict':
            require('s' in kernels[0] & kernels[1] and not kernels[2], 'conflict witness')
        rows.append({'fixture': name, 'individual_kernels': [sorted(k) for k in kernels[:2]],
                     'joint_kernel': sorted(kernels[2]), 'enumerated_policies': policies})
    # Exhaust all 2-state, 2-action nondeterministic systems (including empty actions)
    # and every safe set. This catches implementations that treat nondeterminism
    # existentially or stop before the greatest fixed point.
    subsets = [set(), {'0'}, {'1'}, {'0', '1'}]
    systems = comparisons = 0
    for edges in product(subsets, repeat=4):
        transitions = {'0': {'a': edges[0], 'b': edges[1]},
                       '1': {'a': edges[2], 'b': edges[3]}}
        systems += 1
        for allowed in subsets:
            oracle, _ = policy_oracle(transitions, allowed)
            require(preservation_kernel(transitions, allowed) == oracle, 'exhaustive oracle')
            comparisons += 1
    return {'fixtures': rows, 'exhaustive_systems': systems, 'oracle_comparisons': comparisons}


STUDIES = {'geometry-correspondence': geometry, 'project-composition': composition}
