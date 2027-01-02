#!/usr/bin/env python3
"""Finite checks on what a turn done twice leaves (Pusey session, third pass, Dec 26, 2026). Plain Python; every fact is asserted.
A signed word is (v, s): the Hermitian word P(v) with sign (-1)^s; v = x | z<<n."""
import itertools
from collections import Counter
pc = lambda x: bin(x).count('1')
def cell(n):
    X = lambda v: v & (2**n - 1); Z = lambda v: v >> n
    B = lambda v, w: (pc(X(v) & Z(w)) + pc(Z(v) & X(w))) % 2
    def turn(a, x):                      # conjugation by (1 + iA)/sqrt2 : x -> iAx when other, else x
        (v, s), (w, t) = a, x
        if not B(v, w): return x
        p = (1 + pc(X(v) & Z(v)) + pc(X(w) & Z(w)) + 2*pc(Z(v) & X(w)) - pc(X(v ^ w) & Z(v ^ w))) % 4
        assert p in (0, 2); return (v ^ w, (s + t + p//2) % 2)
    return list(range(1, 4**n)), B, turn
V, B, turn = cell(2); W = [(v, s) for v in V for s in (0, 1)]; neg = lambda w: (w[0], 1 - w[1])
def rep(a, x, k):
    for _ in range(k): x = turn(a, x)
    return x
assert all(rep(a, x, 2) == (neg(x) if B(a[0], x[0]) else x) and rep(a, x, 4) == x for a in W for x in W)
print('twice = the order sign, four times = nothing, on all 900 pairs of signed two-cell words')
run = [rep((1, 0), (4, 0), k) for k in range(8)]
assert [w[1] for w in run] in ([0, 0, 1, 1]*2, [0, 1, 1, 0]*2) and len(set(run)) == 4 and len({w[0] for w in run}) == 2
print('one repeated turn: sign reads', [w[1] for w in run], '; firings told apart mod 4 on words, mod 2 on labels')
back = lambda a, x: rep(a, x, 3)
assert all(turn(a, turn(b, back(a, x))) == turn(turn(a, b), x) for a in W for b in W for x in W)
assert all(turn(a, turn(b, turn(a, x))) == turn(b, turn(a, turn(b, x))) for a in W for b in W if B(a[0], b[0]) for x in W)
print('crossing law with signed names: exact; braid law for other pairs: exact')
V1, B1, t1 = cell(1); good = 0
for e in itertools.product((0, 1), repeat=3):
    o = dict(zip(V1, e)); T = lambda a, x: t1((a, o[a]), x); inv = lambda a, x: T(a, T(a, T(a, x)))
    good += all(T(a, T(b, inv(a, (x, 0)))) == T(a ^ b if B1(a, b) else b, (x, 0)) for a in V1 for b in V1 for x in V1)
assert good == 0
print('crossing law with names that are labels only: exact for', good, 'of the 8 ways to orient the three one-cell actors')
assert all(turn(a, x) == neg(turn(x, a)) for a in W for x in W if B(a[0], x[0]))
print('"a acts on x" and "x acts on a" give the same label and opposite signs, for every other pair')
# every positive comparison fires, both ways round, no priority; multiplicities kept
for start in ([(1, 0), (4, 0)], [(1, 0), (4, 0), (2, 0), (8, 1), (6, 0)]):
    N = Counter(start); net0 = None
    for r in range(3):
        new = Counter()
        for a, m in N.items():
            for x, k in N.items():
                if B(a[0], x[0]): new[turn(a, x)] += m*k
        assert all(new[(v, 0)] == new[(v, 1)] for v in V); N += new
    lab = Counter(); [lab.update({w[0]: m}) for w, m in N.items()]
    net = {v: N[(v, 0)] - N[(v, 1)] for v in V if N[(v, 0)] != N[(v, 1)]}
    assert net == {v: 1 - 2*s for v, s in start}
    print(f'start of {len(start)}: after 3 rounds {sum(lab.values())} items on {len(lab)} labels; net signed count is still only the start')
# number of possible order-traces = 2^(connected pieces of the admitted actors)
T = lambda a, x: x ^ a if B(x, a) else x
E = [1 << i for i in range(4)]; pairs = list(itertools.combinations(range(4), 2)); keep = []
for bits in itertools.product((0, 1), repeat=6):
    M = [p for p, b in zip(pairs, bits) if b]
    w = lambda x, y: sum((x >> i & 1)*(y >> j & 1) + (x >> j & 1)*(y >> i | 1) for i, j in M) % 2
    keep.append(sum(1 << i for i, a in enumerate(V) if all(w(T(a, x), T(a, y)) == w(x, y) for x, y in itertools.combinations(E, 2))))
def rank(S):
    b = []
    for s in S:
        for x in b: s = min(s, s ^ x)
        if s: b.append(s)
    return len(b)
def pieces(S):
    S = set(S); c = 0
    while S:
        c += 1; st = [S.pop()]
        while st: a = st.pop(); nb = {b for b in S if B(a, b)}; S -= nb; st += nb
    return c
tot = Counter()
for m in range(1, 2**15):
    S = [V[i] for i in range(15) if m >> i & 1]
    if rank(S) < 4 or any(all(not B(a, b) for b in S) for a in S): continue
    p = pieces(S); assert sum((m & k) == m for k in keep) == 2**p; tot[p] += 1
print('possible order-traces = 2^pieces on all', sum(tot.values()), 'spanning two-cell menus; menus by number of pieces:', dict(tot))
print('ALL PASS')
