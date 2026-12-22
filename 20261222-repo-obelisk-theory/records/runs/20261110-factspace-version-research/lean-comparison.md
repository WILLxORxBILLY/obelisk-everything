# Lean comparison: what the held version of factspace could decide for a cell

Factspace-version research, session 62d1a55c, 2026-11-10. No tracker issue (the brief says so).
Agent-written by the prover subagent (Alpha Trion role) on `brief.md` in this folder and the
lead's Lean-strand instructions. ADDED candidate encodings only; adopts nothing, selects nothing.
Reviewed (`review.md`, pass with changes, none blocking); findings 1 to 6 applied on 2026-11-10
(wording only; no statement or proof changed). Lean file: `theory/proofs/lean/Obelisk/VersionCandidates.lean` (namespace
`Obelisk.VersionCandidates`), outside the build root; axioms in
`theory/proofs/lean/check/VersionCandidatesAxioms.lean`.

## What is his, and what is the agent's

His words, turn 8 (`research/handoffs/gemini-thread-20261109/TRANSCRIPT.md`, line 604, as quoted
in the stale-factspace brief and quoted verbatim in the Lean header): "definitely cell memory. my
hypothesis is that the outside dynamics will not sort of update their orientation to new order
(new facts) until they are excited or activated with respect to that structural factspace. i know
i'm sloppily saying this, but some agientic cells on the outside cluster and move etc on the basis
of stale factspace, and it is only through persuasion that they are activated to orient around an
updated projection of order or factspace". He calls it a hypothesis.

His answer to the question of what the version a cell holds should decide for it (ledger row
`dec-20261110-factspace-version-research-it`): "i dont know this is a research question so lets
research it". Nothing is selected.

Everything else is the agent's: the three laws, the aim step, the target rules, the witness
numbers, and every theorem. The candidate list (target, strength, nothing) is the head's from the
question put to him.

## A picture first

Two cells sit at the same place outside the cone: halfway up, a little way out from the surface.
Factspace has moved on. One cell holds the current version, the other an old one. Each candidate
says what happens next.

- **Candidate (3), nothing about motion.** Both slide straight in to the surface at their own
  height and direction, side by side, forever together. You cannot tell them apart by watching.
- **Candidate (2), the version sets how hard it is pulled.** Both slide straight in along the
  same line to the same surface point. The stale one is slower. If the old version is old enough
  that the pull drops to nothing, the stale one stops dead partway in and stays there.
- **Candidate (1), the version supplies a target.** Each heads for the target of its own version.
  If the cone itself is the only thing that supplies targets, the only target there is is the
  straight-in surface point, the same for both versions, and (1) is just (3) again. With a genuine
  map from versions to targets, the two cells part: each converges to its own version's target,
  and the stale one can settle at the surface, fully compatible, in the wrong place, provided its
  old version's target differs from the current one's (that difference is assumed, not derived).
  In one hand-built example, heading for a target round the far side of the cone, the stale cell
  swings out from behind a neighbour and makes the drawn region bigger, which the straight-in
  slide never does.

## The encodings (each a separate law on `StaleFactspace` and the slide)

- **The aim step** `aimBy r T P` (§0, agent's choice): move the fraction `r ∈ [0, 1]` of the way
  from place `P` toward target `T` in each cylindrical coordinate: height and distance from the
  axis linearly, direction the shorter way round. Height gap, departure gap and signed angular gap
  to `T` are each multiplied by `1 − r` (`aimBy_height_gap`, `aimBy_departure_gap`,
  `aimBy_angle_gap`). Rate 0 is no move (`aimBy_zero`), rate 1 lands on `T` (`aimBy_one`), and the
  step stays among the cells (`aimBy_isCell`). Toward the straight-in surface point `surfPlace P`
  it *is* the slide (`aimBy_surfPlace`). The straight segment in space was not used: it would cross
  the cone's interior on its way to a target on the far side, and nothing can be placed inside
  the cone (W-016). That last point is the agent's observation, not a Lean theorem.
- **Needs Will before (1) is read as a candidate for the theory.** The encoding gives a *cell* a
  target, through its label and the version it holds. The approved text gives targets to agents:
  an agent "is whatever moves cells toward a target pattern … and is not itself a cell"
  (`theory/CURRENT-POSITION.md`, line 35); cells carry no target. Candidate (1) as encoded is in
  tension with that line. Whose setpoint an aim map is (the cell's, or the agent's moving it) is
  a meaning question for Will. The Lean header says the same next to "(1) TARGET".
- **Target rules** `TargetRule := ℕ → Label → Place → Place` (version index, label, present place
  to target) and the joined law `FollowsTarget tgt rate C S`. Candidate (1) is
  `FollowsAim aim := FollowsTarget (aimRule aim)` with `aim : ℕ → Label → Place` (a content-based
  aim on `V` is the special case `aim ∘ version`). The cone-only rule `coneRule` gives
  `surfPlace P` whatever the version.
- **(2)** `FollowsStrength f C S := FollowsSlide C (fun l n => f (S.staleness l n))`.
- **(3)** `FollowsNothing rate C S := FollowsSlide C rate`; the record `S` is not read.
- **Runs exist** for every target rule with cell-valued targets, every rate and every version
  record (`exists_target_run`).

## What is proved

**The lenses' structural point, checked first.** With only the fixed cone, candidate (1) is the
slide for every version record: `followsTarget_coneRule_iff`. A stale and a current cell at one
place, at the same rate, have the same next place (`coneRule_same_next`) and the same whole future
(`coneRule_same_future`). More generally any version-blind target rule makes the version record
irrelevant (`followsTarget_versionBlind_iff`). So (1) says something only if a version carries a
setpoint the cone does not supply.

**(1) with a genuine aim map.**
- `aim_split`: two cells at one place, same positive rate, whose versions' targets differ in
  height, are at different places one moment later.
- `aim_lands`: at rate 1 a cell lands on its own version's target. `stale_lands_elsewhere`: if that
  target is on the surface and differs from the current version's target, the cell is at
  departure 0 and not at the current target.
- None of these derives a difference between a stale and a current target: `aim_split` takes the
  height difference (`hT`) and `stale_lands_elsewhere` the target difference (`hne`) as
  hypotheses, and `aim_split`, `aim_lands` do not mention staleness at all; they concern whatever
  version a cell holds.
- `never_persuaded_converges`: a never-persuaded cell with rates in `[ε, 1]` has departure gap,
  height gap and signed angular gap to its stale target all tending to 0. With a surface target it
  approaches full compatibility at the stale target's height and direction.
- `aimBy_departure_le`: toward a surface target, departure never rises, for any cell, stale or
  not (the statement does not mention versions). Toward a target with positive departure it can
  rise (`aimBy_departure`), and `FollowsAim` allows such targets. So with surface targets no cell
  moves outward under (1); (2) and (3) never raise departure (slide). The payoff-ranking reading
  of `lenses.md`, where a stale cell can move outward, is not encoded.

**(2) strength.**
- `strength_height_eq`, `strength_direction_eq`, `strength_same_track`: height and direction never
  change; two cells from one place share them at every moment, whatever versions they hold.
- `strength_same_limit`: with `f` in `[ε, 1]`, every departure tends to 0, stale or current. So the
  end place is the same straight-in surface point.
- `strength_lag` (`f` antitone, `l` at least as stale as `l'` throughout, same start departure):
  the staler cell is never closer in. `strength_lag_strict_one`: strictly farther out one moment on
  when its rate is strictly smaller.
- `strength_stalls`: if `f s = 0` for `s ≥ B` and the cell is quiet from a moment `m` at which it is
  at least `B` stale, it never moves again. `strength_stalls_forever`: a never-persuaded cell
  starting off the surface, with `f` in `[0, 1)` and factspace moving without bound, stops for good
  at some moment at positive departure; its departure does not tend to 0.
- `strength_const_iff`: (3) is (2) with constant `f`.

**(3) nothing.** `nothing_indep` (the law does not read the record), `nothing_same_future` (two
cells at one place with the same rates have identical futures, for every version record). What a
version would do under (3) is only persuasion, and persuasion is not modelled beyond
`StaleFactspace`'s bare predicate.

## Drawn volume, under all three drawings (tent `shadowOf`, sector `Sec`, sweep `sweep`)

- **(2) and (3) inherit the slide's never-raises:** `strength_volume_le`, `nothing_volume_le`
  (from `SlideLaw.FollowsSlide.volume_le`), for every drawing. So does (1) with the cone-only rule
  (`coneRule_volume_le`).
- **(1) with a genuine aim map can raise it: proved, by one hand-built witness.** One step, one
  companion, a hand-picked rate 1/2 and a hand-built aim map `wAim`. `aim_can_raise D`, for each
  drawing `D`: a
  run (`wRun`, `wRunSF`) of candidate (1) with two genuine cells at distinct places, every target on
  the surface (`wAim`), a companion `wQ` (height 1/2, direction 0, 3/5 from the axis) that is
  current and holds still, and a moving cell `wP` (halfway in from the companion along the same
  generator, so covered by it) that is never persuaded and one version stale from moment 0. Its
  stale target `wT` is on the surface on the opposite side, at exactly π, where "the shorter way
  round" is a tie broken by the convention `toReal π = π` (a counter-clockwise turn); the
  wedge-apart conclusion is symmetric, so the witness survives the other convention. Its step at
  rate 1/2 turns it a quarter round and halves its departure, to `wP'` (21/40 from the axis, departure 1/40), whose wedge is
  apart from the companion's (each half-width at most π/4, angle between them π/2). The drawn
  volume strictly rises from moment 0 to moment 1. The same theorem shows the counterfactual: had
  the same cell, from the same place, at the same rate, held the current version (target: its own
  straight-in surface point), the drawn volume would not have risen (`step_contrast`,
  `straightIn_step_no_raise`). The argument is `MoveKinds.mvTurn_away_raises` with the half-turned
  cell replaced by any cell with an apart wedge (`raise_of_covered_apart`, `drawing_raise`).
- **Not settled:** whether (1) can raise the drawn volume for a lone cell; whether it can raise it
  when every target is at the cell's own direction (height channel only); any statement about the
  hull.

## Summary: what tells a stale cell from a current one at the same place

| candidate | end place | arrival (how fast departure falls) | stops short for good | drawn volume can rise | Lean |
|---|---|---|---|---|---|
| (3) nothing about motion | same | same | no | no | `nothing_same_future`, `nothing_volume_le` |
| (2) strength, `rate = f(staleness)` | same (same height, direction; departure to 0 when `f` in `[ε, 1]`, `ε > 0`) | **differs**: staler is never faster when `f` is antitone, start departures are equal and the staler cell is at least as stale at every moment; strictly slower at moment 1 when its rate is strictly smaller and the start departure positive | **yes**, for a never-persuaded cell with `f` in `[0, 1)`, `f = 0` from some staleness on, factspace moving without bound and positive start departure (a persuaded stale cell is not covered) | no | `strength_same_track`, `strength_same_limit`, `strength_lag`, `strength_lag_strict_one`, `strength_stalls_forever`, `strength_volume_le` |
| (1) target, cone-only rule | same | same | no | no | `followsTarget_coneRule_iff`, `coneRule_same_next`, `coneRule_same_future`, `coneRule_volume_le` |
| (1) target, genuine aim map | **differs**, given that the versions' targets differ (a hypothesis): each converges to its own version's target; the stale one can be fully compatible elsewhere | depends on the targets | no, for a never-persuaded cell with rates in `[ε, 1]`, `ε > 0` (otherwise not shown) | **can**: one hand-built one-step witness, where the stale step raises and the current step from the same place does not | `aim_split`, `aim_lands`, `stale_lands_elsewhere`, `never_persuaded_converges`, `aim_can_raise`, `step_contrast` |

In one line: under (3) nothing about a cell's motion shows its version; under (2) only timing does,
and, under the stated conditions, a permanent stall; under (1) only if versions carry setpoints the
cone does not, and then the end place does (when the targets differ), and the drawn volume can
rise. Toward surface targets no cell moves outward under any encoded candidate; toward targets
off the surface, (1) allows it.

## What this does not establish

- Which candidate is right, or that any version carries setpoints. That is Will's, and the
  `lenses.md` question ("does anything on the cone's surface move when factspace moves on?") is
  where (1) stands or falls.
- Whose setpoint an aim map is (the cell's, or the agent's moving it: theory line 35). The encoding
  attaches it to the cell's label, which is in tension with line 35 and needs Will's ruling before
  (1) is read as a candidate for the theory.
- The gated (Levin), constraint (Deacon) and payoff-ranking (Hoffman) readings of `lenses.md`: not
  encoded.
- Anything about persuasion, persuadability, activation (W-082, W-083) or excitation; any coupling
  between cells; which clock a moment is.
- The rate in (1) is given, as in the slide; whether a version would also set it is (2), not
  combined here.

## Build and axiom receipt

- Host macOS arm64. `lean --version`: Lean 4.34.0, arm64-apple-darwin24.6.0, commit
  `293d5d0c0c3f3dded4688b3ccd6a33939ac5102b`; Lake 5.0.0-src+293d5d0. Repository HEAD
  `ce12dcf22607995785521c5a3f7d67e3da3df00d`; the two Lean files are uncommitted. Nothing
  downloaded; no `lake exe cache get`, no `lake update`. No external prover.
- `cd theory/proofs/lean && lake build Obelisk.VersionCandidates`: `Build completed successfully
  (8945 jobs)`. Rerun after the review changes (header, docstrings and section title only; no
  statement or proof changed; the declaration list is unchanged): same outcomes. No warning in `Obelisk/VersionCandidates.lean`; the 43 replayed warnings are in
  dependencies (deprecated Mathlib names and linter notes in Cells.lean and others).
- `lake env lean check/VersionCandidatesAxioms.lean`: 108 declarations (every declaration of the
  module from an environment scan, including the generated `aimStep.congr_simp`). All 108 depend on
  exactly `propext`, `Classical.choice`, `Quot.sound`; none names `sorryAx`. The source contains no
  `sorry`, `admit`, `axiom` or `native_decide`.
- SHA-256: build log (after the review changes) `eec53fcea8fc884b8c969cacbfdacb3dd9d25614c0a1ed56ac6eb9ed9dfef032`, axiom log
  `42fdf290e727b40f278e3271948d2868a1dc2210b1fc5df5c7108560d45ffaad` (unchanged; both kept in the session
  scratchpad under `vc/`, not in the repository, under the brief's write limits);
  `Obelisk/VersionCandidates.lean`
  `c305f24c620e2c54c28ee3b23a3d9f93225ce28b12d1fa0d1683bd192cd8d19d` (first run
  `a6e6319affd54584e9a9bf33b3f0af51a3f92415620baa0b829c59c79dbc0b20`);
  `check/VersionCandidatesAxioms.lean`
  `fa12ca629300fc4b72b6c36e00fa603f5a0fd8613052124beee2b61b051f0ece` (unchanged).
- Not done, under the write limits: no step in `theory/proofs/reproduce.sh`, no import from the
  build root `Obelisk.lean`.

## How to check

```bash
cd theory/proofs/lean
lake build Obelisk.VersionCandidates
lake env lean check/VersionCandidatesAxioms.lean
grep -nE 'sorry|admit|axiom |native_decide' Obelisk/VersionCandidates.lean   # expect nothing
```

A passing build shows the stated theorems follow from the encoded assumptions. It adopts no
definition and ratifies nothing.
