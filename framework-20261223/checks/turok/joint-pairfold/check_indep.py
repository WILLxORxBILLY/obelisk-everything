"""Independent check of Common_11_PairFold: exact charge-word algebra over the Gaussian integers, straight from the comparison rows C.
Grade v has the lift L_v = i^q(v) g_v1 g_v2 ... (indices rising), q(v) = number of other pairs inside v, so L_v^2 = 1.  This chooses the
sign of each grade differently from gen13.py (Pauli matrices).  Same action is tested on every generator: U V g V U == V U g U V.
Checks: every case row (same, M, ind, zsum, and the gauge-free neg xor hneg); the laws on all pairs of pairs of rank six with random
lift signs, and on a random sample of rank eight."""
import json, random, itertools
FIX = {6: [36, 20, 11, 4, 2, 1], 8: [22, 41, 73, 134, 97, 146, 148, 104]}
par = lambda n: bin(n).count('1') & 1
def tables(C):
    r = len(C); N = 1 << r
    Bij = [[C[i] >> j & 1 for j in range(r)] for i in range(r)]
    q = [sum(Bij[i][j] for i in range(r) for j in range(i + 1, r) if v >> i & 1 and v >> j & 1) % 4 for v in range(N)]
    beta = [[0] * N for _ in range(N)]
    for u in range(N):
        for v in range(N):
            beta[u][v] = sum(Bij[i][j] for i in range(r) if u >> i & 1 for j in range(i) if v >> j & 1) & 1
    def B(u, v):
        s = 0
        for i in range(r):
            if u >> i & 1: s ^= C[i]
        return par(s & v)
    Bt = [[B(u, v) for v in range(N)] for u in range(N)]
    I = [1, 1j, -1, -1j]
    ph = [[I[(q[u] + q[v] - q[u ^ v] + 2 * beta[u][v]) % 4] for v in range(N)] for u in range(N)]   # L_u L_v = ph L_(u^v)
    return Bt, ph, N, r
def mul(A, Bx, ph):
    R = {}
    for u, a in A.items():
        for v, b in Bx.items():
            w = u ^ v; R[w] = R.get(w, 0) + a * b * ph[u][v]
    return {k: c for k, c in R.items() if c != 0}
def rank(vs):
    b = []
    for x in vs:
        for y in b: x = min(x, x ^ y)
        if x: b.append(x); b.sort(reverse=True)
    return len(b)
def measure(T, x, y, z, w, s):
    Bt, ph, N, r = T
    U = {x: s[0]}; U[y] = U.get(y, 0) + s[1]; V = {z: s[2]}; V[w] = V.get(w, 0) + s[3]
    UV = mul(U, V, ph); VU = mul(V, U, ph)
    same = all(mul(mul(UV, {1 << i: 1}, ph), mul(V, U, ph), ph) == mul(mul(VU, {1 << i: 1}, ph), mul(U, V, ph), ph) for i in range(r))
    neg = None
    if same:
        c = mul(UV, mul(UV, {0: 1}, ph), ph)          # (UV)^2 = 4 c, c = UV (VU)^-1
        assert set(c) == {0} and c[0] in (4, -4), c; neg = int(c[0] == -4)
    h = None
    if x ^ y ^ z ^ w == 0:
        P = mul(mul(mul({x: s[0]}, {y: s[1]}, ph), {z: s[2]}, ph), {w: s[3]}, ph); assert set(P) == {0} and P[0] in (1, -1); h = int(P[0] == -1)
    M = f'{Bt[x][z]}{Bt[x][w]}{Bt[y][z]}{Bt[y][w]}'
    return dict(M=M, ind=int(rank([x, y, z, w]) == 4), zsum=int(x ^ y ^ z ^ w == 0), same=int(same), neg=neg, hneg=h)
def law(m):
    cst = m['M'] in ('0000', '1111'); tw = m['M'] in ('0110', '1001')
    ok = m['same'] == int(cst or (tw and m['zsum']))
    if m['zsum']: ok &= tw and m['neg'] == m['hneg'] ^ (1 - int(m['M'][0]))
    if cst: ok &= m['neg'] == int(m['M'][0])
    return ok
T = {r: tables(C) for r, C in FIX.items()}
J = json.load(open('replay.json')); bad = 0
for n, row in zip(J['cases'], J['rows']):
    r = 8 if row['f8'] else 6; m = measure(T[r], *row['grades'], row['signs'])
    for k in ('M', 'ind', 'zsum', 'same'): bad += m[k] != row[k]
    if row['zsum']: bad += (m['neg'] ^ m['hneg']) != (row['neg'] ^ row['hneg'])
    bad += not law(m)
print('case rows', len(J['cases']), 'mismatches', bad)
rnd = random.Random(11)
for r, full in ((6, True), (8, False)):
    Bt, ph, N, _ = T[r]; pairs = [(x, y) for x in range(1, N) for y in range(x + 1, N) if Bt[x][y]]
    it = itertools.product(pairs, pairs) if full else ((rnd.choice(pairs), rnd.choice(pairs)) for _ in range(150000))
    n = b2 = 0
    for (x, y), (z, w) in it:
        s = [rnd.choice((1, -1)) for _ in range(4)]; m = measure(T[r], x, y, z, w, s); n += 1; b2 += not law(m)
    print('rank', r, 'all pairs of pairs' if full else 'random sample', n, 'law failures', b2)
