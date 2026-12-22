# C-071 Sums on the surface, products in the bulk: the rectangle

```text
id: C-071
status: proved
approval: W-106
aliases: []
claim-map: []
lean: [Obelisk/RectangleSplit.lean, Obelisk/DriftDiffusion.lean, Obelisk/BalancedOrDriven.lean, Obelisk/LandingKernel.lean]
assumptions: [places laid out as a full rectangle, rows and columns; real-valued patterns; a pattern's two readings are its row totals and its column totals; change is by a conserving step along rows and a conserving step along columns, each the same in every row or column; two ways of stepping are treated, one direction then the other, and both at once (C-046's own step); for the last item, the triangle of places of C-057 on three cells]
```

Agent-written 2026-11-12 (Claude Code session `e13cf057`, tracker #186), fourth record of the sequence proposed under tracker #182 on Will's typed direction to promote the thought-experiment session's results (ledger `dec-20261112-promote-2am-results-to-formal-records`). `proved` means the statements below are Lean theorems under the stated assumptions. The stepping laws are encodings; no law of motion is chosen. Nothing is adopted. Independently reviewed at `40f0ed04` (pass with changes, findings 204 to 209 in `records/runs/20261111-formal-edition/review.md`); the corrections were rechecked and found closed at `2fbff998`, with one note (213) applied after it and found closed at `2256d9d3`.

## Where it comes from, and what it settles

C-069 says what one landing registers of a pattern when the two arms are told apart: its two readings. This record says what those readings do in time. The statements for the step "one direction, then the other" and their check on a 7 by 6 rectangle are the thought-experiment session's (its entries 2.2 and 3.1 and item B6 of its hand-off brief; branch at `05d82a34`, not merged). Its notes first read their numbers as a one-way valve, the readable part feeding the unreadable part and never the reverse, and then replaced that reading with item 5 below: a product written as amounts has little-square differences. This record proves the replacement. It also proves a separate, exact fact about C-046's own step (item 6): stepping both directions at once feeds the remainder from the product part by a term in the square of the step size. That term is not the valve of the notes, which was measured with a rate table in continuous time, where there is no step.

**A picture first.** Lay the places out as a full rectangle. Let amount move along rows by one rule and along columns by another, each rule the same in every row or column, nothing created or lost. Then the column totals know nothing of how amount is arranged within a column: they move by the row rule alone. The same for the row totals. A pattern that is a product, a number for the row times a number for the column, stays a product, its two factors moving each by its own rule. Any pattern at all is such a product, built from its own totals, plus a remainder whose totals are all zero, and the two parts never hear each other. Written as amounts, a product has little-square differences, the product of the two factors' steps; that is why a product kept in a ledger of sums looked like something leaking into the unreadable part.

## Statement

A table is conserving when each of its columns adds to one. A tick is a conserving table applied along the rows together with another applied along the columns. The product part of a pattern with total T is (its row totals) × (its column totals) / T; its remainder is the rest.

1. **Each reading obeys a law of its own.** Under a tick, the row totals of the new pattern are the row table applied to the old row totals, and likewise the column totals; and so after any number of ticks. (`rowTot_tick`, `colTot_tick`, `rowTot_tickRun`, `colTot_tickRun`)
2. **A product stays a product.** A tick takes a product to the product of the two factors, each moved by its own table. (`tick_prod`, `tickRun_prod`)
3. **Zero readings stay zero.** A pattern whose row totals and column totals are all zero keeps them zero under a tick. (`tick_zeroTotals`, `tickRun_zeroTotals`)
4. **The split.** Every pattern is its product part plus its remainder; for a total that is not zero the remainder has zero readings; after any number of ticks the pattern is the product of its moved readings over the total, plus the moved remainder. For a total that is not zero the split is the only one of its kind: a product plus a pattern with zero readings. For a zero total it is not unique. (`split_eq`, `remainder_zeroTotals`, `tickRun_split`, `split_unique`, `split_not_unique_total_zero`)
5. **A product's little-square difference is the product of the two steps.** So it vanishes at every square exactly when one of the two factors is level; and for positive factors the same difference of the logarithm is zero. (`sqDiff_prod`, `sqDiff_prod_eq_zero_iff`, `sqDiff_log_prod`, `sqDiff_productPart`)
6. **The records' own step, both directions at once.** For C-046's step on the rectangle, with rates along rows that depend only on the rows and rates along columns only on the columns: (a) each reading still obeys a law of its own, the same step on its own index set; (b) zero readings stay zero; (c) a product is not kept exactly: the step of a product is the product of the two stepped factors, minus the square of the step size times the product of the two factors' rates of change. Stepping one direction and then the other is a tick of item 1's kind, in either order; stepping both at once differs from it by that term. For any pattern whose total is not zero, the remainder after a step is the step of the remainder minus (step size squared over the total) times the product of the two readings' rates of change. (`rowTot_flowStep_rect`, `colTot_flowStep_rect`, `flowStep_rect_zeroTotals`, `flowStep_rect_prod`, `flowStep_rect_eq_sweeps`, `sweeps_eq_tick`, `sweeps_comm`, `remainder_flowStep_rect`)
7. **The remainder dies.** For the tick made of C-046's step along one direction and then the other, with non-negative rates, connected in each direction, and a small enough step: every run converges to the total times a fixed product pattern, and the remainder of any pattern converges to zero. (`tickRun_tendsto`, `tickRun_remainder_tendsto`)
8. **On the cone's region the readings have no law of their own.** On the triangle of places with three cells, for one conserving step that moves amount along the down direction only, with a step size that is not zero: a unit-square pattern, both of whose readings are zero, has a down reading that is not zero after one step; so no rule takes the down readings before a step to the down readings after it. (`tri_sq_readings`, `tri_step_dn0`, `tri_no_dn_law`)

In plain words: on a full rectangle what the surface could read never hears what it could not, and what it could not read never becomes readable. The readable part carries a product with it, and a product written as amounts shows little squares that are not hidden information at all: they are the two factors' steps multiplied. Separately, stepping both directions at once, as C-046's step does, feeds the remainder from the product part by a term in the square of the step size, exactly; stepping them in turn does not. And when the directions are stepped in turn, with rates that are non-negative and connected in each direction and a small enough step, the unreadable part dies away. On the cone's own region, which is a triangle and not a rectangle, the first of these already fails.

## Why it matters for tests

- Items 1 and 3 give a sharp statement for any record of two readings over time on a full rectangle: if the readings do not follow a closed rule, then the region is not a rectangle in the two directions, or the rates are not the same along every row and column, or the law is not a step along each direction.
- Item 5 says how to tell a product from a pattern with hidden structure: take the little-square differences of the logarithm, not of the amounts.
- Item 6 is a caution for any numerical work with C-046's step: an apparent flow from the readable to the unreadable part of the size of the step squared is the stepping, not the law.
- Item 8 against items 1 to 3 isolates what the cone's slanted edge does; C-072 takes that up.

## Corrections this record makes

1. The mapping (tracker #182) listed the split's uniqueness without a condition. It needs a total that is not zero (item 4, with a counterexample).
2. The thought-experiment session's check that "a product stays a product" stepped one direction and then the other. For C-046's step, with both at once, it fails at second order in the step (item 6c). Its reading of the one-way valve as a product seen in a ledger of sums is item 5. Item 6's second-order term is a different thing, a property of stepping both directions at once; the first version of this record identified the two, wrongly: the notes' valve was measured in continuous time, where that term does not exist.
3. Item 1 needs less than the brief asked: the row totals need only the column table to be conserving, and the column totals only the row table.

## Proof status and limits

- Lean: `theory/proofs/lean/Obelisk/RectangleSplit.lean`, outside the core build, 172 declarations by environment scan (169 in the axiom report; the other three are unnameable private auxiliaries of one definition; 91 named in the source), no gaps, only the three standard axioms (rebuilt by this session); `check/RectangleSplitAxioms.lean`. Results and build receipt: `records/runs/20261112-rectangle-split/RESULTS.md`. Numerical check: the thought-experiment session's pinned `log_check_output.txt` part G in `records/runs/20261112-twoam-promotion/input/`.
- **A full rectangle.** Every statement but item 8 is for a rectangle. The cone's region is a triangle; item 8 is one small case showing that item 1 fails there, for one step. Where on the cone's region the failure starts, and a product that stops being a product there, are not in this record; they are C-072 (*added 2026-11-12*): at first order both happen at the surface row and only there. What the product part is on the cone's region at one moment is C-074 (*added 2026-11-12*): for a pattern positive at every place there is exactly one product with its readings, in closed form; nothing there is about time.
- Item 7 is for stepping in turn. For both at once each reading still converges, since by item 6(a) it follows C-046's step on its own index set, for which the records' convergence theorem applies under the same conditions (a consequence, not restated in Lean); but the remainder's convergence is not proved.
- The stepping laws are C-046's and its sequential variant; in continuous time the term in item 6 has no counterpart, and no continuous-time statement is proved here.
- That the limit in item 7 is the settled pattern of C-046 is true by uniqueness of limits and is not restated in Lean.
- This is a statement about encodings. It chooses no law, and gives no meaning to any item Will is holding.
- *Added 2026-11-13 (agent-written; head session `b7231f99`, tracker #211):* the theory's count is all the way round the centre line (W-098, TC-041). Items 1 to 7 are on a full rectangle of places, which is not a count of the cone; item 8 is on the triangle of places of one flat slice, a worked example, true as stated, not the theory's count. Items 6 and 7 are the two step forms of the requirement Will agreed to for laws that move step by step (W-096; C-072's dated note), whose proved scope there is one flat slice. Nothing proved here changes.

## Known law

That the margins of a table follow their own chains when the table moves by a product of two chains, and that a product of margins is kept, is the elementary fact about independent coordinates. That stepping two commuting rules at once differs from stepping them in turn at second order in the step is the standard splitting error. No source was opened for this record.
