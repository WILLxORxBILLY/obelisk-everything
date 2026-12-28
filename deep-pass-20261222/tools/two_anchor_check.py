"""Priorities with two anchors. A law reads items through their comparisons with anchors w1, w2 (it reads only profiles,
premise P1; corrected Dec 28, audit M5-08: this said "decision 4"): each item
has a reading class (B(w1,x), B(w2,x)). Laws here admit positive pairs by their unordered pair of classes (all 2^10).
Run each under reading I from one item per nonzero meaning, N = 16, for 8 rounds, in the session-built round process
(PREMISE-LEDGER.md S1, S4, S5). The register's free monoid permits such a run as single acts in some order, but nothing
in the register forces it (SEQUENTIAL-TRACES.md; corrected Dec 28, audit M4b-22: this said "not the register's
traces"). "Never stops" means "still growing in round 8". Test the criterion: a law stops
after one round exactly when no class produced by an admitted positive pair is a class of an admitted pair (a
product's class is the sum of its parents' classes). Count laws that stop later. Own code, Python 3, exact integers."""
from itertools import combinations_with_replacement
def B(u, v):
    s = 0
    for i in range(2):
        a, b = (u >> 2 * i) & 1, (u >> 2 * i + 1) & 1
        c, d = (v >> 2 * i) & 1, (v >> 2 * i + 1) & 1
        s ^= (a & d) ^ (b & c)
    return s
nz = list(range(1, 16))
ok = True
def check(name, c):
    global ok
    ok &= c; print(('PASS ' if c else 'FAIL ') + name)
for w1, w2, label in ((1, 4, 'anchors silent to each other'), (1, 2, 'anchors positive to each other')):
    cls = lambda x: (B(w1, x), B(w2, x))
    classes = [(a, b) for a in (0, 1) for b in (0, 1)]
    cpairs = list(combinations_with_replacement(classes, 2))
    stats = {'no positive': 0}; crit_ok = True; later = 0; loop_ok = True
    for mask in range(1 << len(cpairs)):
        A = {frozenset(cp) if cp[0] != cp[1] else frozenset([cp[0]]) for i, cp in enumerate(cpairs) if mask >> i & 1}
        admit = lambda u, v: B(u, v) and frozenset({cls(u), cls(v)}) in A
        start_pairs = [(u, v) for u in nz for v in nz if admit(u, v)]
        if not start_pairs: stats['no positive'] += 1; continue
        prev = {x: 0 for x in nz}; cur = {x: 1 for x in nz}; grew = []
        for r in range(8):
            nxt = dict(cur); g = 0
            for u, v in ((u, v) for u in nz for v in nz if admit(u, v)):
                d = cur[u] * cur[v] - prev[u] * prev[v]
                if d: nxt[u ^ v] += d; g += d
            prev, cur = cur, nxt; grew.append(g)
        # arrows: from class p to p + c' for every admitted class pair {p, c'} that has a positive pair at the start
        arrows = {}
        for u, v in start_pairs:
            arrows.setdefault(cls(u), set()).add(tuple(a ^ b for a, b in zip(cls(u), cls(v))))
        produced0 = {cls(u ^ v) for u, v in start_pairs}
        def reaches_loop(starts):
            # is a cycle reachable from the produced classes, following arrows?
            seen = set(); stack = list(starts)
            reach = set()
            while stack:
                x = stack.pop()
                if x in reach: continue
                reach.add(x); stack += list(arrows.get(x, ()))
            # cycle inside reach: some node reaches itself in one or more steps
            for x in reach:
                st = list(arrows.get(x, ())); vis = set()
                while st:
                    y = st.pop()
                    if y == x: return True
                    if y in vis: continue
                    vis.add(y); st += list(arrows.get(y, ()))
            return False
        loops = reaches_loop(produced0)
        loop_ok &= (loops == bool(grew[-1]))
        # (corrected Dec 28, audit L2-39) the one-round criterion is now tested on every law, including the laws that
        # never stop; before, the `continue` below skipped them, so the criterion was tested only on laws that stop.
        admitted_classes = {c for u, v in start_pairs for c in (cls(u), cls(v))}
        produced = {cls(u ^ v) for u, v in start_pairs}
        one_round = not (produced & admitted_classes)
        last = max(i for i, g in enumerate(grew) if g) + 1 if not grew[-1] else None
        crit_ok &= (one_round == (last == 1))
        if grew[-1]:
            stats['never stops'] = stats.get('never stops', 0) + 1; continue
        stats['stops after %d' % last] = stats.get('stops after %d' % last, 0) + 1
        later += (last > 1)
    print('N = 16, %s: %s' % (label, dict(sorted(stats.items()))))
    check(' %s: a law stops after one round exactly when no class it produces is a class it admits (tested on every law, stopping or not)' % label, crit_ok)
    check(' %s: a law never stops exactly when, from the classes it produces, the arrows (class -> class + admitted partner class) reach a loop' % label, loop_ok)
print('ALL PASS' if ok else 'SOME FAIL')
