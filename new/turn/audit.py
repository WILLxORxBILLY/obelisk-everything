"""Finite checks on the standard comparison planes, Python 3.12.

Bit i codes the i-th generator. Bits 0,1 are a,b and 2,3 are c,d.
A menu contains any subset of nonzero profiles. Its mask uses bit x-1 for
profile x. A target may stay unchanged or take a turn from the menu. This
enumerates possible output functions, ignoring duplicate spellings of one map.
"""
from collections import Counter, defaultdict
from itertools import combinations, permutations
import json


def require(test, note):
    if not test:
        raise AssertionError(note)


def census(d):
    N = 1 << d
    V = tuple(range(N))
    active = V[1:]
    basis = tuple(1 << i for i in range(d))
    a, b = 1, 2
    def pair(x, y):
        return sum(((x >> i) & 1) * ((y >> (i ^ 1)) & 1) for i in range(d)) % 2
    B = [[pair(x, y) for y in V] for x in V]
    def compose(f, g):
        return tuple(f[g[x]] for x in V)
    def turn(r):
        return tuple(x ^ (B[r][x] * r) for x in V)
    def displacement(f):
        return frozenset(x ^ f[x] for x in V if x != f[x])
    def mask(actors):
        return sum(1 << (x-1) for x in actors)
    silent = [x for x in V if B[a][x] == 0]
    hits = [x for x in V if B[a][x] == 1]
    TT = {r: turn(r) for r in V}
    turns = {TT[r] for r in active}
    cycles = {compose(TT[s], TT[r]) for r in active for s in active if B[r][s]}
    triangles = {frozenset((r, s, r ^ s)) for r, s in combinations(active, 2) if B[r][s]}
    require(len(turns) == N-1 and V not in turns | cycles and turns.isdisjoint(cycles), d)
    require(all(compose(f, f) == V and len(displacement(f)) == 1 for f in turns), d)
    require(all(compose(f, compose(f, f)) == V for f in cycles), d)
    require(Counter(map(displacement, cycles)) == Counter({t: 2 for t in triangles}), d)
    require(len(triangles) == (N-1)*N//12, d)

    # Every isometry is determined by its basis images. To see this here
    # without assuming a linear output, recover each input's possible image
    # by matching the full list of comparisons against the proposed images.
    maps = set()
    for target in permutations(active, d):
        if any(B[basis[i]][basis[j]] != B[target[i]][target[j]]
               for i in range(d) for j in range(i)):
            continue
        inverse = {tuple(B[y][r] for r in target): y for y in V}
        require(len(inverse) == N, ('basis collision', target))
        f = tuple(inverse[tuple(B[x][r] for r in basis)] for x in V)
        require(len(set(f)) == N and tuple(f[x] for x in basis) == target, ('images', target))
        require(all(B[f[x]][f[y]] == B[x][y] for x in V for y in V), ('table', target))
        require(all(f[x ^ y] == f[x] ^ f[y] for x in V for y in V), ('addition', target))
        maps.add(f)
    total = {2: 6, 4: 720}[d]
    require(len(maps) == total, 'isometry count')
    require({V} | turns | cycles <= maps, 'native maps')
    fixed = {f for f in maps if f[a] == a}
    marked = {f for f in maps if f[b] == a ^ b}
    still = {f for f in maps if all(f[x] == x for x in silent)}
    all_hits = {f for f in maps if all(f[x] == a ^ x for x in hits)}
    one_direction = {f for f in maps if all(f[x] in (x, x ^ a) for x in V)}
    span = {f for f in maps if all(f[x] in (0, x, a, x ^ a) for x in V)}
    equivariant = {f for f in maps if all(compose(f, TT[r]) == compose(TT[r], f)
                                        for r in silent)}
    pos = {f for f in maps if all(x == f[x] or B[x][f[x]] == 1 for x in V)}
    require(len(fixed) == len(marked) == total//(N-1), 'one prescribed image')
    require(len(fixed & marked) == total//((N-1)*(N//2)), 'two prescribed images')
    require(still == one_direction == span == equivariant == {V,TT[a]}, 'marked actor')
    require(all_hits == (pos & fixed & marked) == {TT[a]}, 'forced turn')
    require(pos == {V} | turns | cycles, 'positive displacement classification')
    require(all(displacement(f) in triangles for f in pos if len(displacement(f)) > 1), d)
    require(all(displacement(f) == frozenset((r,)) for r,f in TT.items() if r), d)
    movement = Counter(sum(x != f[x] for x in V) for f in maps)
    require({f for f in maps if sum(x != f[x] for x in V) == N//2} == turns, 'minimum support')
    require(min(k for k in movement if k > 0) == N//2, 'support lower bound')
    require(movement == ({0:1,2:3,3:2} if d==2 else {0:1,8:15,12:100,14:300,15:304}), d)
    require(len(pos & fixed) == {2:2,4:16}[d] and len(pos & marked) == {2:2,4:5}[d], d)

    # Direct menu coverage uses the actual native images of individual
    # turns on each target. It does not use the classification formula.
    costs = []
    for f in maps:
        needed = 0
        for x in V:
            if f[x] == x:
                continue
            choices = [r for r in active if TT[r][x] == f[x]]
            if not choices:
                break
            require(len(choices) == 1, 'ambiguous moved target')
            needed |= mask(choices)
        else:
            require(needed == mask(displacement(f)), 'displacement mask')
            costs.append(needed)
    require(len(costs) == len(pos), 'available maps')
    triangle_masks = list(map(mask, triangles))
    menu_counts = defaultdict(Counter)
    for menu in range(1 << (N-1)):
        direct = sum(menu & c == c for c in costs)
        complete = sum(menu & t == t for t in triangle_masks)
        k = menu.bit_count()
        require(direct == 1 + k + 2*complete, ('menu', menu))
        menu_counts[k][direct] += 1
    return dict(rank=d, profiles=N, ordered_table_entries_checked=N*N*len(maps),
                isometries=len(maps), fixed_a=len(fixed), sends_b_to_ab=len(marked),
                both=len(fixed & marked), fixes_silent=len(still), agrees_all_hits=len(all_hits),
                moves_only_by_a=len(one_direction), in_span_a_x=len(span),
                commutes_with_every_silent_turn=len(equivariant),
                unchanged_or_positive=dict(total=len(pos), identity=1, turns=len(turns),
                three_cycles=len(cycles), distinct_displacement_triples=len(triangles),
                fixed_a=len(pos & fixed), sends_b_to_ab=len(pos & marked),
                both=len(pos & fixed & marked)),
                all_isometries_by_moved_inputs=movement, menus_checked=1 << (N-1),
                menu_histograms_by_size=menu_counts)


if __name__ == '__main__':
    print(json.dumps([census(2), census(4)], sort_keys=True, indent=2))
