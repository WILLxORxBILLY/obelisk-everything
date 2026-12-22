# Results: solutions of the whole system in continuous time exist and are determined by their starts (tracker #178)

Agent-written 2026-11-12 by alpha-trion (Claude Code subagent for the session `e13cf057`). Brief: `brief.md` in this folder. Reviewer named in the brief: starscream (not yet reviewed). Nothing here is adopted, no law is chosen, and the relaxation law of the places stays an encoding choice of C-049, C-052 and C-056, not a law of the theory. Nothing is read as, or measures, activation; no meaning is proposed for any held item. No definition is motivated by Canonicle or any other application.

Lean: `theory/proofs/lean/Obelisk/WholeSystemExistence.lean` (new, outside the core build, header "ADDED candidate encoding, adopts nothing"), axiom report `theory/proofs/lean/check/WholeSystemExistenceAxioms.lean`. No existing file was edited. Nothing is committed.

## The picture first

Take any state of the cone inside the box: every place sending something between nothing and its bound, every patch's store between empty and its top. C-060 proved where the cone goes from such a state, but only for a future that was handed to it. Now the future is no longer handed over: from every such state there is a future, it goes on for ever, and there is only one. Two states that start close stay close, at worst drifting apart by a fixed exponential factor in time.

Before and after, on the shape. Before: C-060 could say "if the cone started from silence has a future, that future climbs to the quietest resting state", and for the memory example "if every start has a future, a start above the divide in both place and patch ends lit". After: the "if" is gone. The surviving shape is the same: the quietest and the loudest resting states, every future held between the future from silence and the future from the top, the two quarters of the memory example going to their ends. What changes is that these are now statements about every start in the box, not about whichever futures happen to be supplied. No resting state, no quarter and no limit moves.

How: outside the box the law is not assumed to behave. So the proof reads the law at the nearest point of the box (each coordinate pushed back into its range), which agrees with the law inside the box and is tame everywhere: its rates are bounded and change at most in proportion to the change of the state. The library's Picard–Lindelöf theorem solves the tamed law on every time window, the pieces agree where they overlap, and so join into one solution for all real times. At the edge of the box the tamed law points inward (at zero sending a place's rate is at least zero; at the top it is at most zero; likewise for stores), so a solution that starts in the box never leaves it, and inside the box the tamed law is the true one.

## Statements (in the brief's order)

Throughout, "the standing hypotheses" are C-052's `Hyp`: the tables K and R are non-negative, every patch hardens (its share never falls as its store grows), every place's answer never decreases and lies between 0 and its bound G. "The slope bound" is C-060's `FlowLip`: rate constants `c ≥ 0`; each answer rises by at most `Lg x` times the rise of what returns, on the range the box allows (from the drive `f x` to the drive plus what returns at the top of the box); each share rises by at most `Lr s` times the rise of its store, for stores between 0 and the top; `Lg, Lr ≥ 0`. Places and patches are finitely many. Distance between two states is the largest gap at any coordinate.

### 1. The field is Lipschitz on the box, and a tamed field exists: TRUE

- `field_lip_low`: between two ordered states of the box, each rate falls by at most `lipD` times the rise of its own coordinate. Together with C-060's `field_lip` (rises), a two-sided bound. Hypotheses: standing hypotheses, slope bound.
- `field_abs_le`: for any two states of the box (ordered or not), `|rate_i(z') - rate_i(z)| ≤ Σ_j lipM_ij |z'_j - z_j| + lipD_i |z'_i - z_i|`. Same hypotheses. (Proof: compare both states with their coordinatewise minimum, which is in the box.)
- `field_dist_le`, `field_lipschitzOnWith`: the field is Lipschitz on the box with the explicit constant `lipK = Σ_i (Σ_j lipM_ij + lipD_i)`, where
  - place x on place y: `c_x Lg_x Σ_s R_sx K_ys`; place x on store s: `c_x Lg_x R_sx Lr_s A_s(G)`; store s on place y: `k_s K_ys`; store on store: 0 (C-060's `lipM`);
  - own coordinate: a place `c_x`; a store `k_s Lr_s A_s(G) + λ_s` (`lipD`);
  - `A_s(G)` is what arrives at patch s when every place sends its bound.
  Same hypotheses.
- `tame` (the field read at `clampB` of the state; a proof tool), `tame_eq` (equals the field on the box), `clampB_dist_le` (moving into the box never increases distance), `tame_lipschitz` (Lipschitz on the whole space with constant `lipK`), `norm_tame_le` (bounded on the whole space by `tameBound = ‖field at 0‖ + lipK ‖top‖`). Hypotheses: standing hypotheses, slope bound. The brief's suggestion, the field composed with `clampB`, is exactly what is needed; no other taming was required.

### 2. Existence for all time from every start in the box: TRUE

- `tame_global`: from every state (in the box or not) the tamed field has a solution defined and differentiable at every real time. Hypotheses: standing hypotheses, slope bound. Route: `IsPicardLindelof.of_time_independent` and `exists_eq_forall_mem_Icc_hasDerivWithinAt₀` on `[-(n+1), n+1]` for each n (possible for every n because the tamed field is bounded on the whole space), glued by `ODE_solution_unique_of_mem_Ioo`.
- `tame_sol_inBox`: a solution of the tamed field that starts in the box stays in it at every `t ≥ 0`. Hypotheses: standing hypotheses and `c ≥ 0` only (no slope bound). Tools: `field_nonneg_of_eq_zero`, `field_nonpos_of_eq_top` (the field points inward at the faces of the box), and two one-dimensional barrier lemmas `le_of_deriv_nonpos_above`, `ge_of_deriv_nonneg_below`.
- **`flow_exists`**: from every start in the box there is `z` with `IsFlow W c z` and `z 0` equal to the start. Hypotheses: standing hypotheses, slope bound. Nothing else: no positivity of rates, no continuity of the answers outside the box's range, no step size.
- The brief's trap (`IsFlow` asks for a two-sided rate at time 0) does not arise: the tamed solution exists at negative times too, so the rate at 0 is two-sided. No weaker predicate was needed.

### 3. Uniqueness: TRUE

- **`flow_unique`**: two solutions (in the sense of `IsFlow`) from the same start in the box agree at every `t ≥ 0`. Hypotheses: standing hypotheses, slope bound. (C-060's `flow_compare` both ways, as C-060 said.)
- `flow_existsUnique`: existence and uniqueness in one statement.

### 4. C-060 without the existence assumption: TRUE

- `exists_flow_from_bottom` (item 5, from silence): the solution from no sending and empty stores exists, never decreases, and converges to the quietest resting state. Hypotheses: standing hypotheses, slope bound, every rate constant `c_x > 0`, every answer continuous.
- `exists_flow_from_top` (item 5, from the top): exists, never increases, converges to the loudest resting state. Same hypotheses.
- `flow_between_exists` (item 6): for every solution starting in the box, the solutions from silence and from the top exist and hold it between them at every `t ≥ 0`. Hypotheses: standing hypotheses, slope bound.
- `flow_limit_between'` (item 6, limit points) and `flow_tendsto_of_unique'` (item 6, one resting state): as C-060's `flow_limit_between` and `flow_tendsto_of_unique` with the two given solutions removed from the hypotheses. Hypotheses: standing hypotheses, slope bound, `c_x > 0`, answers continuous (and, for the second, the quietest and loudest resting states coincide).
- `fam_hex`, `fam_flow_upper_quarter'`, `fam_flow_lower_quarter'` (item 7): the memory family's two quarters with no `hex`. Hypotheses: uptake `κ > 0`, loss `λ > 0`, gain `γ ≥ 1`, above the fold (`4λ/κ < (γ - 1)²`), rate `c > 0`, the solution starts in the box strictly above (resp. below) the middle state in both sending and store.
- `c049_hex`, `c049_upper_quarter'`, `c049_lower_quarter'` (item 8): C-049's runs in the two quarters with no `hex`. Hypotheses: rate `τ > 0`; share starting in `(2/5, 1]` and sending in `(1/2, 3]` (tends to `(2/3, 3/2)`), or share in `[0, 2/5)` and sending in `[0, 1/2)` (tends to silence).

### 5. Semigroup property and continuity in the start: TRUE (done, it was cheap)

- `flow_semigroup`: if `z` is a solution starting in the box and `w` a solution with `w 0 = z s` (`s ≥ 0`), then `w t = z (t + s)` for every `t ≥ 0`. Hypotheses: standing hypotheses, slope bound.
- `flow_dist_le`: two solutions starting in the box satisfy `dist (u t) (v t) ≤ dist (u 0) (v 0) · e^{lipK · t}` for every `t ≥ 0`. Hypotheses: standing hypotheses, slope bound. (Library: `dist_le_of_trajectories_ODE` applied to the tamed field.)
- `isFlow_hasDerivAt`: a solution has the field as its derivative as a state of the whole (a tool).
- Stated for given solutions; no named flow map is defined (that would need the hypotheses inside a definition). With `flow_existsUnique` the two forms say the same.

### 6. C-049's runs from every start with share in [0, 1] and sending in [0, 3]: TRUE

- `isRun_of_flow`: the converse of `ofRun_isFlow`, in the exact form the brief asked: a solution of `c049W` with rate `τ` whose store stays in `[0, 1]` (where the clamped share and C-049's share agree) is a C-049 run (share = store, sending = place). No other hypothesis.
- `c049_store_mem`: a solution of `c049W` (rate `τ ≥ 0`) starting in the box with store at most 1 keeps its store in `[0, 1]` (above 1 the clamped share is 1 and the store only drains). So the hypothesis of `isRun_of_flow` is met automatically from such starts.
- **`c049_run_existsUnique`**: for every rate `τ ≥ 0` and every start with share in `[0, 1]` and sending in `[0, 3]`, a C-049 run (`IsRun`) from that start exists, keeps its share in `[0, 1]` and its sending in `[0, 3]`, and every run from the same start equals it at every `t ≥ 0`. This removes `CoupledMemory`'s "Existence of runs is not proved" for those starts.

### 7. Anything false: nothing found

No statement of the brief turned out false. Corrections to the brief, as wording only:

1. Statement 1 asked whether `field ∘ clampB` "is what is needed": it is, with no change; and the box is kept by it with no slope bound (the inward-pointing argument uses only the standing hypotheses and `c ≥ 0`), the slope bound being needed only for Lipschitz (hence for existence and uniqueness).
2. Statement 2 listed three ways around the two-sided rate at time 0; the second (solve the tamed law on all of ℝ) is the one used, and the brief's third (a weaker predicate) is not needed.
3. Statement 6 asked for the converse of `ofRun_isFlow` "if the converse holds": it holds as stated (store in `[0, 1]` throughout), and the store condition is itself proved from the start, so C-049 runs exist and are unique from every start in the stated ranges, not only in the two quarters.

## Assumptions, in one place

Finitely many places and patches; C-052's standing hypotheses; C-060's slope bound (with `c ≥ 0`); for the limit statements, `c > 0` and continuous answers; for the family, C-051's fold condition and `γ ≥ 1`. Starts in the box. Time `t ≥ 0`. The relaxation law of the places is C-049's encoding choice.

## What this does not establish

- **Starts outside the box** are not covered. The tamed law has solutions from any state, but outside the box it is not the true law, and nothing is assumed about the true law there.
- **Existence without the slope bound** is not proved. C-060's square-root example has solutions (two of them) without it; a general existence theorem from continuity alone (Peano) is not in the local library and was not attempted.
- `flow_dist_le`'s constant `lipK` is a crude sum over all coordinates, chosen for a short proof, not a sharp rate.
- C-060's other limits stand: the mixed quarters of the memory family stay undecided; C-049's exponential approach near the lit state is still not chained into one theorem with item 8; the discrete steps of C-056 are not derived from these flows nor these from them; patches that soften are not covered.
- The names `tame`, `lipD`, `lipK`, `tameBound` are proof tools; they carry no meaning in the theory.

## Suggested carrier updates (candidates only, for the lead)

- C-060 "Proof status and limits": its line "Existence of solutions is not proved" and the line "That two solutions from one start in the box agree ... is not written as its own theorem" are superseded by `flow_exists` and `flow_unique`, if this is reviewed and accepted. C-060 items 5 to 8 could cite the unconditional forms.
- CoupledMemory's docstring of `IsRun` ("Existence of runs is not proved") is superseded for starts with share in `[0, 1]` and sending in `[0, 3]` by `c049_run_existsUnique`. That file is not edited here.
- `theory/proofs/reproduce.sh` is an existing file and was not edited (the brief forbids it). Proposed step, in the form of the WholeSystemFlow step:

```
echo "project-build: compiling out-of-root module WholeSystemExistence (tracker #178)"
lake build Obelisk.WholeSystemExistence
echo "axiom-report: check/WholeSystemExistenceAxioms.lean"
lake env lean check/WholeSystemExistenceAxioms.lean
```

## Build receipt

- Toolchain: `leanprover/lean4:v4.34.0` (`theory/proofs/lean/lean-toolchain`), Mathlib pinned at `v4.34.0` (`lakefile.toml`), already built locally; nothing fetched, `lake exe cache get` not run, `OBELISK_FETCH_CACHE` not set.
- Checkout: `/Users/will/Developer/obelisk`, branch `claude/session-e13cf057-20261111`, HEAD `9a6cfedf28c068186f7ff891855c48ad0380e269`, with the new files uncommitted (and another agent's uncommitted `ShapeNearSwitch.lean` present, not built or touched here).
- Build: `cd theory/proofs/lean && lake build Obelisk.WholeSystemExistence` -> "Build completed successfully (8935 jobs)", `Built Obelisk.WholeSystemExistence (4.3s)`. Log: `build.log`, sha256 `d925029b18aabffb69c9ed2698d87b62caff6ab1061b7b733392f2e3f8a9818d`. Warnings: none from the new module; the log's warnings are replayed from the existing `Obelisk.BalancedOrDriven`.
- Axiom report: `cd theory/proofs/lean && lake env lean check/WholeSystemExistenceAxioms.lean` -> `axioms.log`, sha256 `5a97416cd181a7b9d59e8fd25809b6cbd461b4745cbe19dbe04c2ca20c974953`. 51 declarations, the full list from an environment scan of the module (theorems, definitions, equation lemmas `lipD.eq_1`, `tame.eq_1`, and seven `simp` auxiliaries of `field_nonpos_of_eq_top`). Result: 45 depend on `[propext, Classical.choice, Quot.sound]`, 6 on `[propext]` only; no other axiom, no `sorryAx`.
- Source checks: no `sorry`, `admit` or `axiom` declaration in the module; no comment or docstring line begins with the word `import` (the only lines beginning with it are the real imports).

## How to check

From `theory/proofs/lean`: `lake build Obelisk.WholeSystemExistence`, then `lake env lean check/WholeSystemExistenceAxioms.lean` and confirm every line names only `propext`, `Classical.choice`, `Quot.sound`. To see that the declaration list is complete, an environment scan of the module (constants whose module is `Obelisk.WholeSystemExistence`) gives 51 names, all in the report.

STATUS: done
