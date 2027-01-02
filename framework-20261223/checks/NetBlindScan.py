#!/usr/bin/env python3
"""Step 292 (Maldacena session, Jan 2, 2027). Billy: "DO EVERYTHING DO BOTH". An outside attack on the Pusey session's step 462
(SureIsSureScan.py, SureIsSure.lean): "an answer that is a fact is always found so" gives an opposite pair -1 and a name 0.
Run on 462's own lists, questions and held facts (imported from EachWithEachScan.py, read only). Netting: a way and an opposite
way of its kind (their comparing reads -1) are taken out together, until none is left.
A. 462 as it stands (lists not netted): of the 81 rules (m, n from -1 to 1 by quarters), minus never comes only for (-1, 0).
B. With the lists netted first, every minus list of a sure question nets to nothing, so all 81 rules pass: the demand does not
   fix the rule. 462's second demand on netted lists gives n = 0 with m free: no netted list has an opposite pair.
C. Netting is what the vectors do: for every list and question of 462, a minus list nets to nothing exactly when its vector is 0,
   and the count with (1, -1, 0) is the vector's squared length (held facts of 462; a 64-long vector in whole numbers).
D. Netting does not change the count, on every list of 462 with its two rounds, only for (-1, 0) (NetBlind.blind_iff).
E. No rule with m >= 0 and n >= 0 passes 462's demand on any sure case (NetBlind.nonneg_never).
F. Step 288's all of it: [w, s] and [s, w] are one word with opposite signs; not netted they count 2 + 2m, netted nothing.
Prints OK lines; exits 1 on any failure. Deterministic."""
import itertools, os, sys
sys.dont_write_bytecode = True; sys.path.insert(0, os.path.dirname(os.path.abspath(__file__)))
from fractions import Fraction as F
from collections import Counter
import EachWithEachScan as E
import SureIsSureScan as S
fails = 0
def check(c, msg):
    global fails
    if not c: fails += 1; print("FAIL", msg)
def comp(a, b): return E.read(E.mul(E.inv(a), b))
def tally(f): return Counter(comp(a, b) for a in f for b in f)
def net(f):
    kept = []
    for x in f:
        j = next((j for j, y in enumerate(kept) if comp(y, x) == -1), None)
        if j is None: kept.append(x)
        else: kept.pop(j)
    return kept
grid = [F(k, 4) for k in range(-4, 5)]; rules = [(m, n) for m in grid for n in grid]
def cnt(T, m, n): return T[1] + m * T[-1] + n * T[0]
lists = [[E.one]] + [[E.one, u] for u in S.up] + [[E.one, u, v] for u, v in itertools.combinations_with_replacement(S.up, 2)]
sure = [(f, t) for f in lists for t in S.ask if all(E.read(E.mul(E.mul(E.inv(x), t), x)) == 1 for x in f)]
check(len(lists) == 561 and len(sure) == 459, "462's lists")
# A
passA = [r for r in rules if all(cnt(tally(S.done(f, S.neg(t))), *r) == 0 for f, t in sure)]
check(passA == [(-1, 0)], "A")
print(f"OK A: 462 as it stands, lists not netted: of {len(rules)} rules, minus never comes on all {len(sure)} sure cases (of {len(lists)} lists) only for (m, n) = (-1, 0), as 462 says")
# B
empty = all(net(S.done(f, S.neg(t))) == [] for f, t in sure)
passB = [r for r in rules if all(cnt(tally(net(S.done(f, S.neg(t)))), *r) == 0 for f, t in sure)]
check(empty and len(passB) == 81, "B sure demand netted")
whole = set()
for f in lists:
    for t in S.ask:
        a, b, c = tally(net(f)), tally(net(S.done(f, t))), tally(net(S.done(f, S.neg(t))))
        whole.add(tuple(b[k] + c[k] - 4 * a[k] for k in (1, -1, 0)))
passW = [r for r in rules if all(x + r[0] * y + r[1] * z == 0 for x, y, z in whole)]
check([n for m, n in passW] == [0] * 9 and len(passW) == 9, "B whole")
fam = [g for f in lists for t in S.ask for g in (f, S.done(f, t), S.done(f, S.neg(t)))]
noopp = all(tally(net(g))[-1] == 0 for g in fam)
same = all(cnt(tally(net(g)), m, 0) == cnt(tally(g), -1, 0) for g in fam for m in grid)
check(noopp and same, "B netted with n = 0 is (1, -1, 0)")
print(f"OK B: with the lists netted first, every one of the {len(sure)} minus lists of a sure question nets to nothing, so all {len(passB)} rules"
      f" pass 462's demand: it does not fix the rule. 462's second demand (plus and minus together do not hang on what is asked) on netted lists"
      f" ({len(lists) * len(S.ask)} lists and questions): n = 0 and m free, {len(passW)} rules. m is free because no pair of a netted list"
      f" reads -1 (all {len(fam)} lists), and with n = 0 every m gives the count of (1, -1, 0) on the list not netted. So netted, 'an opposite"
      " pair counts -1' is not used: 'a way and its opposite cancel' (the rule of sums on ways, step 446) stands in its place")
# C: vectors
def act(w, v):
    x, z, s = w; o = [0] * 64
    for b in range(64):
        if v[b]: o[b ^ x] += s * (-1 if bin(z & b).count("1") & 1 else 1) * v[b]
    return o
hold = [(k[0], k[1], val) for k, val in E.facts.items()]
psi = [0] * 64
for w in hold: psi = [p + q for p, q in zip(psi, act(w, [1] + [0] * 63))]
nn = sum(x * x for x in psi); check(nn > 0 and all(act(w, psi) == psi for w in hold), "held vector")
def vec(f):
    v = [0] * 64
    for w in f: v = [p + q for p, q in zip(v, act(w, psi))]
    return v
okC = okQ = 0; nC = 0
for f in lists:
    for t in S.ask:
        for g in (S.done(f, t), S.done(f, S.neg(t))):
            v = vec(g); nC += 1
            okC += (net(g) == []) == (not any(v))
            okQ += F(sum(x * x for x in v), nn) == cnt(tally(g), -1, 0) == cnt(tally(net(g)), -1, 0)
check(okC == nC and okQ == nC, "C")
print(f"OK C: on all {nC} rounds of 462's lists and questions, a list nets to nothing exactly when its vector is 0, and the count with (1, -1, 0),"
      " netted or not, is the vector's squared length over the held vector's (462's held facts on six pairs; whole numbers)")
# D
family = [g for f in lists for t in S.ask for g in (S.done(f, t), S.done(f, S.neg(t)))]
passD = [r for r in rules if all(cnt(tally(g), *r) == cnt(tally(net(g)), *r) for g in family)]
check(passD == [(-1, 0)], "D")
print(f"OK D: on all {len(family)} lists of 462's rounds, netting leaves the count unchanged only for (m, n) = (-1, 0) (NetBlind.blind_iff: exactly"
      " (p, -p, 0) for every list). This demand uses no share and no 'never': only that a way with its opposite reads as nothing")
# E
nonneg = [r for r in rules if r[0] >= 0 and r[1] >= 0]
check(all(cnt(tally(S.done(f, S.neg(t))), *r) > 0 for r in nonneg for f, t in sure), "E")
print(f"OK E: none of the {len(nonneg)} rules with m >= 0 and n >= 0 gives minus nothing on any of the {len(sure)} sure cases (NetBlind.nonneg_never):"
      " not netted, 'never' needs a pair that counts below 0")
# F
w, s = E.W(A='X'), E.W(A='Z'); ws, sw = E.mul(w, s), E.mul(s, w)
check(ws[:2] == sw[:2] and ws[2] == -sw[2] and comp(ws, sw) == -1 and net([ws, sw]) == [], "F")
check(all(cnt(tally([ws, sw]), m, n) == 2 + 2 * m for m, n in rules), "F count")
print("OK F: step 288's all of it makes [w, s] and [s, w], one word with opposite signs (w, s = X and Z on A): not netted they count 2 + 2m,"
      " netted nothing. So all of it reads as the start only if an opposite pair counts -1")
print("ALL OK" if fails == 0 else f"{fails} FAILURES"); sys.exit(1 if fails else 0)
