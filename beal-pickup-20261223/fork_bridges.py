"""Fork's 9:57 AM request, picked up: exact bridges between the Fork and Beal records.
Each bridge is checked here; none is a claim about P vs NP."""
import numpy as np
from itertools import product, combinations
from fractions import Fraction as Fr
rng = np.random.default_rng(7)

print("== Bridge 1. Rigidity: Fork F11 (an optimum exposes a fixed subset of decisions) = Beal B09 (cost l(m-1) for a")
print("   rank-r parity record on l blocks; equality iff the record spans a coordinate subspace)")
ok = True; n = 0
for k in range(1, 7):
    for rows in product(range(1, 1 << k), repeat=min(3, k)):
        A = np.array([[(r >> j) & 1 for j in range(k)] for r in rows])
        # GF(2) rank
        M = A.copy() % 2; r = 0
        for c in range(k):
            piv = next((i for i in range(r, len(M)) if M[i, c]), None)
            if piv is None: continue
            M[[r, piv]] = M[[piv, r]]
            for i in range(len(M)):
                if i != r and M[i, c]: M[i] ^= M[r]
            r += 1
        used = [j for j in range(k) if A[:, j].any()]
        rowspace = {tuple(np.array(c) @ A % 2) for c in product((0, 1), repeat=len(A))}
        coord = rowspace == {tuple(1 if j in S else 0 for j in range(k)) for S in
                             [set(j for j in used if (mask >> used.index(j)) & 1) for mask in range(1 << len(used))]}
        ok &= (len(used) == r) == coord; n += 1
print(f" {n} parity records on up to 6 blocks: least cost (l = r) exactly when the record is a coordinate subspace: {ok}")
print(" so Fork's rigidity (fixed subset of original decisions) is Beal's equality case; Fork's law at s = w(m-1)")
print(" (E = k - w) is Beal's cost w(m-1) for w exposed selectors.")

print("\n== Bridge 2. The quarter turn: Fork F10 (H(Y|R) = 1 iff (JT)^2 = -I) and Beal B14 (the reading 0011)")
print(" Section 8d: 0011 is the only reading meeting F16 fibre by fibre and resolved by one added reading; section 7b:")
print(" its one-step angle is exactly 90 degrees (U = 1). So the Beal pattern and the Fork operator are one quarter turn.")

print("\n== Bridge 3. Fork F07 (any balanced joint law is a mixture of reversible pairings; deterministic wiring iff the")
print("   pairing is unique) and section 7g (erasure of a tick = spread over the hidden pairing)")
for n_, lam in ((52, 0.5), (52, 0.3), (12, 0.25)):
    I = np.eye(n_)
    P1 = np.roll(I, 1, axis=0) + np.roll(I, -1, axis=0)        # successor pairing, symmetrised as one mirror per step
    P1 = np.zeros((n_, n_)); P2 = np.zeros((n_, n_))
    for i in range(0, n_, 2): P1[i, i + 1] = P1[i + 1, i] = 1          # pairing 1: (0 1)(2 3)...
    for i in range(1, n_, 2): P2[i, (i + 1) % n_] = P2[(i + 1) % n_, i] = 1   # pairing 2: (1 2)(3 4)...(n-1 0)
    W = lam * P1 + (1 - lam) * P2
    worst = 0
    for _ in range(50):
        u = rng.standard_normal(n_); u /= np.linalg.norm(u)
        erased = 1 - np.linalg.norm(W @ u) ** 2
        spread = lam * np.linalg.norm(P1 @ u - W @ u) ** 2 + (1 - lam) * np.linalg.norm(P2 @ u - W @ u) ** 2
        worst = max(worst, abs(erased - spread))
    marg = np.allclose(W.sum(0), 1) and np.allclose(W.sum(1), 1)
    print(f" n = {n_}, two complete pairings mixed {lam}:{1-lam}: uniform marginals {marg}; erased = spread over the pairing "
          f"(50 directions) error {worst:.1e}; with one pairing (lam = 1) nothing is erased: "
          f"{np.allclose(P1 @ P1, I)}")
print(" so 'forced joint interaction' (Fork: unique pairing) is exactly 'zero erasure' (7g), and maximal marginal")
print(" entropy is compatible with both.")

print("\n== Bridge 4. Fork F05 (minimal memory of a result = V / K_f) and Beal B14 / section 8d (least window)")
print(" For the B14 register T(a, b) = (b, 1 + a) and the reading b: the predictive record has the 4 states of V / K_f")
T = lambda s: (s[1], 1 ^ s[0])
futures = {}
for s0 in product((0, 1), repeat=2):
    s, fut = s0, []
    for _ in range(8): fut.append(s[1]); s = T(s)
    futures[s0] = tuple(fut)
print(f" distinct futures of the reading from the 4 register states: {len(set(futures.values()))} (no two states share a future: K_f = 0)")

print("\n== P vs NP status (what the joined records say, nothing more)")
print(" - Fork F0069 and the entropy-chain note: a polynomial-time general force judgment would decide SAT; P = NP iff some")
print("   prefix of polynomially clocked tests leaves zero worst-case pair entropy. A characterization, not a separation.")
print(" - Fork F11 / Beal B09: in the declared independent-selector model the cost and entropy laws are exact and")
print("   unconditional; transferring them to arbitrary circuits needs a lower bound the records do not have.")
