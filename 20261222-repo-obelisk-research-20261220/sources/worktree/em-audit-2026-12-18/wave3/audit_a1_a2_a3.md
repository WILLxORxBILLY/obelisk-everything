# Hostile Audit Report: A1, A2, A3

**Auditor**: Cold Referee & Lean 4.36.0 Auditor  
**Date**: 2026-12-19  
**Toolchain**: `leanprover/lean4:v4.36.0` (`lean -j1 -M 8192 -DwarningAsError=true`)  
**Vacuity Suite**: `lean_vacuity_guard` (`obelisk-v7-ship/vacuity-suite`)  
**Network Calls**: 0  

---

## Executive Summary & Verdicts

| Target | Lean Cold-Compile | `#print axioms` | `lean_vacuity_guard` | Python Reproduction | Verdict |
| :--- | :--- | :--- | :--- | :--- | :--- |
| **A1** (`A1-conceptual-proof-dual-polar-space`) | **FAIL** (`Probe.lean`, exit 1) | **FAIL** (`sorryAx` on `classification_from_local_doily`) | 3 `uninhabited-carrier` warnings (`IsSubspace`, `IsGenerator`, `IsLineSet`) | **PASS** (`python3.12 -B`, 3.31s) | **NEEDS FIX** |
| **A2** (`A2-sibson-variational-equality`) | **FAIL** (`Probe.lean`, exit 1) | **FAIL** (`sorryAx` on 3 trailing theorems; 28 core theorems clean) | 4 benign `lookup-wrapper` warnings (`Bool` marginals) | **PASS** (`/usr/bin/python3 -B`; `python3.12` lacks `numpy`) | **NEEDS FIX** |
| **A3** (`A3-quadratic-and-general-ecc`) | **SPLIT**: `Probe.lean` **PASS** (exit 0); `GeneralECC.lean` **FAIL** (exit 1) | `Probe.lean`: **PASS** (all 14 clean); `GeneralECC.lean`: **FAIL** (`sorryAx` on 5 theorems) | **PASS** (0 findings on both files) | **PASS** (`/usr/bin/python3 -B`; `python3.12` lacks `numpy`) | **NEEDS FIX** (`Probe.lean` is `LOCAL-VERIFIED`; `GeneralECC.lean` needs fix) |

---

## A1: `A1-conceptual-proof-dual-polar-space`

### 1. Lean Cold-Compilation & `#print axioms`
- **File**: `/Users/will/Developer/obelisk-v6-wt/open-probs-filed/A1-conceptual-proof-dual-polar-space/Probe.lean`
- **Result**: **FAILED** (exit code 1, duration 1m05s).
- **Errors**: Multiple tactic and type errors across lines 3343–4834, including:
  - `Probe.lean:3343:68`: `Tactic rewrite failed: Did not find an occurrence of the pattern add ?x ?x`
  - `Probe.lean:3392:11`: `Expected type must not contain free variables: 0 ≤ sumInt [] f`
  - `Probe.lean:3482:38`, `3484:6`, `3489:38`, `3491:6`, `3501:6`, `3514:25`, `3518:25`: tactic/type mismatches and `simp` no-progress errors.
  - `Probe.lean:4642:57`, `4724:54`, `4735:56`, `4827:55`, `4829:74`, `4833:85`, `4834:53/57`: unsolved goals and `unknown tactic`.
- **Axioms**:
  - `'DualPolarProof.Oct.classification_from_local_doily' depends on axioms: [sorryAx]` (contradicting the file header claim at line 12: `No external imports, no sorry, no admit, no native_decide.`).

### 2. `lean_vacuity_guard`
- 3 `uninhabited-carrier` findings:
  - `Probe.lean:953` (`sumInt_subspace_chi`, parametric `IsSubspace`)
  - `Probe.lean:1081` (`generator_self_orth`, parametric `IsGenerator`)
  - `Probe.lean:2406` (`coplanar_of_V`, parametric `IsLineSet`)

### 3. Verbatim Comparison vs. arXiv (`scratch/arxiv/main.tex`) & `scratch/problem.json`
- `problem.json` asks for a direct conceptual proof that the local doily ruling conditions (`prop:ruling`) force the optimal violated sets of $Q^+(7,2)$ to be isomorphic to $DW(5,2)$ (`thm:dw`), potentially via the Lagrangian Grassmannian map from planes of $W(5,2)$ to points of $Q^+(7,2)$.
- `Probe.lean` attempts to formalize this via split octonions (`Oct`), triality, and `classification_from_local_doily`, but the Lean proof is incomplete/broken and relies on `sorryAx`.

### 4. Python Reproduction
- **Command**: `PYTHONDONTWRITEBYTECODE=1 python3.12 -B .../reproduce_dual_polar_proof.py` (from `cwd=tmp_a123/`)
- **Result**: **PASS** (exit code 0, 3.31s). All 7 verification blocks passed (135 points, 1575 lines of $Q^+(7,2)$, 270 generators, 240 Lagrangian Grassmannian maps, $O^+(8,2)$ orbit of size 240, 61,440 optimal assignments, Condition (R) on all 40,320 doilies).

### 5. Verdict for A1: **NEEDS FIX**
`Probe.lean` fails cold-compilation and `classification_from_local_doily` depends on `sorryAx`.

---

## A2: `A2-sibson-variational-equality`

### 1. Lean Cold-Compilation & `#print axioms`
- **File**: `/Users/will/Developer/obelisk-v6-wt/open-probs-filed/A2-sibson-variational-equality/Probe.lean`
- **Result**: **FAILED** (exit code 1, duration 2m11s).
- **Errors**:
  - `Probe.lean:5808:7`: `error: typeclass instance problem is stuck: Fintype ?m.2246` (inside `dsbs_alpha3_collapse_iff`).
  - `Probe.lean:6025:12`: `error: Tactic rewrite failed: Did not find an occurrence of the pattern a ^ 3 * (x ^ (3 / 2) / a ^ 3 - 1 - 3 / 2 * (x / a ^ 2 - 1))` (inside `bernId_oneFifth_inf_RN_strict_sep`).
- **Axioms**:
  - 28 core theorems (including `ratioRN_le_sibsonExp`, `ratioPMF_le_sibsonExp`, `equality_in_sup_iff_indep_RN`, `equality_in_sup_iff_indep_PMF`, `ratioRNGen_le_sharpGenBound`, `ratioPMFGen_le_sharpGenBound`, `exists_exact_attaining_kernel_inf`, `maurey_pietsch_sibson_duality`, `blockIndep_sup_pmf_eq_boundA`, `sup_pmf_eq_boundA_iff_blockIndep`, `ratioRNInf_le_sibsonExp`) depend ONLY on `[propext, Classical.choice, Quot.sound]`.
  - 3 trailing theorems depend on `sorryAx` due to the compilation failures above:
    - `SibsonVariational.dsbs_alpha3_collapse_iff`: `[propext, sorryAx, Classical.choice, Quot.sound]`
    - `SibsonVariational.dsbs_quarter_alpha3_bounds`: `[propext, sorryAx, Classical.choice, Quot.sound]`
    - `SibsonVariational.bernId_oneFifth_inf_RN_strict_sep`: `[propext, sorryAx, Classical.choice, Quot.sound]`

### 2. `lean_vacuity_guard`
- 4 `lookup-wrapper` findings (`Probe.lean:1757` `dsbs_Px`, `1761` `dsbs_Py`, `4120` `bernId_Px`, `4125` `bernId_Py`). These are benign marginal-computation lemmas on `Bool` (`cases x <;> simp`), not vacuous main theorems.

### 3. Verbatim Comparison vs. arXiv (`source/tex/main.tex`) & `source/problem.json`
- `source/tex/main.tex` (`thm:markovChainRepresentation`, `eq:varRepresProb`, lines 2138–2140) states:
  $$\exp\left(\frac{\alpha-1}{\alpha} I_\alpha(X,Y)\right) \ge \sup_{U: U-X-Y} \frac{\mathbb{E}_{P_Y}[\|P_{U|Y}\|_{L^\alpha(P_U)}]}{\|\|P_{U|X}\|_{L^\beta(P_X)}\|_{L^\alpha(P_U)}}, \quad \beta = \frac{\alpha}{\alpha-1}.$$
- `Probe.lean` faithfully formalizes `sibsonExp` ($\exp(\frac{\alpha-1}{\alpha} I_\alpha(X,Y))$), proved equal to the channel formula in `sibsonExp_eq_channel_form`, and formalizes both possible readings of the notation in `eq:varRepresProb` (`ratioRN` using Radon–Nikodym densities and `ratioPMF` using conditional PMFs).
- `equality_in_sup_iff_indep_RN` and `equality_in_sup_iff_indep_PMF` prove that for any finite $\alpha > 1$, the supremum equals $\exp(\frac{\alpha-1}{\alpha} I_\alpha(X,Y))$ iff $X \perp Y$.

### 4. Python Reproduction
- **Command**: `PYTHONDONTWRITEBYTECODE=1 /usr/bin/python3 -B .../reproduce_sibson_variational.py` (from `cwd=tmp_a123/`; `python3.12` failed with `ModuleNotFoundError: No module named 'numpy'`).
- **Result**: **PASS** (exit code 0). Rational certificates, 14,400-trial $(r, \alpha)$ phase diagram stress test (0 violations), $r = \infty$ tests (max error `8.88e-16`), and Maurey–Pietsch–Sibson strong duality (11 cases, max gap `7.18e-08`) all passed.

### 5. Verdict for A2: **NEEDS FIX**
The main characterization theorems compile cleanly, but `Probe.lean` fails cold-compilation at lines 5808 and 6025, leaving 3 trailing theorems dependent on `sorryAx`.

---

## A3: `A3-quadratic-and-general-ecc`

### 1. Lean Cold-Compilation & `#print axioms`
- **File 1 (`Probe.lean` — Quadratic ECC)**:
  - **Result**: **PASS** (exit code 0, `-DwarningAsError=true`, duration 19s).
  - **Axioms**: All 14 `#print axioms` theorems (`walsh_zero_eq_two_pow_sub_two_wt`, `deBruijn_mul_transpose`, `deBruijn_eigenvalue_normSq`, `trace_deBruijn_pow`, `reducedRulesMatrix_charpoly`, `expandedRulesMatrix_charpoly`, `core_has_incoming_core_edge`, `matrix_trace_pow_eq_sum_roots_charpoly_pow`, `quadratic_easy_coefficients_theorem`, `quadratic_ecc_equation_6`, `weight_satisfies_charpoly_recurrence`, `unique_backward_extension`, `corrected_appendix_E2_E3_identity`, `no_collision_for_large_n`) depend ONLY on `[propext, Classical.choice, Quot.sound]`.
- **File 2 (`GeneralECC.lean` — General Arbitrary-Degree ECC)**:
  - **Result**: **FAILED** (exit code 1, duration 13m31s).
  - **Errors**: Multiple tactic, type, and heartbeat errors at lines 1684, 1686, 2156, 2158, 2171, 2174, 2484, 2584 (`failed to synthesize IsReduced (ZMod 2)[X]`), 2587 (`Unknown identifier genCore_card_le`), 2598 (heartbeat timeout), 2861, 2887 (heartbeat timeout), 2952, 3031.
  - **Axioms**: `general_easy_coefficients_theorem` and 15 other theorems depend only on `[propext, Classical.choice, Quot.sound]`, **but** 5 theorems (`general_zero_stripped_recurrence`, `general_nonvanishing_of_nonconstant`, `general_eigenvalue_norm_lt_two`, `general_exponential_balancedness_bound`, `general_generating_function_cauchy`) depend on `sorryAx` (and `general_generating_function_cauchy` also depends on `GeneralECC.genReducedW_charpolyRev_eq_one_add_two_half`).

### 2. `lean_vacuity_guard`
- **Result**: **PASS** — 0 findings on `Probe.lean` and 0 findings on `GeneralECC.lean`.

### 3. Verbatim Comparison vs. arXiv (`src/arxiv/CusickQuadraticRS.tex`) & `src/problem.json`
- `CusickQuadraticRS.tex` Conjecture 1 (`\label{ECC1}`, lines 244–251) and `src/problem.json` state that for any quadratic RS Boolean function $f^{(m)} = f(Q_m)$ with $T = \max(t_i - 1)$, the rules matrix $r(f^{(m)})$ of size $2^T + 1$ has eigenvalues $2$ and $\{\eta_j\}_{j=1}^{2^T}$ (repeating roots of $m_f$ by their multiplicity in $c_f$), and for all $n \ge 1$,
  $$\text{wt}(f_n) = 2^{n-1} - \sum_{j=1}^{2^T} \frac{1}{2} \eta_j^n.$$
- `Probe.lean` matches this verbatim:
  - `affineQuadRS S c₁ c₀ n` models cyclic quadratic RS functions with shift set $S$ (so $M = \max S = T$), linear bit $c_1$, and constant bit $c_0$.
  - `reducedRulesMatrix M S c₁` has size $(2^M + 1) \times (2^M + 1)$ and `reducedRulesMatrix_charpoly` proves its charpoly is $(X - 2) \cdot \text{charpoly}(B)$.
  - `quadratic_easy_coefficients_theorem` and `quadratic_ecc_equation_6` prove Equation (6) for all $n \ge 1$ without assuming $m_f = c_f$.

### 4. Python Reproduction
- **Commands** (from `cwd=tmp_a123/`, using `/usr/bin/python3 -B`; `python3.12` lacks `numpy`):
  - `reproduce_general_ecc.py`: **PASS** (exit code 0, 9.15s). Verified 314 arbitrary-degree RS families and 4,396 brute-force $(f, n)$ instances ($n=1..14$, max spectral error `1.492e-10`), plus $n=1..20$ benchmarks and Kronecker dilation law.
  - `reproduce_quadratic_ecc.py`: **PASS** (exit code 0, 17.27s). Verified 42 expanded/reduced rules matrices, Appendix (E1)–(E3) erratum, and 254 families $\times$ 22 lengths $= 5,588$ exact instances (max error `2.794e-09`, $|\eta_j| - \sqrt{2} \le 1.710 \times 10^{-14}$).

### 5. Verdict for A3: **NEEDS FIX** (overall) / **`Probe.lean` is `LOCAL-VERIFIED`**
`Probe.lean` (the Quadratic ECC open problem) is completely `LOCAL-VERIFIED`, but `GeneralECC.lean` fails cold-compilation and relies on `sorryAx` in 5 theorems.
