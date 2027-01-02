"""Reviewer's small independent checks of individual steps of THEOREM.md.

(T3a) singular values of the K x K all-ones upper-triangular matrix vs 1/(2 sin((2k-1) pi/(4K+2))), K <= 300.
(T3b) Theorem 3's chain of inequalities, exactly, for K <= 300 and every r < K: Eckart-Young tail >= the closed form.
(T3c) the ratio of Theorem 3's lower bound to X/r (the 'constant between 1/pi^2 and 1' of line 103-104).
(T2)  m >= 17 is the first m with max_r (m-r)/(4m) * r > 1  (line 96-97).
(P4)  Proposition 4 (ii): best INTEGER split of r cuts versus (sum sqrt X_c)^2 / r and w X / r.
(FU)  fluctuation units without chi <= rho: a product law with (NC) where E Var / Nbar > 1/r and, for (1.2),
      where the bound 4L/r fails although L (2 Nbar + 2X)/r holds (exact, two cells).
Run: python -I misc_checks.py
"""
import itertools
import numpy as np

print("(T3a) singular values of the all-ones upper-triangular matrix")
worst = 0.0
for K in range(1, 301):
    U = np.triu(np.ones((K, K)))
    sv = np.sort(np.linalg.svd(U, compute_uv=False))[::-1]
    k = np.arange(1, K + 1)
    f = 1.0 / (2 * np.sin((2 * k - 1) * np.pi / (4 * K + 2)))
    worst = max(worst, float(np.max(np.abs(sv - f) / f)))
print(f"   max relative deviation over K = 1..300: {worst:.2e}")

print("(T3b) Eckart-Young tail / K  >=  (2K+1)^2/(4 pi^2 K) (1/(r+1/2) - 1/(K+1/2))  for all K <= 300, r < K")
bad = 0
minratio = np.inf
for K in range(2, 301):
    U = np.triu(np.ones((K, K)))
    sv = np.sort(np.linalg.svd(U, compute_uv=False))[::-1]
    for r in range(1, K):
        lhs = float((sv[r:] ** 2).sum()) / K
        rhs = (2 * K + 1) ** 2 / (4 * np.pi ** 2 * K) * (1 / (r + 0.5) - 1 / (K + 0.5))
        if lhs < rhs * (1 - 1e-12):
            bad += 1
        minratio = min(minratio, lhs / rhs)
print(f"   violations: {bad}; min lhs/rhs = {minratio:.4f}")

print("(T3c) Theorem 3 lower bound divided by X/r (X = K), large K")
K = 10 ** 6
for r in (1, 2, 4, 16, 64):
    lb = (2 * K + 1) ** 2 / (4 * np.pi ** 2 * K) * (1 / (r + 0.5) - 1 / (K + 0.5))
    print(f"   r={r:3d}: lower/(X/r) = {lb / (K / r):.4f}   (1/pi^2 = {1 / np.pi ** 2:.4f})")

print("(T2) first m with max over r of (m - r) r / (4 m) > 1")
for m in range(2, 40):
    if max((m - r) * r / (4 * m) for r in range(1, m + 1)) > 1:
        print(f"   m = {m}")
        break

print("(P4) Proposition 4 (ii): integer split")
for (Xc, r) in (([1.0, 1.0], 3), ([1.0, 1.0, 1.0], 4), ([4.0, 1.0], 2), ([1.0] * 5, 6)):
    w = len(Xc)
    X = sum(Xc)
    best = min(sum(x / rc for x, rc in zip(Xc, split))
               for split in itertools.product(range(1, r + 1), repeat=w) if sum(split) == r)
    relax = sum(np.sqrt(Xc)) ** 2 / r
    print(f"   X_c={Xc}, r={r}: best integer sum X_c/r_c = {best:.4f}; (sum sqrt X_c)^2/r = {relax:.4f}; "
          f"w X / r = {w * X / r:.4f}" + ("   <-- integer value exceeds w X / r" if best > w * X / r + 1e-12 else ""))

print("(FU) fluctuation units need chi <= rho (not implied by (NC))")
# two cells, depth 0 (not observed) and depth 1 (observed); eta(x) in {0, k} with prob 1/2 each, independent
for k in (2, 8, 20):
    vals = [0, k]
    Nbar = k            # rho = k/2 per cell
    X = 2 * k * k / 4   # chi = k^2/4 per cell
    # r = 1: M = total; m_0 = eta_1 (y_0 = 1{d >= 1})
    # (1.2) at L = 1, t = 0: Law(Y_0 | eta) = delta_{eta_1}; Law(Y_0 | total = k) = (delta_0 + delta_k)/2;
    # W_2^2(delta_0 or delta_k, that mixture) = k^2/2; P(total = k) = 1/2. One rho-block and one chi-block (r = 1).
    ew2 = 0.5 * k * k / 2
    print(f"   k={k:3d}: (1.2) E W_2^2 / Nbar = {ew2 / Nbar:.3f}   vs claimed 4L/r = 4;   L(2Nbar+2X)/(r Nbar) ="
          f" {(2 * Nbar + 2 * X) / Nbar:.3f}")
    # given total: 0 or 2k -> determined; k -> eta_1 in {0, k} equally
    ev = 0.5 * (k * k / 4)
    print(f"   k={k:3d}: E Var(m_0 | total) / Nbar = {ev / Nbar:.3f}   vs 1/r = 1;   (1.1) bound max chi(B-)/Nbar ="
          f" {k * k / 4 / Nbar:.3f}   X/Nbar = {X / Nbar:.3f}")
print("   (1.1) and both inequalities of (1.2) hold; 'fluctuation units <= 1/r' fails for k > 8 and '<= 4L/r' for k > 16:")
print("   both need chi_x <= rho_x, which (NC) and (IW) do not give (eta in N^V allows multiple occupancy).")

print("(GM) the Gaussian model with covariance diag(chi) does not describe linear decoders for (NC) laws in general")
# independent walkers, one per adjacent pair of depths (2i, 2i+1), each at either depth w.p. 1/2: chi = 1/4 per depth,
# Cov = -1/4 inside a pair ((NC) holds), X = K/4. Sharp-front responses u_c = 1{x >= c}, with NO statistic at all:
for K in (64, 256, 1024):
    Sig = np.zeros((K, K))
    for i in range(0, K, 2):
        Sig[i:i + 2, i:i + 2] = 0.25 * np.array([[1, -1], [-1, 1]])
    worst = max(float(np.ones(K - c) @ Sig[c:, c:] @ np.ones(K - c)) for c in range(K))
    X = np.trace(Sig)
    lb1 = (2 * K + 1) ** 2 / (4 * np.pi ** 2 * K) * (1 / 1.5 - 1 / (K + 0.5)) * 0.25   # Theorem 3's bound, chi = 1/4, r = 1
    print(f"   K={K:5d}: sup_c Var(u_c . xi) with r = 0 statistics = {worst:.3f};  X = {X:.0f};  Theorem 3's r = 1 "
          f"'lower bound' scaled to chi = 1/4: {lb1:.2f}")
print("   so Theorems 2-3 bound linear decoders only for laws whose covariance is diag(chi) (e.g. product laws).")
