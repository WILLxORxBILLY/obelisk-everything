# Track 4 Report: Vector-Valued Quadratic Boolean Reuse (P15) & Barg–Zémor Symmetric Rank-1 Distance Matrix (P14)

**Status:** Lean 4.36.0 kernel-verified core algebraic theorems and finite certificates (`QuadraticReuseAndBargZemor.lean`, 31 exported theorems, `-DwarningAsError=true`, exit code 0; axioms verified in `QuadraticReuseAndBargZemor.lean.out`), paired with the exact Python/SAT/SWAR census outputs (`p15_census_results.json`, `barg_zemor_results.json`).

---

## 1. Kernel-Checked in Lean 4.36.0 (`QuadraticReuseAndBargZemor.lean`)

All 31 exported theorems compile cleanly under `leanprover/lean4:v4.36.0` with `-DwarningAsError=true`, zero `sorry`/`admit`/`native_decide`/`unsafe`/`extern`/`implemented_by`/`csimp`, no new axioms, and no check-skipping `set_option`. Every theorem's `#print axioms` output is `[propext, Classical.choice, Quot.sound]`.

### Part A — Unrestricted XOR-AND DAGs and Vector-Valued Quadratic Reuse (P15)
1. **General Algebraic Framework (all `n, s`):**
   - `first_gate_decomposable`: In any unrestricted XOR-AND DAG with `s ≥ 1` gates (allowing arbitrary nonlinear feedback from earlier gates and Boolean idempotence), gate `g₀` is always a product of two affine forms.
   - `zero_defect_first_gate_mem`: If an `s`-dimensional subspace `Q ≤ BoolFn n ⧸ Aff` is contained in the span of the `s` gates of an unrestricted `s`-AND DAG, then `π(g₀) ∈ Q` and `π(g₀) ≠ 0`.
   - `zero_defect_obstruction`: If `dim Q = s ≥ 1` and `Q` contains no nonzero decomposable quadratic form, no unrestricted `s`-AND DAG computes `Q` (`c_and(Q) ≥ s + 1`).
   - `altMatrix_decomposable_rank_le_two`: For any `n`, every decomposable quadratic form has second-derivative alternating matrix of `𝔽₂`-rank at most 2.
   - `zero_defect_obstruction_of_rank_gt_two`: If every nonzero element of `Q` (`dim Q = s ≥ 1`) has alternating rank `> 2`, no unrestricted `s`-AND DAG computes `Q`.
2. **`GFMul_3 : 𝔽₈ × 𝔽₈ → 𝔽₈` (mod `z³ + z + 1`, `n = 6, m = 3`):**
   - `gfmul3_all_nonzero_inv` & `gfmul3_all_nonzero_rank_six`: Every nonzero linear combination of the three output quadratic forms `(c₀, c₁, c₂)` has an explicit `6 × 6` inverse over `𝔽₂`, hence full alternating rank 6.
   - `gfmul3_finrank_eq_three`: `dim Q(GFMul_3) = 3`.
   - `gfmul3_no_three_and_dag`: No unrestricted 3-AND DAG computes `GFMul_3` (`c_and(GFMul_3) ≥ 4`).
   - `gfmul3_six_and_quadratic_witness`: Explicit 6-AND Karatsuba quadratic circuit computing `(c₀, c₁, c₂)` identically on `𝔽₂⁶` (`c_and^(2)(GFMul_3) ≤ 6`).
3. **`n = 5` `Gr(3, 10)` Orbit 3 (`rep = [70, 34, 24]`):**
   - `orbit3_all_nonzero_subdet_one` & `orbit3_all_nonzero_rank_ge_four`: Every nonzero linear combination of the three basis forms has a `4 × 4` principal submatrix of determinant 1, hence alternating rank `≥ 4` (`#decomp = 0`).
   - `orbit3_finrank_eq_three`: `dim Q(Orbit 3) = 3`.
   - `orbit3_no_three_and_dag`: No unrestricted 3-AND DAG computes Orbit 3 (`c_and ≥ 4`).
   - `orbit3_five_and_quadratic_witness`: Explicit 5-AND quadratic circuit computing Orbit 3 (`c_and^(2) ≤ 5`).

### Part B — Barg–Zémor Symmetric Rank-1 Distance Matrix `M^(m)` & Perfect-Matching Cohomology (P14)
1. **General Structure for All `m`:**
   - `outerProd_injective`: Over `𝔽₂`, `v ↦ v vᵀ` is injective on `𝔽₂ᵐ`.
   - `bzIndicator_support_card`: `|{A ∈ Sym_m(𝔽₂) : rank(A) ≤ 1}| = 2^m`.
   - `bzMatrix_transpose`: `M^(m)` is symmetric.
   - `bzMatrix_sq_eq_zero`: For all `m ≥ 1`, `(M^(m))² = 0` over `𝔽₂`.
   - `bzMatrix_rank_le_half`: For all `m ≥ 1`, `2 * rank_{𝔽₂}(M^(m)) ≤ 2^{m(m+1)/2}` (universal nilpotent upper bound).
2. **Exact Kernel-Verified Ranks for `m = 1, 2, 3`:**
   - `bzMatrix1_rank`: `rank_{𝔽₂}(M^(1)) = 1` (out of `2`).
   - `bzMatrix2_rank`: `rank_{𝔽₂}(M^(2)) = 4` (out of `8`).
   - `bzMatrix3_rank`: `rank_{𝔽₂}(M^(3)) = 28` (out of `64`), proved via an explicit rank-28 factorization `M^(3) = A · B` (`64 × 28` by `28 × 64`) and an explicit `28 × 28` invertible minor, checked through a kernel-proved bitmask-XOR bridge without `native_decide`.
3. **Perfect-Matching Cochain Complex `(O_{2r}, μ_{PM, 2r})`:**
   - `exterior_mul_self_eq_zero`: For all `E`, any `μ ∈ O_E = 𝔽₂[Y_0,…,Y_{E-1}]/(Y_e²)` with `μ(∅) = 0` satisfies `μ * μ = 0`.
   - `pm4_diff_sq_zero`: `(d_{PM, 4})² = 0` on `O_4` (`64 × 64`).
   - `pm4_slice0_rank` through `pm4_slice4_rank` & `pm4_total_rank_and_cohomology`: Exact graded slice ranks `[1, 6, 14, 6, 1]` (total rank `28 / 64 = 0.4375`) and unique nonvanishing cohomology `dim H³(O_4, μ_{PM, 4}) = 8` (`H^j = 0` for `j ≠ 3`).

---

## 2. Exact Python / SAT / SWAR Computations (Not Kernel-Checked in Lean)

### Part A (`hunt_p15.py` → `p15_census_results.json`)
- **Complete `n = 4` orbit census** (19 `GL_4(𝔽₂)`-orbits, 2,824 subspaces across `m = 1..6`): `c_and(Q) = c_and^(2)(Q)` on 100% of subspaces (checked via Zero-Defect + Cadical195 SAT on the two `m = 3, c_and^(2) = 4` orbits).
- **Complete `n = 5` census** (22 `GL_5(𝔽₂)`-orbits of `Gr(3, 10)`, Burnside sum `6,347,715`):
  - Unique `c_and^(2) = 5` orbit (Orbit 3, `|Stab| = 168`, `#decomp = 0`) ruled out at `s = 4` by Cadical195 SAT across all 4 stabilizer orbits of Gate 1.
  - `Gr(4, 10)` unique `c_and^(2) = 6` orbit `Q_* = (70, 34, 24, 1)` ruled out at `s = 5` by SWAR Hasse-jet saturation (0 Gate-4 survivors).
  - `Gr(5, 10)` `c_and^(2) = 7` seeds all have `#decomp = 0`.
- **Universal `s ≤ 3` SWAR census on `n = 6`**: all `7,490` distinct unrestricted 3-AND quadratic wire spaces yield 0 counterexamples to `c_and(F) = c_and^(2)(F)`.
- **`GFMul_3` (`n = 6, m = 3`)**: Python script reports `MC_and(GFMul_3) = c_and^(2)(GFMul_3) = 6` (beyond the Lean-proved `4 ≤ c_and ≤ c_and^(2) ≤ 6`).

### Part B (`barg_zemor_rank.py` → `barg_zemor_results.json`)
| `m` | `D` | `2^D` | `anf_deg` | `|supp(ANF)|` | `|Down(supp)|` | Off-diag block rank | Block LB | Exact `rank_{𝔽₂}(M^(m))` | CLP/Zabokritskiy UB |
|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| 1 | 1 | 2 | 0 | 1 | 1 | 0 | 0 | **1** (Lean) | 1 |
| 2 | 3 | 8 | 2 | 3 | 5 | 1 | 4 | **4** (Lean) | 4 |
| 3 | 6 | 64 | 4 | 23 | 45 | 2 | 16 | **28** (Lean) | 29 |
| 4 | 10 | 1,024 | 8 | 375 | 809 | 28 | 448 | **448** (Python) | 512 |
| 5 | 15 | 32,768 | 12 | 12,211 | 28,217 | 350 | 11,200 | **13,658** (Python) | 14,893 |
| 6 | 21 | 2,097,152 | 18 | 788,859 | 1,914,733 | 13,196 | 844,544 | *open* | 1,048,576 |

- **Perfect-Matching Cohomology** (Python):
  - `m = 2`: total PM rank `1 / 2`, all `H^j = 0`.
  - `m = 4`: total PM rank `28 / 64 = 0.4375`, `dim H³ = 8` (Lean-verified).
  - `m = 6`: total PM rank `12,976 / 32,768 ≈ 0.3960`, cohomology dims `H^4..H^11 = [6, 132, 945, 2325, 2325, 945, 132, 6]`.

---

## 3. Open / Not Formalized in Lean

- **P15 higher-defect lower bounds in Lean:** The 1-defect (`s = 4`) exclusion for `n = 5` Orbit 3, the 2-defect (`s = 5`) exclusion for `GFMul_3` (`c_and(GFMul_3) = 6`), the full `n = 4, 5` orbit censuses, and the universal `s ≤ 3, 4` SWAR enumerations are verified in Python/SAT only, not in Lean.
- **P14 larger `m`:** Exact ranks for `m = 4` (`448`) and `m = 5` (`13,658`), the independent-set parity ANF theorem, and the unit-factored ideal / off-diagonal block lower-bound theorem are verified in Python only. Exact `rank_{𝔽₂}(M^(6))` remains open (sandwiched in `[844,544, 1,048,576]`, or `≤ 951,990` per the script's tighter bound).
