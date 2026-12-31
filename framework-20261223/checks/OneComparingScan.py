"""What one comparing reads, if the turns before it are counted. Step 228, by trying. Agent-written, Dec 31, 2026 (Maldacena session).
The rich world of 2n answers: all vectors of 2n bits but nothing, with the usual form. x turned by fixed things T_a1 ... T_ak, then compared with x: Q(x) = B(x, R x).
Its polar form B(x, (R + R^-1) y) fixes Q up to a plain question, and half its rank is the register's count (Mirwald and Schnorr; the lower half by the proof of step 220).
1. Four answers: every map that turns by fixed things (all 720), and the least number of turns for each polar form.
2. Six answers: random words of turns of length 1 to 18, 300,000 of each (all 32768 polar forms?), and the least length at which each was met.
3. Always: rank of the polar form at most the number of turns (so at most k/2 products)."""
import itertools, numpy as np
def form(n):
    J = np.zeros((2*n, 2*n), np.uint8)
    for i in range(n): J[2*i, 2*i+1] = J[2*i+1, 2*i] = 1
    return J
def rank2(M):
    M = M.copy() % 2; r = 0; R, C = M.shape
    for c in range(C):
        p = next((i for i in range(r, R) if M[i, c]), None)
        if p is None: continue
        M[[r, p]] = M[[p, r]]
        for i in range(R):
            if i != r and M[i, c]: M[i] ^= M[r]
        r += 1
    return r
def code(P, N): return sum(int(P[i, j]) << k for k, (i, j) in enumerate((i, j) for i in range(N) for j in range(i+1, N)))
ok = True
# 1. four answers, exhaustive
n = 2; N = 4; J = form(n); vecs = [np.array([(v >> j) & 1 for j in range(N)], np.uint8) for v in range(1, 1 << N)]
def turn(a, M):  # T_a applied to every column of M
    c = (a @ J @ M) % 2
    return (M + np.outer(a, c)) % 2
I = np.eye(N, dtype=np.uint8); seen = {I.tobytes(): 0}; front = [I]; least = {}; k = 0; worst = 0
P0 = (J @ I + (J @ I).T) % 2; least[code(P0, N)] = (0, 0)
while front:
    k += 1; new = []
    for M in front:
        for a in vecs:
            M2 = turn(a, M); key = M2.tobytes()
            if key in seen: continue
            seen[key] = k; new.append(M2); P = (J @ M2 + (J @ M2).T) % 2; c = code(P, N); r = rank2(P)
            worst = max(worst, r - k)
            if c not in least: least[c] = (k, r // 2)
    front = new
byr = {}
for c, (kk, r) in least.items(): byr.setdefault(r, []).append(kk)
print(f"four answers: {len(seen)} maps, {len(least)} of {2 ** 6} polar forms are met; rank never above the number of turns: {worst <= 0}")
for r in sorted(byr): print(f"   register's count {r}: least number of fixed turns {min(byr[r])} to {max(byr[r])}")
ok &= len(least) == 64 and worst <= 0 and all(min(byr[r]) == 2 * r for r in byr)
# 2. six answers, random words
n = 3; N = 6; J = form(n); rng = np.random.default_rng(9); S = 300000
A = np.array([[(v >> j) & 1 for j in range(N)] for v in range(1, 1 << N)], np.uint8)
iu = [(i, j) for i in range(N) for j in range(i + 1, N)]; w = np.array([1 << k for k in range(len(iu))], np.int64)
first = {}; worst = 0
for L in list(range(1, 15)) + [15, 16, 17, 18]:
    M = np.broadcast_to(np.eye(N, dtype=np.uint8), (S, N, N)).copy()
    for _ in range(L):
        a = A[rng.integers(0, len(A), S)]                          # (S, N)
        c = np.einsum('si,ij,sjk->sk', a, J, M) % 2               # (S, N)
        M = (M + a[:, :, None] * c[:, None, :]) % 2
    JM = np.einsum('ij,sjk->sik', J, M) % 2; P = (JM + JM.transpose(0, 2, 1)) % 2
    codes = (np.stack([P[:, i, j] for i, j in iu], 1).astype(np.int64) * w).sum(1)
    for cc in np.unique(codes): first.setdefault(int(cc), L)
    for idx in rng.choice(S, 40, replace=False): worst = max(worst, rank2(P[idx]) - L)
def rank_of(cc):
    P = np.zeros((N, N), np.uint8)
    for k, (i, j) in enumerate(iu):
        if cc >> k & 1: P[i, j] = P[j, i] = 1
    return rank2(P)
byr = {}
for cc, L in first.items(): byr.setdefault(rank_of(cc) // 2, []).append(L)
print(f"six answers: {len(first)} of {2 ** 15} polar forms met in random words of up to 18 turns (300,000 of each length); rank above the number of turns in samples: {worst > 0}")
for r in sorted(byr): print(f"   register's count {r}: first met at {min(byr[r])} to {max(byr[r])} turns")
ok &= len(first) == 2 ** 15 and worst <= 0 and all(min(byr[r]) >= 2 * r for r in byr)
print("as proved" if ok else "NOT as proved")
