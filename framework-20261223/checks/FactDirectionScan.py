#!/usr/bin/env python3
"""Step 308 (Maldacena session, Jan 2, 2027). Billy: "NO MORE FUCKING QUESTIONS". Step 300 left open what gives a fact a forth and a
back that count in whole numbers (run 109's three directions need it). Let a tie act as a turn: an act with counts u + v w (step 446)
turns what it meets by twice the angle of z = u + v i, that is by z / conj(z). A turn of order k counts crossings mod k.
A. For all whole counts with |u|, |v| <= 20: the turn comes back within 48 steps exactly when u v = 0 or u = +-v, and then within 4
   (FactDirection.back_in_four_iff; the roots of 1 in Q(i) are its fourth roots [Known]).
B. So the register's own acts have finite order: (1, 0) order 1, (0, 1) order 2, (1, 1) order 4; a round of m >= 2 things, counts
   (1, m) (step 450), never comes back (round_never_back).
C. Run 109's least pattern with each fact turning in its own plane: crossings count mod the order. Order 1: the 4 records of the
   pattern itself; order 2: 32 (step 300, the Dyck graph); order 4: 256; order 8: 2048. Never coming back: run 109's net, shells as
   run 109 counts. So whole-number directions come exactly from ties that never come back.
Prints OK lines; exits 1 on any failure. Deterministic."""
import itertools, sys
from collections import deque
fails = 0
def check(c, msg):
    global fails
    if not c: fails += 1; print("FAIL", msg)
def cm(a, b): return (a[0] * b[0] - a[1] * b[1], a[0] * b[1] + a[1] * b[0])
def order(u, v, upto=48):
    """least n with (z / conj z)^n = 1, i.e. z^(2n) = |z|^(2n); None if none up to upto"""
    z = (u, v); nz = u * u + v * v; z2 = cm(z, z); p = (1, 0); q = 1
    for n in range(1, upto + 1):
        p = cm(p, z2); q *= nz
        if p == (q, 0): return n
    return None
okA = True; fin = 0; tot = 0
for u in range(-20, 21):
    for v in range(-20, 21):
        if u == 0 and v == 0: continue
        o = order(u, v); tot += 1
        expect = (u * v == 0 or u == v or u == -v)
        okA &= (o is not None) == expect and (o is None or o <= 4); fin += o is not None
check(okA, "A")
print(f"OK A: of the {tot} acts with whole counts |u|, |v| <= 20, {fin} come back within 48 turns, exactly those with u v = 0 or u = +-v,"
      " and each of them within 4 (FactDirection.back_in_four_iff). All others never came back")
orders = {(1, 0): order(1, 0), (0, 1): order(0, 1), (1, 1): order(1, 1), (1, 2): order(1, 2), (1, 3): order(1, 3), (1, 5): order(1, 5)}
check(orders[(1, 0)] == 1 and orders[(0, 1)] == 2 and orders[(1, 1)] == 4 and all(orders[(1, m)] is None for m in (2, 3, 5)), "B")
print("OK B: orders of the register's own acts: left alone (1, 0): 1; done twice (0, 1): 2; as it always was (1, 1): 4. A round of m things,"
      " counts (1, m) (step 450), for m = 2, 3, 5: never back within 48 (round_never_back: never in four, so never)")
K4 = [(0, 1), (0, 2), (0, 3), (1, 2), (2, 3), (3, 1)]
def cover(nv, E, k, R=None):
    """each fact its own turn of order k (k = 0: never back); a place is a record and each fact's net count, mod k"""
    adj = {v: [] for v in range(nv)}
    for i, (a, b) in enumerate(E): adj[a].append((b, i)); adj[b].append((a, i))
    start = (0, (0,) * len(E)); dist = {start: 0}; q = deque([start])
    while q:
        node = q.popleft()
        if R is not None and dist[node] >= R: continue
        v, h = node
        for w, e in adj[v]:
            hh = list(h); hh[e] = hh[e] + (1 if v == E[e][0] else -1)
            if k: hh[e] %= k
            nx = (w, tuple(hh))
            if nx not in dist: dist[nx] = dist[node] + 1; q.append(nx)
    return dist
# A place is what was crossed, taken together: the record reached and the net count of each fact (run 109's rule). For each record
# the counts that reach it form one class of the rings' counts, so there are 4 x k^3 places for turns of order k.
sizes = {k: len(cover(4, K4, k)) for k in (1, 2, 4)}
big = cover(4, K4, 8, R=30); sizes[8] = len(big)
whole = cover(4, K4, 0, R=8); sh = [sum(1 for d in whole.values() if d == r) for r in range(9)]
check(sizes == {1: 4, 2: 32, 4: 256, 8: 2048} and sh == [1, 3, 6, 12, 24, 35, 48, 69, 86], "C")
print(f"OK C: the least pattern, each fact its own turn: places {sizes} for turns of order 1, 2, 4, 8 (= 4 x k^3: finite, no directions);"
      f" never back: {sh} records at 0 to 8 facts, run 109's net. So run 109's whole numbers come exactly from ties that never come back:"
      " acts with unequal counts, which the register's own acts are not (step 288) and a round of two or more is (step 450)")
print("ALL OK" if fails == 0 else f"{fails} FAILURES"); sys.exit(1 if fails else 0)
