#!/usr/bin/env python3
"""Step 248 (Maldacena session, Jan 1, 2027). Second road for checks/RoundBill.lean, by other means: every thing is built as a
word and counted one by one (the Lean counts by a recursion on meanings); the cost on a round end's cases is found by
elimination (the Lean searches bit masks). H-all: every act of two things that are other is done, both orders. Round end d = the
things of depth at most d. Signs: squares -1, a_i b_i = +, b_i a_i = -. Prints OK lines; exits 1 on any failure."""
import itertools, subprocess, sys, os
fails = 0
def check(c, m):
    global fails
    if not c: fails += 1; print("FAIL", m)
def form(m):
    return lambda u, v: sum(((u >> 2*i & 1) & (v >> (2*i+1) & 1)) ^ ((u >> (2*i+1) & 1) & (v >> 2*i & 1)) for i in range(m)) & 1
def beta(m):
    def b(u, v):
        s = 0
        for i in range(2 * m):
            if u >> i & 1:
                for j in range(2 * m):
                    if v >> j & 1 and (i == j or (i % 2 == 1 and j == i - 1)): s ^= 1
        return s
    return b
def build(m, start, D):
    B, bt = form(m), beta(m); things = [(s, 0, 0, 0) for s in start]; n_last = len(things)   # meaning, sign, acts, depth
    for d in range(1, D + 1):
        lo = len(things) - n_last; new = []
        for i, a in enumerate(things):
            for j, b in enumerate(things):
                if (i >= lo or j >= lo) and B(a[0], b[0]): new.append((a[0] ^ b[0], a[1] ^ b[1] ^ bt(a[0], b[0]), a[2] + b[2] + 1, d))
        things += new; n_last = len(new)
    return things
def upto(th, d): return [t for t in th if t[3] <= d]
# ---------- A. the round bill ----------
bare = build(1, [1, 2], 3)
check([len(upto(bare, d)) for d in range(4)] == [2, 4, 12, 92], "bare counts")
check([[sum(1 for t in upto(bare, d) if t[0] == k) for k in (1, 2, 3)] for d in (1, 2, 3)] == [[1, 1, 2], [5, 5, 2], [21, 21, 50]], "step 58")
linked = build(2, [1, 2, 4, 8, 5], 3)
check([len(upto(linked, d)) for d in range(4)] == [5, 13, 85, 3653], "linked counts")
check([len({t[0] for t in upto(linked, d)}) for d in range(4)] == [5, 9, 14, 15], "linked meanings")
alone = build(2, [1, 2, 4, 8], 3)
check([len({t[0] for t in upto(alone, d)}) for d in range(4)] == [4, 6, 6, 6], "alone meanings")
three = build(3, [1, 2, 4, 8, 16, 32, 5, 20], 3)
check([len(upto(three, d)) for d in range(4)] == [8, 22, 182, 15078], "three pairs counts")
def mrounds(m, start, D):
    B = form(m); M = set(start); N = set(start); out = [len(M)]
    for d in range(D):
        new = {u ^ v for u in N for v in M if B(u, v)}; M |= new; N = new; out.append(len(M))
    return out
check(mrounds(3, [1, 2, 4, 8, 16, 32, 5, 20], 4) == [8, 15, 28, 56, 63], "three pairs meanings")
print("OK A: round bills under H-all. One pair: 2, 4, 12, 92 things (2, 10, 90 acts; step 58's counts). Two pairs and one link:"
      " 5, 13, 85, 3653 things (8, 80, 3648 acts), 5, 9, 14, 15 meanings. Two pairs alone: 6 meanings for ever. Three pairs and two links:"
      " 8, 22, 182, 15078 things, and 63 meanings (all) at round end 4. The round bill is a count of the round end: one number for every reading")
# ---------- B. the register's count on a round end's cases ----------
def affine_on(X, vals, nb):
    # is vals an affine function of the bits of x on the points X? (elimination over F2)
    rows = [[(x >> i) & 1 for i in range(nb)] + [1, v] for x, v in zip(X, vals)]
    r = 0
    for c in range(nb + 1):
        p = next((k for k in range(r, len(rows)) if rows[k][c]), None)
        if p is None: continue
        rows[r], rows[p] = rows[p], rows[r]
        for k in range(len(rows)):
            if k != r and rows[k][c]: rows[k] = [a ^ b for a, b in zip(rows[k], rows[r])]
        r += 1
    return all(any(row[:nb + 1]) or not row[nb + 1] for row in rows)
def cost(X, f, nb):
    X = sorted(X); vals = [f(x) for x in X]
    if affine_on(X, vals, nb): return 0
    forms = [(a, c) for a in range(1 << nb) for c in (0, 1)]
    af = lambda a, c, x: (bin(x & a).count("1") & 1) ^ c
    for (a1, c1), (a2, c2) in itertools.combinations_with_replacement(forms, 2):
        if affine_on(X, [v ^ (af(a1, c1, x) & af(a2, c2, x)) for x, v in zip(X, vals)], nb): return 1
    return 2
B2 = form(2); f220 = lambda x: (B2(x, 1) & B2(x, 2)) ^ (B2(x, 4) & B2(x, 8))
cl = [cost({t[0] for t in upto(linked, d)}, f220, 4) for d in range(4)]
ca = [cost({t[0] for t in upto(alone, d)}, f220, 4) for d in range(4)]
check(cl == [0, 1, 2, 2] and ca == [0, 0, 0, 0], f"cost {cl} {ca}")
print(f"OK B: the register's count of step 220's p1 q1 + p2 q2 on the cases each round end holds: linked start {cl}, pairs alone {ca}."
      " So the count is a reading of the round ends; at round end 2 of the linked start it is 2 while the round bill is 80 acts,"
      " and the reading's own word (x against x turned by a1, b1, a2, b2) has 5 acts")
# ---------- C. the round-end record and the word's own bill ----------
def spread(th):
    cls = {}
    for t in th: cls.setdefault((t[0], t[1], t[3]), set()).add(t[2])
    return {k: sorted(v) for k, v in cls.items() if len(v) > 1}
sb = spread(bare); sl = spread(linked)
check(sb == {(3, 0, 3): [3, 5], (3, 1, 3): [3, 5]}, f"bare spread {sb}")
check(len(sl) == 28 and sorted({tuple(v) for v in sl.values()}) == [(3, 5), (4, 6)], f"linked spread {sl}")
parity = all(len({a % 2 for a in v}) == 1 for th in (bare, linked) for v in spread(th).values())
check(parity, "the record fixes the parity of the acts")
print(f"OK C: one record (meaning, sign, depth), several bills of the thing's own word: bare pair, round end 3: {len(sb)} classes with 3 or 5 acts;"
      f" linked start, round end 3: {len(sl)} of 63 classes with 3 or 5, or 4 or 6 acts. The record fixes only the parity of the acts."
      " The makers' acts fix the rest (one more than theirs together)")
# ---------- D. both signs held ----------
def both(th, d, ms): return all({t[1] for t in upto(th, d) if t[0] == m} == {0, 1} for m in ms)
check(not both(bare, 1, [1]) and both(bare, 2, [1, 2, 3]), "bare both signs")
check(both(linked, 2, [1, 2, 7]) and both(linked, 3, range(1, 16)), "linked both signs")
print("OK D: every meaning is held with both signs: one pair from round end 2; the linked start's chart things 1, 2, 7 from round end 2,"
      " all 15 meanings at round end 3")
# ---------- E. the holonomy from held copies ----------
def alg3():
    def sgn(s, t):
        k = 0
        for i in range(3):
            if t >> i & 1:
                for j in range(i + 1, 3):
                    if s >> j & 1: k ^= 1
        return -1 if k else 1
    def mul(a, b):
        o = [0] * 8
        for s in range(8):
            for t in range(8):
                if a[s] and b[t]: o[s ^ t] += a[s] * b[t] * sgn(s, t)
        return o
    return mul
mul = alg3(); g = lambda i: [1 if k == 1 << i else 0 for k in range(8)]
add = lambda a, b: [p + q for p, q in zip(a, b)]; neg = lambda a: [-p for p in a]
def prod(ws):
    r = [1] + [0] * 7
    for w in ws: r = mul(r, w)
    return r
zm = mul(g(0), mul(g(2), g(0)))
check(zm == neg(g(2)), "[x, [z, x]] = -z")
e0, e1, e2, e2b = add(g(0), g(1)), add(g(1), g(2)), add(g(0), g(2)), add(g(0), zm)
act = lambda ws: [mul(mul(prod(ws), p), prod(ws[::-1])) for p in (g(0), g(1), g(2))]
check(act([e0, e1, e0, e2]) == act([e2, e0, e1, e0]) and prod([e0, e1, e0, e2]) == neg(prod([e2, e0, e1, e0])), "holonomy -1")
check(act([e0, e1, e0, e2b]) == act([e2b, e0, e1, e0]) and prod([e0, e1, e0, e2b]) == prod([e2b, e0, e1, e0]), "holonomy +1")
print("OK E: three parents all other (squares +1, as in the cover): the held thing [x, [z, x]] is -z. Lifting the contact x, z from z"
      " or from that -z gives step 236's two cases: one signed action each, relative sign -1 and +1. The round end holds both")
# ---------- F. the native file ----------
r = subprocess.run([sys.executable, "-I", os.path.join(os.path.dirname(os.path.abspath(__file__)), "RoundBillObl.py"), "--check"], capture_output=True, text=True)
check(r.returncode == 0, "the .obl file is as generated")
print("OK F: checks/obl/79a_one_record_two_bills.obl is exactly what RoundBillObl.py writes from the 92 things")
if fails: print(f"{fails} FAILURES"); sys.exit(1)
print("ALL OK")
