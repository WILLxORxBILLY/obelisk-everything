# Gate 1, part A: the arrow in rate form, and the check files (tracker #203)

Agent-written 2026-11-12 (local date; the run folder is dated 2026-11-13 UTC) by the alpha-trion subagent of the worker session on branch `claude/cone-state-space-af3d66`. **tracker #203**, Gate 1 part A. ADDED candidate encodings; nothing is adopted.

**On whose word this runs.** RESULTS.md records that the session started Gate 1 on its own reading of Will's answer about stepping ("going with your "yes". i agree", 2026-11-13). That reading is the session's, not his word, and he can stop it. This part chooses nothing about whether arrivals add, gives no meaning to any held item (L3, V = L2·L3, the residual space, the density line, H1, A, the 45° angle as a ruling), chooses no law, and reads nothing as activation. No carrier (`CURRENT-POSITION.md`, `CLAIMS.jsonl`, `APPROVALS.jsonl`, conjecture records), no tracker entry, `reproduce.sh` and `check_proofs.py` were left untouched. No application motivated any definition.

**Files written (all untracked, nothing committed):**
- `theory/proofs/lean/Obelisk/ArrowRate.lean` (new module, 677 lines)
- `theory/proofs/lean/check/HiddenInformationAxioms.lean`
- `theory/proofs/lean/check/ConeStateSpaceAxioms.lean`
- `theory/proofs/lean/check/ConeMirrorAxioms.lean`
- `theory/proofs/lean/check/ArrowRateAxioms.lean`
- this file.

## Findings first

1. **The arrow now holds in Lean in rate form and in continuous time, for the adding surface's measure.**
   - The hypotheses are C-072 item 5's conditions (`TheWall.halfRate p q`) with `p`, `q` nonnegative, at a positive cone pattern.
   - **Rate form:** the rate of change of the unfolding's shared information along the cone's rate is at most zero (`arrow_cone_le`).
   - **Continuous time:** along any curve of cone patterns that obeys the cone's rate and stays positive on an interval, the unfolding's shared information does not increase (`arrow_cone_antitoneOn`).
   - **What is not proved:** that such a curve exists and stays positive. That is a hypothesis.
   - No matrix exponential is used. The route is the derivative, not exp(t(G⊗I + I⊗G)) = exp(tG)⊗exp(tG). So review finding 3's missing step is not needed, and it is still not formalised.
2. **What "derivative" means.** It is a genuine time derivative along a curve, not only a formula: `HasDerivAt (fun t => sharedInfo (γ t)) (dShared (γ t₀) V) t₀` for every curve γ whose coordinates have derivative V at t₀ and which is positive at t₀ (`hasDerivAt_sharedInfo`). The explicit formula is `dShared U V = Σ V · log (U / (row totals ⊗ column totals / total))` (`dShared_explicit`). The straight line through U in direction V is one such curve, which gives the directional derivative (`hasDerivAt_sharedInfo_line`). A solution of the law is another.
3. **The terms from the totals' change cancel, for every direction.** This holds for any V, not only directions with total zero (`totals_cancel`). The proof uses no property of the law. The law enters only in the sign.
4. **The sign comes walker by walker.** Each walker's part is at most zero (`walker_le`, `dShared_rect_split`). That is rate-form data processing (`rate_dpi`) applied with q = (row total) × (a weight from the other index). The leftover terms add to Σ (G R) = 0. This is the route the falsifier record sketched in its gate verdict.
5. **Zero at products, and only there.** At a positive pattern the derivative is zero in every direction exactly when the pattern is a product (`dShared_all_zero_iff`). Along the cone's law, at a folded product u ⊗ u, the derivative is zero for any real p, q (`arrow_cone_zero`, `arrow_cone_zero_hasDerivAt`).
   - So in continuous time hidden information is at most second order from a folded product. The records' all-at-once step, by contrast, creates it from zero (HiddenInformation's `cone_step_creates`).
6. **TheWall's names line up; nothing is missing.**
   - `TheWall.fold_netFlow p q v : netFlow (sqRate p q) (fold v) = fold (netFlow (halfRate p q) v)`.
   - `sqRate p q = rectRate (nbRate p q) (nbRate p q)` holds by `rfl` (`sqRate_eq_rectRate`).
   - The only absent object is a continuous-time flow: TheWall defines the rate and the discrete step, not a semigroup. Here "the cone's law in continuous time" is therefore encoded as "a curve whose derivative is the cone's rate". That is the continuous-time form his answer names, as the session reads it; it is not a new law.
7. **Check files from an environment scan, for all four new modules.**
   - Counts: HiddenInformation 91 declarations, ConeStateSpace 79, ConeMirror 89, ArrowRate 68.
   - Every line is within `propext`, `Classical.choice`, `Quot.sound`; eight ConeMirror declarations depend on no axioms.
   - **The method was validated.** The same scan applied to `TheWall.lean` from source gives exactly the 298 names of the repository's own `check/TheWallAxioms.lean`, with an empty diff.

## A picture first

**Before.** Two cells, every rate one. Put 2 at each of the cone's three places: the two surface places and the one place below the surface.

On the cone this looks featureless. Unfolded to the 2-by-2 square it is not. Surface places are half cells, so their amounts stay on the diagonal, while the place below is split between its cell and its mirror. The square holds 2, 1 in the first row and 1, 2 in the second.

The two walkers are together more often than independence allows:
- independence with the same row and column totals (3, 3) would put 1.5 everywhere;
- the shared information is 4 log(4/3) + 2 log(2/3) ≈ 0.340 (in nats, times the total 6).

**Along the law.** Under the cone's law in continuous time, the square is 1.5 + ½e^{−4t} on the diagonal and 1.5 − ½e^{−4t} off it. On the cone that is 1.5 + ½e^{−4t} at each surface place and 3 − e^{−4t} below.
- At the start the rate of change of shared information is `dShared` = −4 log 2 ≈ −2.77.
- It then decays like e^{−8t}. Eight is four times the one-walker gap of 2, as in RESULTS finding 10.

**After.** The cone holds 1.5, 1.5 and 3: the place below the surface holds twice what each surface place holds. That is the folded product, and the shared information is zero.

**What changed in the surviving shape.** No reading moved at any time. The added arrivals (the square's row totals) are 3 and 3 throughout. All of the motion is in the hidden part: the coincidence of the two arms washes out.

The example also shows which cone pattern carries no hidden information on the adding surface's measure. It is not the uniform one. It is the one with C-057's half-cell weight on the surface row (RESULTS finding 9: a uniform pattern has the told-apart measure zero and the adding measure positive).

**Contrast with the gate.** Start instead at the folded product with 1 and 4 on the surface places and 4 below. Its square is (1, 2 / 2, 4).
- **Continuous time:** the derivative there is exactly zero (`arrow_cone_zero`).
- **The records' all-at-once step:** one step of size 1/10 makes the square's determinant −9/100 (HiddenInformation's `two_cell_instance`).

The numbers in this section are hand computations (the 2-by-2 law solves in closed form), checked in floats by a scratch script that was not kept. That script found:
- shared information 0.33980;
- dShared −2.772589, against a central difference of −2.7725887;
- the closed form matches the law to 1.5·10⁻¹¹;
- the ratio of shared information to e^{−8t} is 1/3 at t = 1 and t = 2;
- the row totals stay at 3;
- dShared is 0 at (1, 2 / 2, 4).

None of these numbers is in Lean.

## Theorems, by brief item

The file is `theory/proofs/lean/Obelisk/ArrowRate.lean`, namespace `Obelisk.ArrowRate`. It imports `Mathlib` and `Obelisk.TheWall` only; through TheWall it reaches RectangleSplit, DriftDiffusion, ConeSwitch and ConeFolds, all built in the main checkout.

The rate at place i is the records' `netFlow k u i = Σ_j (k j i · u j − k i j · u i)`. That is the brief's (Gu) i. "Rates nonnegative off the diagonal" means `∀ i j, i ≠ j → 0 ≤ k i j`. The diagonal never matters, because it cancels in `netFlow`.

**Restated definitions.** `relEnt` and `sharedInfo` are restated verbatim from `Obelisk/HiddenInformation.lean` of this worktree, under the same names in this namespace. HiddenInformation has no built `.olean`, so it cannot be imported. A scratch file that elaborates both module bodies together proves `ArrowRate.relEnt p q = HiddenInformation.relEnt p q` and `ArrowRate.sharedInfo P = HiddenInformation.sharedInfo P` by `rfl` (exit 0). That file was not kept in the repository. New here are `dShared` (definition), `rowTot_pos`, `colTot_pos` and `grand_pos`.

### (a) Rate-form data processing

- **`rate_dpi`.** For any finite set, rates nonnegative off the diagonal, and positive p, q: Σ_i (G p)_i · log(p_i/q_i) − Σ_i p_i · (G q)_i / q_i ≤ 0.
  - In plain words: when two positive patterns move under one law, the relative entropy between them cannot rise. The Σ ṗ term vanishes because G keeps the total.
  - Route: log x ≤ x − 1, through `bracket_nonpos`.
- **`rate_dpi_identity`.** The left side equals Σ_i Σ_j k_ji · q_j · (r_j log(r_i/r_j) − r_i + r_j) with r = p/q. Every term is at most zero. Hypotheses: p, q positive; any real rates.
- **`rate_dpi_eq_zero_iff`** (the optional equality case). The rate is zero exactly when r takes the same value at the two ends of every link j → i with positive rate.
  - "Constant on each connected piece" follows by chaining links. That graph statement is not formalised.
- **Does not establish:** anything new. This is classical (the de Bruijn / H-theorem form of data processing for Markov generators).

### (b) The square

- **`hasDerivAt_sharedInfo`.** For any curve γ : ℝ → (I × J → ℝ) with coordinate derivatives V at t₀ and γ t₀ positive, sharedInfo ∘ γ has derivative `dShared (γ t₀) V` at t₀.
  - Hypotheses: those only.
  - Finite rectangles I × J are covered in general; the brief's Fin n × Fin n is a special case.
  - Empty I or J is handled.
- **`dShared_explicit`.** The formula Σ V · log(U / (rowTot ⊗ colTot / grand)).
- **`totals_cancel`.** For positive U and any V: Σ_z (V − U(Ṙ/R + Ċ/C − Ṫ/T)) = 0. These are the terms from the totals' change.
- **`hasDerivAt_sharedInfo_line`.** The directional derivative along t ↦ U + t·V at t = 0.
- **`walker_le`.** One walker's part is at most zero. Hypotheses: rates nonnegative off the diagonal; positive patterns W l; positive weights c l.
- **`dShared_rect_split`.** Along `netFlow (rectRate kI kJ) U`, dShared is the row walker's part plus the column walker's part. Any real rates.
- **`dShared_rect_le`.** For two walkers moving independently (`rectRate kI kJ`, each with rates nonnegative off the diagonal) and positive U: `dShared U (netFlow (rectRate kI kJ) U) ≤ 0`.
- **`arrow_rect`.** A curve that obeys the two-walker rate at t₀ and is positive there has derivative `dShared` at t₀, and that derivative is ≤ 0.
- **`arrow_rect_line`.** The same along the straight line.
- **`arrow_rect_antitoneOn`.** If a curve obeys the two-walker rate at every time of a convex set D and is positive there, sharedInfo ∘ γ does not increase on D.
  - Hypothesis: HasDerivAt at every point of D, endpoints included.
  - A solution of the linear law defined on all of ℝ, such as exp(tM)U₀, has that.
- **Does not establish:**
  - that solutions exist or stay positive (classical for a linear law with nonnegative off-diagonal rates; not proved here);
  - Fréchet differentiability of sharedInfo (only derivatives along curves are proved, which is all a time derivative needs);
  - anything about the discrete all-at-once step, which can create shared information (HiddenInformation);
  - anything with a negative rate, where the falsifier found the arrow fails (f4 E).
- **Cross-check.** The formula is the one the falsifier evaluated in floats along `netFlow halfRate`: f5 found dH ≤ 0 at 252 starts. f5 writes U/(m mᵀ) for a pattern of total one, which is this formula with T = 1.

### (c) The cone

- **`arrow_cone_le`.** Under C-072 item 5's conditions (`TheWall.halfRate p q`) with `∀ m, 0 ≤ p m` and `∀ m, 0 ≤ q m`, and a positive cone pattern v: `dShared (fold v) (fold (netFlow (halfRate p q) v)) ≤ 0`.
  - Proof: TheWall's `fold_netFlow` turns the cone's rate into the square's rate, then `dShared_rect_le` with `nbRate p q` on both arms (`nbRate_nonneg`).
  - Only the square's neighbour rates need to be nonnegative. Nothing is assumed about `halfRate` itself.
- **`arrow_cone`.** A curve of cone patterns that obeys the cone's rate at t₀ and is positive there: the unfolding's sharedInfo has derivative `dShared …` at t₀, and it is ≤ 0. Through `hasDerivAt_fold` (unfolding commutes with differentiation) and `fold_pos`.
- **`arrow_cone_line`.** The same along v + t·(cone's rate).
- **`arrow_cone_antitoneOn`.** Over a convex set of times, as in (b).
- **Does not establish:**
  - anything about the told-apart measure (C-074's divergence to out-and-back), which rises under this same law (falsifier f3: 41 of 60);
  - which measure the theory should use;
  - whether arrivals add (Will's open item);
  - any meaning for the unfolding or for shared information;
  - anything off item 5's conditions (two profiles or whole cells; that is T2 and part B);
  - anything in three dimensions round the axis (review finding 2a).

### (d) Zero at products

- **`dShared_prod`.** At a product with nonzero total, dShared is zero in every direction. No sign condition.
- **`dShared_eq_zero_of_prod`.** The same for a positive pattern that is a product.
- **`dShared_all_zero_iff`.** For a positive pattern, dShared is zero in every direction exactly when the pattern is a product.
- **`arrow_cone_zero`.** At a positive cone pattern with `fold v = prod u u`, the rate along the cone's law is zero, for any real p, q.
- **`arrow_cone_zero_hasDerivAt`.** The same as a derivative along a curve.
- **Does not establish:**
  - that a folded product stays a product in continuous time (classical; not composed here);
  - the second-order coefficient (part B's concern);
  - that shared information is zero at a folded product. That is HiddenInformation's `sharedInfo_prod`; it is not restated here.
  - "Antitone, zero at the start and never negative, so it stays zero" is likewise not composed in Lean: the nonnegativity lemma lives in the other module.

## The check files

**Method.** No new module has a built `.olean`, so a check file that imports one cannot be compiled yet. I did the following, all in the session scratchpad.
1. **Scan.** Each module's source, with its `#print axioms` lines removed, was compiled standalone with a `run_cmd` appended. The `run_cmd` lists every constant in `env.constants.map₂`, which is the constants the file itself adds, sorted, and tags each as public, internal or private.
2. **Generate.** Each check file is a header comment plus `set_option linter.auxLemma false` plus one `#print axioms` line per scanned name, on the pattern of `check/ArrivalShareAxioms.lean` and `check/TheWallAxioms.lean`.
3. **Verify.** Each module's source, with its own print lines removed, was compiled standalone followed by its check file's body (the `import` line dropped). I confirmed exit 0, exactly one output line per name, and the axiom set of every line.
4. **Validate the scan.** The same scan applied to the main checkout's `TheWall.lean` reproduces the name set of the existing `check/TheWallAxioms.lean` exactly: 298 names, empty diff.

| Check file | Names | Within the three | Of which none | Private | Outside own namespace | Verify exit | Verify log sha256 |
|---|---|---|---|---|---|---|---|
| `check/HiddenInformationAxioms.lean` | 91 | 91 (75 all three, 1 propext + Quot.sound, 15 propext only) | 0 | 0 | 0 | 0 | `e03784827a46e6bcb17c0d1b27e06e6633b1acd60951c75deaec38a085a944aa` |
| `check/ConeStateSpaceAxioms.lean` | 79 | 79 (64 all three, 15 propext only) | 0 | 0 | 0 | 0 | `8c0113a3d45b37c517e1518f5d779ef4749797419b7d0dd93bdc5bb515018e12` |
| `check/ConeMirrorAxioms.lean` | 89 | 81 (64 all three, 3 propext + Quot.sound, 14 propext only) | 8 | 0 | 0 | 0 | `2c4f6e3348fd959985f87bb1834711903f82760625f4d5b3d6e39895305fbfbf` |
| `check/ArrowRateAxioms.lean` | 68 | 68 (44 all three, 24 propext only) | 0 | 0 | 0 | 0 | `dee66c485c88234e730a74669daefc296b49c6dcdf7bb8a006b62e30102aa3a3` |

The ConeStateSpace and ConeMirror counts (79 and 89; 81 within the three plus 8 with none) agree with T3-T6-NOTES.

**Checker, read-only.** I loaded `.github/scripts/check_proofs.py` in a scratch Python session without editing it.
- **As it stands**, it reports each of the four new reports as "not covered: add … to AXIOM_REPORT_MODULES". Separately, the new modules already fail its out-of-root, inventory and added-file checks; that was true before this part.
- **With the four modules added in memory** to `AXIOM_REPORT_MODULES`, `OUT_OF_ROOT_MODULES` and `FULL_THEOREM_COVERAGE`, its axiom-report check reports 0 errors.
- I did not run `make check` in full.

**For the bookkeeping lead (check configuration; I wrote none of it).**
- **`theory/proofs/reproduce.sh`:** one step per module, after the ArrivalShare step, in the existing pattern:

      echo "project-build: compiling out-of-root module HiddenInformation (tracker #203)"
      lake build Obelisk.HiddenInformation
      echo "axiom-report: check/HiddenInformationAxioms.lean"
      lake env lean check/HiddenInformationAxioms.lean

  The same goes for `ConeStateSpace`, `ConeMirror` and `ArrowRate`.
- **`.github/scripts/check_proofs.py`:** add `"Obelisk/HiddenInformation.lean"`, `"Obelisk/ConeStateSpace.lean"`, `"Obelisk/ConeMirror.lean"` and `"Obelisk/ArrowRate.lean"` to both `AXIOM_REPORT_MODULES` and `OUT_OF_ROOT_MODULES`, with a `# tracker #203` comment.
- **`theory/proofs/claim-map.json`, `"inventory"`.** These counts were computed with the checker's own `declaration_counts`:

      "Obelisk/HiddenInformation.lean": {"def": 8, "theorem": 60},
      "check/HiddenInformationAxioms.lean": {},
      "Obelisk/ConeStateSpace.lean": {"def": 11, "theorem": 41},
      "check/ConeStateSpaceAxioms.lean": {},
      "Obelisk/ConeMirror.lean": {"def": 12, "theorem": 47},
      "check/ConeMirrorAxioms.lean": {},
      "Obelisk/ArrowRate.lean": {"def": 3, "theorem": 35},
      "check/ArrowRateAxioms.lean": {},

- **`claim-map.json`, `"added_files"`.** One entry per file, in the pattern of the TheWall entry ("No Will ruling adopts this module: an ADDED candidate encoding that adopts nothing, kept outside the build root by policy …", registered under tracker #203).
- **Not covered here.** `Obelisk/FoldCondition.lean`, which appeared in the worktree during this run (part B, not mine), has no check file from me. It will need the same four kinds of entry.
- **Before main.** `lake build` of all five modules and a rerun of the check files against the built modules. The scan should be repeated on the built `.olean`; an equation lemma realised in a different module could change a count.

## Build record

- **Host:** macOS arm64 (Darwin 25.6.0).
- **Toolchain:** `/Users/will/.elan/toolchains/leanprover--lean4---v4.34.0/bin/lean`, `lean --version` "Lean (version 4.34.0, arm64-apple-darwin24.6.0, commit 293d5d0c0c3f3dded4688b3ccd6a33939ac5102b, Release)".
- **Mathlib:** the main checkout's manifest revision `5ed2965256430c3649e86755f9576b54eca72435`.
- **Imported Obelisk modules:** the main checkout's built `.olean` files. The sources of `TheWall`, `RectangleSplit` and `DriftDiffusion` in this worktree are byte-identical to the main checkout's (`cmp`).
- **Worktree commit:** HEAD `0ae1dbcbc589520bd3d5a9f230727079737021a0`, branch `claude/cone-state-space-af3d66`. All new files are untracked; nothing was committed.
- **Command:** the brief's standalone `lean` command on `/Users/will/Developer/obelisk/.claude/worktrees/cone-state-space-af3d66/theory/proofs/lean/Obelisk/ArrowRate.lean`. It writes nothing in the main checkout. `lake build` was not run and `lake exe cache get` was never run. Job counts: not applicable (one file, no `lake`).
- **Result:** exit 0, wall time 9.4 s with the imports cached. No warnings and no errors.
- **Axiom report:**
  - The module ends with 22 `#print axioms` lines, one per main theorem (`rate_dpi_identity`, `rate_dpi`, `rate_dpi_eq_zero_iff`, `dShared_explicit`, `totals_cancel`, `hasDerivAt_sharedInfo`, `hasDerivAt_sharedInfo_line`, `walker_le`, `dShared_rect_split`, `dShared_rect_le`, `arrow_rect`, `arrow_rect_line`, `arrow_rect_antitoneOn`, `dShared_prod`, `dShared_eq_zero_of_prod`, `dShared_all_zero_iff`, `arrow_cone_le`, `arrow_cone`, `arrow_cone_line`, `arrow_cone_antitoneOn`, `arrow_cone_zero`, `arrow_cone_zero_hasDerivAt`). All 22 name exactly `propext`, `Classical.choice`, `Quot.sound`.
  - The environment scan covers all 68 declarations (table above); none names `sorryAx`.
- **Source scan.** A whole-word `grep` for `sorry`, `admit`, `axiom`, `native_decide`, `sorryAx`, `unsafe`, `implemented_by`, `extern`, `opaque`, `macro` and `set_option` over the module and the four check files, excluding the `#print axioms` lines, finds only the check files' `set_option linter.auxLemma false`, which is the existing check-file convention.
- **sha256:**
  - `Obelisk/ArrowRate.lean`: `fda1222deba465ca3e2d711a68fa425d418b8facc24e1e035c3dcb0525f3517e`
  - compile log (the 22 axiom lines): `ab6e29dfca3852d160498c248a0f87fa098261a09cca87422ff4cac0aed39e70`
  - `check/ArrowRateAxioms.lean`: `ebd31215f1211ad8e313ff4e3136ee2ae446711dea90d25acf2c7bf13562d06b`
  - `check/HiddenInformationAxioms.lean`: `3c10c57f3e189f7f1adc78f2e1cbdeac40db33e43cefffcb0e998cd77d47c6ef`
  - `check/ConeStateSpaceAxioms.lean`: `d19c5ccb098ff9ac0e03623b337e1a774d808330f28d421e5636280d7c653e9b`
  - `check/ConeMirrorAxioms.lean`: `690e0fc159188cf40bdc63d4a5bd69268fda4f15ca14ec11127b80cca4669149`
  - The three Gate 0 modules are unchanged: HiddenInformation `639d3ce4…`, ConeStateSpace `750a90fc…`, ConeMirror `1434f9cd…`, as pinned in review.md.

## Flags for the lead

- **Missing note.** The brief points to a note in `falsifier/FALSIFIER.md` headed "For alpha-trion, before Lean". The file has no such note. I used its "Gate verdict" paragraph, which describes the same route.
- **RESULTS finding 3 is now stale.** It says the continuous-time and rate forms "were checked in floats, not proved in Lean". With this module:
  - the rate form is in Lean;
  - the continuous-time form is in Lean for any solution that stays positive;
  - the existence and positivity of solutions, and the product-of-exponentials step, are not.

  Updating RESULTS is the session's job, not mine.
- **Stale relative to the recorded answer.** TheWall's header says "The law is the records' `DriftDiffusion.netFlow` / `flowStep`". By Will's answer as the session reads it, the all-at-once `flowStep` is ruled out as the way a step-by-step law is written; the rate `netFlow` is unaffected. TheWall's theorems about `flowStep` remain true statements. Only a reading of `flowStep` as "the cone's law" would now be stale. I changed nothing.
- **Application leakage:** none found in this module.

## How to check it

1. Compile the module with the brief's command (writes nothing). Expect exactly 22 lines, each `'Obelisk.ArrowRate.<name>' depends on axioms: [propext, Classical.choice, Quot.sound]`, and nothing else.
2. For a check file before its module is built:
   - take the module source with its `#print axioms` lines removed;
   - append the check file without its first (`import`) line;
   - compile the result with the same command.

   Expect 91, 79, 89 or 68 lines, every one within the three standard axioms.
3. Once the modules are built: `lake build Obelisk.<M>`, then `lake env lean check/<M>Axioms.lean`.

## Addendum, 2026-11-12 local date (run folder 2026-11-13 UTC): the check file for part B's module

Written on the coordinator's follow-up for tracker #203, under the same rules: worktree only, no `lake build`, no commits.

**What was written.** `theory/proofs/lean/check/FoldConditionAxioms.lean`, the check file for `Obelisk/FoldCondition.lean`. That module is part B's and is described in `GATE1-B-NOTES.md`. I did not edit it. Its sha256 was `9f7812cd5b2ab2e799189d8f617a47e5e8ed0ffd2f6498e725c8e61885869a29` before the scan and again after it.

**Method.** The same environment scan that was validated on TheWall (section "The check files" above):
- the module source, with its 31 `#print axioms` lines removed, was compiled standalone with the scan appended;
- the check file was generated from the scan;
- the module source was then compiled followed by the check file's body, without its `import` line.

**Result.**

| Check file | Names | Within the three | Of which none | Private | Outside own namespace | Verify exit | Verify log sha256 |
|---|---|---|---|---|---|---|---|
| `check/FoldConditionAxioms.lean` | 116 | 116 (82 all three, 8 propext + Quot.sound, 26 propext only) | 0 | 0 | 0 | 0 | `d08ad49c3469f79093385494ab0b839bf52e76b6b35eabf0f724386c6da08d07` |

- There is one output line per name.
- No line names `sorryAx`, and no line names an axiom outside `propext`, `Classical.choice` and `Quot.sound`.
- The scan split the 116 names into 77 public and 39 internal (proof auxiliaries and equation lemmas).
- A whole-word token scan of the check file finds only `set_option linter.auxLemma false`, which is the existing convention.
- The check file's sha256 is `4d784d2805584945601e3ad311cc2ccf89676c7b42c23483707f4d0e77b84ec1`.

**Checker, read-only.** As it stands, `check_proofs.py` reports "Axiom report check/FoldConditionAxioms.lean is not covered". With all five new modules registered in memory, its axiom-report check reports 0 errors. The checker file was not edited.

**For the bookkeeping lead (check configuration; I wrote none of it).**
- **`theory/proofs/reproduce.sh`:** one step, after the four above:

      echo "project-build: compiling out-of-root module FoldCondition (tracker #203)"
      lake build Obelisk.FoldCondition
      echo "axiom-report: check/FoldConditionAxioms.lean"
      lake env lean check/FoldConditionAxioms.lean

- **`.github/scripts/check_proofs.py`:** add `"Obelisk/FoldCondition.lean"` to both `AXIOM_REPORT_MODULES` and `OUT_OF_ROOT_MODULES`, with the `# tracker #203` comment.
- **`theory/proofs/claim-map.json`, `"inventory"`.** Counted with the checker's own `declaration_counts`:

      "Obelisk/FoldCondition.lean": {"def": 17, "theorem": 47},
      "check/FoldConditionAxioms.lean": {},

- **`claim-map.json`, `"added_files"`:** entries for both files, in the pattern of the TheWall entry, registered under tracker #203.
- **Before `main`:** `lake build Obelisk.FoldCondition`, then a rerun of the check file against the built module, and a repeat of the scan on the built `.olean`.

## Addendum (2026-11-13 UTC, agent-written by the session integrating tracker #203, after the Gate 1 review, findings G4 and G6)

- The two-cell picture's "No reading moved at any time" holds for the added arrivals only: they stay at (3, 3). Taken apart, the down arrivals move from (2, 4) to about (1.5, 4.5) and the across arrivals from (4, 2) to about (4.5, 1.5) (reviewer's probe).
- The contrast with the gate is not the first derivative: that is zero along the all-at-once step too (`FoldCondition.hasDerivAt_sharedInfo_step`). The real contrast is that with one profile, from a folded product, continuous time keeps the adding measure at exactly zero (from `arrow_cone_antitoneOn`, `HiddenInformation.sharedInfo_nonneg`, `sharedInfo_prod`; composed by the reviewer in scratch, not yet in a module).
- Will's first answer is read as in RESULTS.md, not more widely: the records' all-at-once step "is not to be used where hidden information is measured on the adding surface", in the records' encodings only. It is not a rule on how applications write step-by-step laws.
