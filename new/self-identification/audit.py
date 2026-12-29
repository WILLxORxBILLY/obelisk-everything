"""Independent finite check. Run python -B audit.py and compare stdout to evidence/audit.json.

The F22 machine uses every offered total call. Only the subsequent search for
class-preserving paths is restricted to hits. There is no hidden scheduling
rule. Alternatives are all profile masks, including zero and duplicate rows.
"""
from collections import Counter, deque
from itertools import combinations, product
import json
from random import Random


def dimension(rows):
    basis = {}
    for r in rows:
        while r:
            p = r.bit_length()
            if p not in basis:
                basis[p] = r
                break
            r ^= basis[p]
    return len(basis)


def canonical(keys):
    seen = {}
    return [seen.setdefault(k, len(seen)) for k in keys]


def audit(D, turns, prod, H, totals):
    states = range(1 << len(D))
    actors = turns | prod
    rows = [0]
    for row in D:
        rows += [r ^ row for r in rows]
    B = [[(r & x).bit_count() % 2 for x in states] for r in rows]

    def sig(K, x):
        return tuple(B[a][x] for a in sorted(K))

    def rank(K):
        return dimension(rows[a] for a in K)

    def reach(roots, pool):
        seen = set(roots)
        todo = list(roots)
        while todo:
            r = todo.pop()
            for a in pool - seen:
                if B[r][a]:
                    seen.add(a)
                    todo.append(a)
        return seen

    # Direct deterministic partition, retaining both transition columns
    # whenever the same actor has both labels.
    edges = [[(x ^ a if B[a][x] else x) for a in sorted(turns)] +
             [(x ^ a if B[a][x] else 0) for a in sorted(prod)] for x in states]
    view = [sig(H, x) for x in states]
    cls = canonical(view)
    while True:
        finer = canonical((view[x], tuple(cls[y] for y in edges[x])) for x in states)
        if finer == cls:
            break
        cls = finer
    L, M = reach(H, actors), reach(H | prod, actors)
    assert cls == canonical(sig(M, x) if any(sig(L, x)) else None for x in states)
    silent = {a for a in actors if not any(sig(M, a))}
    totals['systems'] += 1
    totals['profile_instances'] += len(states)
    totals['nonzero_degenerate_tables_with_menu'] += int(0 < dimension(D) < len(D))
    totals['vacuous_tables_with_menu'] += int(not any(D))
    for x in states:
        if cls[x] == cls[0]:
            continue
        totals['live_inputs'] += 1
        for a in actors:
            if B[a][x]:
                totals['live_positive_actor_checks'] += 1
                assert (cls[x ^ a] == cls[x]) == (a in silent)
        # Every positive edge in the portion of the machine actually
        # reachable while staying in the same class. No path length cutoff.
        queue = deque([x])
        path = {x: ()}
        routes = {}
        while queue:
            y = queue.popleft()
            for a in sorted(actors):
                if not B[a][y] or cls[y ^ a] != cls[x]:
                    continue
                routes.setdefault(a, path[y] + (a,))
                if y ^ a not in path:
                    path[y ^ a] = path[y] + (a,)
                    queue.append(y ^ a)
        roots = {a for a in silent if B[a][x]}
        E = reach(roots, silent)
        assert E == set(routes)
        totals['with_returning_contacts'] += int(bool(E))
        totals['newly_accessible_actors_needed'] += int(E != roots)
        # Explicit positive, returning word including all reachable actors.
        word = []
        for a in sorted(E):
            if a not in word:
                word.extend(routes[a])
                word.extend(reversed(routes[a]))
        assert set(word) == E

        def replay(y):
            # Read only the initial probes and the hit status at each step.
            # For a compatible candidate compare its whole Gram table too.
            targets = [y]
            for a in word:
                if not B[a][y]:
                    return None
                prev = y
                y ^= a
                assert cls[prev] == cls[y]
                targets.append(y)
            assert targets[0] == targets[-1]
            names = sorted(H | E) + targets
            return tuple(tuple(B[a][b] for b in names) for a in names)

        gram = replay(x)
        assert gram is not None
        candidates = [y for y in states if view[x] == view[y] and replay(y) == gram]
        S = H | E
        sx = sig(S, x)
        assert candidates == [y for y in states if sig(S, y) == sx]
        possible = set(cls[y] for y in candidates)
        gap = rank(S | M) - rank(S)
        assert (len(possible) == 1) == (gap == 0)
        # A zero L assignment may collapse several M labels to one.
        count = 1 << gap
        if cls[0] in possible:
            totals['live_inputs_also_compatible_with_dead'] += 1
            count -= (1 << (rank(S | M) - rank(S | L))) - 1
        assert len(possible) == count
        totals['exactly_identified'] += int(count == 1)
        totals['identification_gained_from_contacts'] += int(count == 1 and rank(H) < rank(M))
    return cls


def table(n, mask):
    D = [0] * n
    for bit, (i, j) in enumerate(combinations(range(n), 2)):
        if mask >> bit & 1:
            D[i] |= 1 << j
            D[j] |= 1 << i
    return D


def main():
    if not __debug__:
        raise RuntimeError('Run without -O')
    small = Counter()
    for n in range(1, 4):
        for mask in range(1 << (n * (n - 1) // 2)):
            for cfg in product(range(8), repeat=n):
                groups = [{1 << i for i, val in enumerate(cfg) if val & bit} for bit in (1,2,4)]
                audit(table(n, mask), *groups, small)
    seed = 41783
    rng = Random(seed)
    extra = Counter()
    for _ in range(700):
        n = rng.randint(4, 6)
        D = table(n, rng.getrandbits(n * (n - 1) // 2))
        groups = [{rng.randrange(1 << n) for _ in range(rng.randint(0, lim))}
                  for lim in (5, 4, 3)]
        audit(D, *groups, extra)
    # Include block systems where several silent actors interact with each other.
    for _ in range(100):
        D = [2, 1] + [r << 2 for r in table(4, rng.getrandbits(6))]
        actors = {1} | {rng.randrange(1,16) << 2 for _ in range(4)}
        audit(D, actors, {1}, {1}, extra)
    a, b, c, d = 1, 2, 4, 8
    starts = [b, b^c, b^d, b^c^d]
    D = [b, a, d, c]
    example = Counter()
    cls = audit(D, set(), {a,c,d}, {a}, example)
    closed = [0] + starts + [v ^ a for v in starts]
    labels = canonical(cls[v] for v in closed)
    assert labels == [0,1,2,3,4,1,2,3,4] and len(set(cls)) == 5
    for v in closed[1:]:
        assert (D[0] & v) and cls[v ^ a] == cls[v]
        for actor, guard in [(c,d),(d,c)]:
            dst = v ^ actor if v & guard else 0
            assert cls[dst] != cls[v]
    print(json.dumps(dict(status='PASS', exhaustive_scope='n=1..3, all symmetric silent tables and all memberships of each unit actor in turns, production and probes', exhaustive=small, seed=seed,
          sampled_scope='700 arbitrary masks in 4..6 ports and 100 six-port block systems', sampled=extra,
          being=dict(closed_case_class_ids=labels, full_space=example)), indent=2))


if __name__ == '__main__':
    main()
