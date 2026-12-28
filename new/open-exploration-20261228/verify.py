"""Independent finite tests. Python 3.12 standard library only."""
from itertools import permutations, product
from functools import cache
from signed import graph


def canon(xs):
    ids = {}
    return tuple(ids.setdefault(x, len(ids)) for x in xs)


def minimum(view, actions, starts, T):
    """Truncate all profiles. None means disabled."""
    layers = [canon(view)]
    for _ in range(T):
        prev = layers[-1]
        layers.append(canon((o, tuple(None if a[i] is None else prev[a[i]] for a in actions))
                            for i, o in enumerate(view)))
    demand = [int(i in {layers[T][x] for x in starts}) for i in range(max(layers[T])+1)]
    for k in reversed(range(T)):
        old, new = layers[k+1], layers[k]
        totals = [0]*(max(new)+1)
        for g in (range(len(view)), *actions):
            flow = [0]*len(totals)
            for label, count in enumerate(demand):
                dst = g[old.index(label)]
                if dst is not None:
                    flow[new[dst]] += count
            totals = list(map(max, totals, flow))
        demand = totals
    return sum(demand)


@cache
def achievable(size, colors, letters, T):
    """Enumerate actual devices up to renaming, no recurrence.
    colors = possible (output, legal mask). Terminal-only slots need
    only a matching output so can also take one of these colors.
    """
    from itertools import combinations_with_replacement
    found = set()
    for displays in combinations_with_replacement(colors, size):
        for perms in product(permutations(range(size)), repeat=letters):
            profiles = traces(displays, perms, T)
            found.add(frozenset(profiles))
    return found


def traces(displays, actions, T):
    def trace(i, k):
        out, mask = displays[i]
        if not k:
            return (out,)
        return (out, tuple(trace(a[i], k-1) if ok else None
                           for ok, a in zip(mask, actions)))
    return [trace(i, T) for i in range(len(displays))]


def brute():
    checked = 0
    for n, letters, depth in [(2, 2, 2), (3, 1, 2)]:
        for actions in product(product([None, *range(n)], repeat=n), repeat=letters):
            for view in product(range(2), repeat=n):
                displays = [(o, tuple(a[i] is not None for a in actions)) for i,o in enumerate(view)]
                colors = tuple(sorted(set(displays)))
                for T in range(depth+1):
                    goals = traces(displays, actions, T)
                    for mask in range(1, 1 << n):
                        starts = [i for i in range(n) if mask >> i & 1]
                        target = frozenset(goals[i] for i in starts)
                        want = minimum(view, actions, starts, T)
                        if want > 4:
                            continue
                        assert any(target <= s for s in achievable(want, colors, letters, T))
                        # A smaller device could be padded with unreachable fixed points.
                        if want > 1:
                            assert not any(target <= s for s in achievable(want-1, colors, letters, T))
                        checked += 1
    print('permutation comparisons', checked)


def ask_tests(n):
    # Enumerate all signed states and check every pair with compatible signs.
    states, inc, _ = graph(n)
    signs = list(map(dict, states))
    N = 1 << n
    actions = [dict() for _ in states]
    for y, menu in inc.items():
        for letter, sources in menu.items():
            for x in sources:
                actions[x][letter] = y

    def close(i, j):
        meet = signs[i].keys() & signs[j].keys()
        return all(signs[i][v] == signs[j][v] for v in meet)

    checks = 0
    for i in range(len(signs)):
        for j in range(i+1):
            if close(i, j):
                for c in {c for c, r in actions[i]}:
                    assert any((c,r) in actions[i] and (c,r) in actions[j]
                               and close(actions[i][c,r], actions[j][c,r]) for r in range(2))
                    checks += 1
    # All distinct status probes on the fixed fibre, computed before any move.
    fibre = inc[0][N,0]
    probes = set(tuple(signs[i].get(c, 2) for i in fibre) for c, _ in actions[0])

    @cache
    def depth(block):
        if len(block) == 1:
            return 0
        costs = []
        for p in probes:
            children = [tuple(i for i in block if p[i] == r) for r in {p[i] for i in block}]
            if len(children) > 1:
                costs.append(1 + max(depth(child) for child in children))
        return min(costs)

    from itertools import combinations
    fixed = next(k for k in range(1, N+1) if any(
        len(set(zip(*ps))) == N+1 for ps in combinations(probes, k)))
    adaptive = depth(tuple(range(N+1)))
    assert (fixed, adaptive) == (N//2, n)
    print(n, 'fixed', fixed, 'adaptive', adaptive, 'common answer checks', checks)


if __name__ == '__main__':
    brute()
    for n in range(1, 4):
        ask_tests(n)
