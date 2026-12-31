"""Exact scratch minimization for the ordered interval machine.

Use the retained-checkpoint convention of Observer 28 §4 (peers/B28).
Optimize the pruned, OR-fused graph of machine.graph in its fixed order.
Pins, destination taps and status have reserved slots. Taps keep their
source gates live through the copy. Duplicate taps need no duplicate source.

Let last[r] be the zero-based last consumer of gate r, or N at readout.
K[j] is the least retained scratch after a feasible cut following j gates.
K[0]=0. A segment [i,j) first needs K[i]+j-i slots, then reverses exactly
its internal gates with last[r]<j. Earlier retained gates stay allocated
even after their final use. Any future reference to a gate before i has a
reserved source in every feasible prefix at i, so smaller K[i] dominates.
Therefore K[j] is the minimum of

    K[i] + #{r in [i,j) with last[r] >= j}

over i<j with K[i]+j-i <= capacity. Recover the plan using predecessors.
At the final tap barrier assign may omit that last local reversal. This
does not affect peak or feasibility, since the whole segment already fits.

A newly available gate r has last[r]>r. Subtract j from every candidate's
score. On advancing the endpoint from j-1 to j, existing scores change
only by -1 on the prefix [0,r] for each r expiring at j-1. New candidate
j starts at K[j]-j. Candidates that no longer fit can never fit again.
Lazy prefix decrements plus point insertion and deletion permit O(N log N)
time and O(N) words per decision. A heap of deadlines would work too.
Here the deadlines are ordered since K[i+1]<=K[i]+1 whenever K[i]<B.
When the earliest remaining candidate stops fitting, remove it. If none
remain there is no route to any longer prefix. A longer feasible segment
can always be truncated. Binary search uses O(N log² N) word operations.

The two oracles run sequentially on the same blank bank. The larger
single-oracle minimum is necessary and sufficient. This optimum makes
no claim about arbitrary reversible pebbling, alternative gate orders or
minimum turns. In particular it forbids recycling previous checkpoints.
"""
from itertools import product
import json
from pathlib import Path
import sys
import machine

ORACLES = ('Join', 'Split')


def lifetime(scheme, op):
    gates, taps = machine.graph(scheme, op)
    last = {a: j for j, (_, *controls, _) in enumerate(gates) for a in controls}
    last.update(dict.fromkeys(taps, len(gates)))
    return [last[t] for t, *_ in gates]


def plan(last, capacity):
    """Return (exclusive cut ends, largest feasible prefix). No cuts on failure."""
    n = len(last)
    base = 1 << n.bit_length()
    inf = (2 * base + 1) * base
    # Packed score times base plus earliest predecessor as deterministic tie-break.
    tree = [inf] * (2 * base)
    delta = [0] * (2 * base)

    def put(i, score):
        p = base + i
        tree[p] = score
        while p > 1:
            p >>= 1
            a = tree[2*p]
            b = tree[2*p+1]
            tree[p] = (a if a < b else b) + delta[p]

    def expire(r):
        # A pending decrement visits only already inserted leaves.
        p = base + r
        tree[p] -= base
        while p > 1:
            if p & 1:
                delta[p-1] -= base
                tree[p-1] -= base
            p >>= 1
            a = tree[2*p]
            b = tree[2*p+1]
            tree[p] = (a if a < b else b) + delta[p]

    end = [[] for _ in range(n+1)]
    for r, t in enumerate(last):
        assert r < t <= n
        end[t].append(r)
    retained = [0]
    pred = [-1]
    first = 0
    put(0, 0)
    for j in range(1, n+1):
        while first < j and retained[first] + j-first > capacity:
            put(first, inf)
            first += 1
        if first == j:
            return [], j-1
        for r in end[j-1]:
            if r >= first:
                expire(r)
        score, i = divmod(tree[1], base)
        k = score+j
        assert first <= i < j and 0 <= k <= capacity
        assert k <= retained[-1]+1
        retained.append(k)
        pred.append(i)
        put(j, score*base+j)
    cuts = []
    j = n
    while j:
        cuts.append(j)
        j = pred[j]
    return cuts[::-1], n


def peak(last, cuts):
    """Reprice a proposed partition using only its gate lifetimes."""
    start = held = high = 0
    for stop in cuts:
        assert start < stop <= len(last)
        high = max(high, held + stop - start)
        held += sum(t >= stop for t in last[start:stop])
        start = stop
    assert start == len(last)
    return high


def optimum(last):
    lo, hi = 0, len(last)
    while hi-lo > 1:
        b = (hi+lo)//2
        if plan(last, b)[0]:
            hi = b
        else:
            lo = b
    cuts, n = plan(last, hi)
    refused, reached = plan(last, hi-1)
    assert not refused and reached < n == len(last) and peak(last, cuts) == hi
    return cuts, hi, reached+1


def selftest():
    # All syntactically possible lifetime vectors through six gates.
    # Enumerate arbitrary cut subsets as an independent feasibility check.
    for n in range(1, 7):
        patterns = [[i+1 for i in range(n-1) if (mask >> i) & 1]+[n]
                    for mask in range(1 << (n-1))]
        for last in product(*(range(i+1, n+1) for i in range(n))):
            assert optimum(last)[1] == min(peak(last, c) for c in patterns)


def optimizer(scheme):
    plans = {}
    info = {}
    for op in ORACLES:
        ends, minimum, at = optimum(lifetime(scheme, op))
        plans[op] = ends
        info[op] = json.dumps(ends, separators=(',', ':'))
        info[op+'_min'] = minimum
        info[op+'_fail_at'] = at
        print(scheme, op, 'scratch', minimum, 'first infeasible prefix at one less',
              at, 'segments', len(ends), flush=True)
    rows = []
    for op in ORACLES:
        row, extra = machine.ledger(scheme, op, *machine.program(scheme, op, plans))
        assert row['scratch'] == max(info[k+'_min'] for k in ORACLES)
        rows.append({**row, **extra, **info})
    return rows


if __name__ == '__main__':
    if not __debug__:
        sys.exit('Assertions are required.')
    selftest()
    dest = Path(sys.argv[1]) if len(sys.argv) > 1 else machine.DATA
    machine.table(dest/'optimal.csv',
                  [row for scheme in machine.SCHEMES for row in optimizer(scheme)])
