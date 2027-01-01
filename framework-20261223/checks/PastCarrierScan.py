#!/usr/bin/env python3
"""Step 252 (Maldacena session, Jan 1, 2027). Second road for checks/PastCarrier.lean, coded apart from it (dense algebra).
Is a thing's past, which holds one twin [A, B] without [B, A], the carrier for the literal action? The linked world: 4-bit
meanings, start 1, 2, 4, 8 and the link 5; under H-all every word whose acts join things that are other is held. Held words are
signed monomials (squares -1 for a1, b1, a2, b2; a_i b_i = +, b_i a_i = -). Prints OK lines; exits 1 on any failure."""
import itertools, os, re, sys
fails = 0
def check(c, m):
    global fails
    if not c: fails += 1; print("FAIL", m)
def B(u, v): return sum(((u >> 2*i & 1) & (v >> (2*i+1) & 1)) ^ ((u >> (2*i+1) & 1) & (v >> 2*i & 1)) for i in range(2)) & 1
def beta(u, v):
    s = 0
    for i in range(4):
        for j in range(4):
            if u >> i & 1 and v >> j & 1 and (i == j or (i % 2 == 1 and j == i - 1)): s ^= 1
    return s
def mul(a, b):
    o = [0] * 16
    for s in range(16):
        for t in range(16):
            if a[s] and b[t]: o[s ^ t] += a[s] * b[t] * (-1 if beta(s, t) else 1)
    return o
def g(m): return [1 if k == m else 0 for k in range(16)]
def lift(a, b): return [1 if k in (a, b) else 0 for k in range(16)]
neg = lambda a: [-x for x in a]
# ---------- A. twins are always opposite ----------
check(all((mul(g(u), g(v)) == neg(mul(g(v), g(u)))) == bool(B(u, v)) for u in range(1, 16) for v in range(1, 16) if u != v), "twins")
print("OK A: for all 210 ordered pairs of meanings, the two products are opposite just when the two are other. So whenever a past"
      " holds an order ([A, B] without [B, A]), the twins it picks from are opposite: the pick's same-or-opposite is always 'opposite'")
# ---------- B. every pair of disjoint contacts ----------
def rank(vs):
    bs = []
    for v in vs:
        for x in bs: v = min(v, v ^ x)
        if v: bs.append(v)
    return len(bs)
def literal(a, b, c, d):
    u, v = mul(lift(a, b), lift(c, d)), mul(lift(c, d), lift(a, b))
    return "commute" if u == v else ("anticommute" if u == neg(v) else "none")
allr, locr, n = {}, {}, 0
for a, b in itertools.combinations(range(1, 16), 2):
    if not B(a, b): continue
    for c, d in itertools.combinations(range(1, 16), 2):
        if not B(c, d) or len({a, b, c, d}) < 4 or rank([a, b, c, d]) < 4: continue
        n += 1; me, mf = a ^ b, c ^ d; lit = literal(a, b, c, d)
        reads = {("opposite" if B(me ^ t, mf ^ u) else "none") for t in range(1, 16) if B(me, t) for u in range(1, 16) if B(mf, u)}
        local = {("opposite" if B(me ^ t, mf ^ u) else "none") for t in (a, b) for u in (c, d)}
        allr.setdefault(lit, set()).add(tuple(sorted(reads))); locr.setdefault(lit, set()).add(tuple(sorted(local)))
check(n == 1800 and all(v == {("none", "opposite")} for v in allr.values()), f"all pasts {allr}")
check(locr["commute"] == {("none",)} and locr["anticommute"] == {("opposite",)} and locr["none"] == {("none", "opposite")}, f"local pasts {locr}")
print(f"OK B: all {n} ordered pairs of disjoint independent contacts in the linked world (commuting, anticommuting, no relation):"
      " over pasts that join the two makings with one more act on each side, every class gets both readings, 'opposite' and none."
      " So the pick says nothing of the literal relation. Joined only through the contacts' own parents, the pick is 'opposite' for every"
      " anticommuting pair and absent for every commuting one: the value, as step 244's cross parents read it. For pairs with no relation"
      " the local pasts give both readings")
# ---------- C. the pasts of the Lean file ----------
START = {1, 2, 4, 8, 5}
def word(w):
    """returns (meaning, value vector) of a word, checking that every act joins things that are other"""
    if isinstance(w, int): check(w in START, "leaf in start"); return w, g(w)
    (ma, va), (mb, vb) = word(w[0]), word(w[1])
    check(B(ma, mb) == 1, f"act {w}"); return ma ^ mb, mul(va, vb)
me, w7 = (1, 2), (2, 5); w11 = (w7, (4, 8)); mf = (w7, w11); mf2 = (4, 8)
PU, PV = ((me, 1), (mf, w7)), ((mf, w7), (me, 1)); QU, QV = ((me, 5), (mf2, 4)), ((mf2, 4), (me, 5))
(mpu, vpu), (mpv, vpv), (mqu, vqu), (mqv, vqv) = map(word, (PU, PV, QU, QV))
check(word(w7)[0] == 7 and word(w11)[0] == 11, "7 and 11 held")
check(mpu == mpv and vpu == neg(vpv) and mqu == mqv and vqu == neg(vqv), "pasts opposite")
check(literal(1, 2, 7, 11) == "anticommute" and literal(1, 2, 4, 8) == "commute", "literal")
check(B(word((me, 1))[0], word((mf, 4))[0]) == 0, "the other past can not be made")
print("OK C: [[[1, 2], 1], [[7, 11], 7]] and its swap, [[[1, 2], 5], [[4, 8], 4]] and its swap: every act joins things that are other,"
      " and each swap is the opposite word; the first pair's lifts anticommute, the second's commute. [[1, 2], 1] and [[7, 11], 4] are silent")
# ---------- D. braid words ----------
def mul3(a, b):
    o = [0] * 8
    for s in range(8):
        for t in range(8):
            if a[s] and b[t]:
                k = sum(1 for i in range(3) for j in range(i + 1, 3) if t >> i & 1 and s >> j & 1)
                o[s ^ t] += a[s] * b[t] * (-1 if k % 2 else 1)
    return o
def p3(ws):
    r = [1] + [0] * 7
    for w in ws: r = mul3(r, w)
    return r
e3, f3 = [0, 1, 1, 0, 0, 0, 0, 0], [0, 0, 1, 0, 1, 0, 0, 0]
gs = [[1 if k == 1 << i else 0 for k in range(8)] for i in range(3)]
act = lambda ws: [mul3(mul3(p3(ws), q), p3(ws[::-1])) for q in gs]
check(act([e3, f3, e3]) == act([f3, e3, f3]) and p3([e3, f3, e3]) == [-x for x in p3([f3, e3, f3])], "braid")
check((3 ^ 6 ^ 3) != (6 ^ 3 ^ 6), "made meanings differ")
print("OK D: three parents all other: e f e and f e f have one signed action and opposite words; their calls are not one multiset and"
      " their made things' products differ in meaning (6 against 3), so no pick and no same-or-opposite meets this sign")
# ---------- E. the native file ----------
obl = open(os.path.join(os.path.dirname(os.path.abspath(__file__)), "obl", "81a_past_is_the_record.obl")).read()
want = {m.group(1): [int(x) for x in m.group(2).split(",")] for m in re.finditer(r"^read (\w+) = \[([0-9, ]+)\]", obl, re.M)}
got = {"s_minus": [], "swapped": [], "pick_opposite": [], "local_opposite": []}
for (a, b, c, d), pasts in (((1, 2, 7, 11), (vpu, vpv)), ((1, 2, 4, 8), (vqu, vqv))):
    for sw in (0, 1):
        got["s_minus"].append(int(sw and literal(a, b, c, d) == "anticommute"))
        got["swapped"].append(sw)
        got["pick_opposite"].append(int(sw and pasts[1] == neg(pasts[0])))
        got["local_opposite"].append(int(sw and all(B(a ^ b ^ t, c ^ d ^ u) for t in (a, b) for u in (c, d))))
check(got == want, f"obl reads {want} against {got}")
print("OK E: the four reads of checks/obl/81a_past_is_the_record.obl, recomputed from the words and the algebra, are as written")
if fails: print(f"{fails} FAILURES"); sys.exit(1)
print("ALL OK")
