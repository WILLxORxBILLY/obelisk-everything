#!/usr/bin/env python3
"""Check source selection, frame acquisition and signed discovery prices."""

from collections import Counter, deque
from functools import lru_cache
from itertools import combinations, permutations, product
from fractions import Fraction
import argparse
import json
import subprocess

CUBE = (22, 41, 73, 134, 97, 146, 148, 104)
ROLE_COLOR = (0, 2, 2, 0, 1, 2, 1, 0, 1, 1, 1, 1, 0, 1, 1, 0, 1, 2, 2, 1, 2, 2, 2, 2, 0, 0, 0, 0)
CORRECTIONS = {2: (1, 0), 4: (16, 0), 12: (0, 2), 13: (16, 2)}


def parity(x):
    return x.bit_count() % 2


def span(generators):
    span_so_far = {0}
    for vector in generators:
        span_so_far.update({x ^ vector for x in span_so_far})
    return span_so_far


def row_on_cube(vector):
    row = 0
    for i, basis_row in enumerate(CUBE):
        if vector >> i & 1:
            row ^= basis_row
    return row


CUBE_ROWS = tuple(map(row_on_cube, range(256)))


def cube_pair(a, b):
    return parity(CUBE_ROWS[a] & b)


def cube_charge(x):
    """All eight axis values are odd."""
    return (x.bit_count() + sum(cube_pair(1 << i, 1 << j)
            for i, j in combinations(range(8), 2) if x >> i & x >> j & 1)) % 2


def cube_turn(a, x):
    return x ^ a if cube_pair(a, x) else x


def anonymous_frontier(carrier, group, ordered):
    orbit_sets = sorted({tuple(sorted({g[x] for g in group})) for x in carrier})
    orbit = {x: i for i, values in enumerate(orbit_sets) for x in values}
    weights = [len(values) for values in orbit_sets]
    rules = []
    for i, (z, *_) in enumerate(orbit_sets):
        stabilizer = [g for g in group if g[z] == z]
        row = {}
        for x in carrier:
            y = x ^ z
            if not cube_pair(x, y):
                continue
            assert y in orbit
            if orbit[x] == i or orbit[y] == i:
                continue
            pairs = {(g[x], g[y]) if ordered else tuple(sorted((g[x], g[y])))
                     for g in stabilizer}
            key = (1 << orbit[x]) | (1 << orbit[y])
            row[key] = min(row.get(key, len(pairs)), len(pairs))
        rules.append(row)
    full = (1 << len(orbit_sets)) - 1

    def price(budget):
        allowed = [tuple(mask for mask, cost in row.items() if cost <= budget)
                   for row in rules]
        mandatory = sum(1 << i for i, row in enumerate(allowed) if not row)

        def close(state):
            while True:
                grown = state
                for j, row in enumerate(allowed):
                    if any(state & mask == mask for mask in row):
                        grown |= 1 << j
                if grown == state:
                    return state
                state = grown

        best_size = len(carrier)
        best_masks = set()

        def search(i, seed, closure, size):
            nonlocal best_size, best_masks
            if size > best_size:
                return
            if closure == full:
                if size < best_size:
                    best_size, best_masks = size, set()
                best_masks.add(seed)
                return
            for j in range(i, len(allowed)):
                bit = 1 << j
                if not closure & bit and size + weights[j] <= best_size:
                    search(j + 1, seed | bit, close(closure | bit), size + weights[j])

        fixed_count = sum(weights[i] for i in range(len(allowed)) if mandatory >> i & 1)
        search(0, mandatory, close(mandatory), fixed_count)
        all_winners = sorted(tuple(orbit_sets[i][0] for i in range(len(allowed))
                                   if mask >> i & 1) for mask in best_masks)
        return fixed_count, best_size, all_winners

    return [price(k) for k in [*range(1, 9), len(group)]]


def check_loops(carrier):
    """Propagate arbitrary reference values down a hot spanning tree."""
    tree = {1: tuple(range(256))}
    queue = deque([1])
    while queue:
        x = queue.popleft()
        for y in carrier:
            if y not in tree and cube_pair(x, y):
                tree[y] = tuple(cube_turn(x ^ y, t) for t in tree[x])
                queue.append(y)
    assert len(tree) == len(carrier)
    rows = Counter()
    for i, x in enumerate(carrier):
        for y in carrier[i + 1:]:
            if cube_pair(x, y):
                errors = [cube_turn(x ^ y, tree[x][1 << j]) ^ tree[y][1 << j] for j in range(8)]
                for output_bit in range(8):
                    rows[sum((value >> output_bit & 1) << j for j, value in enumerate(errors))] += 1
    # No loop can constrain the remaining global activity bit.
    solutions = [x for x in range(256) if all(not parity(r & x) for r in rows)]
    assert solutions == [0, 1]
    independent = []
    generated = {0}
    for row in sorted(rows):
        if row not in generated:
            independent.append(row)
            generated.update({v ^ row for v in generated})
    assert len(independent) == 7
    assert all(sum(all(not parity(r & x) for i, r in enumerate(independent) if i != deletion)
                   for x in range(256)) == 4 for deletion in range(7))
    return sum(rows.values()) // 8


def check_cube():
    group = []
    for p in permutations(range(8)):
        if all(CUBE[i] >> j & 1 == CUBE[p[i]] >> p[j] & 1
               for i, j in combinations(range(8), 2)):
            group.append(tuple(sum(1 << p[i] for i in range(8) if x >> i & 1)
                               for x in range(256)))
    assert len(group) == 48
    full = list(range(1, 256))
    hot = {1 << i for i in range(8)}
    while True:
        larger = hot | {x ^ y for x, y in combinations(hot, 2) if cube_pair(x, y)}
        if larger == hot:
            break
        hot = larger
    hot = sorted(hot)
    assert len(hot) == 120
    assert all(cube_charge(x) == 1 for x in hot)
    expected = [
        [(47,55),(15,23),(15,23),(1,9),(1,9),(1,9),(1,9),(0,9)],
        [(95,103),(15,23),(15,23),(1,9),(1,9),(1,9),(1,9),(0,9)],
        [(0,16),(0,16),(0,8),(0,8),(0,8),(0,8),(0,8),(0,8)],
        [(48,64),(0,16),(0,8),(0,8),(0,8),(0,8),(0,8),(0,8)],
    ]
    for index, (carrier, ordered) in enumerate(product([full, hot], [False, True])):
        outcome = anonymous_frontier(carrier, group, ordered)
        assert [(forced, minimum) for forced, minimum, _ in outcome[:-1]] == expected[index]
        assert outcome[-1] == outcome[-2]
        if carrier == full:
            assert all(set(plans) == {(x, 255) for x in [1, 22, 107, 127]}
                       for _, _, plans in outcome[3:])
    edge_sums = span((1 << i) ^ (1 << j) for i, j in combinations(range(8), 2)
                     if cube_pair(1 << i, 1 << j))
    annihilator = [x for x in range(256) if not any(cube_pair(g, x) for g in edge_sums)]
    assert len(edge_sums) == 128 and annihilator == [0, 255]
    assert cube_charge(255) == 0
    moved = [x for x in range(256) if cube_turn(255, x) != x]
    assert len(moved) == 128
    assert all(cube_charge(cube_turn(255, x)) != cube_charge(x) for x in moved)
    assert all(cube_pair(cube_turn(255, a), cube_turn(255, b)) == cube_pair(a, b)
               for a, b in product(range(256), repeat=2))
    parent_pairs = {tuple(sorted((x, 255 ^ x))) for x in full if cube_pair(x, 255)}
    orbit_sizes = []
    while parent_pairs:
        a, b = min(parent_pairs)
        orbit = {tuple(sorted((g[a], g[b]))) for g in group}
        parent_pairs -= orbit
        orbit_sizes.append(len(orbit))
    assert sorted(orbit_sizes) == [8, 8, 24, 24]
    assert [check_loops(carrier) for carrier in (hot, full)] == [3360, 16320]
    print("Anonymous cube frontiers, 64 parent pairs, charge barrier and two rank-seven loop systems verified")


def frame_pair(a, b):
    return parity(((a >> 3) | (a & 7) << 3) & b)


def frame_turn(a, x):
    return x ^ a if frame_pair(a, x) else x


def sweep(frame, probe):
    for actor in frame:
        probe = frame_turn(actor, probe)
    return probe


def finite_query_depth(cases, target, queries, expected):
    full = (1 << len(cases)) - 1
    tag = sum(target[i] << i for i in range(len(cases)))
    cuts = tuple(sorted({sum(query(case) << i for i, case in enumerate(cases))
                         for query in queries}))

    @lru_cache(None)
    def solves(subset, depth):
        positives = subset & tag
        if positives in (0, subset):
            return True
        if not depth:
            return False
        if depth == 1:
            return any(subset & cut in (positives, subset ^ positives) for cut in cuts)
        for cut in cuts:
            positive = subset & cut
            if positive in (0, subset):
                continue
            if solves(positive, depth - 1) and solves(subset ^ positive, depth - 1):
                return True
        return False

    assert not solves(full, expected - 1) and solves(full, expected)


def all_subspaces(dimension):
    spaces = {frozenset([0])}
    for axis in range(dimension):
        extension = 1 << axis
        spaces |= {s | {v ^ x ^ extension for x in s}
                   for s in spaces for v in range(extension) if v == min(v ^ x for x in s)}
    return spaces


def check_frame_banks(flags, frames, target):
    incident = {x | f << 3 for x in range(1,8) for f in range(1,8) if not parity(x & f)}
    records = [(p, target[i], tuple(
        CORRECTIONS[flag][1] if flag in CORRECTIONS and CORRECTIONS[flag][0] == i
        else ROLE_COLOR[flag] for flag in map(flags.index,p)))
               for i, frame in enumerate(frames) for p in permutations(frame)]
    successes = Counter()
    kernels = all_subspaces(6)
    assert len(kernels) == 2825
    for kernel in kernels:
        rank = 7 - len(kernel).bit_length()
        quotient = [min(x ^ k for k in kernel) for x in range(64)]
        tags, colors = {}, {}
        all_tags = all_colors = True
        for p, tag, color in records:
            signature = tuple(quotient[x] for x in p)
            all_tags &= tags.setdefault(signature, tag) == tag
            all_colors &= colors.setdefault(signature, (tag, color)) == (tag, color)
        separates = all(len({quotient[x] for x in frame}) == 3 for frame in frames)
        recovers = len(tags) == len(records)
        assert recovers == separates == incident.isdisjoint(kernel)
        successes[rank,"tag"] += all_tags
        successes[rank,"full"] += all_colors
    assert successes[1,"tag"] == 0 and successes[2,"tag"] == 10
    assert successes[3,"full"] == 44
    # Verify the published coupled rank-three bank and its 168-way record.
    assert len({tuple(frame_pair(a, x) for x in p for a in [16,40,13])
                for frame in frames for p in permutations(frame)}) == 168
    print("2,825 quotient kernels, incident-vector criterion, 10 rank-two tag banks and 44 rank-three full banks verified")


def check_frame():
    flags = [x | f << 3 for x in range(1, 8) for f in range(1, 8) if parity(x & f)]
    bases = [p for p in combinations(range(1, 8), 3) if p[0] ^ p[1] ^ p[2]]
    frames = [tuple(next(x | f << 3 for f in range(1, 8)
                         if [parity(f & y) for y in basis] == [int(y == x) for y in basis])
                    for x in basis) for basis in bases]
    sums = [a ^ b ^ c for a, b, c in frames]
    target = [int(i in (0, 1, 17, 25)) for i in range(28)]
    surrogate = []
    for frame, true_bit in zip(frames, target):
        assert all(not frame_pair(a, b) for a, b in combinations(frame, 2))
        expected_probe = sweep(frame, 13)
        e = frame_pair(13, expected_probe)
        h = frame_pair(51, expected_probe)
        assert e * h == true_bit
        surrogate.append(e)
        for word in permutations(frame):
            assert sweep(word, 13) == expected_probe
            assert all(sweep(word, sweep(word, probe)) == probe for probe in range(64))
            start = word + (13,)
            row = start
            for k in [2, 1, 0] + [i for i in (0, 1, 2) for _ in range(5)]:
                a, b = row[k:k+2]
                row = row[:k] + (frame_turn(a, b), a) + row[k+2:]
            assert row == start
    assert sum(a != b for a, b in zip(target, surrogate)) == 8

    def corrected(i, bit):
        return (CORRECTIONS[i][1] if i in CORRECTIONS and bit == int(i in (2, 12))
                else ROLE_COLOR[i])

    assert all(corrected(flags.index(flag), target[i]) == corrected(flags.index(flag), surrogate[i])
               for i, frame in enumerate(frames) for flag in frame)
    def separates(probe):
        return all(len({frame_pair(probe, s) ^ int(j == affected)
                           for j, (frame, s) in enumerate(zip(frames, sums)) if flags[i] in frame}) == 1
                   for i, (affected, _) in CORRECTIONS.items())
    assert [probe for probe in range(64) if separates(probe)] == [13]
    all_linear_words = {tuple(frame_pair(b, sweep(p, a)) for p in frames)
                        for a, b in product(range(64), repeat=2)}
    affine = all_linear_words | {tuple(1-x for x in w) for w in all_linear_words}
    assert tuple(target) not in affine and min(sum(w) for w in affine if sum(w)) == 8
    finite_query_depth(sums, target, (lambda v, a=a: parity(v & a) for a in range(1, 64)), 3)
    ordered = [(p, target[i]) for i, frame in enumerate(frames) for p in permutations(frame)]
    finite_query_depth([p for p, _ in ordered], [t for _, t in ordered],
                       (lambda p, j=j, a=a: parity(p[j] & a)
                        for j, a in product(range(3), range(1, 64))), 4)
    print("28 frames, 168 orders, 10,752 sweep inversions and sharp query depths 2, 3, 4 verified")
    check_frame_banks(flags, frames, target)


DISCOVERY_INPUT = "1f86809486d83a35fc0c2828353fcb285ba6edd9"
DISCOVERY_FIRST = "003d00da632fb97a29bce51f1ad3f3215e362dcb"
DISCOVERY_EXACT = "158fa6644fc89e29a94b202bac80718c5fe8d516"


def read_git(commit, path):
    return subprocess.check_output(["git", "show", f"{commit}:{path}"], text=True)


def signed_bank(witnesses):
    embedded = [sum(parity(v & w) << i for i, w in enumerate(witnesses)) for v in range(256)]
    assert all(v.bit_count() % 2 == 0 for v in embedded)
    q = [v.bit_count() // 2 % 2 for v in embedded]
    cold = [x for x in range(1, 256) if not q[x]]
    assert len(set(embedded)) == 256 and len(cold) == 135
    actors = [1 << i for i in range(8)]
    assert all(q[a] for a in actors)

    def pairing(a, x):
        return parity(embedded[a] & embedded[x])

    def ordered_sign(a, x):
        return sum((embedded[x] & ((1 << i) - 1)).bit_count()
                   for i in range(10) if embedded[a] >> i & 1) % 2

    # Use bit eight for the sign and the lower bits for the grade.
    moves = [[x ^ (a | ordered_sign(a, x & 255) << 8)
              if pairing(a, x & 255) else x for x in range(512)] for a in actors]
    assert all(turn[turn[x]] == (x ^ pairing(a, x & 255) << 8)
               for a, turn in zip(actors, moves) for x in range(512))
    seed = {0: 0}
    for x in cold:
        if x not in seed and not any(pairing(x, a) for a in seed):
            seed.update({a ^ x: s ^ ordered_sign(x, a) for a, s in seed.items()})
    assert len(seed) == 16
    prototype = tuple(sorted(a | s << 8 for a, s in seed.items()))
    states = {prototype}
    todo = deque([prototype])
    while todo:
        current = todo.popleft()
        for turn in moves:
            state = tuple(sorted(turn[x] for x in current))
            if state not in states:
                states.add(state)
                todo.append(state)
    groups = {}
    for state in states:
        support = tuple(sorted(x & 255 for x in state))
        groups.setdefault(support, []).append(sum(1 << (x & 255) for x in state if x >> 8))
    assert len(groups) == 270 and all(len(states) == 16 for states in groups.values())
    kernel_masks = [w for w in range(1024) if all(not parity(w & embedded[a]) for a in actors)]
    root = tuple(x for x in cold if any(not embedded[x] & ~w
                                      for w in kernel_masks if w.bit_count() == 5))
    assert len(root) == 10
    return root, groups, moves


def check_discovery(commit):
    case_path = "new/joint-acquisition-frontier/core-concordance-v1/receipt.json"
    case_masks = json.loads(read_git(DISCOVERY_INPUT, case_path))["case_witness"]
    root, groups, moves = signed_bank(case_masks)
    directory = "first" if commit == DISCOVERY_FIRST else "evidence"
    path = f"new/discovery-exact/{directory}"
    rows = json.loads(read_git(commit, f"{path}/verified.json"))
    normal, trees, charts = {}, {}, {}
    for line in read_git(commit, f"{path}/plan.txt").splitlines():
        tokens = line.split()
        chart, template = map(int, tokens[:2])
        perm = tuple(map(int, tokens[2]))
        frame = tuple(map(int, tokens[3:13]))
        assert chart not in normal and frame not in charts and tuple(sorted(frame)) == frame
        assert sorted(perm) == list(range(8))
        normal[chart] = template, perm, frame
        charts[frame] = chart
        if len(tokens) == 14:
            assert chart == template
            trees[chart] = json.loads(tokens[13])
        else:
            assert len(tokens) == 13
    assert len(charts) == 4105 and charts[root] == 0 and len(trees) == 90
    assert normal[0][:2] == (0, tuple(range(8)))
    supports = list(sorted(groups))
    hit_sets = [0] * 256
    for i, support in enumerate(supports):
        for grade in support:
            hit_sets[grade] |= 1 << i

    @lru_cache(maxsize=20000)
    def basis_has_all_signs(index, basis):
        masks = groups[supports[index]]
        return len({sum((m >> v & 1) << i for i, v in enumerate(basis)) for m in masks}) == 16

    costs = read_git(commit, f"{path}/final.cost").splitlines()
    cold_gain, scale, cold_sum = map(Fraction, costs[0].split())
    gain = Fraction(rows["gain"])
    bias = {int(k): Fraction(v) for k, v in rows["bias"].items()}
    assert cold_gain == gain and bias[0] == cold_sum / (270 * scale) - gain
    scaled = {int(k): int(v) / scale for k, v in (line.split() for line in costs[1:])}
    assert scaled == {k: v for k, v in bias.items() if k}
    next_charts = {}
    far_warm = 0
    reads_min, reads_max = 1000000, 0
    warm_read_cap = warm_turn_cap = 0

    for chart, (template, perm, frame) in normal.items():
        rename = [sum(1 << perm[i] for i in range(8) if x >> i & 1) for x in range(256)]
        assert tuple(sorted(rename[x] for x in normal[template][2])) == frame
        chart_cost, exits = Counter(), Counter()
        end_ids, solved = set(), set()

        def visit(tree, current, candidates, known, basis, reads, turns):
            assert candidates and reads + turns <= 24 + int(chart == 0)
            if tree is None:
                assert candidates.bit_count() == 1 and len(known) == 16 and len(basis) == 4
                index = candidates.bit_length() - 1
                assert index not in solved and known == frozenset(supports[index])
                solved.add(index)
                # Known reader signs translate the 4-bit pattern by a constant.
                # Distinct patterns for all 16 bank members certify the readout.
                assert basis_has_all_signs(index, tuple(v & 255 for v in basis))
                dest = charts[tuple(sorted(v & 255 for v in current))]
                assert dest != 0
                chart_cost[reads, turns] += 1
                exits[normal[dest][0]] += 1
                end_ids.add(dest)
                return
            action = tree[0]
            if action < 0:
                assert len(tree) == 2
                move = moves[perm[-action - 1]]
                visit(tree[1], tuple(move[v] for v in current), candidates, known, basis, reads, turns + 1)
                return
            assert len(tree) == 3
            grade = rename[action]
            hit = hit_sets[grade] & candidates
            misses = candidates ^ hit
            assert hit and grade not in known
            slot = next(v for v in current if v & 255 == grade)
            if misses:
                visit(tree[1], current, misses, known, basis, reads + 1, turns)
            else:
                assert tree[1] is None
            visit(tree[2], current, hit, known | {v ^ grade for v in known}, basis + (slot,), reads + 1, turns)

        visit(trees[template], frame, (1 << 270) - 1, frozenset([0]), (), 0, 0)
        assert len(solved) == 270 and chart_cost[19, 5+int(chart==0)] >= 1
        assert [[b,t,n] for (b,t),n in sorted(chart_cost.items())] == rows["joint"][str(template)]
        assert [exits[k] for k in trees if k] == rows["counts"][str(template)]
        turn_sum = sum(t*n for (b,t),n in chart_cost.items())
        assert turn_sum + sum(bias[k]*n for k,n in exits.items()) == 270*(gain+bias[template])
        next_charts[chart] = end_ids
        if chart in trees and chart:
            far_warm += sum(n for (b,t),n in chart_cost.items() if t > 5)
            read_sum = sum(b*n for (b,t),n in chart_cost.items())
            reads_min = min(reads_min, read_sum)
            reads_max = max(reads_max, read_sum)
            warm_read_cap = max(warm_read_cap, max(b for b,t in chart_cost))
            warm_turn_cap = max(warm_turn_cap, max(t for b,t in chart_cost))
    reachable = {0}
    queue = deque([0])
    while queue:
        for dest in next_charts[queue.popleft()] - reachable:
            queue.append(dest)
            reachable.add(dest)
    assert (warm_read_cap, warm_turn_cap, reads_min, reads_max) == (19, 8, 3105, 3117)
    assert far_warm == (587 if commit == DISCOVERY_FIRST else 586)
    print(f"Replayed {len(charts)*270*16:,} signed cases in {len(charts):,} charts, "
          f"{len(reachable):,} reachable from cold, exact gain {float(gain):.16f}")
    print(f"{far_warm} warm template supports use six to eight turns; read sums {reads_min}–{reads_max}")

DISCOVERY_GLOBAL = "69d5ef4b3baab5a69c09db53c0d4997446b4f5f7"


def check_stationary():
    prefix = "new/discovery-exact/evidence/"
    def get(path):
        return read_git(DISCOVERY_GLOBAL, prefix + path)

    observed = json.loads(get("verified.json"))
    pi = {int(k): Fraction(v) for k, v in json.loads(get("study.json"))["pi"].items()}
    matrix = {int(k): v for k, v in observed["counts"].items() if int(k)}
    guaranteed = {int(k): list(map(int, rest))
                  for k, *rest in map(str.split, get("exits.out").splitlines())}
    assert len(guaranteed) == len(matrix) == len(pi) == 89
    assert list(guaranteed) == list(matrix)
    assert all(len(v) == 89 and all(0 <= a <= b for a,b in zip(v, matrix[k]))
               for k,v in guaranteed.items())
    assert [(k, sum(v)) for k,v in guaranteed.items() if sum(v) != 270] == [(387, 246)]
    graph = {k:{d for d,n in zip(matrix,v) if n} for k,v in guaranteed.items()}

    def distances(start, graph):
        seen = {start:0}
        stack = deque([start])
        while stack:
            src = stack.popleft()
            for dst in graph[src] - seen.keys():
                seen[dst] = seen[src] + 1
                stack.append(dst)
        return seen

    reverse = {dst:{src for src, edges in graph.items() if dst in edges} for dst in graph}
    for focus in (759, 2062):
        d = distances(focus, reverse)
        assert len(d) == len(graph) and max(d.values()) <= 3
    recurrent = set(distances(759, graph))
    assert recurrent == set(matrix) - {387}
    assert recurrent == {k for k,v in pi.items() if v>0}
    assert sum(pi.values()) == 1 and all(v >= 0 for v in pi.values())
    assert all(sum(pi[src]*matrix[src][j] for src in matrix) == 270*pi[dst]
               for j, dst in enumerate(matrix))
    assert all(set(distances(k, graph)) == recurrent for k in recurrent)
    observed_reads = sum(pi[int(f)]*sum(Fraction(b*n,270) for b,t,n in row)
                         for f,row in observed["joint"].items() if int(f))
    penalty = Fraction(12,270)*(pi[759]+pi[2062])
    assert observed_reads == Fraction(23,2)+penalty
    expected = Fraction(get("invariant.log").splitlines()[-1].split()[1])
    assert observed_reads == expected
    print(f"Exact stationary balance verified for 89 starts, reading mean {float(expected):.15f}")


def check_last():
    commit = "7217717e78e2c201d30c2a6637a3e17e9f58814c"
    data = json.loads(read_git(commit, "new/no-selector/data/last.json"))
    automorphisms = [p for p in permutations(range(8))
                     if all(CUBE[i] >> j & 1 == CUBE[p[i]] >> p[j] & 1
                            for i,j in combinations(range(8),2))]
    reconstructed = [tuple(sum(1 << p[i] for i in range(8) if x >> i & 1)
                           for x in range(256)) for p in automorphisms]
    for name, sizes, sources, pairs, budget in [
        ("Root", [9,20,88,126,12], [255], 560,4),
        ("Last", [10,20,120,104,1], [105,150], 520,8),
    ]:
        layers = data[name]["layers"]
        position = {x: i for i,row in enumerate(layers) for x in row}
        graph = {int(x): {tuple(e) for e in row} for x,row in data[name]["graph"].items()}
        roots = set(layers[0])
        assert [len(row) for row in layers] == sizes
        assert set(position) == set(range(1,256))
        assert set(graph) == set(position) - roots
        assert roots == {1 << i for i in range(8)} | set(sources)
        assert sum(map(len, graph.values())) == pairs and max(map(len, graph.values())) == budget
        for x, rules in graph.items():
            assert all(a ^ b == x and cube_pair(a, b) and max(position[a],position[b]) < position[x]
                       for a,b in rules)
            assert all({(g[a], g[b]) for a,b in rules} == graph[g[x]] for g in reconstructed)
        if name == "Last":
            assert layers[-1] == [255]
    print("Nine and ten-source witnesses checked on all 255 grades and 48 cube relabelings")


if __name__ == "__main__":
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("--discovery", choices=["first", "exact"],
                        help="rebuild the signed bank and check a pinned policy upper bound")
    parser.add_argument("--stationary", action="store_true", help="check exact stationary balance")
    parser.add_argument("--last-source", action="store_true", help="check the nine and ten-source witness graphs")
    args = parser.parse_args()
    if args.last_source:
        check_last()
    elif args.stationary:
        check_stationary()
    elif args.discovery:
        check_discovery(DISCOVERY_FIRST if args.discovery == "first" else DISCOVERY_EXACT)
    else:
        check_frame()
        check_cube()
