#!/usr/bin/env python3
"""Step 304 (Maldacena session, Jan 2, 2027). Billy: "NO MORE FUCKING QUESTIONS". The Pusey session asked whether the ring sign that
has the most ways (steps 478 and 490: half a turn per square) is step 236's bit. Step 236: a contact on parents g, h is a g + b h, and
round a cycle of contacts its bit (holonomy) is the product of -a b. Steps 478 and 490: links between points, A the table of their
signs (A from x to y is minus A from y to x), and the number of the round is det(1 + A).
A. A contact is a parent times a link: a g + b h = a g (1 + (a b) g h), in the algebra of parents (RingTwist.contact_is_parent_times_link).
   So round a ring of L contacts step 236's bit is (-1)^L times the product of the link signs a b taken round the ring.
B. Rings of 3 to 10: on every even ring det(1 + A) is larger exactly when step 236's bit is -1 (twisted); on every odd ring it does not
   hang on the sign at all.
C. Nets with several faces (two squares, two hexagons, a triangle with a square, a cube): every choice with the greatest number has
   step 236's bit -1 on every even face; the triangle is left free.
D. On even rings step 236's bit is A's own product, so both say -1 on every even ring. Only as the phase of i A does it alternate:
   half a turn round rings of 4, 8, ... and none round rings of 6, 10, ...
Prints OK lines; exits 1 on any failure. Deterministic."""
import itertools, sys
from fractions import Fraction
fails = 0
def check(c, msg):
    global fails
    if not c: fails += 1; print("FAIL", msg)
def det(M):
    n = len(M); M = [[Fraction(x) for x in r] for r in M]; d = Fraction(1)
    for c in range(n):
        p = next((r for r in range(c, n) if M[r][c] != 0), None)
        if p is None: return Fraction(0)
        if p != c: M[c], M[p] = M[p], M[c]; d = -d
        d *= M[c][c]
        for r in range(c + 1, n):
            f = M[r][c] / M[c][c]
            for k in range(c, n): M[r][k] -= f * M[c][k]
    return d
# A: the algebra of parents: products of generators as bit masks with a sign; parents anticommute when other (here all), square to 1
def mul(A, Bv, N):
    out = {}
    for s, ca in A.items():
        for t, cb in Bv.items():
            sg = 0
            for i in range(N):
                if t >> i & 1:
                    for j in range(i + 1, N):
                        if s >> j & 1: sg ^= 1
            k = s ^ t; out[k] = out.get(k, 0) + (-1 if sg else 1) * ca * cb
    return {k: v for k, v in out.items() if v}
def add(*xs):
    out = {}
    for c, x in xs:
        for k, v in x.items(): out[k] = out.get(k, 0) + c * v
    return {k: v for k, v in out.items() if v}
N = 4; okA = True
for i, j in itertools.permutations(range(N), 2):
    g, h = {1 << i: 1}, {1 << j: 1}
    for a, b in itertools.product((1, -1), repeat=2):
        lhs = add((a, g), (b, h)); rhs = add((a, mul(g, add((1, {0: 1}), (a * b, mul(g, h, N))), N)))
        okA &= lhs == rhs
links = [(i, j) for i in range(N) for j in range(i + 1, N)]
def lk(i, j): return {(1 << i) | (1 << j): 1}
comm = lambda x, y: mul(x, y, N) == mul(y, x, N)
okL = all(comm(lk(*p), lk(*q)) == (len(set(p) & set(q)) != 1) for p in links for q in links)
check(okA and okL, "A")
print("OK A: in the algebra of four parents all other, every contact a g + b h equals a g (1 + (a b) g h) for all signs and pairs; and links"
      " g h are other exactly when they share one parent, as in step 478's world of links. So step 236's bit round a ring of L contacts is"
      " (-1)^L times the product of the link signs a b")
# B
def ring_table(L, s):
    A = [[0] * L for _ in range(L)]
    for k in range(L): i, j = k, (k + 1) % L; A[i][j] = s[k]; A[j][i] = -s[k]
    return A
lines = []; okB = True
for L in range(3, 11):
    byh = {}
    for s in itertools.product((1, -1), repeat=L):
        A = ring_table(L, s); D = det([[int(i == j) + A[i][j] for j in range(L)] for i in range(L)])
        prod = 1
        for x in s: prod *= x
        h = (-1) ** L * prod; byh.setdefault(h, set()).add(D)
    okB &= all(len(v) == 1 for v in byh.values())
    tw, un = byh[-1].pop(), byh[1].pop()
    okB &= (tw > un) if L % 2 == 0 else (tw == un)
    lines.append(f"{L}: {tw} twisted, {un} not")
sq_ok = all(det([[int(i == j) + ring_table(4, s)[i][j] for j in range(4)] for i in range(4)]) == 1 + 4 + (s[0] * s[2] - s[1] * s[3]) ** 2
            for s in itertools.product((1, -1), repeat=4))
check(okB and sq_ok, "B")
print("OK B: det(1 + A) round a ring, by step 236's bit: " + "; ".join(lines) + ". Even rings: larger exactly when twisted; odd rings: the"
      " same either way. On the square det(1 + A) = 1 + 4 + Pf^2 for all 16 choices (RingTwist.square_number gives 7 - 2 s1 s2 s3 s4)")
# C
def study(n, edges, faces):
    best = None; arg = []
    for s in itertools.product((1, -1), repeat=len(edges)):
        A = [[0] * n for _ in range(n)]
        for (i, j), x in zip(edges, s): A[i][j] = x; A[j][i] = -x
        D = det([[int(i == j) + A[i][j] for j in range(n)] for i in range(n)])
        if best is None or D > best: best, arg = D, [s]
        elif D == best: arg.append(s)
    def hol(s, face):
        h = (-1) ** len(face)
        for k in range(len(face)):
            i, j = face[k], face[(k + 1) % len(face)]
            if (i, j) in edges: h *= s[edges.index((i, j))]
            else: h *= -s[edges.index((j, i))]
        return h
    return best, len(arg), sorted({tuple(hol(s, f) for f in faces) for s in arg})
nets = {"two squares": (6, [(0, 1), (1, 2), (3, 4), (4, 5), (0, 3), (1, 4), (2, 5)], [[0, 1, 4, 3], [1, 2, 5, 4]]),
        "two hexagons": (10, [(0, 1), (1, 2), (2, 3), (3, 4), (4, 5), (5, 0), (3, 6), (6, 7), (7, 8), (8, 9), (9, 4)], [[0, 1, 2, 3, 4, 5], [3, 6, 7, 8, 9, 4]]),
        "a triangle with a square": (5, [(0, 1), (1, 2), (2, 0), (1, 3), (3, 4), (4, 2)], [[0, 1, 2], [1, 3, 4, 2]]),
        "a cube": (8, [(0, 1), (1, 3), (3, 2), (2, 0), (4, 5), (5, 7), (7, 6), (6, 4), (0, 4), (1, 5), (2, 6), (3, 7)],
                   [[0, 1, 3, 2], [4, 5, 7, 6], [0, 1, 5, 4], [2, 3, 7, 6], [0, 2, 6, 4], [1, 3, 7, 5]])}
res = {k: study(*v) for k, v in nets.items()}
check(res["two squares"][2] == [(-1, -1)] and res["two hexagons"][2] == [(-1, -1)] and res["a cube"][2] == [(-1,) * 6]
      and res["a triangle with a square"][2] == [(-1, -1), (1, -1)], "C")
print("OK C: on nets, every choice with the greatest number has step 236's bit -1 on each even face: " + "; ".join(
      f"{k}: number {v[0]}, {v[1]} best choices, bits on the faces {v[2]}" for k, v in res.items()) + ". The triangle is left free")
# D
plain = {L: (-1) ** L * -1 for L in range(4, 11, 2)}          # A's own product round the ring when step 236's bit is -1
phase = {L: (1 if L % 4 == 0 else -1) * plain[L] for L in plain}   # i^L times that: the phase round the ring of the table i A
check(plain == {4: -1, 6: -1, 8: -1, 10: -1} and phase == {4: -1, 6: 1, 8: -1, 10: 1}, "D")
print("OK D: on even rings step 236's bit is A's own product of signs round the ring, so the best is -1 on every even ring in both. Written"
      " as the phase of i A round the ring, it is -1 on rings of 4 and 8 and +1 on rings of 6 and 10: the alternation of half a turn and none")
print("ALL OK" if fails == 0 else f"{fails} FAILURES"); sys.exit(1 if fails else 0)
