# A lit patch rests: N2 in Lean (tracker #208)

Agent-written 2026-11-13 by the Claude Code subagent alpha-trion for the head session `b7231f99`
(working copy `.claude/worktrees/head-b7231f99`, branch `claude/head-b7231f99-20261113`, HEAD
`d6b238ae`). Brief: `brief.md` in this folder. Nothing here is adopted, nothing is a candidate
record, and nothing is committed. Will's word for this work is ledger row
`dec-20261113-start-rechecks-and-n2-proof` ("Yes, both", read by the head as his word to start
the proof as a module outside the core build); it is not his word for a candidate record, and none
was written.

*Added 2026-11-13 (agent-written; head session `b7231f99`, tracker #209):* on Will's "Yes, open it" (ledger `dec-20261113-open-n2-as-candidate-record`), the result is opened as the candidate record `theory/conjectures/C-078-a-lit-patch-rests.md`, carrying the review's narrowings. Where this file says no candidate record was written, that was true of this run. The module is unchanged. This run's files were committed at `769b09a6`.

## Findings

1. **N2 is proved in Lean as assessed for tracker #206, with no change to its hypotheses.** The
   statement is not false as written and no hypothesis is missing: `n ≥ 88` (so `n ≥ 1`) and
   `m < n` both follow from `1 ≤ m` and `88·m ≤ n`. The theorem is `lit_patch_rests` in
   `theory/proofs/lean/Obelisk/LitPatchRests.lean`, at `sc = 1/n`, uptake `κ = 1`, loss `120/7`,
   gain `480/11`. A slightly more general form, `lit_patch_rests_of_kEff`, holds for any scale and
   uptake with `sc·n·κ = 1` (the surface map depends on them only through that product, by
   `fam_surf`).
2. **Axiom report: clean.** The module adds 30 declarations to the environment (18 written in the
   source: one definition and 17 theorems; 12 generated auxiliaries). 20 depend on `propext`,
   `Classical.choice`, `Quot.sound`; 4 on `propext`, `Quot.sound`; 6 on `propext` alone. None names
   `sorryAx`. The source has no `sorry`, `admit`, `native_decide`, `axiom` or `instance`.
3. **Two of the hypotheses do separate jobs.** The low corner is pushed up for every set of lit
   cells, with no condition on the fraction lit (`low_corner_up`); `88·m ≤ n` is used only to push
   the high corner down (`high_corner_down`); `1 ≤ m` is used only to show the resting state is not
   level.
4. **Differences from the hand-off's wording** (all in the direction of saying less or proving more
   directly; against the hand-off's wording the result is narrower in one respect: N2's fixed point
   is a fixed point of the two-level map, so the resting state it names has two levels, and this
   result does not say that. It is exactly the statement as assessed for tracker #206
   (READINESS.md (b)), with `e = liftB … (patchNum … e)` added; review finding 1): the proof works on the full surface map on `n` cells and the box
   between two profiles, not on the two-number map of N1, which is neither used nor proved here;
   the hand-off's "monotonicity in f ... by inspection" is replaced by explicit bounds that hold for
   every fraction up to 1/88; the proof's witness is the box's greatest resting state (the theorem does
   not state this; review finding 9), and it is not claimed to be two-level. Details in "Against the hand-off" below.
5. **Not run:** `lake build` (forbidden by the brief); so the module has no `.olean`, and
   `check/LitPatchRestsAxioms.lean` has not been compiled as a file. Its 30 `#print axioms` lines
   were compiled appended to a scratch copy of the module, which is the report in `axioms.log`.
   Registrations (`check_proofs.py`, `claim-map.json`, `reproduce.sh`, count notes) are left to the
   head, as the brief says.

## The picture first

Before this proof, the records had one example, up to relabelling the cells (C-068's four states), of a resting state of the cone with stores that is not
level: four cells, three patches at 1/35 and one at 1/14, a fold in a tiny
lattice. Nothing said what happens on a long surface.

After it: take any surface of 88 cells or more, at the same loss and gain, with the scale tied to the number of cells (sc·n·κ = 1, for instance sc = 1/n), and light any patch of
cells, as long as at most one cell in 88 is lit and at least one is. Then the whole cone has a
resting state in which every lit cell's patch number lies between 9 and 9.3 and every dark cell's
lies between 0 and 1/100. The resting shape is a bright patch on a nearly dark surface, not
a level state: every lit cell's patch number is at least 900 times every dark cell's, and where the
patch sits and how its cells are spread is free (the surface map treats every pair of cells alike, so position means nothing in this encoding). The reason is a squeeze. A lit cell gets most of
its arrivals from places it shares with dark cells; even if every other cell were dark, each of
those places hears half the lit cell's patch number, and that is enough for the lit cell to send
back more than 9 (about 9.106). Most of a dark cell's places are shared with other dark cells, which answer almost nothing, and at most one in 88 is shared with a lit cell; together they keep its arrival so small that it sends back less than 1/100 (at most about 0.00993; review finding 5), and the lit cells
themselves stay below 9.3 (at most about 9.204). So the box "lit cells in [9, 9.3], dark cells in
[0, 0.01]" is sent into itself, and an order-preserving map that sends a box into itself has a
resting point in it.

This is a statement about resting states only. It says nothing about whether a run started near
this state stays near it, whether any run reaches it, or what happens between one lit cell in 88
and the fraction at which, by the hand-off's floats, everything lights.

## What is proved

All theorems are in namespace `Obelisk.LitPatchRests`. The constants are loss `120/7` and gain
`480/11`; the patch is C-049's family patch (`famPatch`), the answer C-049's (`answer`); the cone is
C-058's `coneSys n (1/2) sc` at an even split. `twoLevel S s t` is the profile that is `s` on the
cells of `S` and `t` on the others; the low corner is `L = twoLevel S 9 0` and the high corner
`U = twoLevel S (93/10) (1/100)`.

**The main results.**

- `lit_patch_rests` (hypotheses: `1 ≤ m`, `88 * m ≤ n`, `S : Finset (Fin n)`, `S.card = m`). For
  the cone `coneSys n (1/2) (1/n) (famPatch exK_pos exLam_pos) (answer (480/11))` (uptake `1`,
  loss `120/7`) there is a sending `e` on the places with: `sendMap e = e`;
  `liftB (answer (480/11)) L ≤ e` and `e ≤ liftB (answer (480/11)) U`;
  `e = liftB (answer (480/11)) (patchNum … e)`; `surf … (patchNum … e) = patchNum … e`;
  `L ≤ patchNum … e` and `patchNum … e ≤ U`; and `¬ ∃ u, e = fun _ => u` (not level).
- `lit_patch_rests_of_kEff`: the same conclusion for the cone with scale `sc` and uptake `κ`, under
  `0 < sc`, `0 < κ`, `kEff n sc κ = 1` and the same hypotheses on `m`, `n`, `S`.

**The steps, each a theorem.**

- `surf_mono` (`0 < n`, `0 < sc`, `0 < κ`, `0 < lam`, `0 ≤ γ`): the family's surface map
  `surf n sc (famPatch hκ hl) (answer γ)` is order-preserving on all profiles.
- `low_corner_up` (`0 < sc`, `0 < κ`, `kEff n sc κ = 1`, `0 < n`, any `S`): `L ≤ surf L`. No
  condition on how many cells are lit.
- `high_corner_down` (as above, plus `88 * S.card ≤ n`): `surf U ≤ U`.
- `box_into_box` (as `high_corner_down`): every profile `B` with `L ≤ B ≤ U` has
  `L ≤ surf B ≤ U`.
- `low_le_high`: `L ≤ U`.
- `num_low`: `9 ≤ famBack 1 (120/7) (answer (480/11) (9/2) / 2)`; the exact value is
  `272160/29887 ≈ 9.1063`.
- `num_high_lit`: the lit cell's bound at the high corner is at most `93/10`; exact value
  `198004766484/21512720801 ≈ 9.2041`.
- `num_high_dark`: the dark cell's bound at the high corner is at most `1/100`; exact value
  `32399968286/3261680960395 ≈ 0.0099335`.
- `sum_twoLevel`: `∑ l, g ((u + twoLevel S s t l)/2) = |S|·g((u+s)/2) + (n − |S|)·g((u+t)/2)`, for
  any function `g`.
- `mean_le_of_sparse` (`0 < n`, `88 * S.card ≤ n`, `b ≤ a`):
  `(|S|·a + (n − |S|)·b)/(2n) ≤ (b + (a − b)/88)/2`.
- `surf_nonneg` (`0 < sc`, any patch, any answer): the surface map is never below zero.
- `liftB_mono` (a rising answer): the sending built from a larger profile is larger.
- `kEff_inv` (`0 < n`): `kEff n (1/n) 1 = 1`.
- `twoLevel_of_mem`, `twoLevel_of_not_mem`: the two values of `twoLevel`.

The route is the one the brief proposed: `fam_surf` writes the surface map as `famBack` of the
mean answer; the corners are bounded by splitting each sum over `S` and its complement; the box's
greatest resting point (`gfpBox_spec`, C-052's Knaster–Tarski on a box) gives a profile `B`;
`fixed_of_surface` and `surface_unique` (C-068 items 1 and 2) turn it into a resting state of the
whole cone whose patch numbers are `B`; and `level_iff_patch_level` with a lit cell (`S` is not
empty) and a dark cell (`S` is not every cell, since `m < 88·m ≤ n`) shows it is not level. The
answer is never evaluated at zero: the dark corner value `0` only enters through `surf_nonneg`,
and every evaluated point is positive.

Cross-check against the records, not a new theorem: C-068 item 6 (`fam_nonlevel_straddles`)
applies to this state, since the dark cells' patch numbers (at most 1/100) lie below the middle
level state's (above 1/35 by `ex_positions`) and the lit cells' (at least 9) above it. The upper
level state's patch number at these constants is about 10.7 by floats, above 9.3, as item 6
requires; that last figure is a float, not proved here.

## What is not proved, and what this does not establish

- Not that the resting state lasts, is stable, or is reached by any run; nothing about runs or
  time.
- Not that it is exactly two-level, nor that it is the only resting state in the box. (The box is
  symmetric under rearranging the lit cells among themselves and the dark ones among themselves, so
  its greatest resting point is very likely two-level; that is not proved here and not claimed.)
- Not N1 (the two-number reduction of two-level profiles), N3 to N6, or the hand-off's float
  observations (the critical fraction near 1 in 87.2, the one-cell state on 96 to 4,096 cells).
- Nothing for other losses, gains or uptakes, and nothing between one lit cell in 88 and the
  hand-off's float critical fraction.
- Nothing about the theory: the store law, the answer law, the scale and the constants are
  unapproved encoding choices used as hypotheses. Nothing is read as, or measures, activation, and
  no meaning is given to any item Will is holding (the density line, the room left around the cone,
  "approached but never reached", whether arrivals add, the 45° angle, A).

## Against the hand-off

The hand-off (`records/runs/20261112-noninvertible-explorations/HANDOFF.md` on branch
`claude/thought-experiments-2-93752d` at `da7178eb`, not on `main`, item N2) says: for κ′ = 1, λ = 120/7, γ = 480/11 and every
fraction 0 < f ≤ 1/88, the two-level map sends the rectangle Bs ∈ [9, 93/10], Bb ∈ [0, 1/100] into
itself, so it has a fixed point there, which is a resting state of the whole cone that is not level,
on any number of cells n ≥ 88 with m ≤ n/88 cells lit. Its check, `patch_exists_check.py`, tests the
two corners in exact fractions at f = 1/88 down to 1/10⁶ and appeals to monotonicity in f "by
inspection of the formulas".

- **The space.** The hand-off works with the two-number map of N1 on (Bs, Bb). The Lean proof works
  with C-068's surface map on all of ℝⁿ and the box between `L` and `U`; N1 is not used. The
  conclusion is a resting state of the whole cone in the same box, reached without the reduction; it is not shown to be the hand-off's two-level fixed point (finding 4).
- **The low corner.** Instead of a check at each fraction plus monotonicity, the lit cell's arrival
  is bounded below by its value with every other cell dark (each term of its sum is at least
  `answer (480/11) (9/2)`), which is the hand-off's "lit value stays above 9.106 as m/n → 0" made
  into the bound itself. It needs no condition on f and holds for every set `S`. The dark cell
  needs only that the surface map is never negative.
- **The high corner.** Instead of monotonicity by inspection, `mean_le_of_sparse` shows the mean
  arrival is at most its value at f = 1/88 for every f ≤ 1/88. So the two numbers proved are
  exactly the check script's f = 1/88 values for the high corner (9.204078… and 0.009933518…, which
  this run recomputed in exact fractions and matched to the digit).
- **The brief's quoted figures.** The brief quoted the high corner as "at most about 9.205 and
  0.00994"; the exact values are 9.2041 and 0.0099335, both inside those figures.
- **Hypotheses.** Exactly the brief's: `1 ≤ m`, `88 * m ≤ n`, `S.card = m`. The hand-off's "n ≥ 88"
  and "0 < f" are consequences, not extra hypotheses.
- **Additions.** The conclusion also says that `e` is built from its own patch numbers
  (`e = liftB … (patchNum … e)`), and the general form allows any `sc`, `κ` with `sc·n·κ = 1`.
  "Not constant" is stated in the house form of "not level", `¬ ∃ u, e = fun _ => u`.

## Layers kept apart

- **What Will has approved:** nothing in this module. His word was to start the proof (ledger
  `dec-20261113-start-rechecks-and-n2-proof`); not for a candidate record, commits, `main` or
  pushing.
- **Research consequence:** N2, under C-058's and C-068's encodings (one flat slice, sharp casting,
  even split, identical family patches and answers, no drive, the scale and constants above), all
  unapproved and used as hypotheses. It does not bear on C-068's limit "which gains above four have such
  states": 480/11 is C-068's own gain. What it adds is that at C-068's loss and gain, with the scale
  tied to the number of cells (sc·n·κ = 1), such states exist on every lattice of 88 cells or more. C-068 itself is not
  edited and no record says so yet.
- **Carriers:** unchanged. No file in `theory/` outside the two new Lean files was touched by this run (the head's registrations are separate); no
  candidate record was written.
- **Lean:** the module compiles against the main checkout's built oleans with no errors and no
  warnings; the axiom report is as above. Lean verifies that the stated theorems follow from the
  encoded definitions; it does not show the encoding is the theory, and it ratifies nothing.

No definition here is motivated by Canonicle or another application. The constants are those of
C-068's example (agent choices), and `twoLevel` is a plain way to write a profile with two values.

## Build record

- Toolchain: Lean 4.34.0 (arm64-apple-darwin24.6.0, commit
  `293d5d0c0c3f3dded4688b3ccd6a33939ac5102b`), Lake 5.0.0-src+293d5d0; elan in `~/.elan/bin`.
  Nothing was installed or downloaded.
- Commits: the worktree is at `d6b238ae`; the Lean project used is the main checkout's
  (`/Users/will/Developer/obelisk/theory/proofs/lean`, its checkout at `53c3a73b`, branch
  `claude/session-e13cf057-20261111`), whose `Obelisk/` sources were checked identical to the
  worktree's (0 differing files besides the new module) and whose `Obelisk.ConeFolds` olean was
  already built. Nothing in the main checkout was written.
- Commands, from `/Users/will/Developer/obelisk/theory/proofs/lean`:
  `lake env lean /Users/will/Developer/obelisk/.claude/worktrees/head-b7231f99/theory/proofs/lean/Obelisk/LitPatchRests.lean`
  (exit 0, no output: no errors, no warnings), and
  `lake env lean <scratchpad>/LitPatchRestsWithAxioms.lean`, a copy of the module with the 30
  `#print axioms` lines of `check/LitPatchRestsAxioms.lean` appended (exit 0).
- Job counts: none; `lake build` was not run (forbidden by the brief), so no jobs and no olean for
  the new module.
- Declaration list: from an environment scan (`env.constants.map₂`, names under
  `Obelisk.LitPatchRests`) of a scratch copy of the module; 30 names, the same before and after the
  last edits.
- Hashes (SHA-256): module `ce0de2e6f975cdde2a241faf914177901f23ab423fd13690df8d7524ca8c1c7f`;
  check file `2703dc790d68836dbc9bca65fcc2555d6ffc993c3638cd4f69764aada27f836c`; `build.log`
  `b9489fbbcf4121f5b04211035f703daec1382dc978061c4d78a6965a45590d06`; `axioms.log`
  `dde17d628453e35b7164b521f1cb5263b9dee1d86e6bc4bbd9439d61292498f1`.
- After review, the title docstring changed twice and no statement or proof line changed: line 6 (review finding 3) and the hand-off pointer in the header (recheck R3). The module is now `6eefe26c15df0197d2462c506f5bf2cc2e517f8de070fed41a088cfb94c8b448`. The head recompiled it at 2026-11-13T05:00Z with the same command: exit 0, no output. The reviewer recompiled the intermediate version `c03362e550b860511e917532d72ae01b6fa3b8689ec981b54f4b5fcac36377c8` at 04:58Z with the same result (review.md, recheck). `build.log` records the compile of `ce0de2e6…` and is left as it is.

## How to check

Now, without building: from the main checkout's Lean project directory, run `lake env lean` on the
module (as above); for the axioms, append the `#print axioms` lines of
`check/LitPatchRestsAxioms.lean` (after `set_option linter.auxLemma false`) to a scratch copy and
compile it, or compare with `axioms.log`. After the head registers the module: `lake build
Obelisk.LitPatchRests` and `lake env lean check/LitPatchRestsAxioms.lean`. The exact corner values
can be recomputed with `patch_exists_check.py` on the exploration branch (its f = 1/88 row for the
upper corner gives the two numbers proved), or by hand from `answer γ x = γ x/(x + 1)` and
`famBack 1 λ a = a²/(a + λ)`.

## Files

- `theory/proofs/lean/Obelisk/LitPatchRests.lean` (new module, outside the build root)
- `theory/proofs/lean/check/LitPatchRestsAxioms.lean` (axiom report, 30 `#print axioms` lines)
- `records/runs/20261113-lit-patch-rests/brief.md`, `RESULTS.md`, `build.log`, `axioms.log`
