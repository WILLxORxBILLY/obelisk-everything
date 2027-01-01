#!/usr/bin/env python3
"""Step 256 (Maldacena session, Jan 1, 2027). Second road for checks/UnmadeSign.lean, coded apart from it.
A word of contacts is a sum of terms (one parent from each call, in order). A term is made if each step joins the product so far
to the next parent and the two are other. The relative sign of two words U, V with V = lam U is the scalar of the loop word
(V, then U backwards). Does any made term carry it? Prints OK lines; exits 1 on any failure."""
import itertools, os, re, sys
fails = 0
def check(c, m):
    global fails
    if not c: fails += 1; print("FAIL", m)
def algebra(C, sq):
    n = len(C)
    def mul(a, b):   # a, b: dict mask -> coefficient
        o = {}
        for s, x in a.items():
            for t, y in b.items():
                k = sum(1 for i in range(n) for j in range(i + 1, n) if t >> i & 1 and s >> j & 1 and C[i][j]) % 2
                k ^= sum(1 for i in range(n) if s >> i & 1 and t >> i & 1 and sq < 0) % 2
                o[s ^ t] = o.get(s ^ t, 0) + x * y * (-1 if k else 1)
        return {m: v for m, v in o.items() if v}
    def other(u, v): return sum(C[i][j] for i in range(n) for j in range(n) if u >> i & 1 and v >> j & 1) % 2 == 1
    return mul, other
def expand(word, calls, mul, other):
    made_sum, unmade_scalar, made_scalar = {}, 0, 0
    for choice in itertools.product(*[calls[c] for c in word]):
        val = {0: 1}; acc = None; ok = True
        for p, a in choice:
            val = mul(val, {p: a})
            if acc is None: acc = p
            elif ok and other(acc, p): acc ^= p
            else: ok = False
        for m, v in val.items():
            if ok:
                made_sum[m] = made_sum.get(m, 0) + v
                if m == 0: made_scalar += 1
            elif m == 0: unmade_scalar += v
    return {m: v for m, v in made_sum.items() if v}, unmade_scalar, made_scalar
# ---------- A. the named loops ----------
C2 = [[0, 1], [1, 0]]; C3 = [[int(i != j) for j in range(3)] for i in range(3)]; C4 = [[int(i != j) for j in range(4)] for i in range(4)]
for sq, want in ((1, 2), (-1, -2)):
    mul, oth = algebra(C2, sq); ms, us, mk = expand("ee", {"e": [(1, 1), (2, 1)]}, mul, oth)
    check(ms == {} and us == want and mk == 0, f"e e squares {sq}")
mul, oth = algebra(C4, 1); ms, us, mk = expand("fefe", {"e": [(1, 1), (2, 1)], "f": [(4, 1), (8, 1)]}, mul, oth)
check(ms == {} and us == -4 and mk == 0, "chart loop")
mul, oth = algebra(C3, 1); ms, us, mk = expand("fefefe", {"e": [(1, 1), (2, 1)], "f": [(2, 1), (4, 1)]}, mul, oth)
check(us == -8 and mk == 0, "braid loop")
for z, want in ((1, -16), (-1, 16)):
    calls = {"a": [(1, 1), (2, 1)], "b": [(2, 1), (4, 1)], "c": [(1, 1), (4, z)]}
    ms, us, mk = expand("cabacaba", calls, mul, oth); check(us == want and mk == 0, f"holonomy {z}")
print("OK A: a contact done twice: the made terms cancel and the value is the unmade squares, +2 or -2; the chart loop -4, the braid"
      " loop -8, the triangle -16 and +16 (step 236): each from unmade terms, with no made term meaning nothing")
# ---------- B. every pair of words with V = lam U ----------
setups = []
for p in range(16):
    C = [[0] * 4 for _ in range(4)]; C[0][1] = C[1][0] = C[2][3] = C[3][2] = 1
    for (i, j), b in zip([(0, 2), (0, 3), (1, 2), (1, 3)], [(p >> k) & 1 for k in range(4)]): C[i][j] = C[j][i] = b
    setups.append((C, {"e": [(1, 1), (2, 1)], "f": [(4, 1), (8, 1)]}))
setups.append((C3, {"e": [(1, 1), (2, 1)], "f": [(2, 1), (4, 1)]}))
setups.append((C3, {"e": [(1, 1), (2, 1)], "f": [(2, 1), (4, 1)], "g": [(1, 1), (4, 1)]}))
pairs = made_scalar = cancel = 0
for C, calls in setups:
    for sq in (1, -1):
        mul, oth = algebra(C, sq)
        words = ["".join(w) for L in range(1, 5) for w in itertools.product(sorted(calls), repeat=L)]
        vals = {}
        for w in words:
            v = {0: 1}
            for c in w: v = mul(v, dict((p, a) for p, a in calls[c]))
            vals[w] = v
        for U, V in itertools.combinations(words, 2):
            a, b = vals[U], vals[V]
            if len(U) % 2 != len(V) % 2 or set(a) != set(b) or not a: continue
            r = {b[k] / a[k] for k in a}
            if len(r) != 1 or abs(abs(r.pop()) - 2 ** ((len(V) - len(U)) / 2)) > 1e-9: continue
            ms, us, mk = expand(V + U[::-1], calls, mul, oth)
            pairs += 1; made_scalar += mk; cancel += (ms == {})
            check(mk == 0, "a made term means nothing")
check(pairs == 3156 and made_scalar == 0, f"pairs {pairs} made scalar {made_scalar}")
print(f"OK B: {pairs} pairs of words up to four calls with V = lam U (all 16 cross blocks of two disjoint contacts, two contacts"
      f" sharing a parent, the triangle; squares +1 and -1): in every loop word no made term means nothing, so the relative sign is"
      f" carried wholly by unmade terms. The made terms cancel among themselves in {cancel} of them, and with unmade ones in the rest")
# ---------- C. the native file ----------
obl = open(os.path.join(os.path.dirname(os.path.abspath(__file__)), "obl", "83m_sign_is_unmade.obl")).read()
want = {m.group(1): [int(x) for x in m.group(2).split(",")] for m in re.finditer(r"^read (\w+) = \[([0-9, ]+)\]", obl, re.M)}
mul, oth = algebra(C4, 1); got = {"made": [], "nothing": [], "minus": []}
for choice in itertools.product([4, 8], [1, 2], [4, 8], [1, 2]):
    val = {0: 1}; acc = None; ok = True
    for p in choice:
        val = mul(val, {p: 1})
        if acc is None: acc = p
        elif ok and oth(acc, p): acc ^= p
        else: ok = False
    (m, v), = val.items()
    got["made"].append(int(ok)); got["nothing"].append(int(m == 0)); got["minus"].append(int(v < 0))
check(got == want, f"obl reads {want} against {got}")
print("OK C: the three reads of checks/obl/83m_sign_is_unmade.obl (the 16 terms of the chart loop f e f e), recomputed, are as written")
if fails: print(f"{fails} FAILURES"); sys.exit(1)
print("ALL OK")
