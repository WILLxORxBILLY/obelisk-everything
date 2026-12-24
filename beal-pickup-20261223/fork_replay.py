"""Fork session (T04): exact replays of the results whose definitions are complete in the
main record (Fork-Blueprint-arc.md, F01 to F11)."""
from fractions import Fraction as Fr
from itertools import product, combinations
from math import asin, pi, ceil, floor, log2
import numpy as np

def Bf2(x, y, m):
    s = 0
    for i in range(m): s ^= ((x >> 2*i) & 1) & ((y >> (2*i+1)) & 1) ^ ((x >> (2*i+1)) & 1) & ((y >> 2*i) & 1)
    return s

print("== F01 incidence: y.(M^T x) = (My).x, and the meaning of the four spaces")
rng = np.random.default_rng(0); ok = True
for _ in range(200):
    p, q = rng.integers(2, 6, size=2); M = rng.integers(0, 2, size=(p, q))
    x = rng.integers(0, 2, size=p); y = rng.integers(0, 2, size=q)
    ok &= (y @ (M.T @ x)) % 2 == ((M @ y) @ x) % 2
print(f" 200 random binary incidence matrices: {ok}")

print("== F01 signed loop: U V U V = (-1)^beta(u,v) I for the signed involutions on one pair")
X = np.array([[0, 1], [1, 0]]); Z = np.array([[1, 0], [0, -1]])
def P(u):
    M = np.linalg.matrix_power(X, u & 1) @ np.linalg.matrix_power(Z, (u >> 1) & 1)
    return 1j * M if u == 3 else M.astype(complex)      # i X Z is the Hermitian involution
plus = minus = 0; ok = True
for u in range(4):
    for v in range(4):
        W = P(u) @ P(v) @ P(u) @ P(v); s = (-1) ** Bf2(u, v, 1)
        ok &= np.allclose(P(u) @ P(u), np.eye(2)) and np.allclose(W, s * np.eye(2)); plus += np.allclose(W, np.eye(2)); minus += np.allclose(W, -np.eye(2))
print(f" all 16 pairs: law holds {ok}; +I {plus}, -I {minus} (record: ten +I and six -I)")

print("== F01 holonomy: beta(T_a u, v) = beta(u,v) + beta(a,u) beta(a,v);  beta(T_a u, T_a v) = beta(u,v)")
for m in (1, 2, 3):
    N = 1 << (2 * m); T = lambda a, x: x ^ (a if Bf2(a, x, m) else 0)
    ok = all(Bf2(T(a, u), v, m) == Bf2(u, v, m) ^ (Bf2(a, u, m) & Bf2(a, v, m)) and Bf2(T(a, u), T(a, v), m) == Bf2(u, v, m)
             for a in range(N) for u in range(N) for v in range(N))
    print(f" GF(2)^{2*m}, every a, u, v: {ok}")

print("== F01 transfer: A gives B exactly K(A) minus K(B); four questions, three states each")
cnt = 0; tot = 0
for A in product((0, 1, 2), repeat=4):          # 2 = free
    for Bq in product((0, 1, 2), repeat=4):
        tot += 1
        give = any(a != 2 and b == 2 for a, b in zip(A, Bq)); take = any(a == 2 and b != 2 for a, b in zip(A, Bq))
        cnt += give and take
print(f" ordered profile pairs {tot} (record 6,561); mutually productive {cnt} (record 2,384); formula 9^4 - 2*7^4 + 5^4 = {9**4 - 2*7**4 + 5**4}")

print("== F01 ring: H_(y,x) = (-1)^(y . M^T x), D = 2^(-n/2) H, M = vertex-edge incidence of an n-ring")
for n in range(2, 7):
    Mt = np.zeros((n, n), dtype=int)                 # (M^T x)_e = x_e + x_(e+1)
    for e in range(n): Mt[e, e] = 1; Mt[e, (e + 1) % n] = 1
    vecs = [np.array([(i >> k) & 1 for k in range(n)]) for i in range(1 << n)]
    H = np.array([[(-1) ** int(y @ ((Mt @ x) % 2)) for x in vecs] for y in vecs])
    D = H / 2 ** (n / 2); I = np.eye(1 << n)
    G = np.zeros_like(I); full = (1 << n) - 1
    for i in range(1 << n): G[i ^ full, i] = 1
    Tm = np.zeros_like(I)
    for i in range(1 << n): Tm[((i << 1) | (i >> (n - 1))) & full, i] = 1
    Tm2 = np.zeros_like(I)
    for i in range(1 << n): Tm2[((i >> 1) | ((i & 1) << (n - 1))) & full, i] = 1
    d2 = D @ D
    print(f" n={n}: D*D = I+G {np.allclose(D.T @ D, I + G)}; D D* = I+G {np.allclose(D @ D.T, I + G)}; DG = D {np.allclose(D @ G, D)}; GD = D {np.allclose(G @ D, D)}; "
          f"D^2 = T(I+G): one direction {np.allclose(d2, Tm @ (I + G))}, the other {np.allclose(d2, Tm2 @ (I + G))}")

print("== F05 cubic: abc has every pairwise test zero at 0 and a triple effect")
f = lambda a, b, c: a & b & c
D = lambda g, i: (lambda *x: g(*x) ^ g(*[v ^ (k == i) for k, v in enumerate(x)]))
print(f" D_aD_b f = c everywhere: {all(D(D(f, 0), 1)(*x) == x[2] for x in product((0, 1), repeat=3))}; D_aD_bD_c f = 1: "
      f"{all(D(D(D(f, 0), 1), 2)(*x) == 1 for x in product((0, 1), repeat=3))}; all pairwise tests zero at 000: "
      f"{all(D(D(f, i), j)(0, 0, 0) == 0 for i, j in ((0, 1), (0, 2), (1, 2)))}")

print("== F05 rectangles: partial 3x3 tables (0, 1 or missing); every complete rectangle has even parity, yet no r_i + c_j fits")
passed = total = 0
for t in product((0, 1, None), repeat=9):
    total += 1
    T = [t[0:3], t[3:6], t[6:9]]
    rect_ok = all((T[i][j] ^ T[i][l] ^ T[k][j] ^ T[k][l]) == 0
                  for i, k in combinations(range(3), 2) for j, l in combinations(range(3), 2)
                  if None not in (T[i][j], T[i][l], T[k][j], T[k][l]))
    if not rect_ok: continue
    glob = any(all(T[i][j] is None or T[i][j] == (r[i] ^ c[j]) for i in range(3) for j in range(3))
               for r in product((0, 1), repeat=3) for c in product((0, 1), repeat=3))
    passed += not glob
print(f" tables {total} (record 19,683); pass every available rectangle but no global fit: {passed} (record 192)")

print("== F05 invisible variations K_f: translates agree iff x + y in K_f; turn T_a descends iff a in K_f or K_f-perp")
m = 2; N = 16; ok_desc = True; ok_mem = True; nf = 0
rng2 = np.random.default_rng(3)
for _ in range(400):
    f = rng2.integers(0, 3, size=N)
    K = [k for k in range(N) if all(f[x ^ k] == f[x] for x in range(N))]
    Kp = [a for a in range(N) if all(Bf2(a, k, m) == 0 for k in K)]
    cls = {}
    for x in range(N): cls.setdefault(min(x ^ k for k in K), set()).add(x)
    for a in range(N):
        T = lambda x: x ^ (a if Bf2(a, x, m) else 0)
        desc = all(len({min(T(x) ^ k for k in K) for x in c}) == 1 for c in cls.values())
        ok_desc &= desc == (a in K or a in Kp)
    ok_mem &= len(cls) == N // len(K)
    nf += 1
print(f" {nf} random functions on GF(2)^4: descent law {ok_desc}; memory = |V/K_f| classes {ok_mem}")

print("== F07 rim thresholds: alpha = 2 arcsin(1/8); winding w needs n alpha >= 2 pi w")
alpha = 2 * asin(1 / 8)
print(f" alpha = {alpha:.6f}; least n for w = 1: {ceil(2*pi/alpha)} (record: 1-25 impossible); least n for w = 2: {ceil(4*pi/alpha)} (record: 51+ multiple)")
print(f" Bloch entropy H2((1+r)/2): center {1.0}, halfway {(-(0.75)*log2(0.75) - 0.25*log2(0.25)):.3f}, rim 0 (record 1, .811, 0)")

print("== F09 visible mark: W = [[1-p,p],[p,1-p]], m = 1-2p:  I - W^2 = (1-m^2)/2 [[1,-1],[-1,1]]")
ok = all(np.allclose(np.eye(2) - np.array([[1-p, p], [p, 1-p]]) @ np.array([[1-p, p], [p, 1-p]]),
                     (1 - (1 - 2*p) ** 2) / 2 * np.array([[1, -1], [-1, 1]])) for p in np.linspace(0, 1, 21))
print(f" 21 values of p: {ok}")

print("== F10 256 Boolean functions of three fair inputs")
fs = list(product((0, 1), repeat=8))
xs = list(product((0, 1), repeat=3))
def walsh(f, a): return sum((-1) ** (f[i] ^ (sum(ai & xi for ai, xi in zip(a, x)) & 1)) for i, x in enumerate(xs))
bal = [f for f in fs if walsh(f, (0, 0, 0)) == 0]
ci1 = [f for f in bal if all(walsh(f, a) == 0 for a in ((1,0,0),(0,1,0),(0,0,1)))]
ci2 = [f for f in ci1 if all(walsh(f, a) == 0 for a in ((1,1,0),(1,0,1),(0,1,1)))]
aff = [f for f in fs if sum(1 for a in xs if walsh(f, a) != 0) == 1]
print(f" balanced {len(bal)} (record 70); balanced and uncorrelated with each input {len(ci1)} (record 18 'individual + pairwise'?); "
      f"also uncorrelated with each pair XOR {len(ci2)}; affine (one nonzero Walsh value) {len(aff)} (record 16)")

print("== F11 selector law E(s,w) = k - min(k, w, floor((s+w)/m)); example k = 8, m = 8, w = 4")
E = lambda s, w, k, m: k - min(k, w, (s + w) // m)
print(" worst remaining entropy by budget s:", [(s, E(s, 4, 8, 8)) for s in range(0, 41, 4)])
print(" at s = w(m-1): E = k - w for every m >= 2, 1 <= w <= k (k <= 8, m <= 9):",
      all(E(w * (m - 1), w, k, m) == k - w for k in range(1, 9) for m in range(2, 10) for w in range(1, k + 1)))
print(" consistent with Beal B09 (cost m-1 per exposed independent selector): exposing w decisions with w record bits costs w(m-1)")
