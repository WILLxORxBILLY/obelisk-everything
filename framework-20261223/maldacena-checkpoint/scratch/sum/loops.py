import itertools, random
from explore import alg, add
def expand(word, contacts, mul, C, coef=None):
    made_sum, unmade_sum, scalar_made = {}, {}, 0
    for term in itertools.product(*[range(len(contacts[c])) for c in word]):
        ps = [contacts[c][k] for c, k in zip(word, term)]
        co = 1
        if coef:
            for c, k in zip(word, term): co *= coef[c][k]
        v = {0: co}
        for p in ps: v = mul(v, {1 << p: 1})
        acc, ok = 1 << ps[0], True
        for p in ps[1:]:
            if sum(C[i][p] for i in range(len(C)) if acc >> i & 1) % 2 == 0: ok = False; break
            acc ^= 1 << p
        if ok:
            made_sum = add(made_sum, v)
            if 0 in v: scalar_made += 1
        else: unmade_sum = add(unmade_sum, v)
    return made_sum, unmade_sum, scalar_made
def total(m, u): return add(m, u)
stats = {"pairs": 0, "scalar_made": 0, "made_cancel": 0, "made_not_cancel": 0}
rng = random.Random(1)
setups = []
# disjoint contacts on 4 parents, all 16 cross blocks; adjacent contacts on 3 parents; triangle
for p in range(16):
    C = [[0]*4 for _ in range(4)]; C[0][1]=C[1][0]=C[2][3]=C[3][2]=1
    for (i, j), b in zip([(0,2),(0,3),(1,2),(1,3)], [(p>>k)&1 for k in range(4)]): C[i][j]=C[j][i]=b
    setups.append((C, {"e": (0, 1), "f": (2, 3)}))
C3 = [[int(i != j) for j in range(3)] for i in range(3)]
setups.append((C3, {"e": (0, 1), "f": (1, 2)}))
setups.append((C3, {"e": (0, 1), "f": (1, 2), "g": (0, 2)}))
for C, con in setups:
    for sq in (1, -1):
        mul = alg(C, [sq] * len(C))
        words = [w for L in range(1, 5) for w in itertools.product(con.keys(), repeat=L)]
        vals = {}
        for w in words:
            m, u, _ = expand(w, con, mul, C); vals[w] = total(m, u)
        for U, V in itertools.combinations(words, 2):
            if len(U) % 2 != len(V) % 2: continue
            a, b = vals[U], vals[V]
            if set(a) != set(b) or not a: continue
            ratios = {b[k] / a[k] for k in a}
            if len(ratios) != 1: continue
            lam = ratios.pop()
            if abs(abs(lam) - 2 ** ((len(V) - len(U)) / 2)) > 1e-9: continue   # unit ratio after normalisation
            loop = tuple(V) + tuple(U[::-1])
            m, u, sm = expand(loop, con, mul, C)
            stats["pairs"] += 1; stats["scalar_made"] += sm
            if m: stats["made_not_cancel"] += 1
            else: stats["made_cancel"] += 1
            assert 0 not in m
            assert set(total(m, u)) == {0}, (U, V, total(m, u))
print(stats)
