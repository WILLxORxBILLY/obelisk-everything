# Hostile Audit Report: `em-p1-24cell-contextuality`

- **Target:** `/Users/will/Developer/obelisk-v6-wt/em-p1-24cell-contextuality`
- **Source paper:** `arXiv:2609.10078v1` (J. R. Hance, *"Why three? A two-level system with four mutually unbiased questions"*)
- **Verdict:** **`NEEDS FIX`**

---

## 1. Lean 4.36.0 Cold Compilation (`TwentyFourCellContextuality.lean`)

- **Command (`-M 4096`):**
  ```bash
  lean -j1 -M 4096 -DwarningAsError=true -o "$TMP_DIR/TwentyFourCellContextuality.olean" \
    "/Users/will/Developer/obelisk-v6-wt/em-p1-24cell-contextuality/TwentyFourCellContextuality.lean"
  ```
  **Result:** **FAILED** (exit code `134`).
  ```text
  libc++abi: terminating due to uncaught exception of type lean::memory_exception: excessive memory consumption detected at 'interpreter' (potential solution: increase memory consumption threshold)
  ```
- **Retry with `-M 8192`:**
  **Result:** **FAILED** (exit code `1`).
  ```text
  /Users/will/Developer/obelisk-v6-wt/em-p1-24cell-contextuality/TwentyFourCellContextuality.lean:1737:92: error: (deterministic) timeout at `whnf`, maximum number of heartbeats (200000) has been reached
  ```
  Line 1737 is inside the helper lemma preceding `universal_at_half_min_states`:
  `have c1 := block4_ge_two (hW_nonneg 4) (hW_nonneg 5) (hW_nonneg 6) (hW_nonneg 7) hoff1 (by linarith)`
  where `by linarith` attempts to prove `0 < B1` from a large local context after a 3-way `rcases` split and exceeds the 200,000-heartbeat limit.

---

## 2. Axiom Audit (`#print axioms`)

Because `TwentyFourCellContextuality.lean` failed to compile to an `.olean` at both `-M 4096` and `-M 8192`, a separate scratch file importing `TwentyFourCellContextuality.olean` could not be compiled. However, `TwentyFourCellContextuality.lean` already includes `#print axioms` at lines 2191–2204, which emitted the following during the `-M 8192` run:

| Theorem | Axioms Reported | Status |
| :--- | :--- | :--- |
| `prep_noncontextual_iff` | `[propext, Classical.choice, Quot.sound]` | Clean |
| `universal_noncontextual_iff` | `[propext, Classical.choice, Quot.sound]` | Clean |
| `strictly_lowers_hexagon_threshold` | `[propext, Classical.choice, Quot.sound]` | Clean |
| `selby_cone_lp_iff` | `[propext, Classical.choice, Quot.sound]` | Clean |
| `meas_noncontextual_at_one` | `[propext, Classical.choice, Quot.sound]` | Clean |
| `no_outcome_det_meas_noncontextual` | `[propext, Classical.choice, Quot.sound]` | Clean |
| `universal_at_half_min_states` | `[propext, sorryAx, Classical.choice, Quot.sound]` | **Tainted (`sorryAx`)** due to line 1737 timeout |
| `meas_nc_at_one_min_states` | `[propext, Classical.choice, Quot.sound]` | Clean |

---

## 3. Vacuity Guard (`lean_vacuity_guard`)

- **Command:**
  `PYTHONDONTWRITEBYTECODE=1 PYTHONPATH=/Users/will/ArkenOS/obelisk-v7-ship/vacuity-suite python3.12 -B -m lean_vacuity_guard audit /Users/will/Developer/obelisk-v6-wt/em-p1-24cell-contextuality/TwentyFourCellContextuality.lean`
- **Output:** Exit code `1`, 5 `uninhabited-carrier` findings:
  1. Line 853: `pairwise_prep_noncontextual_le_half` (`PairwisePrepNCModel`)
  2. Line 918: `prep_noncontextual_le_half` (`PrepNoncontextualModel`)
  3. Line 1055: `antipodal_plus_meas_nc_le_half` (`AntipodalPlusMeasNCModel`)
  4. Line 1731: `universal_at_half_min_states` (`UniversalNoncontextualModel`)
  5. Line 2022: `meas_nc_at_one_min_states` (`MeasNoncontextualModel`)
- **Referee Assessment:** **False positives.** These structures are `Prop`-valued predicates parameterized by `(K, lam)`. They are explicitly inhabited in the noncontextual regime by `universal_noncontextual_of_le_half` (`K = 8`, `0 ≤ lam ≤ 1/2`) and `meas_noncontextual_at_one` (`K = 8`, `lam = 1`). (Uninhabitability for `lam > 1/2` is the desired contextuality theorem.)

---

## 4. Verbatim Faithfulness to `arXiv:2609.10078v1` and `problem.json`

Checked against `sources/problem.json` and `sources/eprint_unpacked/main.tex` (lines 146–183, 192–195):
- **24-cell vertices (`vertex24`) & 12 axes (`axis12`):**
  - Frame $\mathcal{A} = \{\pm \mathbf{e}_i\}$ (`axis12 0..3` and negations).
  - Frame $\mathcal{B} = \{\mathbf{s}/2 : \prod_i s_i = +1\}$ (`axis12 4..7` and negations).
  - Frame $\mathcal{C} = \{\mathbf{s}/2 : \prod_i s_i = -1\}$ (`axis12 8..11` and negations).
  - Matches `main.tex` verbatim.
- **Depolarizing parameter $\lambda$ & Born probabilities:**
  - `main.tex` defines depolarization $\mathbf{x} \mapsto \lambda\mathbf{x}$ and sharp effects $E^\pm_{\mathbf{n}}(\mathbf{x}) = \frac{1}{2}(1 \pm \mathbf{n} \cdot \mathbf{x})$.
  - `TwentyFourCellContextuality.lean` requires `∑ ω, xi j ω * mu a ω = (1 + lam * dot4 (axis12 j) (vertex24 a)) / 2`, matching verbatim.
- **Operational equivalences & measurement noncontextuality:**
  - `PrepNoncontextualModel` enforces Spekkens preparation noncontextuality for all convex mixtures `c, c'` with `∑ a, c a • vertex24 a = ∑ a, c' a • vertex24 a` (equivalent to equality of depolarized states for all `λ > 0`).
  - `MeasNoncontextualModel` enforces Spekkens / Selby et al. (2024) generalized measurement noncontextuality over all nonnegative combinations `(cp, cn)` of the 24 sharp effects `{E^+_{n_j}, E^-_{n_j}}` with matching weight sum and Bloch vector sum.
  - `OutcomeDetMeasNoncontextual` adds `{0, 1}` outcome determinism on the 12 sharp questions and rules it out for all `K`.
- **Formal scope note (`ℚ` vs `ℝ`):**
  - `TwentyFourCellContextuality.lean` formalizes ontological models over `ℚ` (`Fin K → ℚ`, `lam : ℚ`) rather than `ℝ`. For constructive witnesses (`λ ≤ 1/2`, `λ = 1`), `ℚ`-models are stronger (they embed into `ℝ`). For impossibility/upper-bound theorems (`lam ≤ 1/2`, `8 ≤ K`), the Lean statements quantify only over `ℚ`-valued models (though the underlying Farkas dual / `l1Axes` inequalities hold identically over `ℝ`, and `λ = 2/3` is rational).

---

## 5. Exact Rational Python Verification (`tmp_p1` cwd)

Both scripts ran with `PYTHONDONTWRITEBYTECODE=1 python3.12 -B` from `cwd=/Users/will/Developer/obelisk-v6-wt/em-audit-2026-12-18/tmp_p1/`:
- **`reproduce_finding.py`:** **PASSED** (exit code `0`, 56s). Verified 24-cell geometry, 19/19 span of `ker(Omega_24)` by 2-state equal-weight mixtures, exact thresholds `λ_* = 1/2 < 2/3` (universal and prep-only), measurement noncontextuality at `λ = 1` with `|Λ|_min = 8`, impossibility under sharp outcome determinism, `λ_* = 1/2` in the Mazurek et al. regime, and two-qubit `Q(i)` Clifford realization (`0/66` commuting pairs).
- **`verify_24cell_exact.py`:** **PASSED** (exit code `0`, 5m44s). Exhaustive exact `Fraction` simplex/LP dual checks passed with zero floating-point arithmetic.

---

## 6. Required Fixes

1. Fix the `whnf` heartbeat timeout at `TwentyFourCellContextuality.lean:1737` (e.g., replace `(by linarith)` for `0 < B1` / `0 < B3` / `0 < B5` with explicit `by linarith [hB01, pB0]` / `by linarith [hB23, pB2]` / `by linarith [hB45, pB4]`) so `universal_at_half_min_states` compiles cleanly with zero `sorryAx`.
2. Reduce peak memory usage during compilation so `lean -j1 -M 4096 -DwarningAsError=true` succeeds without `lean::memory_exception` (e.g., by splitting the file or streamlining heavy `fin_cases`/`linarith` blocks).
