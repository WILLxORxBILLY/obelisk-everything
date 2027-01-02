# Track p3b-hc4-tri4 Report

## Verification Status

`HC4Cycle2.lean` compiles cleanly under `leanprover/lean4:v4.36.0` with `-DwarningAsError=true` (exit code 0).
The clean verification output, including `#print axioms` for all 18 exported theorems, is saved in `HC4Cycle2.lean.out`.

**Proof hygiene:**
- Zero `sorry`, `admit`, `native_decide`, `unsafe`, `extern`, `implemented_by`, `csimp`, custom `axiom`, or check-skipping `set_option`.
- Every exported theorem depends only on subsets of `[propext, Classical.choice, Quot.sound]` (three algebraic identities use only `[propext, Quot.sound]`).

---

## Proved in Lean (`HC4Cycle2.lean`, 18 Exported Theorems)

### Omission-Series Truncation (`SinkTwo.Dag`)
1. `SinkTwo.Dag.logFour` — Mod-16 truncation of `D.series t = W_D(t) / 2^(n - s)`, retaining layers `|m| ∈ {0, 1, 2, 3}` and dropping `|m| ≥ 4`.

### Part 1: Coupled Two-Triangle Cubic `tri2` (9 variables)
2. `HC4Cycle2.tri2_diff_ideal` — Exact factorization of `tri2` in the difference ideal `(a+d, b+e, c+f)`, showing `tri2` vanishes identically on the 6D subspace `a = d, b = e, c = f`. (`[propext, Quot.sound]`)
3. `HC4Cycle2.tri1_shear_residual` — The coupled shear `(a,b,c,d,e,f) ↦ (a+y, b+z, c+x, d+y, e+z, f+x)` shifts a single triangle `tri1` by `x*y*z`. (`[propext, Quot.sound]`)
4. `HC4Cycle2.tri2_coupled_shear` — `tri2` is invariant under `coupledShear` (the two `x*y*z` residuals cancel in `ZMod 2`). (`[propext, Quot.sound]`)
5. `HC4Cycle2.tri2_shared_dir_nontrivial` — Every nonzero direction in `span(x, y, z)` yields a non-constant discrete derivative of `tri2`.
6. `HC4Cycle2.dag_run_shift_eq` — If every gate row of `D : Dag n s` vanishes on `(v, 0)`, then `D.run (x + v) = D.run x`.
7. `HC4Cycle2.tri2_needs_all_three_shared_dirs` — Any XOR-AND DAG computing `tri2` must read all 3 independent directions in `span(x, y, z)` across its AND gates.
8. `HC4Cycle2.tri2_in_8_ands` — Explicit `Dag 9 8` witness computing `tri2` in 8 AND gates (upper bound `MC(tri2) ≤ 8`).

### Part 2: Mod-16 `Dag 12 9` Lift for `HC4`
9. `HC4Cycle2.flipWalshAny` — Generalization of `Nine.Target.flipWalsh` to arbitrary circuit size `s`.
10. `HC4Cycle2.hc4NineMod16` — For any `D : Dag 12 9` computing `hc4`, `D.series t ≡ 2 * (sg (Target.phase t) + 4 * val (Target.high t)) (mod 16)`.
11. `HC4Cycle2.hc4NineLayersMod16` — Explicit mod-16 layer equation combining `logFour` and `hc4NineMod16` on `|m| ≤ 3`.
12. `HC4Cycle2.hc4NineTwoModFour` — Any `D : Dag 12 9` computing `hc4` satisfies `D.series t ≡ 2 (mod 4)` for all `t`.
13. `HC4Cycle2.quadThreeSumDivFour` — On any 3D affine subspace `l0 + κ(X 3)`, `4 ∣ ∑ u, sg (D.phase (l0 + κ u))`.
14. `HC4Cycle2.evenSingleOfKernelVec` — A nonzero `v ∈ ker D.M` with `v i = 0` forces `2 ∣ D.layer t {i}`.
15. `HC4Cycle2.noKernelThree` — **Universal exclusion of `dim(ker D.M) ≥ 3`** for any `D : Dag 12 9` computing `hc4`: any injective `κ : X 3 →+ L 9` into `ker D.M` forces `4 ∣ D.series 0`, contradicting `hc4NineTwoModFour`.
16. `HC4Cycle2.tooLarge9` — Character-orthogonality packing bound at `s = 9` (`|L 9| = 262,144`): an injective `B : X 12 →+ L 9` isotropic on the 6D radical `Target.g` cannot admit even a single extra vector `w0 ∉ range B` orthogonal to `B (Target.g x)`.
17. `HC4Cycle2.noNineUniformLine` — **Complete mod-16 exclusion of the `d = 1` uniform-line `Dag 12 9` class** (where `ker D.M = {0, k0}`, `D.phase (l t + k0) = D.phase (l t)`, and `k0` passes every feasible mask of size `1 ≤ |m| ≤ 3`, covering Witness 1 and all its `(u, 9 - u)` unit/non-unit partitions).
18. `HC4Cycle2.noRadicalBlindHigh` — Exclusion of any circuit (of arbitrary size) whose mod-16 high digit `H = Target.high` is invariant along a nonzero `Target.parallel` direction `x`, contradicting `Target.detect`.

---

## Companion Python / C++ Scripts in This Directory

No separate script run logs or JSON certificates were saved alongside the scripts in this directory; the scripts themselves implement:
- **`tri2` (9 vars, 7 ANDs) & `HC4` (12 vars, 13 ANDs) SAT/heuristic suite:**
  - `analyze_tri2.py`, `find_stabilizer.py`, `test_orbits.py`, `gate_elim_tri2.py` — Walsh/ANF analysis, computation of the `GL(9, F_2)` stabilizer of `tri2` (size 24, doubling `|S_3 × C_2| = 12` via `coupledShear`), and orbit decomposition on hyperplanes / `Gr(2, 9)`.
  - `fast_sat_test.py`, `fast_cnf_v2.py`, `tune_cnf.py`, `test_balanced_cegis.py`, `bench_f8.py`, `check_mod_deg4.py`, `probe_templates_and_f8.py`, `tri2_and_hc4_sat_suite.py` — CaDiCaL-based CNF/CEGIS encodings with RREF + MSB-lex symmetry breaking for `tri2` (7 ANDs, restricted templates, 8-variable slices, degree-≤3 quotient) and `HC4` (13 ANDs, partial-prefix reuse).
  - `search_upper.cpp`, `search_upper_v2.cpp`, `search_hc4_13_and_tri2_7.cpp` — Multi-threaded C++20 bitboard simulated-annealing / tabu upper-bound searches for `tri2` at `k = 7` and `HC4` at `k = 13`.
- **`Dag 12 9` mod-16 structural exploration:**
  - `analyze_dag12_9.py`, `analyze_dag12_9_obstruction.py`, `study_dag12_9_all.py`, `study_dag12_9_mod16.py`, `check_witness0_general.py`, `check_unit_radical_dag9.py`, `test_classes_AB.py` — Layer-series inspection of `gauss.json` witnesses (Witness 0: `d = 2, ρ = 0, c = 4`; Witness 1: `d = 1, ρ = 1, c = 5`) and structural probing of `(d, ρ_0, c, u)` classes.

---

## What Remains Open

1. **Unconditional `MC(tri2) = 8` (ruling out 7 ANDs):** Lean proves `MC(tri2) ≤ 8` (`tri2_in_8_ands`) and structural lower-bound ingredients (`tri2_needs_all_three_shared_dirs`, `tri2_diff_ideal`, `tri2_coupled_shear`), but an unconditional 7-AND impossibility proof for `tri2` is not yet proved in Lean.
2. **Unconditional `Dag 12 9` exclusion for `HC4` (`MC(HC4) ≥ 10`):** Lean rules out:
   - all `dim(ker D.M) ≥ 3` (`noKernelThree`),
   - the `d = 1` uniform-line class (`noNineUniformLine`), and
   - any circuit with a radical-blind high digit (`noRadicalBlindHigh`).
   Remaining `Dag 12 9` regimes (`d = 0`, non-uniform `d = 1` where `k0` does not pass all feasible `1 ≤ |m| ≤ 3` masks or flips phase, and general `d = 2` without radical-blindness) are not yet unconditionally closed in Lean.
3. **`HC4` at 13 ANDs:** Neither a 13-AND witness nor a general 13-AND lower bound for `HC4` is proved in Lean.
