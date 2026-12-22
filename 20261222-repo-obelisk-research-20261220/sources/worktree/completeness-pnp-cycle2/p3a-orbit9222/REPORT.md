# Priority 3A Report: Active/Inactive Bordered Rank, 5-Bit Walsh Integrality, and 64-Chart Elimination of Gap-7 Orbit 9222

**Workspace Folder:** `/workspace/completeness-pnp-cycle2/p3a-orbit9222/`

## Deliverables & Verification Artifacts
- `Orbit9222Walsh.lean` (630 lines) · `Orbit9222Walsh.lean.out` (**12 Lean 4.36.0 kernel-checked theorems**, single-file `lean -j1 -DwarningAsError=true`, exit code 0, 0 warnings, 0 `sorry`, 0 `native_decide`, axioms strictly `[propext, Classical.choice, Quot.sound]`)
- `close_orbit9222.py` (920 lines) · `orbit9222_certs.json` (709 KB, 64-chart exact certificate bundle for gap-7 orbit 9222)

---

## 1. Kernel-Checked Lean 4.36.0 Theorems (`Orbit9222Walsh.lean`)

`Orbit9222Walsh.lean` uses Mathlib imports only (`Mathlib.LinearAlgebra.Matrix.Rank`, `Mathlib.Algebra.Field.ZMod`, `Mathlib.LinearAlgebra.Dimension.Constructions`, `Mathlib.LinearAlgebra.FiniteDimensional.Lemmas`), with `set_option autoImplicit false` and `set_option maxHeartbeats 1600000`.

### Part 1 — General Active/Inactive Symplectic Dimension, Cubic Isotropy, and Bordered Rank over `ZMod 2`

For `g` formal AND gates with coefficient labels `c : Fin g → Fin d → Bit`, exterior operand vectors `u0 u1 : Fin g → Fin n → Bit`, cross-gate substitution table `gamma : Fin g → Fin g → Fin 2 → Bit`, and direction `s : Fin d → Bit`, let `w_s = activeCount c s` be the number of active gates (`s · c_i = 1`), `K_s^0 = activeVanishingSubspace c u0 u1 s` the subspace where all active-gate operand dot products vanish, `M_s = pairMatrix c u0 u1 s`, and `T_s = cubicSlope c u0 u1 gamma s`.

1. `activeCount_add_inactiveCount`: `activeCount c s + inactiveCount c s = g`.
2. `activeVanishing_le_ker_pairMatrix`: `K_s^0 ≤ ker(M_s)`.
3. `activeVanishing_two_finrank_bound`: `2 * dim(K_s^0) + 2 * w_s ≥ 2 * dim(ker M_s) + rank(M_s)`.
4. `activeVanishing_dim_ge`: when `rank(M_s) = 2 * d_s`, `dim(K_s^0) + w_s ≥ dim(ker M_s) + d_s`.
5. `cubicSlope_vanishes_on_activeVanishing`: `T_s(k₁, k₂, k₃) = 0` for all `k₁, k₂, k₃ ∈ K_s^0`.
6. `cubicSlope_vanishes_on_ker_when_eq_half_rank`: tight-weight corollary — if `rank(M_s) = 2 * d_s` and `w_s = d_s`, then `K_s^0 = ker(M_s)` and `T_s` vanishes identically on `ker(M_s)^3`.
7. `inactive_bordered_rank_le`: for every `k ∈ K_s^0` and any family of coefficient directions `dirs : Fin r → Fin d → Bit`, the bordered contraction matrix `[[P_{s,k}, V_kᵀ], [V_k, 0]]` factors through the `g - w_s` inactive gates and satisfies `rank([[P_{s,k}, V_kᵀ], [V_k, 0]]) ≤ 2 * (g - w_s)`.

### Part 2 — 5-Bit Label Multiplicity, Parity, and Walsh Integrality (`Fin 32`)

For 5-bit labels `labels : Fin m → Fin 32`, `w_s = activeWeight5 labels s`, `n_c = labelMultiplicity5 labels c`, and `t = totalLabelXor labels`:

8. `sum_activeWeight5_le_448`: for `m = 28`, `∑_{s ≠ 0} w_s ≤ 448`.
9. `sum_activeWeight5_eq_448`: for `m = 28` nonzero labels, `∑_{s ≠ 0} w_s = 448`.
10. `activeWeight5_mod_two`: `w_s % 2 = (if dot5 s (totalLabelXor labels) then 1 else 0)`.
11. `walsh_activeWeight5_eq`: for every nonzero `c : Fin 32`, `∑_{s : Fin 32} (-1)^{s · c} w_s = -16 * n_c`.
12. `walsh_activeWeight5_nonpos_and_dvd16`: for every nonzero `c : Fin 32`, the Walsh sum is `≤ 0` and divisible by `16`.

### Axiom Audit (`Orbit9222Walsh.lean.out`)
Every one of the 12 theorems was checked via `#print axioms` under `leanprover/lean4:v4.36.0` with `-j1 -DwarningAsError=true` and depends exclusively on `[propext, Classical.choice, Quot.sound]`.

---

## 2. Python-Verified 64-Chart Elimination of Orbit 9222 (`close_orbit9222.py` & `orbit9222_certs.json`)

The Python script `close_orbit9222.py` and its saved certificate bundle `orbit9222_certs.json` apply the Part 1 and Part 2 constraints to gap-7 orbit 9222:

- **Target & symmetry coverage:** Orbit 9222 (raw generators `['0', '1', '8', '24', '9^17']`), covering **384 symmetry placements** via **64 charts** (32 charts of prefix ID 130 and 32 charts of prefix ID 136).
- **Order-8 reconstruction & lift verification:** Reconstructs `S_4` through order 8 (`142,917` parity-support points), confirms the raw-coordinate-28 `2^27` constant lift correction on all 64 charts, and verifies all **3,303 exterior lift records per chart** by both recursive moment subtraction and direct centered-cell expansion.
- **Exterior geometry:** Exterior dimension `29`, exterior AND-gate budget `28`, active 5-bit subspace slots `[0, 1, 2, 3, 5]` (slot 4 vanishes identically across `B` and `T` on every chart), giving shared 5-bit weight budget `28 × 16 = 448`.
- **Positive control (`deficient/rank4/full5.json`):** 20 inputs, 19 total ANDs, 16 exterior ANDs, exterior dimension 17. All `4,913` cubic entries matched with `0` mismatches, and all `4,282` kernel vectors satisfied the bordered rank bounds.
- **Per-direction active-gate lower bounds (`w_min_5bit`):** Across all `64 × 31 = 1,984` chart-directions, `d_s ∈ [8, 14]` and `w_min ∈ [9, 16]`; `488 / 1,984` directions fail cubic isotropy on `ker(M_s)^3` (forcing `w_s ≥ d_s + 1` by `cubicSlope_vanishes_on_ker_when_eq_half_rank`), and the remaining lower bounds follow from `activeVanishing_dim_ge` and `inactive_bordered_rank_le`.
- **Parity-adjusted budget split (independently re-checked across all `64 × 32` parity vectors):**
  - `min_parity_budget` histogram: `{440: 4, 442: 8, 446: 16, 450: 16, 452: 12, 454: 4, 460: 4}`.
  - **36 charts** are eliminated by the 448 parity-adjusted budget alone (`min_parity_budget > 448`).
  - **28 charts** have `min_parity_budget ≤ 448` and enter the exhaustive Walsh test.
- **Exhaustive Walsh elimination (28 charts):**
  - **432,772** candidate parity-compatible weight completions checked in total.
  - **432,772** rejected by mod-16 Walsh divisibility (`0` rejected by sign alone after mod-16).
  - **16** completions matched the `RM(2, 5)` 15-bit syndrome filter; all 16 failed mod-16 divisibility.
  - **0 surviving completions**, **0 surviving charts**.

---

## 3. Honest Scope & What Remains Open

1. **Lean vs. Python boundary:**
   - **Kernel-checked in Lean:** All 12 general algebraic theorems in `Orbit9222Walsh.lean` (symplectic active-vanishing dimension, cubic isotropy, tight-weight corollary, bordered rank bound `≤ 2(g - w_s)`, 5-bit budget `≤ 448`, parity law, and exact Walsh multiplicity/mod-16 law).
   - **Verified in Python only:** The `S_4` order-8 reconstruction (`142,917` points), the 64-chart exterior bracket/cubic extraction (`3,303` records/chart), the per-vector bordered rank counts producing `w_min_5bit`, and the exhaustive 432,772-completion Walsh elimination recorded in `orbit9222_certs.json` (parity-adjusted sums independently re-checked in Python). None of the 64-chart JSON data or completion checks are replayed inside the Lean kernel.
2. **Formal-chart model scope:**
   - Both `Orbit9222Walsh.lean` and `close_orbit9222.py` operate in the formal-chart zero-correction-kernel model where exterior brackets `(M_s, T_s)` are generated by `pairMatrix` and `cubicSlope` (quadratic/cubic formal-chart substitution `gamma`).
   - **Still open:** Ruling out realizations with **nonzero correction kernels** (higher-order or non-formal-chart interference outside the `pairMatrix`/`cubicSlope` model), and (if desired) kernel-checking a compact finite certificate replay of the 64 charts inside Lean.
