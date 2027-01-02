# Hostile Scientific & Kernel Audit: `pnp-cycle3`, `pnp-cycle4`, and `pnp-cycle5`

**Auditor:** Cold Referee & Lean 4.36.0 Kernel Auditor  
**Targets:**
- `/Users/will/Developer/obelisk-v6-wt/pnp-cycle3/QueryMixingDepth.lean`
- `/Users/will/Developer/obelisk-v6-wt/pnp-cycle4/ForceClosureMultiCut.lean`
- `/Users/will/Developer/obelisk-v6-wt/pnp-cycle5/ObeliskNativeAlgorithms.lean`

**Scratch / Artifact Output Directory:** `/Users/will/Developer/obelisk-v6-wt/em-audit-2026-12-18/wave2/tmp_c345/` (zero writes to `pnp-cycle3..5`, zero `lake build`, zero network calls).

---

## 1. Executive Summary & Verdicts

| Cycle | File | Cold-Compile (`lean -j1 -M 8192 -DwarningAsError=true`) | `#print axioms` | `lean_vacuity_guard` | Kernel Verdict | Scientific Verdict (wrt `P ≠ NP`) |
| :--- | :--- | :--- | :--- | :--- | :--- | :--- |
| **Cycle 3** | `QueryMixingDepth.lean` (1,768 lines) | **PASS** (exit 0, 0 warnings, 1m59s) | **PASS** (19/19 standard: `propext`, `Classical.choice`, `Quot.sound`) | **PASS** (`findings: []`) | **PASS** | **Bounded-Depth Only** (stalls at $\delta = \lceil \log_2 m \rceil$; Dead Route C1 & C2 logged) |
| **Cycle 4** | `ForceClosureMultiCut.lean` (4,537 lines) | **PASS** (exit 0, 0 warnings, 2m56s) | **PASS** (34/34 standard; `exactOneChain_deriveFormula_choiceFree` choice-free `[propext, Quot.sound]`) | **PASS** (`findings: []`) | **PASS** | **Bounded-Depth Superpoly / Unrestricted Linear-in-$M$** (`ClassP ≠ ClassNP` bridge is **conditional** on undischarged superpoly `PanelCost.J 1`) |
| **Cycle 5** | `ObeliskNativeAlgorithms.lean` (2,604 lines) | **FAIL** (exit 1, **100+ errors**, `maxErrors` reached, 1,160-line error log) | **N/A** (aborted before `#print axioms`) | **PASS** (`findings: []`) | **FAIL (DOES NOT COMPILE)** | **Unverified / Broken + Dead Route C3** (proves Cycle 4's multi-cut reuse route is dead; remaining bounds are linear in $M$ or automaton state-space size) |

**Overall Verdict:** **`NEEDS FIX`** (Cycle 3 & Cycle 4 are kernel-verified in Lean 4.36.0; **Cycle 5 fails to compile** and was left on disk with a 0-byte `ObeliskNativeAlgorithms.lean.out` and no `REPORT.md`. Scientifically, **none** of Cycles 3–5 prove an unconditional superlinear unrestricted-depth circuit/DAG lower bound or discharge `ClassP ≠ ClassNP`.)

---

## 2. Lean 4.36.0 Kernel & Dependency Audit

### 2.1 `LEAN_PATH` Dependencies Discovered
From `pnp-cycle4/verify.sh` and `pnp-cycle5/verify.sh`, the modules resolve across:
- `ObeliskV6.Analysis.Information.SignCircuitCut` (in `obelisk-v7/.lake/build/lib/lean`)
- `ForceDictionary` (in `fundamental-9d56c052/lean/.build`)
- `MultiCutReuse`, `FeedbackRankFibre`, `UnifiedComplexityDuality` (in `pnp-cycle4/.build`)
- `Lane3` (`lane3-dynamic-ports-noisy-synthesis-and-approval/lean`), `codex-grand-synthesis/lean`, and `palomar/.work/{five-syntheses,paired-readout,whole-corpus,...}`
- `SinkRankTwo` (`multi-cut-complexity/sink-rank-two`), `Width` (`multi-cut-complexity/multi-output-amortization`), and `V8Core` (`obelisk-v8/lean/V8Core.lean`, cold-compiled to `tmp_c345/V8Core.olean` with exit 0).

### 2.2 Cold-Compilation & Axiom Results
1. **Cycle 3 (`QueryMixingDepth.lean` -> `tmp_c345/QueryMixingDepth.olean`):**
   - Compiled cleanly under `lean -j1 -M 8192 -DwarningAsError=true` (exit 0, 1m59s).
   - All 19 `#print axioms` entries depend strictly on `[propext, Classical.choice, Quot.sound]`.
   - `lean_vacuity_guard audit`: `findings: []`.

2. **Cycle 4 (`ForceClosureMultiCut.lean` -> `tmp_c345/ForceClosureMultiCut.olean`):**
   - Compiled cleanly under `lean -j1 -M 8192 -DwarningAsError=true` against `tmp_c345/QueryMixingDepth.olean` (exit 0, 2m56s).
   - All 34 `#print axioms` entries depend strictly on `[propext, Classical.choice, Quot.sound]`, with `ObeliskPvsNP.Cycle4.exactOneChain_deriveFormula_choiceFree` strictly choice-free (`[propext, Quot.sound]`).
   - `lean_vacuity_guard audit`: `findings: []`.

3. **Cycle 5 (`ObeliskNativeAlgorithms.lean` -> `tmp_c345/ObeliskNativeAlgorithms.olean`):**
   - **FAILED** under `lean -j1 -M 8192 -DwarningAsError=true` (exit 1, hit `maximum number of errors (100; from option maxErrors) reached, exiting`).
   - Errors begin immediately in Section 1:
     - Line 42: `error: No goals to be solved` (`xorPrefixFormula_treeChangeCost_zero`)
     - Line 55: `error: unsolved goals` (`xorPrefixFormula_eval_oneHotChain`)
     - Lines 56, 64, 97, 125: `error: This simp argument is unused` (fatal under `-DwarningAsError=true`)
     - Line 197: `error: Tactic rewrite failed: motive is not type correct` (`exactOneChain_dropTwo_evalCovers_collision_choiceFree`)
     - Line 267: `error: Tactic rewrite failed` (`sum_decoder_affine_coset_eq_zero`)
     - Lines 1987–2140: `Matrix` rewrite/simp failures and `No goals to be solved` in `v8_enlarged_shared_lift_rank_le`, `v8_shared_lift_multi_test_xor_obstruction`, and `subsetIncidence_anchor_symplectic_rank_2D`.
   - Note: `pnp-cycle5/ObeliskNativeAlgorithms.lean.out` on disk was already `0` bytes, confirming Cycle 5 was never brought to a passing Lean build.
   - `lean_vacuity_guard audit` returned `findings: []` (syntax/vacuity static scan only; does not typecheck).

---

## 3. Brutally Honest Scientific Verdict: What Survived vs. Dead Routes & Ceilings

### 3.1 What Actually Survived (Verified Lean Theorems in Cycles 3–4)
1. **Exact Query-Mixing Bounded-Depth Lower Bounds (`QueryMixingDepth.lean`, `ForceClosureMultiCut.lean`):**
   - Cycle 3 proves that on `uniqueInst x` ($m+1$ vertices), any `SignCircuitCut.Decider` of **constant** query-mixing depth $\delta$ requires superpolynomial formula `.change` gates (`eval_S_no_poly_constant_queryMixing_depth`, `eval_K_no_poly_constant_queryMixing_depth`), via $Z^2 = I_{2^m}$ (`subsetMat_sq_eq_one`) and $\operatorname{rank}_{\mathbb{F}_2}(J \oplus Z) = 2^m - 1$.
   - Cycle 4 genuinely upgrades this using 3-uniform Exact-One force-closure chains (`exactOneChainSat_iff`, choice-free `exactOneChain_deriveFormula_choiceFree`) and cubic witness amplification ($D = s^3 = \Theta(M)$ on $7s - 9$ vertices) to get superpolynomial `deciderFormulaChangeCount` lower bounds for **all sub-cubic query-mixing depths** $\delta \le (3 - \varepsilon)\log_2 m$ (`eval_S_and_K_no_poly_any_subcubic_exp_queryMixing_depth`), breaking Cycle 3's $\lceil \log_2 m \rceil$ barrier up to $(3 - \varepsilon)\log_2 m$.
2. **Elimination of Specific Toy Rivals (`ForceClosureMultiCut.lean`):**
   - Bounded-syndrome detector $B_c(A)$ (`cubicForce_kills_Bc_rival_all_backgrounds`), degree-$\le 2$ $\mathbb{F}_2$-polynomials $Q_s$ (`quadPoly_slice_rank_and_elimination`), and affine-subspace indicators (`affine_subspace_indicator_cannot_compute_S_or_K`, killing Dead Route C1 because $3^{s^3}$ and $4^{s^3} - 3^{s^3}$ are odd $> 1$) are all genuinely refuted.
3. **Unrestricted-Depth Linear-in-$M$ Bounds (`ForceClosureMultiCut.lean`):**
   - At unrestricted depth ($\delta = \infty$), Cycle 4 proves $\Omega(s^3) = \Omega(M)$ lower bounds: `2 * s^3 - 1 ≤ PanelCost.J 1` (`unrestricted_depth_cubic_panelCost_lower_bounds`), `2 * s^3 - 2 ≤ p_fb` for unique-solution `FactoredDAG`s (`unrestricted_depth_cubic_feedbackRank_ge`), and `s^3 ≤ 2 * c_cross + 1` across each of the $L = \binom{12s - 18}{6s - 9}$ balanced majority triple-cuts (`eval_S_and_K_cubic_majority_cut_crossChange_ge`).

### 3.2 What Hit Dead Routes (`C1`, `C2`, `C3`) or Remained Bounded-Depth / Conditional
1. **Dead Route C1 (`F_cocycle` / Affine Subspace Indicators — Logged Cycle 3, Killed Cycle 4):**
   - `linear_subspace_indicator_decider` (Cycle 3) showed any codimension-$d$ affine subspace indicator needs $\le d$ `.change` gates, killing lower-bound attempts restricted to the `SQS(m)` parity-cocycle subspace $\{105, 150\}^t$. Cycle 4 bypassed this on `cubicQueryInst` via odd satisfying counts ($3^D, 4^D - 3^D$).
2. **Dead Route C2 (Single-Cut Depth Saturation — Logged Cycle 3 & Cycle 4):**
   - `tightness_identity_decider_depth_log` (Cycle 3) and `tightness_subset_decider_depth_log` (Cycle 4) prove that across any single $(A \mid u)$ cut of dimension $D$, query-mixing rank saturates at $\delta = \lceil \log_2 D \rceil \le \lceil \log_2 M \rceil$ with **`formulaChangeCount = 0`** and **`changeCount = 2D - 1 = O(M)`**. Thus single-cut query-mixing depth cannot push past $\delta = \Theta(\log M)$ without collapsing to linear size.
3. **Dead Route C3 (Multi-Cut Reuse Saturation — Logged in Cycle 5, Kills Cycle 4's Main Escape Hatch):**
   - Cycle 4's `REPORT.md` (§4) staked Cycle 5's $\Omega(M) \mapsto \omega(\mathrm{poly}(M))$ upgrade on bounding per-gate multi-cut reuse $\kappa \ll L / \mathrm{poly}(M)$ in `eval_S_and_K_cubic_simultaneous_multicut_reuse_bound` ($L(s^3 - 1) \le 2\kappa \cdot D.\mathrm{changeCount}$).
   - Cycle 5's `dead_route_C3_broadcast_single_change_cut_reuse` (though uncompiled in Lean, verified in Python `audit_cycle5_obelisk_algorithm.out`) explicitly demonstrates that a **single** `.change` gate (`D_bcast.changeCount = 1`) computing $(\bigoplus_{i < k} x_i) \wedge (\bigoplus_{i \ge k} x_i)$ triggers `mixedRect = true` and `c_cross ≥ 1` on $\binom{2k}{k} - 2$ out of $\binom{2k}{k}$ balanced cuts! Thus $\kappa / L \to 1$, and naive cut-incidence summation **cannot** yield superlinear bounds.
4. **Unrestricted-Depth Bounds Remain Strictly Linear ($\Theta(M)$) — Even in Cycle 5's Intended Statements:**
   - Every unrestricted-depth circuit/DAG/PanelCost bound in Cycles 4 and 5 is at most $O(M)$:
     - `PanelCost.J w (subsetIncidenceFlat D) = 2D - min(w, 2D) ≤ 2D = O(M)`.
     - `SinkTwo.Dag` optimal gate count for `subsetIncidenceZ2 D` is $2D - 1 = O(M)$.
     - `V8` congruence-simplicity (`4^D` Nerode classes) measures **automaton/state-space size**, not circuit `.change` count (an $O(D)$-gate circuit trivially induces $4^D$ Nerode classes).
5. **`ClassP ≠ ClassNP` Bridge Is Strictly Conditional / Undischarged:**
   - Both `cycle4_force_closure_master_synthesis` (conjunct 5) and `cycle5_obelisk_native_master_synthesis` (conjunct 6) merely restate `UnifiedComplexityDuality.bridge1a_superpoly_panelCost_separates_ClassP_ClassNP`: an **if-then** implication assuming `PanelCost.J 1 > C₀ (N + 1)^k`. Neither cycle discharges that superpolynomial `PanelCost.J 1` hypothesis; both only reach `PanelCost.J 1 = Ω(M)` (linear).

---

## 4. Bottom Line
- **Cycle 3 & Cycle 4** are **kernel-sound** in Lean 4.36.0 (`-j1 -M 8192 -DwarningAsError=true`, standard axioms only, zero vacuity findings), establishing genuine superpolynomial `.change`-gate lower bounds **only under bounded query-mixing depth** ($\delta \le (3-\varepsilon)\log_2 m$) and **linear** ($\Omega(M)$) lower bounds at unrestricted depth.
- **Cycle 5 (`ObeliskNativeAlgorithms.lean`)** **fails to compile** (100+ errors, 0-byte `.out` on disk) and its intended mathematical content either certifies that Cycle 4's multi-cut reuse route is dead (Dead Route C3) or remains at linear ($\Theta(M)$) circuit/DAG complexity.

**VERDICT: `NEEDS FIX`**
