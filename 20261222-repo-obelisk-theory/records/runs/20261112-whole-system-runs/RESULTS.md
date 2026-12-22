# Runs of the whole system in discrete time: results (tracker #170)

Agent-written 2026-11-12 by alpha-trion (Claude Code subagent for the session `e13cf057`),
**tracker #170**. Brief: `brief.md` in this folder. Owner: alpha-trion; reviewer: starscream.
Nothing here is adopted, nothing is Will's, no law is chosen, no meaning is proposed for any held
item, and nothing is read as, or measures, activation. The discrete step is an encoding choice
(the forward-Euler step of C-052's joined rates, which are themselves unapproved: C-045's store law
and C-049's place relaxation law, the research session's addition), in the style of
`DriftDiffusion.flowStep` (C-046). Nothing here says the cone moves in steps.

Files (none committed, no existing file edited):

- `theory/proofs/lean/Obelisk/WholeSystemRuns.lean` (1526 lines; outside the core build; header
  "ADDED candidate encoding, adopts nothing"; brings in `Obelisk.WholeSystem` and
  `Obelisk.RecordSharpenings`, the latter only for `fold_above`; changes neither).
- `theory/proofs/lean/check/WholeSystemRunsAxioms.lean` (axiom report, 188 declarations).
- `build.log`, `axioms.log` in this folder.

## The picture first

Take C-049's memory family, one place and one patch: the state is a point (sending `e`, store
`σ`). Above the fold there are three resting states: silence `0`, a middle state `M`, an upper
state `U`. Draw the box of states and put the cross through `M`:

```
  store σ
    ^
    |  undecided            |     goes to U
    |  (mixed quarter)      |     (both coordinates above M)          U = (e_u, σ_u)
    |                       |                                  *
    |-----------------------M--------------------------------------
    |  goes to silence      |     undecided
    |  (both coordinates    |     (mixed quarter)
    |   below M)            |
    0-----------------------+---------------------------------------> sending e
```

Before (C-052): "the resting states of the whole are the fixed points of one order-preserving
map, with a least and a greatest"; nothing about runs, so the panel brief had to say "do not say
the cone settles into either". After: if one step is small enough, a step never undoes order, so
every run is squeezed between the run from the empty box (which climbs to the least resting state)
and the run from the full box (which falls to the greatest). For the memory family this decides
two of the four quarters around the middle state: a start above `M` in both sending and store goes
to `U`; a start below `M` in both goes to silence. The two mixed quarters (more sending but a
smaller store than at `M`, or the reverse) are where the dividing curve between the two outcomes
runs, and the comparison method says nothing there. No start that a step moves up or down reaches
`M` except `M` itself. The surviving shape changes in this sense: before, nothing was said about
which outcome a given start reaches; after, the outcome is fixed for every start in two quarters of
the box and for every start that is moved monotonely, and is open only in the two mixed quarters.

Exact small case (C-049's constants `κ = 1`, `λ = 3/4`, `γ = 3`, step `h = 1/4`, rate `c = 1`):
`M = (1/2, 2/5)`, `U = (3/2, 2/3)`, box top `(3, 4)`; one step from the top gives
`(45/16, 13/4)`, below the top in both coordinates (`c049_values`, `c049_bound`,
`c049_step_top`).

## The step

`step W h c z`: each place `x` moves by `h · placeRateW c e σ x = h · c x · (g x (return + f x) −
e x)`; each store `s` by `h · storeRateW e σ s = h · (k (1 − r σ) I − λ σ)` with `I` what arrives at
`s`. States are functions on places-or-patches (`X ⊕ S → ℝ`; `sendOf`, `storeOf`, `pack`). `run W h
c z0 n` is the `n`-th step from `z0`. The box: `0 ≤ z ≤ top W G` with `top = (G, k · arrivals(G) /
λ)`, C-052's top.

**The bound (`StepBound W G h c L`)**, every assumption stated: `0 ≤ h`; `0 ≤ c x`; `0 ≤ L s`;
`h · c x ≤ 1` at every place; `h · (λ_s + k_s · L_s · A_s) ≤ 1` at every patch, where
`A_s = arrivals G s` is the most that can arrive; and `r b − r a ≤ L_s (b − a)` for
`0 ≤ a ≤ b ≤ topStore` (a one-sided Lipschitz bound of the share, on the box only). The standing
hypotheses are C-052's `Hyp G` (non-negative tables, hardening patches, responses non-decreasing
with values in `[0, G]`). No Lipschitz bound on the responses `g` is needed: the place coordinate
is `(1 − h c) e + h c g(…)`, and `g` only has to be non-decreasing.

## Statement by statement

1. **True.** `step_fixed_iff`: for every `h ≠ 0` and any rates `c`, `step z = z ↔ AtRest c
   (sendOf z) (storeOf z)`. With C-052's `rest_iff` (`Hyp`, all `c x ≠ 0`): `step_fixed_iff_rest`
   (stores at their resting level, sendings fixed by `sendMap`); also `restState_fixed`,
   `fixed_eq_restState`, `fixed_inBox` (every fixed point lies in the box).
2. **True, with the bound above.** `step_mono`: under `Hyp G` and `StepBound`, for states `z ≤ z'`
   in the box, `step z ≤ step z'`. **Failures above the bound**, both on C-049's constants:
   `c049_order_fails_place` (`h = 2`, `c = 1`, so `h c = 2 > 1`: the states `0 ≤ (1, 0)` go to
   sendings `0` and `−1`); `c049_order_fails_store` (`h = 1`, `c = 1`: `h c ≤ 1` and `h λ = 3/4 ≤
   1` hold but `h (λ + κ L A) = 15/4 > 1`; the box states `(1, 0) ≤ (1, 1/2)` go to stores `1` and
   `5/8`). So the share-slope term `κ L A` cannot be dropped from the bound: `h λ ≤ 1` alone does
   not keep order. The bound is sufficient; it is not shown to be the least such bound.
3. **True.** `step_inBox`, `run_inBox` (C-052's box with store top `k A / λ`), via `step_bot`
   (no sending, empty stores is moved up), `step_top` (the top is moved down), `top_nonneg`.
   Correction of wording: the brief's box had stores up to "their resting level at maximal
   arrivals", which is smaller than C-052's top; it is also kept: `step_inRestBox`.
4. **True.** `run_bottom`: under `Hyp G`, `StepBound`, `h ≠ 0`, all `c x ≠ 0`, and every response
   `g x` continuous, the run from `0` never decreases (`Monotone`) and converges to
   `restState W (W.least G)` (C-052's least resting sending, every store at its resting level).
   `run_top`: the run from `top W G` never increases and converges to `restState W (W.greatest
   G)`. Continuity used: each `g x` continuous (assumed), each share `r` continuous (part of
   C-052's `Patch`). Since `StepBound` gives `h ≥ 0`, `c ≥ 0`, the conditions `h ≠ 0`, `c ≠ 0` mean
   `h > 0`, `c > 0`.
5. **True.** `run_between`: every run starting in the box stays, at every step, between the run
   from the bottom and the run from the top. `run_limit_between`: every limit point of such a run
   (limit along any strictly increasing subsequence) lies between `restState (least G)` and
   `restState (greatest G)`. `run_tendsto_of_unique`: if `least G = greatest G` (by C-052's
   `memory_iff`, exactly when there is only one resting state), every run in the box converges to
   it. Hypotheses as in 4.
6. **True, in the stated general form.** `run_le_rest` / `rest_le_run`: a run starting in the box at
   or below (above) a resting state stays at or below (above) it for ever (no continuity needed).
   `run_down`: a run starting in the box at a state the step moves down (`step z0 ≤ z0`) never
   increases and converges to a resting state, namely the greatest resting state at or below the
   start; `run_up`: moved up, never decreases, converges to the least resting state at or above
   the start (continuity of the `g x` needed). The brief's "a run that starts below the least
   resting state other than silence…" was left unfinished in the brief; the general form above is
   what is true and proved.
7. **True as follows; part of the box left undecided.** Family: `famSystem hκ hl γ` (one place, one
   patch, `K = R = 1`, patch `plainRate κ` with loss `λ` and share = store, clamped to `[0, 1]` as a
   tool exactly as C-052's `memPatch`, place answer `γ b / (1 + b)`, no drive), any `κ, λ > 0`,
   `γ ≥ 1`, above the fold `4λ/κ < (γ − 1)²`; box `G = γ`. Resting sendings exactly `0`, `eMid`,
   `eUp` (`fam_fixed_iff`, from `RecordSharpenings.fold_above`); resting states of the step exactly
   `0`, `zMid`, `zUp` (`fam_step_fixed`); least `0`, greatest `eUp` (`fam_least`, `fam_greatest`).
   All results below assume `StepBound` (for this family it holds with `L = 1` when `h c ≤ 1` and
   `h (λ + κ γ) ≤ 1`: `fam_stepBound`), `h ≠ 0`, `c ≠ 0`; the last three assume `h > 0`, `c > 0`.
   - (a) `fam_above_upper`: every start in the box at or above `U` converges to `U`.
   - (b) `fam_up_above_mid`: every start in the box at or above `M`, not `M`, that the step moves
     up converges to `U`.
   - (c) `fam_down_below_mid`: every start in the box at or below `M`, not `M`, that the step moves
     down converges to silence.
   - (d) `fam_upper_quarter`: every start in the box with sending above `eMid` **and** store above
     the middle store converges to `U` (compared from below with a point on the store's resting
     curve just right of `M`, which the step moves up).
   - (e) `fam_lower_quarter`: every start in the box with sending below `eMid` and store below the
     middle store converges to silence.
   - (f) `fam_no_run_to_mid`: a start that the step moves down, or up, and whose run converges to
     `M`, is `M`. Behind it: `fam_down_set` (above `M`, the states a step moves down are `M` and the
     states at or above `U`) and `fam_up_set` (below `M`, the states a step moves up are silence
     and `M`). These use that the answer is strictly increasing in what returns and the share
     strictly increasing below `1` at the middle store.
   - **Left undecided:** the two mixed quarters (sending above `eMid` with store below the middle
     store, and the reverse), and the two lines through `M` (sending exactly `eMid` or store exactly
     the middle store) away from `M`, except where (a), (b) or (c) applies. The dividing curve of the
     continuous system runs through the mixed quarters; comparison cannot place it.
   - **Comparison with C-049 (stated plainly: those are continuous time, these discrete).**
     C-049's `silent_attracting` and `lit_attracting` are local (starts within small distances of
     silence or the lit state) and proved for C-049's one example only; `divide_separates` says
     runs from the two lenses touching the divide go to different ends. Here the results are for
     the step, for the whole family above the fold, and global on two quarters; they say nothing
     about the continuous-time runs, and C-049's results say nothing about the step. On C-049's
     constants both describe the same three states (`c049_values`).
8. **True.** `run_sub` (and `step_sub`, `arrivals_sub`, `retState_sub`): if the tables respect
   directions (`RespectsDirections`), the part in direction `δ` of the run of the whole is the run
   of direction `δ`'s own system (C-052's `sub`) from the part of the start in direction `δ`, with
   rates restricted, for every step size.
9. **Nothing in the brief's statements was false.** Two wording points: statement 3's box (both
   boxes are kept, above), and statement 6's unfinished sentence (the general form is proved). The
   brief's statement 2 asks for "an example of failure above it if there is one": there is, in both
   coordinates (above).

**Continuous-time comparison theorem: not done.** C-052 has the Kamke condition for the joined
rates (`kamke_store`, `kamke_place`); turning it into "continuous-time runs keep order" needs a
comparison argument for given solutions, which was not attempted. The discrete results do not
imply it.

## Assumptions, in one place

C-052's `Hyp G`; the `StepBound` (with the one-sided share slope `L` on the box); `h ≠ 0`, all
`c x ≠ 0` where resting states are identified; each response `g x` continuous where limits are
taken; for 7 the family's constants `κ, λ > 0`, `γ ≥ 1`, `4λ/κ < (γ − 1)²`. Encoding tools that are
not claims: the clamped step `boxMap` (equal to the step on the box, `boxMap_eq`; used only to
reuse C-052's `lfpBox`/`gfpBox` and Kleene theorems), the share clamped to `[0, 1]` in the family.

## What this does not establish

That the cone, or any system Will has described, moves by this step or by C-052's laws; anything
about continuous time; that the bound is the least step bound; the fate of starts in the mixed
quarters; anything for systems outside C-052's `Hyp` (for example softening patches or decreasing
responses); any rate of convergence; anything about activation.

## How to check

```
cd theory/proofs/lean
lake build Obelisk.WholeSystemRuns
lake env lean check/WholeSystemRunsAxioms.lean
```

Candidate step for `theory/proofs/reproduce.sh` (not added: the brief forbids editing existing
files), modelled on the C-052 step:

```
echo "project-build: compiling out-of-root module WholeSystemRuns (tracker #170)"
lake build Obelisk.WholeSystemRuns
echo "axiom-report: check/WholeSystemRunsAxioms.lean"
lake env lean check/WholeSystemRunsAxioms.lean
```

## Build receipt

- Toolchain: Lean 4.34.0 (commit `293d5d0c0c3f3dded4688b3ccd6a33939ac5102b`), Lake 5.0.0-src+293d5d0;
  Mathlib `v4.34.0` (manifest rev `5ed2965256430c3649e86755f9576b54eca72435`), built locally; no
  cache fetched, nothing downloaded.
- Checkout: main checkout, branch `claude/session-e13cf057-20261111`, HEAD `a3b04de8` at the final
  build (the lead's commits moved HEAD from `fb233de6` during the work; the new files are
  untracked; none of the modules this one imports was changed by me).
- Commands: `lake build Obelisk.WholeSystemRuns` (exit 0, "Build completed successfully (8933
  jobs)"); `lake env lean check/WholeSystemRunsAxioms.lean` (exit 0).
- Warnings: 11, all in `Obelisk/BalancedOrDriven.lean` (an existing dependency, replayed); 0 in
  `Obelisk/WholeSystemRuns.lean`.
- Axiom report: 188 declarations (every declaration the module adds, from an environment scan,
  including equation lemmas and two auxiliaries the elaborator placed in `Obelisk.WholeSystem`:
  `Patch.mk.congr_simp`, `clamp01.eq_1`); 161 depend on `[propext, Classical.choice, Quot.sound]`,
  27 on `[propext]`; none on `sorryAx` or any other axiom. No `sorry`, `admit` or `axiom` in either
  file; no comment or docstring line begins with the word `import`.
- Hashes (SHA-256): `build.log` `a0e033f5e9d49165d641bb427990c20341fff71ee2bf4895dcf3c022d632e34b`;
  `axioms.log` `0f0a092b3e928ab1140a2a424489b755f80e1f9751cf5aec2496687ca32618b3`;
  `WholeSystemRuns.lean` `33ca0de143deee6f2866916572fffa5725be1c67fb58043eec72e1c63e2cc660`;
  `check/WholeSystemRunsAxioms.lean`
  `6bf358d33b9c22d5ab74c754dad3ab023c3a1ffa1667e60a2d72372d988fd7da`.

## Carriers

No carrier was edited. Candidate for the lead: a conjecture record (C-0xx) for these results,
marked as a research consequence with proof status only, citing C-052, C-049, C-051 item 7 and
C-046; and an update to the panel brief's "do not say the cone settles into either" that keeps
"for the continuous laws, nothing is proved" and adds "for the step below the bound, runs settle
between the least and greatest resting state; for the memory family, two quarters are decided".
Nothing here is stale relative to a Will decision that I know of.

STATUS: done, not run: continuous-time comparison theorem (not attempted)
