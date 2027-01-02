import random
from quad import *
rng = random.Random(3); m = 2; n = 4; B = Bform(m)
A = [0]*n
for i in range(n):
    for j in range(i+1, n):
        if rng.random() < 0.5: A[i] |= 1 << j; A[j] |= 1 << i
turns, S, P = realize(m, A, rng)
Pinv = inverse(P, n); S0 = mat_mul(Pinv, mat_mul(S, P))
print("S0 cols", [bin(c) for c in S0])
# hyperbolic Gram check
print("Gram a_i,b_j:", [[B(P[i], P[m+j]) for j in range(m)] for i in range(m)], "a,a:", [[B(P[i],P[j]) for j in range(m)] for i in range(m)], "b,b:", [[B(P[m+i],P[m+j]) for j in range(m)] for i in range(m)])
# check S is B-selfadjoint and alternating
J = [(1 << (i ^ 1)) for i in range(n)]
print("beta check:", all(B(1<<i, mat_vec(S, 1<<j)) == ((A[i]>>j)&1) for i in range(n) for j in range(n)))
# build R0 from the turns in hyperbolic coordinates and check
T = [S0[j] & ((1 << m) - 1) for j in range(m)]
H = sym_similarity(T, m, rng); Lm = inverse(H, m); Km = mat_mul(H, T)
Bh = lambda u, v: bin((u & ((1<<m)-1)) & (v >> m)).count("1") + bin((u >> m) & (v & ((1<<m)-1))).count("1") & 1
def prod_h(tl):
    R = ident(n)
    for v in tl: R = [c ^ (v if Bh(v, c) else 0) for c in R]
    return R
Nt = sym_turns(Lm, m, "a"); Mt = sym_turns(Km, m, "b")
N = prod_h(Nt); M = prod_h(Mt)
print("L", [bin(c) for c in Lm], "N cols", [bin(c) for c in N])
print("K", [bin(c) for c in Km], "M cols", [bin(c) for c in M])
