"""Does "every constructed term is an item" fit Billy's decisions? The Obelisk force judgment (.obl word 20, as in
obelisk_on_itself.py) over cases = (reading, start). Readings: A = items are the start plus performed traces (decisions 1,
2 and 4, premise P2, in the session-built round process of PREMISE-LEDGER.md S0 to S5; corrected Dec 28, audit L2-02);
C = every term built with `other` from the start is an item. Questions:
  q1 "the zero meaning is an item";
  q2 "every performed trace is a new item" (decision 2, reading I: "a performed trace is a new item").
Terms are kept as trees, so 'new' means a tree not already in U when the pair is performed. Own code, Python 3, exact;
terms up to `depth` leaves.
(Corrected Dec 28, audit L2-21: q2 under reading A was a hard-coded True. It is now computed the same way for both
readings: each pair is performed once, and the script checks that its trace is not already in U at that moment. Under A
this holds by construction, because a trace is the tree of its pair and U grows only by performed pairs; so the A value is
a consistency check of the bookkeeping, not evidence. Under C the value also follows from construction: the term set is
built to the same depth bound as the traces. The PASS line tests only the q1 values and the C value of q2.)
(Corrected Dec 28, audit L2-22: the docstring used to tie q1 to .obl's `line(p, q)`, which refuses a line with equal
ends. Whether that bears on zero being an item is a session reading, so the tie is dropped here.)"""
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
        # perform every positive comparison once among items of size < depth (so the trace stays within the bound),
        # in rounds; at each performance record whether its trace is already in U
        done = set(); fresh = []
        for _ in range(3):
            small = [x for x in U if size(x) < depth]
            todo = [(x, y) for x in small for y in small
                    if (x, y) not in done and size(x) + size(y) <= depth and B(val(x), val(y))]
            for t in todo:
                done.add(t); fresh.append(t not in U)
            if reading == 'A':
                U |= set(todo)                                # reading I: each performed trace joins U as a new item
        q2.append(bool(fresh) and all(fresh))
        W.append(reading)
        q1.append(any(val(x) == 0 for x in U))
print('cases: ' + ', '.join('%d %s/%s' % (i, W[i], starts[i % 4][0]) for i in range(len(W))))
for r in ('A', 'C'):
    print('reading %s: zero is an item: %s; every performed trace is new: %s' % (r, force(W, r, q1), force(W, r, q2)))
ok = force(W, 'A', q1)[0] == 'ForcedFalse' and force(W, 'C', q1)[0] == 'ForcedTrue' and force(W, 'C', q2)[0] == 'ForcedFalse'
print(('PASS' if ok else 'FAIL') + ' under reading A zero is never an item (comparison is alternating, so no pair u, u is positive);'
      ' under "every constructed term is an item" zero is always one, and no performed trace is new, against decision 2'
      ' (q2 holds by construction under both readings; see the docstring)')
