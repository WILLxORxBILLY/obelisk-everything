# C-056 Runs of the whole system: order kept in time, and where runs go

```text
id: C-056
status: proved
approval: W-106
aliases: []
claim-map: []
lean: [Obelisk/WholeSystemRuns.lean, Obelisk/WholeSystem.lean, Obelisk/RecordSharpenings.lean]
assumptions: [the joined system of C-052 with its assumptions (patches harden; places' answers bounded and never decreasing); time in discrete steps of size h, each place moving toward its answer at its own rate and each store by its law; the step small enough, in a stated sense; a one-sided bound on how fast each patch's share rises with its store]
```

Agent-written 2026-11-12 (Claude Code session `e13cf057`, tracker #170). `proved` means the statements below are Lean theorems under the stated assumptions. The discrete step is an encoding choice, like the relaxation law it discretises. No law is chosen and nothing is adopted. Independently reviewed at `3e69132f` (pass with changes, findings 101 to 106 in `records/runs/20261111-formal-edition/review.md`); the corrections were rechecked and found closed at `0d8fac0c`.

## What it adds

C-052 proves which resting states the whole system has, ordered between a quietest and a loudest, and says nothing about how the system moves. This record supplies the movement, in discrete time, in the style of the fixed-places record (C-046).

**A picture first.** Take the memory example with any constants for which it has three resting states: silence, a middle state M and an upper state U. Draw a cross through M, with sending along one arm and the store along the other. A start above M in both goes to U. A start below M in both goes to silence. The two mixed quarters, where the dividing line between the two fates runs, are not decided by this method. Among starts that a step moves straight up or straight down, none ends at M except M itself; for other starts that is not decided.

## Statement

One step of size h moves each place's sending toward its answer by h times its rate times the gap, and each store by h times its law's rate. A run is the sequence of states under repeated steps.

1. **The step rests exactly where the whole does.** For any non-zero step and non-zero place rates, the states a step leaves unchanged are exactly C-052's resting states. (`step_fixed_iff`, `step_fixed_iff_rest`)
2. **A small enough step keeps order.** For states in the box of item 3: if one state is at or below another at every place and every patch, it is still at or below after a step, provided the step is small in two ways: step times each place's rate is at most one, and at every patch step times (the loss rate, plus the uptake constant times the bound on how fast the share rises times the most that can arrive) is at most one. No bound on how steeply places answer is needed. Above the bound order can fail, at a place or at a store; and keeping step times loss rate below one is not enough by itself. The bound is sufficient; it is not shown to be the least one. (`step_mono`, `c049_order_fails_place`, `c049_order_fails_store`)
3. **The box is kept.** Runs that start with sendings between zero and their bound and stores between zero and their top stay there. (`step_inBox`, `run_inBox`, `step_inRestBox`)
4. **From silence up, from the top down.** With continuous answers, a non-zero step and non-zero place rates: the run from no sending and empty stores never decreases, and converges to the quietest resting state; the run from the top of the box never increases, and converges to the loudest. (`run_bottom`, `run_top`)
5. **Every run is held between those two.** At every step, any run in the box lies between the run from the bottom and the run from the top. So every state a run keeps returning near lies between the quietest and the loudest resting state. If there is only one resting state, every run converges to it. (`run_between`, `run_limit_between`, `run_tendsto_of_unique`)
6. **A resting state is a floor and a ceiling.** A run that starts at or below a resting state stays at or below it; one that starts at or above stays at or above. A start that a step moves down keeps moving down and converges to the greatest resting state below it; a start that a step moves up keeps moving up and converges to the least resting state above it. (`run_le_rest`, `rest_le_run`, `run_down`, `run_up`)
7. **The memory family, beyond the worked example.** For one patch and one place with positive constants and gain above the fold (C-051 item 7): the resting states are exactly silence, M and U. Every start at or above U goes to U. Every start strictly above M in both sending and store goes to U; every start strictly below M in both goes to silence. A start that a step moves up or down converges to M only if it is M. Left undecided: the two mixed quarters, and the two lines through M away from M. (`fam_fixed_iff`, `fam_above_upper`, `fam_upper_quarter`, `fam_lower_quarter`, `fam_up_above_mid`, `fam_down_below_mid`, `fam_no_run_to_mid`)
8. **Directions run separately.** Where neither cast nor return crosses between directions (and, as C-055 item 9 requires, no patch straddles two), a run of the whole is, direction by direction, a run of each direction's own system. (`run_sub`, `step_sub`)

In plain words: for a cone whose surface only hardens, moved in small enough steps, order is kept in time. Started from nothing, the whole rises toward its quietest resting state and converges to it; started from the most it can hold, it falls toward its loudest. Everything else stays between. In the memory example this says what history does: a start that is above the middle state in both what the place sends and what the patch holds ends lit, one below in both ends silent. Of the starts a step moves straight up or straight down, none ends at the middle state except the middle state itself; the mixed starts are undecided.

## Why it matters for tests

- Item 4 gives two runs that can be computed for any declared system and that bound every other run (item 5). A record that leaves that band contradicts the encoding's assumptions taken together.
- Item 6 gives a test that needs no knowledge of the resting states: once a step moves the whole system down everywhere, it must keep moving down. A run that turns round after that contradicts the assumptions taken together (states in the box, steps within the bound, discrete time, hardening, rising answers), not hardening alone.
- Item 7 says what to look for where there is memory: which side of the middle state a start is on, in both the place and the patch, decides the outcome; and a system found sitting at the middle state did not get there by a run that a step was moving straight up or straight down (other approaches are not ruled out here).

## Proof status and limits

- Lean: `theory/proofs/lean/Obelisk/WholeSystemRuns.lean`, outside the core build, 188 declarations, no gaps, only the three standard axioms (rebuilt by this session); `check/WholeSystemRunsAxioms.lean`. Results, the exact small case and build receipt: `records/runs/20261112-whole-system-runs/RESULTS.md`.
- **Discrete time only, in this record.** The continuous-time statements are now in C-060 (*added 2026-11-12*): for solutions of the relaxation law, order is kept with no step size under a bound on how steeply answers and shares rise, and fails without the bound on answers; C-049's runs are joined there. Neither record is derived from the other. This record's own standing before that: the continuous-time comparison theorem was not attempted; C-049's results for the worked example are in continuous time and near each resting state; these are in discrete steps and cover whole quarters.
- **A small step is assumed.** Above the bound of item 2 order can fail, so nothing here applies to large steps.
- Item 7 leaves the two mixed quarters undecided. That is where the line dividing the two fates runs, and its shape is not proved. (*Added 2026-11-12*: C-065 proves, in continuous time, that every mixed start ends at one of the three resting states, that the starts ending at the middle state separate the two fates on every path, and, for the worked example, that an increasing path crosses them exactly once. Which side a given mixed start falls on is still not proved.)
- For many places and patches, which resting states hold what is near them is still not proved; items 4 to 6 say where runs from ordered starts go, not where an arbitrary start goes when there are several resting states.
- Patches that soften are not covered, as in C-052.
- The one-sided bound on how fast a share rises with its store is an added assumption on the store's law.
- *Added 2026-11-13 (agent-written; alpha-trion for the head session `b7231f99`, tracker #211, workstream P5):* the module `WholeSystemRuns` is in the build root since 2026-11-13, as one the trunk (C-080) uses (tracker #211, workstream P4; `theory/proofs/lean/Obelisk.lean`), so "outside the core build" above is overtaken for it; being in the root adopts nothing. Nothing proved here changes.

## Known law

Systems in which each part's rate never falls when the others rise are called cooperative, and that their runs keep order is the comparison theorem of Kamke and Müller in continuous time; items 2 to 6 are its discrete analogue, proved here from first principles for a small step. That a bounded sequence which never decreases converges is elementary. No source was opened for this record.
