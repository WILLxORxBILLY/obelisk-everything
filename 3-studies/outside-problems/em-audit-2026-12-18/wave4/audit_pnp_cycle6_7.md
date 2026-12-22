# Hostile Referee Audit: `pnp-cycle6` & `pnp-cycle7`

**Audit Target:** `/Users/will/Developer/obelisk-v6-wt/pnp-cycle6` and `/Users/will/Developer/obelisk-v6-wt/pnp-cycle7`  
**Toolchain:** Lean `4.36.0` (`-j1 -M 8192 -DwarningAsError=true`), Python `3.12` (`PYTHONDONTWRITEBYTECODE=1 -B`), `lean_vacuity_guard`  
**Isolation:** Zero writes inside `pnp-cycle6`, `pnp-cycle7`, or any upstream directory; zero `lake build` invocations; zero network calls. All compilation artifacts (`.olean`) and script outputs were generated in `/Users/will/Developer/obelisk-v6-wt/em-audit-2026-12-18/wave4/tmp_c67/`.

---

## 1. Cold Lean 4.36.0 Compilation & Hygiene

All four target Lean modules cold-compiled cleanly into `tmp_c67/*.olean` with `-j1 -M 8192 -DwarningAsError=true` (`0` warnings, `0` errors):

| Module | Exit | Warnings | `LEAN_PATH` Notes |
| :--- | :---: | :---: | :--- |
| [SharedLiftDimensionAndReuse.lean](file:///Users/will/Developer/obelisk-v6-wt/pnp-cycle6/SharedLiftDimensionAndReuse.lean) | `0` | `0` | Requires Cycle-5 `LEAN_PATH` (`FutureRecord` from `/Users/will/ArkenOS/obelisk-v7-ship/palomar/.work/paired-readout` + `unified/*`) |
| [StandaloneComplexityBridge.lean](file:///Users/will/Developer/obelisk-v6-wt/pnp-cycle7/StandaloneComplexityBridge.lean) | `0` | `0` | Self-contained in connected-folder `LEAN_PATH` (zero `/Users/will/ArkenOS` dependency) |
| [GovernorMod8AndCollisionReuse.lean](file:///Users/will/Developer/obelisk-v6-wt/pnp-cycle7/GovernorMod8AndCollisionReuse.lean) | `0` | `0` | Built on `tmp_c67/StandaloneComplexityBridge.olean` |
| [ObeliskBreakthroughs.lean](file:///Users/will/Developer/obelisk-v6-wt/pnp-cycle7/ObeliskBreakthroughs.lean) | `0` | `0` | Built on `tmp_c67/GovernorMod8AndCollisionReuse.olean` |

---

## 2. `#print axioms` & `lean_vacuity_guard` Audit

### 2.1 Kernel Axiom Footprint
Every headline theorem audited across all four files depends **strictly** on the standard Lean axioms `[propext, Classical.choice, Quot.sound]` (with `governor_unique_factorization_calibration_iff` using `[propext, Classical.choice]`):
- **Cycle 6 (`SharedLiftDimensionAndReuse.lean`)**: `8 / 8` headline theorems clean.
- **Cycle 7 (`StandaloneComplexityBridge.lean`)**: `5 / 5` headline bridge theorems (`ClassPpoly_to_PolySignClass`, `ClassPpoly_imp_poly_panelCost_J_one`, `bridge1a_superpoly_panelCost_separates_ClassP_ClassNP`, `PolySignClass_not_exhaustible`, `bridge1b_uniform_vs_nonuniform_panel_duality`) clean.
- **Cycle 7 (`GovernorMod8AndCollisionReuse.lean`)**: `21 / 21` headline theorems clean.
- **Cycle 7 (`ObeliskBreakthroughs.lean`)**: `9 / 9` headline theorems clean.

Zero occurrences of `sorryAx`, `admit`, `native_decide`, `unsafe`, `@[extern]`, `@[implemented_by]`, `@[csimp]`, or custom `axiom` declarations.

### 2.2 `lean_vacuity_guard` Audit
- `SharedLiftDimensionAndReuse.lean`: `0` findings.
- `GovernorMod8AndCollisionReuse.lean`: `0` findings.
- `ObeliskBreakthroughs.lean`: `0` findings.
- `StandaloneComplexityBridge.lean`: `2` benign findings:
  1. `cond_decide_eq` (line 746, `lookup-wrapper`): `private theorem` proved by `cases sel <;> rfl` — a legitimate boolean case-split helper.
  2. `eval_primaryWire` (line 350, `uninhabited-carrier`): `RegBundle` lacks an explicit `Inhabited` instance, though it is constructively inhabited by the DTM-to-circuit compiler in the same file.

---

## 3. Python & Native Obelisk Engine Audits

All three Python audit scripts were copied to `tmp_c67/` and executed with `PYTHONDONTWRITEBYTECODE=1 python3.12 -B`:

1. **`probe_cycle6_shared_lift_dim.py`** (`0.01s`): Output `cycle6_shared_lift_dim.json` is **byte-for-byte identical** to [pnp-cycle6/cycle6_shared_lift_dim.json](file:///Users/will/Developer/obelisk-v6-wt/pnp-cycle6/cycle6_shared_lift_dim.json).
2. **`audit_h_m3_shared_lift.py`** (`3.71s`): Output `cycle6_h_m3_shared_lift.json` is **identical** to [pnp-cycle6/cycle6_h_m3_shared_lift.json](file:///Users/will/Developer/obelisk-v6-wt/pnp-cycle6/cycle6_h_m3_shared_lift.json) (modulo `elapsed_sec`: `3.71` vs `6.92`). Confirms `Delta_S5_xor_FP_M80` pair-XOR rank `76 > 74`, raising the single-layer `min rank(X)` bound from `37` to `38`.
3. **`audit_cycle7_governor_pnp.py`** (`0.687s`): Output `cycle7_audit_summary.json` is **identical** to [pnp-cycle7/cycle7_audit_summary.json](file:///Users/will/Developer/obelisk-v6-wt/pnp-cycle7/cycle7_audit_summary.json) (modulo `elapsed_seconds`: `0.687` vs `0.612`). Native `/Users/will/Developer/obelisk-v6-wt/obelisk-core/bin/obelisk-core` (`sha256 = 257b04c06e7812ac9638a93f75cfdd4458a9a9d1ffbdc0fe9fad70c3c322c00e`) and `obelisk-local` checks all passed.

---

## 4. Brutally Honest Scientific Verdict

### 4.1 What Is Unconditionally Proved
1. **Explicit Super-Symplectic `PanelCost.J 1` Lower Bound (`8r + 1 = (2/3)n + 1`)**:
   [ObeliskBreakthroughs.lean](file:///Users/will/Developer/obelisk-v6-wt/pnp-cycle7/ObeliskBreakthroughs.lean) proves `8 * r + 1 ≤ PanelCost.J 1 (hc4DirectSumBool r)` (`r ≥ 1`, `n = 12r` wires) and `t + 8 * r + 1 ≤ PanelCost.J 1 (hc4ConjHybrid r t)` directly on `PanelCost.J 1` (the exact multiplicative complexity / `.change` gate count of `SignCircuitCut.Decider`), via constructive `Decider → XorAndDag 0 → SinkTwo.Dag` translation and mod-8 `(pol₂, four₄)` radical detection (`n + k ≤ 2s`). This genuinely breaks the `n/2 = 6r` symplectic rank ceiling and Cycle 6's `3r` quadratic floor for an **explicit** Boolean family.
2. **Existential Super-`n` `PanelCost.J 1` Bounds (`n + 1`, `n + 7`, `n + 27`)**:
   `superlinear_n_plus_1_7_27_panelCost_corollaries` unconditionally proves `∀ n ≥ 13, ∃ F_n, n + 27 ≤ PanelCost.J 1 F_n` (and `n + 1` for `n ≥ 9`, `n + 7` for `n ≥ 11`) by constructive wire-dependent conjunction elimination (`eliminateOneConjGate`, `xorAndDag_conj_direct_sum_elim`) and constant-free gate normalization (`B(q, k) = k^2 + 2qk + q + 1 < 2^q` at `(12, 39)`).
   - **Referee caveat**: These `n + 27` bounds are **existential (non-explicit)** — they transfer a pigeonhole-hard 12-bit function `g_hard` onto `n` bits via conjunction, not an explicit `ClassNP` family.
3. **Conditional `3q/2 - d` & `5n/4 - d` Directional-Disperser Transfer**:
   `obelisk_directional_disperser_three_halves_bound` (`3 * q ≤ 2 * PanelCost.J 1 gBool + 2 * d`) and `obelisk_disperser_conj_five_quarters_transfer` (`2 * n + q ≤ 2 * PanelCost.J 1 F_n + 2 * d + 2`) are unconditionally proved **for any `g` satisfying `IsDirectionalDisperser q d g`** via `Obelisk.recovery_iff_constant_on_fibres` and two-point idempotent flat linearization.
   - **Referee caveat**: No explicit `IsDirectionalDisperser` family is constructed inside Lean (`audit_cycle7_governor_pnp.py` checks `IsDirectionalDisperser(6, 5)` on `3,906` pairs in Python).
4. **All-`k` Arbitrary-Precision Spectral Collision & 1-Bit Repair**:
   `walshPrec_eq_pow_mul_normWalshPrec` and `obelisk_arbitrary_precision_walsh_collision_and_repair` symbolically prove for **all** `k : ℕ` on `2k + 3` bits that `shortResiduePrec k false = shortResiduePrec k true` mod `2^{k+1}` across all `2^{2k+3}` frequencies, defeating any fixed `B`-bit spectral residue once `k + 1 ≥ B`, and proving 1 DC bit restores `Obelisk.Recovery`.
5. **`# governor` Architectural Unification**:
   Kernel-verified equivalence for shared-tag collision-graph coloring (`obelisk_shared_tag_chromatic_iff`, 1 bit vs `⌈log₂ N⌉` bits), reversible predictive synthesis (`governor_reversible_predictive_synthesis_iff`) with the 6-charge merger obstruction (`M(0..8) = [1, 2, 3, 5, 9, 15, 26, 43, 73]`), and complement-free self-calibration (`evenDeg_complement_free_self_calibration`).

### 4.2 What Dead Routes `C1–C6` Kill
- **C1 (`F_cocycle` / linear subspace indicators) & rivals `B_c(A)`, `Q_s`**: Killed by explicit `obelisk-core` fibre collisions (`[0, 1]`, `[0, 3]`, `[0, 1]`).
- **C2 (single-cut rank saturation at `⌈log₂ D⌉`) & C3 (1-AND broadcast crossing `922/924` cuts)**: Killed in Lean by `dead_route_C3_bcast_shared_lift_width_one` (`X.rank ≤ 1`).
- **C4 (`crown_m` alternating cut-rank sum)**: `m` AND gates yield exponential alternating cut-rank sum `A(f_m) = 2^{m-1} - 2` (`126` at `2m = 16`, cost `8`).
- **C5 (`triple18` 8-point 3-cube count)**: Killed in Lean by `dead_route_C5_two_gate_three_block_cube` (2 AND gates realize `m^3 = 216` everywhere-odd 3-cubes).
- **C6 (translation-only full-conflict ceiling)**: Killed in Lean by `dead_route_C6_translation_pair_realization` (`⌈d/2⌉` AND gates achieve trivial period space `L = {0}` and `Width.Aperiodic`).

### 4.3 What Still Blocks `ω(poly(M))` / `ClassP ≠ ClassNP`
1. **Strictly Linear Lower-Bound Ceiling**: Every proved unrestricted `PanelCost.J 1` bound in Cycles 6–7 is linear (`(2/3)n + 1` explicit, `n + 27` existential, `5n/4 - d` conditional on `IsDirectionalDisperser`). `cycle7_pure_obelisk_breakthrough_master` explicitly requires `∀ k C₀, ∃ N, C₀ (N + 1)^k < PanelCost.J 1 (sliceAt L N)` for an `L ∈ ClassNP` to detach `ClassP ≠ ClassNP`.
2. **Single-Layer `O(M)` Polarization Ceiling**: As Cycle 6's `REPORT.md` acknowledges, a single `V8` shared-lift layer `X` has `rank(X) ≤ M`, so single-layer polarization/isotropy bounds cannot exceed `M / 2`.
3. **Missing Explicit Lean Instantiation of `IsDirectionalDisperser` & `S_4` Residual**: `IsDirectionalDisperser` is not yet instantiated by an explicit `ClassNP` family in Lean, and `48 / 199` normalized first-three-gate `S_4` patterns remain open.
4. **Multi-Block Chromatic Coupling**: Bridging from linear `O(n)` to super-linear / super-polynomial requires coupling `obelisk_shared_tag_chromatic_iff` or multi-cut invariants across multiple interacting intermediate blocks rather than a single 2-point suffix collision.

---

## VERDICT: **PUBLISH-READY** (as a verified Cycle-6/7 intermediate lower-bound & dead-route milestone; `ClassP ≠ ClassNP` remains **OPEN / CONDITIONAL** on `ω(poly(n))`).
