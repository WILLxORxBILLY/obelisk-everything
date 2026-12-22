# Wave 3 Hostile Audit: P11, P12, Cycle-5, and Second-Wave Extensions

**Auditor:** Hostile Journal Referee & Lean 4.36.0 Kernel Auditor  
**Toolchain:** `leanprover/lean4:v4.36.0` (`-j1 -M 8192 -DwarningAsError=true`)  
**Network calls:** 0  
**Scratch directory:** `/Users/will/Developer/obelisk-v6-wt/em-audit-2026-12-18/wave3/tmp_p1112/` (source trees untouched; zero `lake build` invocations)

---

## Summary Table

| # | Target | Compile (`-DwarningAsError=true`) | `#print axioms` | `lean_vacuity_guard` | Python / Cert Check | Verdict |
|---|--------|-----------------------------------|-----------------|----------------------|---------------------|---------|
| 1 | `em-p9-p11-bell-udp-selftest/p11-four-involutions/P11_FourInvolutions.lean` | **PASS** (27.0s) | **PASS** (16/16 std) | 1 benign (`ClassicalI4Dist` inhabited by `classical_frame_B_d8_witness`) | **PASS** (`verify_p11_two_way.py`, 5/5 parts) | **PASS** (`PUBLISH-READY`) |
| 2 | `em-p12-p13-css-kms/p12-css-permutation-groups/CSSPermGroups.lean` | **PASS** (1m34.4s) | **PASS** (6/6 std) | 3 benign (`lookup-wrapper` on `Bool` / general `n,k`) | **PASS** (`cert_o6_66`, `cert_sp6_318`, `cert_o7_319` + `verify_p12_independent.py`) | **PASS** (`PUBLISH-READY`) |
| 3 | `pnp-cycle5/ObeliskNativeAlgorithms.lean` | **PASS** (55.4s) | **PASS** (24/24 std; 5 choice-free) | **CLEAN** (`findings: []`) | **PASS** (`audit_cycle5_obelisk_algorithm.py`, 6/6 sections) | **PASS** (`PUBLISH-READY`) |
| 4a | `em-p2-c4-helix-paulis/CarbonHelixProbe.lean` | **FAIL** (7m20.2s, 100 errors) | N/A (failed compile) | 4 benign (`lookup-wrapper`) | N/A | **FAIL** (`NEEDS FIX`) |
| 4b | `em-p3-fermionic-multi-entropy/GeneralBounds.lean` | **PASS** (1m43.6s) | **PASS** (6/6 std) | **CLEAN** (`findings: []`) | N/A | **PASS** (`PUBLISH-READY`) |
| 4c | `em-p3-fermionic-multi-entropy/ObeliskFibreObstructions.lean` | **PASS** (17.1s) | **PASS** (6/6 std) | **CLEAN** (`findings: []`) | N/A | **PASS** (`PUBLISH-READY`) |
| 4d | `em-p6-twisted-gauging-identity/TwistedGaugingExtensions.lean` | **PASS** (56.2s) | **PASS** (22/22 std) | 1 benign (`LocalUnitaryRep` trivially inhabited by `U := fun _ => 1`) | N/A | **PASS** (`PUBLISH-READY`) |

---

## Detailed Findings

### 1. `P11_FourInvolutions.lean` — **PASS** (`PUBLISH-READY`)
- **Path:** `/Users/will/Developer/obelisk-v6-wt/em-p9-p11-bell-udp-selftest/p11-four-involutions/P11_FourInvolutions.lean`
- **Cold Compile:** Exited `0` in `27.035s` under `lean -j1 -M 8192 -DwarningAsError=true` (zero external dependencies).
- **Axiom & Hygiene Audit:** Zero `sorry`, `admit`, `native_decide`, `unsafe`, or custom axioms. All 16 headline theorems (`classical_point_weight_le_one_sixth`, `classical_commuting_min_support_ge_8`, `classical_frame_B_d8_witness`, `real_rational_d4_zero_anticomm_countermodel`, `k4_minus_e_countermodel`, `tetrahedron_non_max_entangled_countermodel`, `classical_I4x8_bound_12`, `classical_I4x4_frameB_bound_8`, `RingOps.chsh_sos_identity`, `RingOps.sos_4x8_frame_identity`, `RingOps.walsh_orthogonality_isolates_anticommutators`, `RingOps.clifford4_to_two_qubits_isomorphism`, `RingOps.automatic_fifth_correlation`, `clifford4_inner_conjugation`, `hyperbit_state_rank_one_projector`, `clifford5_chirality_non_equivalent`) depend solely on subsets of `{propext, Classical.choice, Quot.sound}`.
- **Vacuity Guard:** Reported 1 `uninhabited-carrier` finding on `ClassicalI4Dist` (line 156). Verified benign: `classical_frame_B_d8_witness` (line 272) explicitly constructs `frameBDist` and proves `ClassicalI4Dist frameBDist 8 ∧ countPos16 frameBDist = 8`.
- **Two-Way Python & Source Comparison:** `verify_p11_two_way.py` passed all 5 parts from `tmp_p1112/`. Verbatim comparison against `sources/em_problem.json` and `sources/arxiv_src/main.tex` (`arXiv:2609.10078`, Section "Composites", Proposition `prop:compositeprops`) confirms exact problem alignment: refutes literal `(C = I_4, x = y = 0)` self-testing both classically (`d_min^comm = 8`) and at minimal quantum dimension `d = 4` (including non-maximally entangled `|psi_tet>`), and establishes the positive `4x8` 24-cell self-test and `n = 4` vs `n = 5` chirality dichotomy.

### 2. `CSSPermGroups.lean` — **PASS** (`PUBLISH-READY`)
- **Paths:**
  - `/Users/will/Developer/obelisk-v6-wt/em-p12-p13-css-kms/p12-css-permutation-groups/CSSPermGroups.lean`
  - `/Users/will/Developer/obelisk-v6-wt/em-p12-p13-css-kms/p12-css-permutation-groups/CSSPermGroups_base.lean`
  - `cert_o6_66.json`, `cert_sp6_318.json`, `cert_o7_319.json`
- **Cold Compile:** Exited `0` in `1m34.36s` under `lean -j1 -M 8192 -DwarningAsError=true` (standalone, zero external imports).
- **Axiom & Hygiene Audit:** Zero prohibited keywords in `CSSPermGroups.lean` or `CSSPermGroups_base.lean`. All 6 headline theorems (`o6_attained_by_ssd_66`, `sp6_attained_by_ssd_318`, `o7_attained_by_ssd_319`, `o8_gens_generate_full_O8`, `ssd_sp_to_orth_odd`, `ssd_diagonal_glue`) depend solely on `{propext, Classical.choice, Quot.sound}` (the two lifting/gluing theorems only `{propext, Quot.sound}`).
- **Vacuity Guard:** Reported 3 `lookup-wrapper` findings (`xorFold_and_left` line 145, `xorFold_and_right` line 151 matching on `Bool`; `inducesLogicalAction_comp` line 534 general over `n, k`). All 3 are benign.
- **Certificate & Independent GF(2) Verification:** Independent Python GF(2) check verified `cert_o6_66.json` (`n=66, k=6, r=30, 6 perms`), `cert_sp6_318.json` (`n=318, k=6, r=156, 8 perms`), and `cert_o7_319.json` (`n=319, k=7, r=156, 8 perms`) for `H·H = 0`, `H·L = 0`, `H·Lz = 0`, `L·Lz = I_k`, and exact `R_certs`/`S_certs` permutation equivariance. `verify_p12_independent.py` passed all 5 dense GF(2) group-generation checks (including `O(8, F_2)` `[[2478, 8]]`).

### 3. `pnp-cycle5/ObeliskNativeAlgorithms.lean` — **PASS** (`PUBLISH-READY`)
- **Path:** `/Users/will/Developer/obelisk-v6-wt/pnp-cycle5/ObeliskNativeAlgorithms.lean`
- **Cold Compile:** Exited `0` in `55.379s` under `lean -j1 -M 8192 -DwarningAsError=true` using the exact `LEAN_PATH` from `pnp-cycle5/verify.sh` (including `/Users/will/ArkenOS/obelisk-v7-ship/palomar/.work/five-syntheses/env.sh`, `paired-readout`, `pnp-cycle4/.build`, `fundamental-9d56c052`, `lane3`, `codex-grand-synthesis`, `sink-rank-two`, `multi-output-amortization`, `palomar/.work/unified/*`, and `obelisk-v7`). The 00:44 edit resolved all prior compile errors.
- **Axiom & Hygiene Audit:** Zero prohibited keywords. All 24 headline theorems depend only on `{propext, Classical.choice, Quot.sound}`, and all 5 Section-1 `ForceDictionary` theorems (`xorPrefixFormula_treeChangeCost_zero`, `xorPrefixFormula_eval_oneHotChain`, `exactOneChain_zeroChange_formula_choiceFree`, `exactOneChain_evalForce_pin_choiceFree`, `exactOneChain_dropTwo_evalCovers_collision_choiceFree`) are choice-free (zero `Classical.choice`).
- **Vacuity Guard:** `findings: []` (0 findings).
- **Python / Native CLI Audit:** `audit_cycle5_obelisk_algorithm.py` passed all 6 sections in `0.77s`, including live `obelisk-cli` SHA-256 receipt verification.

### 4a. `em-p2-c4-helix-paulis/CarbonHelixProbe.lean` — **FAIL** (`NEEDS FIX`)
- **Path:** `/Users/will/Developer/obelisk-v6-wt/em-p2-c4-helix-paulis/CarbonHelixProbe.lean`
- **Cold Compile:** **FAILED** after `7m20.21s` under `lean -j1 -M 8192 -DwarningAsError=true`, hitting `maximum number of errors (100; from option maxErrors) reached, exiting`.
- **Observed Errors:**
  1. `dsimp made no progress` at lines `1024..1200` (18 occurrences).
  2. `Tactic decide proved that the proposition ... is false` at line `1282` (`inT10X ... ∨ activeBlocks10 ... ≥ 3`) and line `1304` (`inT10Z ... ∨ activeBlocks10 ... ≥ 3`) — the formalized `decide` subgoals are literally false.
  3. `Tactic rewrite failed: motive is not type correct` at line `1425`.
  4. `dependsOnNoncomputable` at lines `2369` (`mkW2`) and `2386` (`tokToWord`), plus `(kernel) function expected` at line `2374`.
  5. `Tactic rfl failed` at line `2420+` (cascading to 100 `maxErrors`).
- **Vacuity Guard:** 4 benign `lookup-wrapper` findings (lines 125, 129, 133, 1625).

### 4b. `em-p3-fermionic-multi-entropy/GeneralBounds.lean` — **PASS** (`PUBLISH-READY`)
- **Path:** `/Users/will/Developer/obelisk-v6-wt/em-p3-fermionic-multi-entropy/GeneralBounds.lean`
- **Cold Compile:** Exited `0` in `1m43.64s` under `lean -j1 -M 8192 -DwarningAsError=true`.
- **Axiom & Hygiene Audit:** Zero prohibited keywords. All 6 headline theorems (`schur_collapse_identity`, `inv_skew_contraction_psd`, `schur_block_contraction`, `maximally_mixed_factor_bounds`, `general_11MC_nonnegative`, `general_11MC_sharp_bounds`) depend only on `{propext, Classical.choice, Quot.sound}`.
- **Vacuity Guard:** `findings: []` (0 findings).

### 4c. `em-p3-fermionic-multi-entropy/ObeliskFibreObstructions.lean` — **PASS** (`PUBLISH-READY`)
- **Path:** `/Users/will/Developer/obelisk-v6-wt/em-p3-fermionic-multi-entropy/ObeliskFibreObstructions.lean`
- **Cold Compile:** Exited `0` in `17.108s` under `lean -j1 -M 8192 -DwarningAsError=true`.
- **Axiom & Hygiene Audit:** Zero prohibited keywords. All 6 headline theorems (`Obelisk.recovery_iff_constant_on_fibres`, `bell111_n3`, `dimer111_n3`, `bog111_n3`, `gm2_cannot_recover_gm3_on_111`, `gm3_indefinite_sign_on_fermionic_gaussian`) depend only on `{propext, Classical.choice, Quot.sound}`.
- **Vacuity Guard:** `findings: []` (0 findings).

### 4d. `em-p6-twisted-gauging-identity/TwistedGaugingExtensions.lean` — **PASS** (`PUBLISH-READY`)
- **Path:** `/Users/will/Developer/obelisk-v6-wt/em-p6-twisted-gauging-identity/TwistedGaugingExtensions.lean`
- **Cold Compile:** Exited `0` in `56.244s` under `lean -j1 -M 8192 -DwarningAsError=true`.
- **Axiom & Hygiene Audit:** Zero prohibited keywords. All 22 headline theorems depend only on `{propext, Classical.choice, Quot.sound}`.
- **Vacuity Guard:** Reported 1 `uninhabited-carrier` finding on `LocalUnitaryRep` (`gaussOp_mul`, line 481). Benign: `LocalUnitaryRep G α m` is trivially inhabited by the trivial representation `U := fun _ => 1`.
