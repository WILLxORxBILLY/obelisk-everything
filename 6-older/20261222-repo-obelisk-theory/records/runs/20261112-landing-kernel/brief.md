# Brief: what the landing keeps and what it destroys (tracker #184)

Agent-written 2026-11-12 by the Claude Code session `e13cf057`. Owner: alpha-trion. Reviewer: starscream. On Will's typed direction to promote the thought-experiment session's results into formal records (ledger `dec-20261112-promote-2am-results-to-formal-records`); second record of the sequence in `records/runs/20261112-twoam-promotion/MAPPING.md` (tracker #182). Nothing here is adopted. "Whether arrivals add" is an open item of Will's; this states what follows in each case and chooses none.

## Question

A place sends along two arms, and each arm lands on a patch of surface. A patch receives from every place that has it at the end of an arm. How much of a pattern of expression over the places can the surface register at one landing, and what exactly is lost?

## Picture

Draw the places of one flat slice as a staircase: each place is the stretch of surface between its across cell and its down cell. A patch receives a sum along one column of the staircase (the places straight above it) and a sum along one row (the places straight out from it). Take four places at the corners of a little square and add a little to two opposite corners while taking the same from the other two. Every column sum and every row sum is unchanged. So the surface cannot see it, whether or not it can tell down-arrivals from across-arrivals. The claim is that this is the only thing it cannot see, when it does tell them apart.

## What has been checked (cheapest test first)

The thought-experiment session's `invert_check.py` (pinned copy in `records/runs/20261112-twoam-promotion/input/`, rerun by this session, output `records/runs/20261112-twoam-promotion/numerics/invert_check_rerun.log`), exact fractions, N = 6, 10, 14: rank with headings told apart 2N − 1 (11, 19, 27); rank with arrivals added N; with even smearing N; every unit-square pattern produces zero arrival; the number of unit squares is (N − 1)(N − 2)/2 (10, 36, 78) and equals the dimension destroyed with headings told apart. Its hand-off brief (`git show 05d82a34:records/runs/20261112-thought-experiments/HANDOFF.md`, section A) gives the statements and proof routes; read it, and do not check that branch out or merge it.

## Statements to settle (prove, or disprove and correct)

Setting: C-057's places `ConeSwitch.Place n` (pairs of cells (i, j) with j ≤ i; i the down cell, j the across cell), real-valued patterns e on places. Down reading Dn e k = Σ over places with down cell k; across reading Ac e k = Σ over places with across cell k. A unit square is four places (i, j), (i + 1, j), (i + 1, j − 1), (i, j − 1) all in the lattice; its pattern is +1, −1, +1, −1 on them in that order. State the index ranges exactly, in your own coordinates, and say how they map to the hand-off brief's (ac, dn).

1. **Every unit-square pattern is unseen.** Both readings of each unit-square pattern are zero at every cell.
2. **The unit-square patterns are independent**, and there are (n − 1)(n − 2)/2 of them.
3. **Seen exactly the two-profile part.** The kernel of e ↦ (Dn e, Ac e) is exactly the span of the unit-square patterns. Equivalently: a pattern with all readings zero is a combination of unit-square patterns; and the only linear relation among the 2n reading functionals is that the down readings and the across readings have the same total. So the rank is 2n − 1 and the kernel has dimension (n − 1)(n − 2)/2. State the rank in whatever form Lean makes natural (`Module.finrank` of the range, or the two statements above).
4. **The orthogonal complement of the kernel is the two-profile patterns** F(down cell) + G(across cell). Use C-055 item 23 (`CheckWavesInsideCone.slice_rule_iff_split`) if its region and coordinates match (say exactly how); otherwise prove it directly and say how the two relate.
5. **If arrivals add.** For a share p down and 1 − p across, 0 ≤ p ≤ 1, the added arrival at cell k is p·Dn e k + (1 − p)·Ac e k. The n added-arrival functionals are independent for every such p, so the surface registers n things and no more. With C-057's place weights (a surface place counting as half) the same holds: say so and prove it, since the weights are positive.
6. **Even smearing** (`AnyMedium.smearK`): its n arrival functionals are independent too.
7. **The loop count.** The lattice's links (between places differing by one step in one cell): how many there are, and that links − places + 1 = (n − 1)(n − 2)/2, the number of unit squares. If cheap: that the circulations round the unit squares are independent and span the link flows that leave every place's amount unchanged.
8. **A circulation round one unit square.** Moving amount round the four corners of a unit square at rate c (each corner passes c times its amount to the next): the level pattern is unchanged, and the square's own pattern is multiplied by −2c. (C-050 item 1 has the general statement that a circulation leaves a settled pattern settled.)
9. Anything false above: say so with the counterexample.

## Rules

- A new module `theory/proofs/lean/Obelisk/LandingKernel.lean`, outside the core build, header "ADDED candidate encoding, adopts nothing", importing `ConeSwitch`, `AnyMedium`, `CheckWavesInsideCone` as needed and changing none. Axiom report `theory/proofs/lean/check/LandingKernelAxioms.lean` in the form of `check/ConeFoldsAxioms.lean`.
- No line of any comment or docstring may begin with the word `import`.
- No `sorry`, no new axioms, no `native_decide`; only `propext`, `Classical.choice`, `Quot.sound`. Build with `cd theory/proofs/lean && lake build Obelisk.LandingKernel`. Never run `lake exe cache get` or anything that downloads; never set `OBELISK_FETCH_CACHE`. Another agent is building `ReplyCount` in the same folder and a reviewer may be rebuilding existing modules: build only your own target; on a lock, wait and retry.
- Do not edit any existing file. Commit nothing. Write only inside `records/runs/20261112-landing-kernel/`, plus the module and its axiom report. Do not touch anything under `.claude/worktrees/`.
- Nothing is read as, or measures, activation; no meaning is proposed for any held item. Whether arrivals add is not decided here: items 3 and 5 are the two cases. No experiments on data: numerics are exact small cases only.
- Priority if time is short: 1, 2, 3, then 5, 4, then 8, 6, 7.

## Deliverable

`records/runs/20261112-landing-kernel/RESULTS.md`: a picture first; per statement true / corrected / not proved / not done, theorem names, every hypothesis; build receipt (`build.log`, `axioms.log`); what was not done; corrections to this brief. Cite tracker #184. End with one status line.
