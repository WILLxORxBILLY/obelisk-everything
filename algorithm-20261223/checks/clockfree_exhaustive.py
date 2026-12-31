"""Exhaustive check of the clock-free criterion (my own script; reads nothing from the collection).
Source: 3-studies/exchange-and-witnesses/clock-free/Grid.md, lines 16 to 22: a subset S of the 33 tests identifies
every start of the 33-start orbit exactly when |S u (S+1)| >= 32 (tests cyclic mod 33).
Both sides are monotone in S: a superset of an identifying set identifies (the map row -> outcomes on S stays
injective), and coverage only grows. Two monotone functions on subsets agree on all 2^33 subsets exactly when
(a) every minimal subset meeting the criterion identifies and (b) every subset failing it lies inside a subset
    that fails to identify.
(b) A position v is uncovered iff v and v-1 are both outside S. Failing means two uncovered positions u != v, so S
    lies inside the set omitting exactly {u-1, u, v-1, v}. These 528 sets contain every failing subset (they
    include all the maximal ones, and some that are not maximal); each must fail to identify.
(a) A minimal passing subset contains no three consecutive tests (removing the middle one changes no coverage)
    and has at most one uncovered position. The search below lists every cyclic string with those two properties,
    keeps the minimal passing ones (checked directly), and tests each."""
import itertools
n = 33; M = 3**n - 1; D = M // 2; j0 = (D + 1) // 2
starts = [(j0 * pow(9, k, D)) % D for k in range(n)]
rows = [[(18 * ((pow(3, t, D) * j) % D)) // D for t in range(n)] for j in starts]
def identifies(S): return len({tuple(r[t] for t in S) for r in rows}) == len(rows)
def cover(S): s = set(S); return len(s | {(t + 1) % n for t in s})
crit = lambda S: cover(S) >= 32
# (b) maximal failing subsets
maxfail = set()
for u, v in itertools.combinations(range(n), 2):
    omit = {(u - 1) % n, u, (v - 1) % n, v}
    maxfail.add(tuple(t for t in range(n) if t not in omit))
b_ok = all(not crit(S) for S in maxfail)
b_id = all(not identifies(S) for S in maxfail)
# (a) candidate strings: cyclic, no 111, at most one 00
cands = []
def dfs(bits):
    k = len(bits)
    if k >= 3 and bits[-1] == bits[-2] == bits[-3] == 1: return
    zz = sum(1 for i in range(1, k) if bits[i] == bits[i-1] == 0)
    if zz > 1: return
    if k == n:
        cyc = bits + bits[:2]
        if any(cyc[i] == cyc[i+1] == cyc[i+2] == 1 for i in range(n)): return
        if sum(1 for i in range(n) if cyc[i] == cyc[i+1] == 0) > 1: return
        cands.append(tuple(i for i in range(n) if bits[i])); return
    for b in (0, 1): dfs(bits + [b])
dfs([])
minimal = [S for S in cands if crit(S) and all(not crit(tuple(x for x in S if x != s)) for s in S)]
a_id = all(identifies(S) for S in minimal)
print(f"(b) covering family of failing subsets: {len(maxfail)}, all fail the criterion: {b_ok}, none identifies: {b_id}")
print(f"(a) candidate strings: {len(cands)}; minimal subsets meeting the criterion: {len(minimal)}, all identify: {a_id}")
# Control for the search in (a): on cycles of 7 to 15 tests, the same search finds exactly the minimal subsets with
# coverage >= size - 1 that brute force over all subsets finds.
def minimal_by_search(m):
    out = []
    def go(bits):
        k = len(bits)
        if k >= 3 and bits[-1] == bits[-2] == bits[-3] == 1: return
        if sum(1 for i in range(1, k) if bits[i] == bits[i-1] == 0) > 1: return
        if k == m:
            cyc = bits + bits[:2]
            if any(cyc[i] == cyc[i+1] == cyc[i+2] == 1 for i in range(m)): return
            if sum(1 for i in range(m) if cyc[i] == cyc[i+1] == 0) > 1: return
            out.append(frozenset(i for i in range(m) if bits[i])); return
        for b in (0, 1): go(bits + [b])
    go([])
    cov = lambda S: len(set(S) | {(t + 1) % m for t in S})
    return {S for S in out if cov(S) >= m - 1 and all(cov(S - {x}) < m - 1 for x in S)}
def minimal_by_brute(m):
    cov = lambda S: len(set(S) | {(t + 1) % m for t in S})
    allS = [frozenset(i for i in range(m) if mask >> i & 1) for mask in range(2**m)]
    return {S for S in allS if cov(S) >= m - 1 and all(cov(S - {x}) < m - 1 for x in S)}
ctrl = all(minimal_by_search(m) == minimal_by_brute(m) for m in range(7, 16))
print("control: on cycles of 7 to 15 tests the search finds exactly the brute-force minimal subsets:", ctrl)
print("so identification equals |S u (S+1)| >= 32 on all 2^33 subsets of tests:", "PASS" if (b_ok and b_id and a_id and ctrl) else "FAIL")
