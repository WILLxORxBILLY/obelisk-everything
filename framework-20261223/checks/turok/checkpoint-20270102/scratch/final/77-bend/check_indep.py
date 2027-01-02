"""Independent replay of Common_18_Bend (gen20.py), another method: from the positions stored in replay.json, the moves
matrix is built again (the same links, listed in another way) and reduced modulo two large primes instead of over the
rationals.  rank = the larger of the two (a rank mod p is never above the rank over Q, and both primes agree here); a cell is
real when its determinant, computed exactly with whole numbers (Bareiss), is not 0; the one reading is found mod p and is
nonzero on a link when it is nonzero mod either prime.  Every read is recomputed and compared."""
import itertools, json
PR = (1000003, 998244353)
def rank_null_mod(M, p):
    rows = len(M); cols = len(M[0]); A = [[x % p for x in r] + [int(i == j) for j in range(rows)] for i, r in enumerate(M)]; r = 0
    for c in range(cols):
        q = next((i for i in range(r, rows) if A[i][c]), None)
        if q is None: continue
        A[r], A[q] = A[q], A[r]; inv = pow(A[r][c], p - 2, p); A[r] = [x * inv % p for x in A[r]]
        for i in range(rows):
            if i != r and A[i][c]:
                f = A[i][c]; A[i] = [(x - f * y) % p for x, y in zip(A[i], A[r])]
        r += 1
    return r, [row[cols:] for row in A[r:]]
def bareiss(M):
    M = [list(r) for r in M]; n = len(M); sign = 1; prev = 1
    for k in range(n - 1):
        if M[k][k] == 0:
            s = next((i for i in range(k + 1, n) if M[i][k]), None)
            if s is None: return 0
            M[k], M[s] = M[s], M[k]; sign = -sign
        for i in range(k + 1, n):
            for j in range(k + 1, n): M[i][j] = (M[i][j] * M[k][k] - M[i][k] * M[k][j]) // prev
        prev = M[k][k]
    return sign * M[n - 1][n - 1]
R = json.load(open('replay.json')); bad = 0
for name, row in zip(R['cases'], R['rows']):
    D = int(name[1]); n = int(name[3:name.index('t')]); P = {k: v for k, v in row['P'].items()}
    ring = [f'r{k}' for k in range(n)]; mid = [f'm{i}' for i in range(1, D)]; V = mid + ring     # places in another order
    L = [(a, b) for a, b in itertools.combinations(mid, 2)] + [(m, r) for r in ring for m in mid] + [(ring[(k + 1) % n], ring[k]) for k in range(n)]
    closing = (ring[0], ring[n - 1])
    def mat(L):
        out = []
        for a, b in L:
            z = [0] * (D * len(V))
            for t in range(D):
                g = 2 * (P[a][t] - P[b][t]); z[D * V.index(a) + t] += g; z[D * V.index(b) + t] -= g
            out.append(z)
        return out
    res = [rank_null_mod(mat(L), p) for p in PR]; rk = max(r for r, _ in res)
    Lo = [l for l in L if l != closing]; rko = max(rank_null_mod(mat(Lo), p)[0] for p in PR)
    tell = len(L) - rk; opn = len(Lo) - rko
    allnz = int(tell == 1 and all(any(N[0][i] for _, N in res) for i in range(len(L))))
    real = int(all(bareiss([[P[x][t] - P[ring[k]][t] for t in range(D)] for x in [ring[(k + 1) % n]] + mid]) != 0 for k in range(n)))
    got = {'real': real, 'tell1': int(tell == 1), 'tell0': int(tell == 0), 'open0': int(opn == 0), 'allnz': allnz,
           'rmax': int(rk == D * len(V) - D * (D + 1) // 2), 'd0': (D - 2) & 1, 'd1': (D - 2) >> 1 & 1}
    bad += any(row[k] != v for k, v in got.items()) or row['tell'] != tell or row['open'] != opn
print(len(R['cases']), 'cases; mismatches:', bad)
