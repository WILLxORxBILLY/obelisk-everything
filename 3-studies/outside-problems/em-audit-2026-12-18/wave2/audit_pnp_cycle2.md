# Hostile Audit Report: `completeness-pnp-cycle2`

**Target:** `/Users/will/Developer/obelisk-v6-wt/completeness-pnp-cycle2`  
**Auditor:** Cold Referee & Lean 4.36.0 Kernel Auditor  
**Verdict:** **NEEDS FIX** (6/7 Lean files cold-compile cleanly with standard axioms; 1/7 (`UnifiedComplexityDuality.lean`) OOMs with `EXIT: 137` under cold-compile; scientifically, the suite yields solid finite/algebraic results in restricted models but **does not** break the superlinear circuit barrier or $P \neq NP$).

---

## 1. Cold-Compilation & `#print axioms` Audit

All 7 Lean files were copied to `/Users/will/Developer/obelisk-v6-wt/em-audit-2026-12-18/wave2/tmp_c2/` and cold-compiled with `leanprover/lean4:v4.36.0` using `-j1 -M 8192 -DwarningAsError=true` (and without `-M 8192` / `-o` for `UnifiedComplexityDuality.lean`).

| Lean File | Cold-Compile Status | `.olean` Size | `#print axioms` Theorems | Axioms Observed |
| :--- | :--- | ---: | ---: | :--- |
| `p1-multicut-reuse/MultiCutReuse.lean` | **PASS** (`EXIT: 0`) | 4.9 MB | 47 | `[propext, Classical.choice, Quot.sound]` (2 use `[propext]`) |
| `p2-sqs-top3/Top3AndSQS.lean` | **PASS** (`EXIT: 0`) | 1.3 MB | 21 | `[propext, Classical.choice, Quot.sound]` |
| `p3a-orbit9222/Orbit9222Walsh.lean` | **PASS** (`EXIT: 0`) | 1.5 MB | 12 | `[propext, Classical.choice, Quot.sound]` |
| `p3b-hc4-tri4/HC4Cycle2.lean` | **PASS** (`EXIT: 0`) | 7.5 MB | 18 | `[propext, Classical.choice, Quot.sound]` (3 use `[propext, Quot.sound]`) |
| `p4-p15-quadratic-reuse/QuadraticReuseAndBargZemor.lean` | **PASS** (`EXIT: 0`) | 3.7 MB | 31 | `[propext, Classical.choice, Quot.sound]` |
| `p5-standard-complexity-bridge/UnifiedComplexityDuality.lean` | **FAIL (`EXIT: 137`, OOM/SIGKILL)** | — | 16 (pre-existing `.out` only) | Source has 0 `sorry`/`admit`/`native_decide`/custom `axiom` |
| `lean/FeedbackRankFibre.lean` | **PASS** (`EXIT: 0`) | 1.5 MB | 10 | `[propext, Classical.choice, Quot.sound]` |

### Notes on `UnifiedComplexityDuality.lean`
- Cold-compiling `UnifiedComplexityDuality.lean` failed with `EXIT: 137` (SIGKILL / OOM after ~1m48s–2m27s) under three configurations: `-M 8192 -o`, uncapped `-o`, and uncapped without `-o`.
- Cause: Its transitive import graph (`StandardComplexity`, `ObeliskFrontierDualityAndTransvection`, `PanelCost`, `SignCircuitCut`, `palomar/.work/*`, and `Mathlib`) exceeds available physical RAM (24 GB host) during cold elaboration/import.
- `grep -nE '\b(sorry|admit|native_decide|axiom)\b'` across all 7 `.lean` files returned zero prohibited declarations (the only matches in `QuadraticReuseAndBargZemor.lean` were comments explaining the absence of `native_decide`).

---

## 2. `lean_vacuity_guard` Audit

Executed `PYTHONDONTWRITEBYTECODE=1 PYTHONPATH=/Users/will/ArkenOS/obelisk-v7-ship/vacuity-suite python3.12 -B -m lean_vacuity_guard audit` on all 7 files:

- **`Top3AndSQS.lean`**: `0` findings.
- **`Orbit9222Walsh.lean`**: `0` findings.
- **`HC4Cycle2.lean`**: `0` findings.
- **`FeedbackRankFibre.lean`**: `0` findings.
- **`MultiCutReuse.lean`**: `4` `lookup-wrapper` findings (`eval_S_baseInst`, `eval_L_baseInst`, `cardE_baseInst`, `xor_parity_card_add`). **Assessment: Benign false positives** — all 4 are universally quantified over `r : ℕ` or `c : ℕ`; the guard triggered on `cases` over `Bool` / `Fin 4` anchor vertices inside the proofs.
- **`QuadraticReuseAndBargZemor.lean`**: `1` `uninhabited-carrier` finding (`AndGateDAG` at `first_gate_decomposable`). **Assessment: Benign false positive** — `AndGateDAG` is inhabited by explicit witnesses in the same file (`gfmul3_six_and_quadratic_witness`, `orbit3_five_and_quadratic_witness`).
- **`UnifiedComplexityDuality.lean`**: `2` findings (`cond_decide_eq` `lookup-wrapper`, `RegBundle` `uninhabited-carrier`). **Assessment: Benign false positives** — `RegBundle` is constructed explicitly in `compileDTMRollout`.

---

## 3. JSON Certificate Spot-Checks

1. **`p3a-orbit9222/orbit9222_certs.json`**:
   - Confirmed `charts_tested = 64` (32 `prefix_id = 130`, 32 `prefix_id = 136`), `walsh_survivors = 0` across all 64 charts.
   - Independently recomputed all `64 × 32 = 2,048` `parity_adjusted_sums[t]` entries from `w_min_5bit` using `w_s ≡ s · t (mod 2)`: **0 mismatches**.
   - Confirmed `min_parity_budget == min(parity_adjusted_sums)` for all 64 charts, `36` charts eliminated by `min_parity_budget > 448` alone, and `rejected_by_mod16_divisibility + rejected_by_nonnegativity == candidate_completions_checked` (`432,772` total) on all 64 charts.
2. **`p4-p15-quadratic-reuse/p15_census_results.json`**:
   - Confirmed `n = 5` `Gr(3, 10)` census has 22 orbits whose `orbit_size` sums to `6,347,715 == gr3_burnside_sum`, matching the Gaussian binomial `(1023 × 1022 × 1020) / (7 × 6 × 4) = 6,347,715`, and `|GL_5(F_2)| / stab_order == orbit_size` (`9,999,360 / stab_order`) for all 22 orbits.
3. **`p4-p15-quadratic-reuse/barg_zemor_results.json`**:
   - Confirmed `exact_rank + bicycle_dim + 1 == matrix_order` (`2^D`) and `normalized_rank == exact_rank / matrix_order` for all `m = 1..5` (`m = 6` remains open, `exact_rank = null`, bounded in `[844,544, 1,048,576]`).

---

## 4. Brutally Honest Scientific Assessment

### A. What Genuinely Proved New Bounds / Solid Mathematics
1. **`FeedbackRankFibre.lean` (Universal Feedback-Rank Degree Bound):** Proves cleanly and unconditionally that any `{⊕, ∧, 1}` DAG (or unique-solution cyclic product system) whose internal gate-feedback dependencies factor through a $p$-dimensional linear map $M : \mathbb{F}_2^s \to \mathbb{F}_2^p$ satisfies $\deg_{\mathbb{F}_2}(f) \le p + 2$ (and $\deg_{\mathbb{F}_2}(f) \le p + 1$ for reused-only readouts). The proof via quadratic fibre lifting + Chevalley–Warning-style kernel-shift annihilation on $\mathbb{F}_2^{n+p}$ is elegant and sharp. *Limitation:* Since $p \le s$, this yields only linear lower bounds $s \ge \deg(f) - 2$, never $\omega(n)$.
2. **`Top3AndSQS.lean` (Breaking Symplectic Rivals via $H_{M-3}$ & `SQS(m)` Block Coupling):** Proves in Lean that every $(M-1)$-AND symplectic rival $F_P$ has identically zero Stage-1 `trace_r` and an $M$-dimensional cubic centroid $\mathcal{C}(T_{F_P}) \cong \mathbb{F}_4^{M/2}$, whereas $S_4$ ($M=32$) and $S_5$ ($M=80$) have 1-dimensional centroid (`cubic_perturbation_rank_bound` forces $\Omega(M)$ cubic modes to repair $\Delta_P$). Also formalizes `SQS(8)` disjoint 32-bit blocks killing $B_c(A)$ up to $c \le M/32 - 1$.
3. **`Orbit9222Walsh.lean` + `orbit9222_certs.json`:** Cleanly proves the active/inactive bordered rank bound (`≤ 2(g - w_s)`), cubic isotropy on `ker(M_s)` when `w_s = d_s`, and the 5-bit Walsh mod-16 divisibility law in Lean, eliminating Gap-7 Orbit 9222 across 64 charts in Python.
4. **`HC4Cycle2.lean`:** Proves `MC(tri2) ≤ 8`, `tri2_needs_all_three_shared_dirs`, `noKernelThree` (excluding `dim ker M ≥ 3` for `Dag 12 9`), `noNineUniformLine`, and `noRadicalBlindHigh`.
5. **`QuadraticReuseAndBargZemor.lean`:** Proves `c_and(GFMul_3) ≥ 4` and `c_and(Orbit3) ≥ 4` via the zero-defect alternating-rank $> 2$ obstruction, plus kernel-verified Barg–Zémor ranks `1, 4, 28` for `m = 1, 2, 3` and `pm4` cohomology `dim H^3 = 8`.

### B. What Stayed Conditional, Finite/Python-Only, or Dead-Route
1. **`MultiCutReuse.lean` — Dead Route for Unconditional $\omega(M)$:** While the $\binom{m}{m/2}$ majority triple-cut embedding and double-counting bound $\binom{2r+4}{r+2}(r-1) \le 2\kappa \cdot D.\mathrm{changeCount}$ are kernel-verified, **the hypothesis $\kappa / L = o(1/m^2)$ is false for unrestricted `{⊕, ∧, 1}` circuits**. As the track's own `F_conj` witness (`3` ANDs at $m=12$, `global_xor_conj_mul_transpose_eq_one`) and `B_c(A)` demonstrate, free global XOR pre-hashing achieves $\kappa = L$ ($\kappa/L = 1.0$), collapsing the lower bound to $D.\mathrm{changeCount} \ge (r-1)/2 = O(M^{1/3})$.
2. **`Orbit9222Walsh` — Model-Restricted & Python-Dependent:** The 64-chart elimination operates strictly in the zero-correction-kernel formal-chart model (`pairMatrix`/`cubicSlope`); realizations with nonzero higher-order correction kernels remain open, and the 64-chart / 432,772-completion elimination is Python-only (not replayed in Lean).
3. **`HC4Cycle2.lean` — Core Lower Bounds Still Open:** Unconditional `MC(tri2) = 8` (ruling out 7 ANDs) and unconditional `Dag 12 9` exclusion for `HC4` (`d = 0`, non-uniform `d = 1`, general `d = 2`) remain **open**.
4. **`QuadraticReuseAndBargZemor.lean` — Higher-Defect & Larger-$m$ Bounds Python-Only:** Defect $\ge 1$ lower bounds (`s=4` for Orbit 3, `s=5` for `GFMul_3`, `c_and(GFMul_3) = 6`), the `n=4,5` censuses, and Barg–Zémor `m=4,5` ranks are Python/SAT-only; `m=6` rank is open.
5. **`UnifiedComplexityDuality.lean` — Conditional Bridge Only (+ OOM on Cold Compile):** Proves standard conditional bridges (`P/poly ⊆ PolySignClass`, `#SAT` ↔ probe-repair duality, `PanelCost` thresholds). It proves no new lower bound or separation, and its monolithic import graph fails to cold-compile within 24 GB RAM (`EXIT: 137`).
