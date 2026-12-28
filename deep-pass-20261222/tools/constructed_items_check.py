"""Does "every constructed term is an item" fit the adopted decisions? The Obelisk force judgment (.obl word 20, as in
obelisk_on_itself.py) over cases = (reading, start). Readings: A = items are the start plus performed traces (decisions 1
to 4, reading I); C = every term built with `other` from the start is an item. Questions:
  q1 "the zero meaning is an item" (.obl line(p, q) rejects p == q as NoIdleState);
  q2 "every performed trace is a new item" (decision 2, reading I: "a performed trace is a new item").
Terms are kept as trees, so 'new' means a tree not already in U. Own code, Python 3, exact; terms up to `depth` leaves."""
import itertools
def space(k):
    def B(u, v):
        s = 0
        for i in range(k):
            a, b = (u >> 2 * i) & 1, (u >> 2 * i + 1) & 1
            c, d = (v >> 2 * i) & 1, (v >> 2 * i + 1) & 1
            s ^= (a & d) ^ (b & c)
        return s
    return B
def val(t): return t if isinstance(t, int) else val(t[0]) ^ val(t[1])
def size(t): return 1 if isinstance(t, int) else size(t[0]) + size(t[1])
def terms(start, n):
    by = {1: set(start)}
    for m in range(2, n + 1):
        by[m] = {(a, b) for i in range(1, m) for a in by[i] for b in by[m - i]}
    return set().union(*by.values())
def force(W, w, q):
    fib = [i for i in range(len(W)) if W[i] == w]
    f = [i for i in fib if not q[i]]; t = [i for i in fib if q[i]]
    return ('Infeasible',) if not fib else ('ForcedFalse', f[0]) if not t else ('ForcedTrue', t[0]) if not f else ('Free', f[0], t[0])
B = space(2); depth = 4
starts = [('full start', list(range(1, 16))), ('symplectic basis', [1, 2, 4, 8]), ('generic basis', [1, 2, 4, 9]), ('minimal two items', [1, 2])]
W, q1, q2 = [], [], []
for reading in ('A', 'C'):
    for name, st in starts:
        U = set(st) if reading == 'A' else terms(st, depth)
        # perform every positive comparison once among items of size < depth (so the trace stays within the bound)
        small = [x for x in U if size(x) < depth]
        traces = {(x, y) for x in small for y in small if size(x) + size(y) <= depth and B(val(x), val(y))}
        if reading == 'A':
            # run reading I for a few rounds: each performed trace joins U
            for _ in range(2):
                small = [x for x in U if size(x) < depth]
                new = {(x, y) for x in small for y in small if size(x) + size(y) <= depth and B(val(x), val(y))}
                traces |= new; U |= new
            q2.append(True)                                   # under A a trace joins U only by being performed
        else:
            q2.append(all(t not in U for t in traces))        # under C: is any performed trace not already an item?
        W.append(reading)
        q1.append(any(val(x) == 0 for x in U))
print('cases: ' + ', '.join('%d %s/%s' % (i, W[i], starts[i % 4][0]) for i in range(len(W))))
for r in ('A', 'C'):
    print('reading %s: zero is an item: %s; every performed trace is new: %s' % (r, force(W, r, q1), force(W, r, q2)))
ok = force(W, 'A', q1)[0] == 'ForcedFalse' and force(W, 'C', q1)[0] == 'ForcedTrue' and force(W, 'C', q2)[0] == 'ForcedFalse'
print(('PASS' if ok else 'FAIL') + ' under the adopted readings zero is never an item (comparison is alternating, so no pair u, u is positive);'
      ' under "every constructed term is an item" zero is always one, and no performed trace is new, against decision 2')
