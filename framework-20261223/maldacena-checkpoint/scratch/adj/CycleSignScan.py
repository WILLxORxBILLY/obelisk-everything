"""The relative sign of two words with the same calls: order, comparisons, and one bit per cycle. Step 236, by trying.
Agent-written, Jan 1, 2027 (Maldacena session). The open item of the framework session's primitive-closure audit (83ac3960c): mixed matrices and adjacent contacts.
Parents are involutions g_i; two parents anticommute when they are other (C = 1), commute when silent. A contact on parents i, j is a g_i + b g_j (i, j other).
Two words with the same multiset of calls and the same signed action (conjugation on every parent) differ by a scalar lam. Does lam depend on the parents' signs a, b?
1. Forests of contacts: two contacts sharing a parent; a path of three contacts; two disjoint contacts with each mixed cross pattern.
2. A triangle of contacts on three parents all other: all 64 sign choices. 3. All six contacts on four parents: random sign choices, three cycle holonomies.
4. Why: negating a parent is an automorphism, negating a contact scales words with the same calls alike; these moves reach every sign choice with the same holonomies (orbits counted).
5. The extra bit is read by an ordinary signed readout: the signed actions generated, and the loop word."""
import itertools, random, math
def mul(A, Bv, C, N):
    out = {}
    for s, ca in A.items():
        for t, cb in Bv.items():
            sg = 0
            for i in range(N):
                if t >> i & 1:
                    for j in range(i + 1, N):
                        if s >> j & 1: sg ^= C[i][j]
            k = s ^ t; out[k] = out.get(k, 0) + (-1 if sg else 1) * ca * cb
    return {k: v for k, v in out.items() if v}
def prod(w, L, C, N):
    r = {0: 1}
    for x in w: r = mul(r, L[x], C, N)
    return r
def rel(A, Bv):
    for l in (1, -1):
        if A == {k: l * v for k, v in Bv.items()}: return l
    return None
def table(N, C, contacts, lengths, signs, hol_of):
    words = [w for n in lengths for w in itertools.product(range(len(contacts)), repeat=n)]; bym = {}
    for w in words: bym.setdefault(tuple(sorted(w)), []).append(w)
    gens = [{1 << k: 1} for k in range(N)]; out = {}
    for sg in signs:
        L = [{1 << i: sg[2*c], 1 << j: sg[2*c+1]} for c, (i, j) in enumerate(contacts)]; h = hol_of(sg)
        for ws in bym.values():
            if len(ws) < 2: continue
            P = {w: prod(w, L, C, N) for w in ws}; R = {w: prod(tuple(reversed(w)), L, C, N) for w in ws}
            for w1, w2 in itertools.combinations(ws, 2):
                if all(rel(mul(mul(P[w1], g, C, N), R[w1], C, N), mul(mul(P[w2], g, C, N), R[w2], C, N)) == 1 for g in gens):
                    out.setdefault((w1, w2), {}).setdefault(h, set()).add(rel(P[w1], P[w2]))
    dep = sum(1 for v in out.values() if len(set().union(*v.values())) > 1)
    fixed = all(len(s) == 1 for v in out.values() for s in v.values())
    return len(out), dep, fixed
allsigns = lambda k: list(itertools.product((1, -1), repeat=2 * k)); ok = True
full = lambda n: [[0 if i == j else 1 for j in range(n)] for i in range(n)]
# 1. forests
n, dep, _ = table(3, full(3), [(0, 1), (1, 2)], (2, 3, 4, 5, 6), allsigns(2), lambda s: 0)
print(f"1. two contacts sharing a parent (words up to 6): {n} word pairs, sign depends on the parents' signs for {dep}"); ok &= dep == 0
n, dep, _ = table(4, full(4), [(0, 1), (1, 2), (2, 3)], (2, 3, 4), allsigns(3), lambda s: 0)
print(f"   a path of three contacts on four parents (words up to 4): {n} word pairs, sign depends on the parents' signs for {dep}"); ok &= dep == 0
tot = 0
for pat in itertools.product((0, 1), repeat=4):
    C = [[0]*4 for _ in range(4)]; C[0][1] = C[1][0] = C[2][3] = C[3][2] = 1
    for (i, j), bit in zip(((0, 2), (0, 3), (1, 2), (1, 3)), pat): C[i][j] = C[j][i] = bit
    n, dep, _ = table(4, C, [(0, 1), (2, 3)], (2, 3, 4, 5), allsigns(2), lambda s: 0); tot += dep
print(f"   two disjoint contacts, all 16 cross patterns (words up to 5): sign depends on the parents' signs for {tot} word pairs"); ok &= tot == 0
# 2. triangle
hol3 = lambda s: math.prod(-s[2*c] * s[2*c+1] for c in range(3))
n, dep, fixed = table(3, full(3), [(0, 1), (1, 2), (0, 2)], (2, 3, 4, 5), allsigns(3), hol3)
print(f"2. triangle of contacts (words up to 5, all 64 sign choices): {n} word pairs; sign depends on the parents' signs for {dep}; fixed once the holonomy is fixed: {fixed}"); ok &= dep > 0 and fixed
# 3. chart of four
K4 = list(itertools.combinations(range(4), 2)); cyc = [(0, 3, 1), (0, 4, 2), (1, 5, 2)]
def hol4(s):
    e = [-s[2*c] * s[2*c+1] for c in range(6)]; return tuple(e[a] * e[b] * e[c] for a, b, c in cyc)
rng = random.Random(3); sg4 = [tuple(rng.choice((1, -1)) for _ in range(12)) for _ in range(12)]
n, dep, fixed = table(4, full(4), K4, (3, 4), sg4, hol4)
print(f"3. all six contacts on four parents (words 3 and 4, 12 random sign choices): {n} word pairs; sign depends for {dep}; fixed once the three cycle holonomies are fixed: {fixed}"); ok &= dep > 0 and fixed
# 4. orbits of the sign choices under negating a parent and negating a contact (triangle)
tri = [(0, 1), (1, 2), (0, 2)]
def moves(s):
    s = list(s); out = []
    for v in range(3):
        t = s[:]
        for c, (i, j) in enumerate(tri):
            if i == v: t[2*c] = -t[2*c]
            if j == v: t[2*c+1] = -t[2*c+1]
        out.append(tuple(t))
    for c in range(3):
        t = s[:]; t[2*c] = -t[2*c]; t[2*c+1] = -t[2*c+1]; out.append(tuple(t))
    return out
seen = set(); orbits = []
for s in allsigns(3):
    if s in seen: continue
    orb = {s}; fr = [s]
    while fr:
        fr = [t for x in fr for t in moves(x) if t not in orb]; orb |= set(fr)
    seen |= orb; orbits.append(orb)
sizes = sorted(len(o) for o in orbits); holok = all(len({hol3(s) for s in o}) == 1 for o in orbits)
print(f"4. triangle: the 64 sign choices fall into {len(orbits)} orbits of sizes {sizes}; one holonomy in each: {holok}"); ok &= len(orbits) == 2 and holok
# 5. the readout
def act_group(L, C, N):
    gens = [{1 << k: 1} for k in range(N)]
    def norm(P, R):
        a = []
        for g in gens:
            t = mul(mul(P, g, C, N), R, C, N); gg = 0
            for v in t.values(): gg = math.gcd(gg, abs(v))
            a.append(tuple(sorted((k, v // gg) for k, v in t.items())))
        return tuple(a)
    seen = {norm({0: 1}, {0: 1})}; fr = [({0: 1}, {0: 1})]
    while fr:
        nx = []
        for P, R in fr:
            for u in L:
                P2, R2 = mul(P, u, C, N), mul(u, R, C, N); a = norm(P2, R2)
                if a not in seen: seen.add(a); nx.append((P2, R2))
        fr = nx
    return len(seen)
def trivial(w, L, C, N):
    P, R = prod(w, L, C, N), prod(tuple(reversed(w)), L, C, N)
    for k in range(N):
        a = mul(mul(P, {1 << k: 1}, C, N), R, C, N)
        if set(a) != {1 << k} or a[1 << k] <= 0: return False
    return True
for sgn, name in (((1, 1, 1, 1, 1, 1), "holonomy -1"), ((1, 1, 1, 1, 1, -1), "holonomy +1")):
    L = [{1 << i: sgn[2*c], 1 << j: sgn[2*c+1]} for c, (i, j) in enumerate(tri)]
    g = act_group(L, full(3), 3); ks = [k for k in range(1, 9) if trivial((0, 1, 2) * k, L, full(3), 3)]
    print(f"5. triangle, {name}: {g} signed actions; (e0 e1 e2)^k acts as nothing for k in {ks}")
    ok &= (g, ks[0]) == ((24, 4) if name == "holonomy -1" else (6, 2))
print("as proved" if ok else "NOT as proved")
