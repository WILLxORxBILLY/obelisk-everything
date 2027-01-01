#!/usr/bin/env python3
"""Step 244 (Maldacena session, Jan 1, 2027). Second road for checks/SignOutcome.lean.
Can the sign of two enacted words with the same signed action be read natively (acts, turns, comparisons, 282's
"same or opposite"), without the cover's two-sector control?
The charge algebra of a chart: generators g_i, g_i g_i = 1, g_i g_j = -g_j g_i if i, j are other (C[i][j] = 1), else they
commute. Elements: integer coefficients on the ordered monomials (masks). The lift of a contact e = {i, j} is g_i + g_j
(the factor 1/sqrt 2 is left out: words compared have equal length). A word W acts on held things by W h W^-1.
Prints OK lines; exits 1 on any failure."""
import itertools, sys
fails = 0
def check(c, m):
    global fails
    if not c: fails += 1; print("FAIL", m)
def alg(n, C):
    N = 1 << n
    def sgn(s, t):  # moving the generators of t (to the right) past those of s
        k = 0
        for i in range(n):
            if t >> i & 1:
                for j in range(i + 1, n):
                    if s >> j & 1 and C[i][j]: k ^= 1
        return -1 if k else 1
    def mul(a, b):
        out = [0] * N
        for s in range(N):
            if a[s]:
                for t in range(N):
                    if b[t]: out[s ^ t] += a[s] * b[t] * sgn(s, t)
        return tuple(out)
    def mono(m, c=1): v = [0] * N; v[m] = c; return tuple(v)
    one = mono(0)
    def lift(i, j): v = [0] * N; v[1 << i] = 1; v[1 << j] = 1; return tuple(v)
    def prod(ws):
        r = one
        for w in ws: r = mul(r, w)
        return r
    def act(ws, h): return mul(mul(prod(ws), h), prod(ws[::-1]))   # W h W-reversed = 2^k W h W^-1
    return N, mul, mono, one, lift, prod, act
def neg(a): return tuple(-x for x in a)
def B(u, v, m):  # the usual form on m pairs
    return sum(((u >> 2*i & 1) & (v >> (2*i+1) & 1)) ^ ((u >> (2*i+1) & 1) & (v >> 2*i & 1)) for i in range(m)) & 1
# ---------- 1. the chart of the linked world ----------
ch = [1, 2, 7, 11]
check(all(B(a, b, 2) == 1 for a, b in itertools.combinations(ch, 2)), "chart pairwise other")
def rank(vs):
    basis = []
    for v in vs:
        for b in basis: v = min(v, v ^ b)
        if v: basis.append(v)
    return len(basis)
check(rank(ch) == 4, "chart independent")
print("OK 1: in the world of two pairs and one link (all 15 things), 1, 2, 7, 11 are independent and all other to each other: a chart of four (step 232)")
# ---------- 2. the smallest collision: same signed action, opposite word ----------
def collisions(n, edges, L):
    N, mul, mono, one, lift, prod, act = alg(n, [[int(i != j) for j in range(n)] for i in range(n)])
    lifts = [lift(i, j) for i, j in edges]; gens = [mono(1 << i) for i in range(n)]
    for length in range(1, L + 1):
        seen = {}
        for w in itertools.product(range(len(edges)), repeat=length):
            ws = [lifts[k] for k in w]; W = prod(ws); key = tuple(act(ws, g) for g in gens)
            if key in seen:
                for W2 in seen[key]:
                    if W2 == neg(W): return length
                seen[key].append(W)
            else: seen[key] = [W]
    return None
res = {}
for n in (3, 4):
    allE = list(itertools.combinations(range(n), 2))
    for k in range(0, len(allE) + 1):
        for edges in itertools.combinations(allE, k):
            disjoint = any(not set(a) & set(b) for a, b in itertools.combinations(edges, 2))
            L = collisions(n, list(edges), 3) if edges else None
            want = None if len(edges) <= 1 else (2 if disjoint else 3)
            check(L == want, f"collision length, {n} marks, edges {edges}: {L} vs {want}")
            res[(n, len(edges), disjoint)] = L
print("OK 2: every set of contacts on a chart of 3 or 4 marks (all 2^3 + 2^6 graphs), words up to 3 calls: two words with the same signed action and opposite sign"
      " exist just when there are 2 contacts or more; the shortest have 2 calls if two contacts are disjoint, else 3; none with 0 or 1 contact."
      " So the smallest is e f against f e, for e = {1, 2}, f = {7, 11}; on three marks, e f e against f e f")
# ---------- 3. native runs are blind ----------
C1 = [[int(i != j) for j in range(4)] for i in range(4)]
N, mul, mono, one, lift, prod, act = alg(4, C1)
e, f = lift(0, 1), lift(2, 3); U, V = [e, f], [f, e]
check(prod(U) == neg(prod(V)), "U = -V")
held = [mono(m, c) for m in range(16) for c in (1, -1)]
check(all(act(U, h) == act(V, h) for h in held), "same signed action on all 32 held things")
# one more act after the turn: every product of two turned held things, and 282's same-or-opposite of the two turn results
pairs_ok = all(mul(act(U, a), act(U, b)) == mul(act(V, a), act(V, b)) for a in held for b in held)
check(pairs_ok, "one more act after the turns")
def same_or_opp(a, b): return "same" if a == b else ("opposite" if a == neg(b) else "other")
check({same_or_opp(act(U, h), act(V, h)) for h in held} == {"same"}, "282's reading says same")
# two rounds: turn by U (or V), make, turn again, compare
deep = all(act(U, mul(act(U, a), b)) == act(V, mul(act(V, a), b)) for a in held[:16] for b in held[:16])
check(deep, "two rounds")
print("OK 3: U = e f and V = f e: V = -U, yet on all 32 held things (signed words of the chart) the turns by U and by V give the same;"
      " so do every act made from two turned things, a second round, and 282's same-or-opposite (always 'same')")
# ---------- 4. all 16 cross patterns: the made things never carry the sign; the parents do ----------
rows = []
for pat in itertools.product((0, 1), repeat=4):  # C[0][2], C[0][3], C[1][2], C[1][3]
    C = [[0] * 4 for _ in range(4)]
    C[0][1] = C[1][0] = C[2][3] = C[3][2] = 1
    for (i, j), v in zip([(0, 2), (0, 3), (1, 2), (1, 3)], pat): C[i][j] = C[j][i] = v
    N, mul, mono, one, lift, prod, act = alg(4, C)
    e, f = lift(0, 1), lift(2, 3); ef, fe = mul(e, f), mul(f, e)
    rel = "commute" if ef == fe else ("anticommute" if ef == neg(fe) else "no scalar relation")
    me, mf = mono(0b0011), mono(0b1100)
    made = "same" if mul(me, mf) == mul(mf, me) else "opposite"
    check(made == ("same" if sum(pat) % 2 == 0 else "opposite"), "made things follow the cross sum")
    if rel != "no scalar relation":
        check(made == "same", "exclusive: a sign of the lifts and a minus of the made things never together")
        g0, g2 = mono(1), mono(4)
        par = "opposite" if mul(g0, g2) == neg(mul(g2, g0)) else "same"
        check((par == "opposite") == (rel == "anticommute"), "the cross parents' same-or-opposite is the sign")
    check((rel != "no scalar relation") == (len(set(pat)) == 1), "a relation just for a constant cross block")
    rows.append(rel)
print(f"OK 4: all 16 cross patterns of two disjoint contacts: the lifts commute ({rows.count('commute')}), anticommute ({rows.count('anticommute')}) or have no scalar relation"
      f" ({rows.count('no scalar relation')}). Whenever there is a sign, the made things are silent, so their two orders give the same word: the native minus of the made"
      " things is never this sign. The cross parents carry it: [x1, x3] against [x3, x1] is 'opposite' just when the lifts anticommute")
# ---------- 5. the literal action is what is missing ----------
N, mul, mono, one, lift, prod, act = alg(4, C1)
e, f = lift(0, 1), lift(2, 3); PU, PV = prod([e, f]), prod([f, e])
lits = [mul(PU, h) for h in held]
check(all(sum(1 for c in l if c) == 4 for l in lits), "U h is four words")
check(all(mul(PV, h) == neg(mul(PU, h)) for h in held), "V h = - U h")
plus = [tuple(a + b for a, b in zip(mul(PU, h), mul(PV, h))) for h in held]; minus = [tuple(a - b for a, b in zip(mul(PU, h), mul(PV, h))) for h in held]
check(all(not any(p) for p in plus) and all(any(m) for m in minus), "sector 1 survives")
plus2 = [tuple(2 * a for a in mul(PU, h)) for h in held]
check(all(any(p) for p in plus2), "with V = U, sector 0 survives")
print("OK 5: the literal action U h (not the turn U h U^-1) is a sum of four words for every held h, so it is never a held thing; and V h = -U h."
      " The two-sector control's two outputs are (U + V) h / 2 and (U - V) h / 2: exactly 282's same-or-opposite applied to U h and V h"
      " (here sector 1 survives; for V = U sector 0)")
# ---------- 6. the native file's reads, recomputed ----------
import os, re
obl = open(os.path.join(os.path.dirname(os.path.abspath(__file__)), "obl", "77a_sign_not_an_outcome.obl")).read()
want = {m.group(1): [int(x) for x in m.group(2).split(",")] for m in re.finditer(r"^read (\w+) = \[([0-9, ]+)\]", obl, re.M)}
got = {k: [] for k in want}
for Cw in ([[int(i != j) for j in range(4)] for i in range(4)], [[int((i, j) in [(0, 1), (1, 0), (2, 3), (3, 2)]) for j in range(4)] for i in range(4)]):
    N, mul, mono, one, lift, prod, act = alg(4, Cw)
    e, f = lift(0, 1), lift(2, 3); me, mf = mono(0b0011), mono(0b1100)
    held = [mono(m, c) for m in range(16) for c in (1, -1)]
    for sw in (0, 1):
        U, V = [e, f], ([f, e] if sw else [e, f])
        got["s_minus"].append(int(prod(V) == neg(prod(U))))
        got["turns_same"].append(int(all(act(U, h) == act(V, h) for h in held)))
        got["made_same"].append(int(mul(me, mf) == (mul(mf, me) if sw else mul(me, mf))))
        got["parents_opposite"].append(int(mul(mono(1), mono(4)) == neg(mul(mono(4), mono(1)))))
        got["swapped"].append(sw)
check(got == want, f"the .obl reads {want} against the algebra {got}")
print("OK 6: the five reads of checks/obl/77a_sign_not_an_outcome.obl, recomputed from the algebra in both worlds and both records, are as written")
if fails: print(f"{fails} FAILURES"); sys.exit(1)
print("ALL OK")
