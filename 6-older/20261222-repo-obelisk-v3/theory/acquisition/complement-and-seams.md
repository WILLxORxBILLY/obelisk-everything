---
title: Complement Acquisition Theorem, Adaptive Seams, and Additive Cell Measure κ
status: proved-theorem
layer: acquisition
sources:
  - engine/acquisition/complement_acquisition.py
  - engine/acquisition/complement_robust.py
  - engine/acquisition/agent_complement_rank.py
  - engine/checks_2031/check_certified_boundary_acquisition.py
  - engine/checks_2031/check_shannon_seams.py
  - engine/checks_2031/check_information_map_transforms.py
  - theory/acquisition/shannon-seams-and-maxent-hierarchy.md
breaks_ceilings:
  - order3-non-pairwise
---

# Complement Acquisition Theorem, Adaptive Seams, and Additive Cell Measure `κ`

Unifies the **Complement Acquisition Theorem** (`D = η I - T` low-rank recovery by textbook pivoted Cholesky / Nyström, as applied in the Nov 14–21 sprints) with the exact additive cell measure `κ(i, j)` (proved in this repository in [`shannon-seams-and-maxent-hierarchy.md`](shannon-seams-and-maxent-hierarchy.md) §§1–3), the Bayes / cross-ratio seam transforms (`W^c` and `V2`), and the `9b37/` contraction-ray & noninterference theorems.

## 1. The Complement Acquisition Theorem (`D = η I - T`, `engine/acquisition/`)

Many dense full-rank interaction or response matrices `T ∈ ℝ^{n × n}` (`rank(T) = n`, requiring `n²` naive entries or `n` full matrix-vector probes) are **diagonal perturbations of a low-rank deficiency matrix**:

`T = η I - D`, where `D = η I - T ≽ 0` has low rank `r = rank(D) ≪ n`

(for example, precision/inverse-covariance matrices `T = (I + B^⊤ B)⁻¹ = I - B^⊤ (I + B B^⊤)⁻¹ B` where `m = rank(B) ≪ n` footprints couple `n` sites!).

**Theorem (Certified Complement Acquisition, `check_certified_boundary_acquisition.py`):**

*Attribution (added 2026-12-05).* Item 1 is textbook pivoted-Cholesky / Nyström low-rank recovery of a positive semidefinite matrix from its diagonal and `r` pivot columns (for example Harbrecht, Peters & Schneider, *Appl. Numer. Math.* 62 (2012) 428–440; Gittens & Mahoney, *J. Mach. Learn. Res.* 17 (2016)). It is not a new result. It needs the declared `η` and the rank, and pivoted Cholesky itself needs only `O(r²n)` arithmetic, so the dense `O(rn²)` updates below are an implementation choice.

1. **Exact low-rank recovery:** Given a declared scalar baseline `η` and `r` pivoted Cholesky / Nyström steps on `D = η I - T`, exact recovery charges `n + r n - r(r+1)/2` scalar entries (`O(rn)` scalar reads for `r ≥ 1`, dense `O(rn²)` updates, `O(n²)` working storage; e.g., `21` reads on `n = 8, r = 2`), instead of `O(n²)` naive entries.
2. **Log-determinant & entropy error bounds (two distinct bounds):**
   - *Relative spectral perturbation of `T`:* If `‖T^{-1/2}(T̂ - T)T^{-1/2}‖_2 ≤ δ < 1` with perturbation rank `k`, then `|½ log det(T̂) - ½ log det(T)| ≤ -(k/2) log(1 - δ)`. *(The earlier `log(1 + ε / λ_min(T))` formula was false: e.g., `T = 1, T̂ = 0.8, ε = 0.2` gives `½|log 0.8| = 0.1116 > ½ log 1.2 = 0.0912`.)*
   - *Code estimand (`complement_acquisition.py::entropy_error_bound`):* For the different `I - T` entropy estimand under declared `η ∈ (0, 1)` and a one-sided PSD residual `D - D̂ ≽ 0`, `entropy_error_bound` bounds the excess by `∑_{i ∈ G} max(r_ii, 0) / (2(1 - η) ln 2)`.
3. **Robust diagonal-shift recovery (`complement_robust.py` & `check_complement_diagonal_correction.py`):** Under readout noise `σ` and a declared baseline `η` (scanned over a 1D grid), singular-value gap minimization recovers `(η, rank(D))` stably, tested across 29 unit tests in [`engine/acquisition/`](../../engine/acquisition/test_complement_acquisition.py).
4. **Difference-set separation criterion:** For admissible writes `W`, an observation operator `L_obs` (distinct from roughness `L`), and an equivalence subspace `N` of differences, `L_obs w = L_obs w' ⇒ w - w' ∈ N` holds if and only if `(W - W) ∩ ker L_obs ⊆ N`. (Testing individual writes against zero is insufficient when `W` is not a linear subspace.)

## 2. Additive Nonnegative Cell Measure `κ(i, j)` & Pooled Binary Search

Sample ordered boundary heights `c_1 < c_2 < … < c_n` in `[0, 1)` on one meridian with boundary random variables `U_1, …, U_n ~ P`. Each discrete cell `(i, j)` (`i < j`, setpoints `a = c_j, b = c_i`) carries conditional mutual information:

`κ(i, j) = I(U_i ; U_j | U_{i+1}, …, U_{j-1}) ≥ 0`.

1. **Rectangle additivity:** For ordered index intervals `A < B` separated by `M`, `I(U_A ; U_B | U_M) = ∑_{i ∈ A, j ∈ B} κ(i, j)`.
2. **Total correlation:** `TC(U) = ∑_i H(U_i) - H(U) = ∑_{i < j} κ(i, j)`.
3. **Discrete wave operator (`-∂_a ∂_b S`):** With `S(i, j) = H(U_i, …, U_j)`, `κ(i, j) = -[S(i, j) - S(i, j-1) - S(i+1, j) + S(i+1, j-1)]`.
4. **Markov order = departure support:** `P` is Markov of order `k` iff `κ(i, j) = 0` for all `j - i > k`. Departure `d = a - b` is literally the **range of direct dependence**.
5. **Parity visibility at large departure:** For `U_3 = U_1 ⊕ U_2`, `κ(1, 2) = κ(2, 3) = 0` and `κ(1, 3) = 1` bit.
6. **Pooled adaptive search (`Proposition 6`):** Because `κ ≥ 0` has zero cancellation, finding a dependent pair among `n(n-1)/2` cells takes at most `2 ⌈log_2 n⌉` adaptive pooled tests vs. `≥ (n-2)/2` predetermined tests. *(Added 2026-12-05.)* The adaptive upper bound follows from rectangle additivity (item 1): search prefixes by total correlation, then the suffix of the located column. The `≥ (n−2)/2` lower bound for predetermined tests is **not proved in this repository**. Its cited source, `Downloads/obelisk_invariants_report.md`, is outside the repository, and no in-repository text defines the admissible class of predetermined tests. Under the natural model (rectangle tests `I(U_A; U_B | U_M)` with contiguous `A < M < B`) the bound is plausible by endpoint counting, and a brute-force check for `n ≤ 8` during the 2026-12-05 review agreed, but the proof is not written out.

The chain-rule proofs, the exact KL cost of dropping context before `b_j`, and the endpoint-restricted order split of one spanning cell are in [`shannon-seams-and-maxent-hierarchy.md`](shannon-seams-and-maxent-hierarchy.md). Items 1–3 are its §§1–2; item 4 is the case `b_j = max(1, j − k)` of its §3 truncation theorem (a law is Markov of order `k` exactly when that truncation costs nothing); item 5 is a direct computation. These replace the earlier citation of `Downloads/obelisk_invariants_report.md` Theorem 2, a file outside the repository. The `κ` decomposition is the chain rule for total correlation (Watanabe 1960) and is not new.

## 3. Information-Map Transforms (`W^c`, Log Cross-Ratio `V2`, and RG Survival)

- **Bayes complement transform `W^c` (`check_information_map_transforms.py`):** Maps boundary log-likelihood ratios across `(a, b)` intervals while preserving the Markov seam identity `KL(p ‖ q_glue) = I(L ; R | M)`.
- **Log Cross-Ratio Fix for Claim 36 (`OBELISK_SYNTHESIS/fold_in/` `V2`):** Raw differences of pointwise mutual information are not marginal-invariant; the mixed second difference of log-probabilities (the **log odds ratio / interaction information** `V2(a, b) = log p(1,1)p(0,0) / [p(1,0)p(0,1)]`) is the unique marginal-invariant 2-point interaction coordinate on the `(a, b)` lattice.
- **Bény–Osborne RG Survival Ratio & `9b37/` Theorems:** Under coarse-graining / apex contraction `T_c`, the surviving mutual-information fraction `η_s(v) = I_coarse / I_fine ∈ [0, 1]` decays monotonically along contraction rays (`exp04`), while disjoint meridian sectors with conditional independence satisfy exact noninterference and shared-validation variance reduction (`exp06`).
