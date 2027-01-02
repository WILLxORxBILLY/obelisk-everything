import itertools
from rounds import form, rounds
def beta_sign(m):
    # twisted algebra: g_u g_v = (-1)^beta(u,v) g_{u+v}; squares of basis -1; a_i b_i = +, b_i a_i = -
    def beta(u, v):
        s = 0
        for i in range(2*m):
            if u >> i & 1:
                for j in range(2*m):
                    if v >> j & 1:
                        if i == j: s ^= 1
                        elif j == i - 1 and i % 2 == 1: s ^= 1   # b_i before a_i
        return s
    return beta
def signed_rounds(start, m, D, cap=300000):
    B = form(m); beta = beta_sign(m)
    things = [(s, 0, 0, 0) for s in start]  # meaning, sign bit, acts, depth
    lev = [list(things)]
    for d in range(1, D + 1):
        n0 = len(things) - len(lev[-1]); new = []
        for i, a in enumerate(things):
            for j, b in enumerate(things):
                if (i >= n0 or j >= n0) and B(a[0], b[0]):
                    new.append((a[0] ^ b[0], a[1] ^ b[1] ^ beta(a[0], b[0]), a[2] + b[2] + 1, d))
                    if len(new) > cap: return lev, True
        things += new; lev.append(new)
    return lev, False
# 1. sources: round bill and meanings by depth
for name, m, start in [("one pair", 1, [1, 2]), ("two pairs alone", 2, [1, 2, 4, 8]), ("two pairs, one link", 2, [1, 2, 4, 8, 5]),
                       ("three pairs alone", 3, [1, 2, 4, 8, 16, 32]), ("three pairs, two links", 3, [1, 2, 4, 8, 16, 32, 5, 20])]:
    lev, cut = signed_rounds(start, m, 3)
    tot = 0; out = []
    for d, l in enumerate(lev):
        tot += len(l); mean = len({t[0] for t in sum(lev[:d+1], [])})
        out.append(f"d{d}: {tot} things, {mean} meanings")
    print(name, "|", "; ".join(out), "(cut)" if cut else "")
# 2. word bill spread inside one round-end class (meaning, sign, depth), bare pair to depth 3
lev, _ = signed_rounds([1, 2], 1, 3)
allt = sum(lev, [])
cls = {}
for t in allt: cls.setdefault((t[0], t[1], t[3]), set()).add(t[2])
spread = {k: sorted(v) for k, v in cls.items() if len(v) > 1}
print("bare pair: classes (meaning, sign, depth) with more than one word bill:", spread)
print("acts per depth:", {d: sorted({t[2] for t in l}) for d, l in enumerate(lev)})
# 3. both signs of every meaning held, from round end 2 (bare pair)
for d in range(4):
    s = sum(lev[:d+1], []); both = [mm for mm in (1, 2, 3) if {(t[1]) for t in s if t[0] == mm} == {0, 1}]
    print("round end", d, "meanings held with both signs:", both)
