"""Independent replay of gen10.py's computed reads: generators as integer matrices of left multiplication on the
2^n monomial basis (sign of g_i . m = (-1)^(number of j in m with j < i and C[i][j] = 1)).  No code shared with gen10.py."""
import itertools, json
def mats(C):
    n = len(C); basis = [frozenset(s) for k in range(n+1) for s in itertools.combinations(range(n), k)]
    ix = {b: i for i, b in enumerate(basis)}; N = len(basis); G = []
    for i in range(n):
        Mx = [[0]*N for _ in range(N)]
        for b in basis:
            sg = (-1)**sum(1 for j in b if j < i and C[i][j]); nb = b ^ {i}
            Mx[ix[nb]][ix[b]] = sg
        G.append(Mx)
    return G, N
def mm(A, B): return [[sum(a*b for a, b in zip(r, c)) for c in zip(*B)] for r in A]
def add(A, B, s=1): return [[a + s*b for a, b in zip(r, q)] for r, q in zip(A, B)]
def I(N): return [[int(i == j) for j in range(N)] for i in range(N)]
def anti(n): return [[int(i != j) for j in range(n)] for i in range(n)]
def W(word, U, N):
    X = I(N)
    for l in word: X = mm(X, U[l])
    return X
def act(word, U, G, N): return [mm(mm(W(word, U, N), g), W(word[::-1], U, N)) for g in G]
R = json.load(open('replay.json')); ok = True
def check(name, got, want):
    global ok
    if got != want: ok = False; print('MISMATCH', name)
# Braid
G, N = mats(anti(4)); U = {'e': add(G[0], G[1]), 'f': add(G[2], G[3]), 'g': add(G[1], G[2]), 'k': add(G[2], G[1], -1)}
ph = []
for w1, w2 in (('ef', 'fe'), ('ege', 'geg'), ('eke', 'kek')):
    assert act(w1, U, G, N) == act(w2, U, G, N)
    A, B = W(w1, U, N), W(w2, U, N); ph += [0, 0 if A == B else 1 if A == [[-x for x in r] for r in B] else None]
check('Braid.phase', ph, R['Braid']['reads']['phase'])
# Cross
same4 = []; same5 = []; flip = []; out0 = []; out1 = []; cen = []
for M in itertools.product((0, 1), repeat=4):
    C = anti(5)
    for (i, j), m in zip(((0, 2), (0, 3), (1, 2), (1, 3)), M): C[i][j] = C[j][i] = m
    for j in (1, 2, 3): C[4][j] = C[j][4] = 0
    C4 = [r[:4] for r in C[:4]]
    G4, N4 = mats(C4); G5, N5 = mats(C)
    U4 = {'U': add(G4[0], G4[1]), 'V': add(G4[2], G4[3])}; U5 = {'U': add(G5[0], G5[1]), 'V': add(G5[2], G5[3])}
    s4 = int(act('UV', U4, G4, N4) == act('VU', U4, G4, N4)); s5 = int(act('UV', U5, G5, N5) == act('VU', U5, G5, N5))
    A, B = W('UV', U4, N4), W('VU', U4, N4); f = int(B == [[-x for x in r] for r in A])
    Z = W('UVUV', U4, N4); c = int(all(mm(Z, g) == mm(g, Z) for g in G4) and Z != [[Z[0][0]*int(i == j) for j in range(N4)] for i in range(N4)])
    for X in (A, B):
        same4.append(s4); same5.append(s5); flip.append(f); cen.append(c)
        out0.append(int(any(any(r) for r in add(X, A)))); out1.append(int(any(any(r) for r in add(X, A, -1))))
for k, v in (('same4', same4), ('same5', same5), ('flip', flip), ('cen', cen), ('out0', out0), ('out1', out1)):
    check('Cross.' + k, v, R['Cross']['reads'][k])
# Price
sign = []; inv = []
for silent in (0, 1):
    C = anti(6)
    if silent:
        for i in range(6):
            for j in range(6):
                if i // 2 != j // 2: C[i][j] = 0
    G, N = mats(C); U = {'e': add(G[0], G[1]), 'f': add(G[2], G[3]), 'h': add(G[4], G[5])}; base = W('efh', U, N)
    for p in itertools.permutations('efh'):
        X = W(''.join(p), U, N); sign.append(0 if X == base else 1 if X == [[-x for x in r] for r in base] else None)
        inv.append(sum(1 for a in range(3) for b in range(a+1, 3) if p[a] > p[b]) % 2)
check('Price.sign', sign, R['Price']['reads']['sign']); check('Price.inv', inv, R['Price']['reads']['inv'])
# Slot
G, N = mats(anti(4)); U = {'e': add(G[0], G[1]), 'f': add(G[2], G[3])}; base = W('ef', U, N)
sg = [0 if W(''.join(p).replace('_', ''), U, N) == base else 1 for p in itertools.permutations('ef_')]
check('Slot.sign', sg, R['Slot']['reads']['sign'])
print('independent matrix replay agrees on every checked read:', ok)
