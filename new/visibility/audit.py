"""Check the proposed F22 partition against explicit deterministic machines.

Run with Python 3.10+ as python -B audit.py. The only output file is
evidence/audit.json beside this script. No compiler, proof or graph library is used.
"""
from collections import Counter
from itertools import combinations, product
import json
from pathlib import Path


def canonical(keys):
    """Class numbers in order of first appearance, independently of key type."""
    labels = {}
    return tuple(labels.setdefault(k, len(labels)) for k in keys)


def refine(states, rows, menu):
    """Construct all successor columns before doing any partition tests."""
    index = {s: i for i, s in enumerate(states)}
    actions = [(i, mode) for i, modes in enumerate(menu) for mode in modes]
    graph = []
    for s in states:
        successors = []
        for i, mode in actions:
            if s & (1 << i):
                dst = s ^ rows[i]
            elif mode == 'F':
                dst = 0
            else:
                dst = s
            successors.append(index[dst])
        graph.append(successors)
    probe = 1 << len(menu)
    now = [int(bool(x & probe)) for x in states]
    labels = canonical(now)
    counts = [len(set(labels))]
    while True:
        # At depth d+1 every nonempty word is a letter and a depth <= d tail.
        nxt = canonical((now[i], *(labels[j] for j in successors))
                        for i, successors in enumerate(graph))
        if nxt == labels:
            return labels, counts
        size = len(set(nxt))
        if size <= counts[-1]:
            raise AssertionError('Expected a strict split before stabilization')
        counts.append(size)
        labels = nxt


def reachable(rows, starts):
    """Undirected reachability on actors and the probe."""
    reached = set(starts)
    todo = list(starts)
    while todo:
        v = todo.pop()
        for u in range(len(rows)):
            if rows[v] & (1 << u) and u not in reached:
                reached.add(u)
                todo.append(u)
    return reached


def audit(states, rows, menu):
    actual, counts = refine(states, rows, menu)
    n = len(menu)
    lit = reachable(rows, [n]) - {n}
    forced = [i for i, modes in enumerate(menu) if 'F' in modes]
    marked = lit | (reachable(rows, forced) - {n})
    live_mask = (1 << n) | sum(1 << i for i in lit)
    seen_mask = (1 << n) | sum(1 << i for i in marked)
    keys = [s & seen_mask if s & live_mask else None for s in states]
    predicted = canonical(keys)
    if actual != predicted:
        i, j = next((i, j) for i, j in combinations(range(len(states)), 2)
                    if (actual[i] == actual[j]) != (predicted[i] == predicted[j]))
        raise AssertionError(dict(rows=rows, menu=menu, states=[states[i], states[j]],
                                  refinement=[actual[i], actual[j]], keys=[keys[i], keys[j]]))
    return lit, marked, counts, keys.count(None)


def all_tables(n):
    pairs = list(combinations(range(n + 1), 2))
    for pattern in range(1 << len(pairs)):
        rows = [0] * (n + 1)
        for k, (i, j) in enumerate(pairs):
            if (pattern >> k) & 1:
                rows[i] |= 1 << j
                rows[j] |= 1 << i
        yield rows


def exhaustive(n):
    states = tuple(range(1 << (n + 1)))
    menus = tuple(product(('T', 'F', 'TF'), repeat=n))
    classes, depth, tables = Counter(), Counter(), 0
    for rows in all_tables(n):
        tables += 1
        for menu in menus:
            lit, marked, counts, dead = audit(states, rows, menu)
            # Independent arithmetic check, only for full signature carriers.
            expected = 1 + ((1 << (len(lit) + 1)) - 1) * (1 << (len(marked) - len(lit)))
            if counts[-1] != expected or dead != 1 << (n - len(lit)):
                raise AssertionError((n, rows, menu, counts, expected, dead))
            classes[counts[-1]] += 1
            depth[len(counts) - 1] += 1
    systems = sum(classes.values())
    if systems != 3 ** n * 2 ** (n * (n + 1) // 2):
        raise AssertionError('Incomplete enumeration')
    return dict(actors=n, pairing_tables=tables, menus_per_table=len(menus),
                signatures_per_system=len(states), systems=systems,
                state_instances=systems * len(states),
                class_count_histogram=dict(sorted(classes.items())),
                last_split_depth_histogram=dict(sorted(depth.items())))


def three_planes():
    # Actor bits are B(a,x),...,B(f,x). The probe equals a, so bit 6
    # duplicates bit 0. These are 64 actual profiles, not 128 free signatures.
    rows = [0] * 7
    for u, v in [(0, 1), (2, 3), (4, 5), (6, 1)]:
        rows[u] |= 1 << v
        rows[v] |= 1 << u
    states = tuple(s | ((s & 1) << 6) for s in range(64))
    examples = []
    actors = 'abcdef'
    for extras, expected in [('', 4), ('c', 13), ('ce', 49)]:
        menu = tuple('TF' if name in extras else 'T' for name in actors)
        lit, marked, counts, dead = audit(states, rows, menu)
        if counts[-1] != expected:
            raise AssertionError((extras, counts))
        examples.append(dict(turns=list(actors), produce=list(extras),
                             lit=[actors[i] for i in sorted(lit)],
                             marked=[actors[i] for i in sorted(marked)],
                             nonlive_states=dead, classes=counts[-1],
                             classes_by_depth=counts))
    return dict(planes=['ab', 'cd', 'ef'], probe='a', signatures=len(states), examples=examples)


def main():
    runs = []
    for n in range(1, 5):
        row = exhaustive(n)
        runs.append(row)
        print(f"n={n}  systems={row['systems']}  signatures={row['state_instances']}  PASS",
              flush=True)
    report = dict(status='PASS', mismatches=0,
                  scope='All binary symmetric zero-diagonal forms on n named actors and a separate probe, all T/F/TF menus, all initial signatures. The three-plane examples constrain the probe separately.',
                  method='Canonical partition comparison at the first stable refinement. Depth 0 uses only the present probe bit.',
                  exhaustive=runs, systems=sum(row['systems'] for row in runs),
                  state_instances=sum(row['state_instances'] for row in runs),
                  three_planes=three_planes())
    output = Path(__file__).resolve().parent / 'evidence' / 'audit.json'
    output.parent.mkdir(exist_ok=True)
    output.write_text(json.dumps(report, indent=2) + '\n')
    print('PASS', report['systems'], 'systems plus three planes',
          [row['classes'] for row in report['three_planes']['examples']])


if __name__ == '__main__':
    main()
