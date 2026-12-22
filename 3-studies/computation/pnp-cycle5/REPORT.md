# P vs NP Cycle-5 Report: Pure Obelisk Native Algorithms, Multi-Output `PanelCost.J_w`, `V8` Congruence-Simplicity, `SinkTwo.Dag` Walsh Rigidity, and Dead-Route C3

**Workspace Folder:** `/Users/will/Developer/obelisk-v6-wt/pnp-cycle5/`

## Verification Status
- **[ObeliskNativeAlgorithms.lean](file:///Users/will/Developer/obelisk-v6-wt/pnp-cycle5/ObeliskNativeAlgorithms.lean)** (`2,704` lines, `24` headline theorems audited): **PASS** under single-core Lean `4.36.0` (`-j1 -DwarningAsError=true`, exit code `0`, `0` warnings, `0` `sorryAx`, `0` `native_decide`, `0` custom axioms).
- **Receipt:** [ObeliskNativeAlgorithms.lean.out](file:///Users/will/Developer/obelisk-v6-wt/pnp-cycle5/ObeliskNativeAlgorithms.lean.out) — `24/24` headline theorems depend strictly on subsets of `[propext, Classical.choice, Quot.sound]`, and all **5/5 Section-1 `ForceDictionary` theorems** are **choice-free** (`xorPrefixFormula_treeChangeCost_zero` uses zero axioms; the other 4 use strictly `[propext, Quot.sound]`).
- **Python 3.12 & Live `obelisk-cli` Audit:** [audit_cycle5_obelisk_algorithm.out](file:///Users/will/Developer/obelisk-v6-wt/pnp-cycle5/audit_cycle5_obelisk_algorithm.out) — `ALL CYCLE-5 PURE-OBELISK-ALGORITHM CHECKS PASSED (0.58s)` (run with `/opt/homebrew/bin/python3.12`; system `python3` is 3.9 and lacks `int.bit_count()`).

## Kernel-Verified Pillars (`ObeliskPvsNP.Cycle5.*`)
1. **Choice-Free Zero-`.change` `ForceDictionary` Synthesis (5/5 choice-free):**
   - `xorPrefixFormula_treeChangeCost_zero`, `xorPrefixFormula_eval_oneHotChain`, `exactOneChain_zeroChange_formula_choiceFree` (`treeChangeCost = 0`), `exactOneChain_evalForce_pin_choiceFree`, `exactOneChain_dropTwo_evalCovers_collision_choiceFree`.
2. **Exact Multi-Output `PanelCost.J_w` Width Curve (Linear `- w` Loss Across All `w > 0`):**
   - `sum_decoder_affine_coset_eq_zero`, `sum_prog_decoder_eq_zero_of_changeCount_add_width_lt`, `odd_cube_panelCost_J_ge_sub_width` (`d - w ≤ PanelCost.J w f`), `panelCost_J_not_eq`, `subsetIncidence_panelCost_J_exact_all_widths` (`J_w = 2D - min(w, 2D)`), and `unrestricted_depth_cubic_panelCost_all_widths` (`PanelCost.J (s^3) ≥ s^3 = Ω(M)` on `eval_S` and `eval_K`).
   - Exact curves verified in Python: `D = 1 → [1, 0, 0]`, `D = 2 → [3, 2, 1, 0, 0]`, `D = 3 → [5, 4, 3, 2, 1, 0, 0]`.
3. **Aperiodicity & `V8` Congruence-Simplicity (`4^D` Compulsory Classes):**
   - `subsetIncidence_aperiodic`, `aperiodic_raw_kernel_panelCost_bound`, `v8_subsetIncidence_machine_congruence_simple`, `v8_subsetIncidence_port_labels_injective` (live `obelisk-cli quotient` confirms `0` proper port mergers for `D = 2, 3`).
4. **`SinkTwo.Dag` All-Frequency Walsh Rigidity:**
   - `subsetIncidence_walsh_closed_form`, `subsetIncidence_walsh_half_odd_and_mod4`, `subsetIncidence_optimal_dag_walsh_rigidity` (every optimal `(2D - 1)`-gate DAG has injective `M`, singleton top fibres at all `4^D` frequencies, and `spaceSize W (2D - 2)`).
5. **`V8` Enlarged Shared-Lift Obstruction & Anchor Symplectic Rank `2D`:**
   - `v8_enlarged_shared_lift_rank_le`, `v8_shared_lift_multi_test_xor_obstruction`, `subsetIncidence_anchor_symplectic_rank_2D` (`D ≤ B.rank` on every `N = 0` shared lift; live `obelisk-cli shared_lift` confirms `mask3 = [4, 0]` obstructed).
6. **Dead-Route C3 Kernel Certification & Master Synthesis:**
   - `mixedRect_forces_pos_crossChangeCount` and `dead_route_C3_broadcast_single_change_cut_reuse`: an explicit `1`-`.change`-gate broadcast decider `D_bcast` triggers `mixedRect = true` and `c_cross ≥ 1` across `C(2k, k) - 2` balanced cuts (`922/924` at `k = 6`), certifying why naive gate-by-gate cut-incidence summation cannot push past `O(M)`.
   - `cycle5_obelisk_native_master_synthesis`: joins all six pillars with `UnifiedComplexityDuality`.

## Honest Boundary (Unchanged Wall)
- All `9/10` Cycle 2–5 Lean files now pass cleanly under `-j1 -DwarningAsError=true` with standard axioms (`UnifiedComplexityDuality.lean` previously hit `OOM` / `EXIT: 137` during the separate audit's recompile due to its transitive import graph, though its on-disk `.lean.out` passed).
- `ClassP ≠ ClassNP` remains **strictly conditional** on proving a superpolynomial `PanelCost.J 1` lower bound (`Ω(M) → ω(poly(M))`).
