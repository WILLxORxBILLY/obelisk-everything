# Brief: sums on the surface, products in the bulk: the rectangle (tracker #186)

Agent-written 2026-11-12 by the Claude Code session `e13cf057`. Owner: alpha-trion. Reviewer: starscream. On Will's typed direction to promote the thought-experiment session's results into formal records (ledger `dec-20261112-promote-2am-results-to-formal-records`); fourth record of the sequence in `records/runs/20261112-twoam-promotion/MAPPING.md` (tracker #182). Nothing here is adopted; no law is chosen.

## Question

C-069 says what one landing registers of a pattern: with the two arms told apart, its two readings (totals along each direction) and nothing else. What do the readings do in time, when expression moves among places by a conserving law? The thought-experiment session's notes first read their numerics as a one-way valve ("the readable part feeds the unreadable part, never the reverse") and then corrected that reading. What is the exact statement?

## Picture

Lay the places out as a full rectangle, rows and columns. Let amount move along rows by one rule and along columns by another, each rule the same in every row (or column), and nothing created or lost. Then the column totals know nothing of how amount is arranged within a column: they move by the row rule alone. The same for the row totals. A pattern that is a product, (a number for the row) × (a number for the column), stays a product, its two factors moving each by its own rule. Any pattern at all is such a product, built from its own totals, plus a remainder whose totals are all zero; the product part and the remainder never hear each other. Written as amounts, a product has little-square differences (the product of the two factors' steps), which is why a product kept in a ledger of sums looked like something leaking into the unreadable part.

## What has been checked (cheapest test first)

The thought-experiment session's `log_check.py` part G (pinned in `records/runs/20261112-twoam-promotion/input/`, rerun by this session, output identical): a 7 by 6 rectangle, an uneven field that is a profile along one direction plus a profile along the other, 150 ticks: the readings follow laws of their own (worst gap 3.6e-14); pattern = product of its readings over the total + remainder, each evolving alone (4.8e-15); a product stays a product (4.4e-16 in its logarithm's squares); the raw squares of a product equal step × step ÷ total (5.0e-16). Its hand-off brief (`git show 05d82a34:records/runs/20261112-thought-experiments/HANDOFF.md`, item B6) gives the statements; read it, and do not check that branch out or merge it.

## Statements to settle (prove, or disprove and correct)

Setting: finite index sets I and J; patterns u : I × J → ℝ; row totals m(i) = Σ_j u(i, j), column totals n(j) = Σ_i u(i, j), total T. A table on I is conserving when each of its columns adds to one (it redistributes without loss); a rate table is conserving when each of its columns adds to zero.

1. **A tick that is a step along each direction.** For conserving tables A on I and B on J, the tick (M u)(i, j) = Σ_{i', j'} A(i, i')·B(j, j')·u(i', j'): the row totals of M u are A applied to the row totals of u, and the column totals are B applied to the column totals. (The readings obey laws of their own.)
2. **A product stays a product.** M applied to a ⊗ b is (A a) ⊗ (B b).
3. **The remainder stays a remainder.** If u has every row total and every column total zero, so has M u.
4. **The split.** For T ≠ 0, write u = m ⊗ n / T + r. Then r has zero row and column totals, and after t ticks u_t = (Aᵗ m) ⊗ (Bᵗ n)/T + Mᵗ r. State also that the split is unique: a pattern that is a product with the same totals as u, plus a pattern with zero totals.
5. **A product's unit-square difference** is the product of the two steps: (a ⊗ b)(i', j') − (a ⊗ b)(i', j) − (a ⊗ b)(i, j') + (a ⊗ b)(i, j) = (a(i') − a(i))·(b(j') − b(j)). So a product has no squares in its logarithm (cite C-055 item 24 for the converse on the staircase; do not re-prove it) and has squares in its amounts unless one factor is level.
6. **The records' own stepping law.** C-046's step is `DriftDiffusion.flowStep τ k u = u + τ·netFlow k u`, with all links moved at once. On the rectangle, with link rates along rows that depend only on the two row indices and link rates along columns that depend only on the two column indices: (a) the readings still obey laws of their own, each the same stepping law on its own index set; (b) a pattern with zero readings keeps zero readings; (c) a product is NOT kept exactly: the step applied to a ⊗ b is (step along I of a) ⊗ (step along J of b) minus τ² times (the rate of change of a) ⊗ (the rate of change of b). Prove the exact identity. So moving along one direction and then the other is a tick of the kind in item 1, and moving both at once differs from it at second order in the step.
7. **The remainder dies**, if cheap: under the hypotheses of the records' convergence theorem for each direction (`DriftDiffusionConvergence.flowRun_tendsto` or `BalancedOrDriven.flowRun_tendsto_any`), say what follows for the remainder under a tick of item 1's kind. If it needs more than an afternoon, state it as not done.
8. **What fails on the cone's region.** One exact small case: on the triangle of places with three cells (six places), exhibit a conserving step of the same kind (rates depending only on the cell along each direction) and a product pattern that is not a product after one step; or a pattern with zero readings whose readings are not zero after one step. This is the boundary of the statement, for the record's limits; the full account of the surface row is the next record's.
9. Anything false above: say so with the counterexample.

## Rules

- A new module `theory/proofs/lean/Obelisk/RectangleSplit.lean`, outside the core build, header "ADDED candidate encoding, adopts nothing", importing `DriftDiffusion`, `LandingKernel`, `ConeSwitch` as needed and changing none. Axiom report `theory/proofs/lean/check/RectangleSplitAxioms.lean` in the form of `check/LandingKernelAxioms.lean`. Name every instance you declare (an unnamed instance listed in the axiom report fails the proof-structure check).
- No line of any comment or docstring may begin with the word `import`.
- No `sorry`, no new axioms, no `native_decide`; only `propext`, `Classical.choice`, `Quot.sound`. Build with `cd theory/proofs/lean && lake build Obelisk.RectangleSplit`. Never run `lake exe cache get` or anything that downloads; never set `OBELISK_FETCH_CACHE`. Another agent is building `ProductReply` in the same folder and a reviewer may be rebuilding existing modules: build only your own target; on a lock, wait and retry.
- Do not edit any existing file. Commit nothing. Write only inside `records/runs/20261112-rectangle-split/`, plus the module and its axiom report. Do not touch anything under `.claude/worktrees/`.
- The stepping laws are encodings; nothing here chooses a law of motion. Nothing is read as, or measures, activation; no meaning is proposed for any held item. No experiments on data: numerics are exact small cases only.
- Priority if time is short: 1, 2, 3, 4, 5, then 6, 8, then 7.

## Deliverable

`records/runs/20261112-rectangle-split/RESULTS.md`: a picture first; per statement true / corrected / not proved / not done, theorem names, every hypothesis; build receipt (`build.log`, `axioms.log`); what was not done; corrections to this brief. Cite tracker #186. End with one status line.
