# C-048 A wave that carries a field

```text
id: C-048
status: proved
approval: W-106
aliases: []
claim-map: []
lean: [Obelisk/FieldWave.lean, Obelisk/WaveOnLattice.lean]
assumptions: [places 0 to N on a line; an amount at each place on one of two headings; at each place a right-heading amount turns with chance aR(x) and a left-heading amount with chance aL(x), then everything moves one place; the two ends reflect; a field acts only through the turning chances]
```

Agent-written 2026-11-11 (Claude Code session `e13cf057`, tracker #160). `proved` means the statements below are Lean theorems under the stated assumptions. Whether this walk is the theory's medium, and whether a field acts on turning, is open and Will's. Nothing here is adopted.

## What it joins

C-043 has a walk that runs from wave to averaging but carries no field. C-046 has a field that sets the gradient expression settles to, in laws that cannot carry a lasting wave. This record puts a field into the wave walk in the one way the walk allows, by biasing which way things turn, and proves what follows. His two sentences it bears on (statements, not rulings): "the space is lattice coordinates that is characterized by waves of charge or expression" and "Wouldn’t the field basically just determine the diffusion gradient?" (ledger rows cited in C-043 and C-046).

## Statement

1. **The total is conserved**, for any turning chances, and amounts stay non-negative when the chances lie between 0 and 1. (`total_walk`, `walk_nonneg`)
2. **When it is settled.** A pattern is settled exactly when there is no net flow across any link and, at every place, the two headings balance through the turning chances: (1 − aR)·right = (1 − aL)·left. The settled pattern is then given in closed form by the running product of the turning odds (1 − aR)/(1 − aL), and for a given total it is unique when no turning is certain. (`settled_iff`, `settled_closed_form`, `settled_unique`)
3. **Turning that does not favour a heading leaves no gradient.** If both headings turn with the same chance at each place, however that chance varies from place to place, the settled total is even. This is the analogue, for a wave, of C-046 item 5; it is a separate theorem. (`even_settled`, `even_settled_occ`)
4. **A turning bias is exactly the settled gradient of each heading.** log right(x+1) − log right(x) = log(1 − aR(x)) − log(1 − aL(x)). If the bias is set by a field, odds(x) = exp(β(Φ(x+1) − Φ(x))), each heading's settled amount is exactly exp(βΦ), one of them shifted by one place. (`settled_log_gradient`, `field_turning_settled`)
5. **The total follows the field exactly only where the field is straight.** For β ≠ 0, across a link the settled total has the field's ratio if and only if the field's step is the same on that link and the next; a straight-line field is reproduced exactly. (`field_turning_total_iff`, `linear_field_exp`)
6. **No bias can make the total follow an arbitrary field.** Every non-negative settled total satisfies total(x+1) ≤ total(x) + total(x+2), whatever the turning chances (this follows in one line from the settling condition); so a sharp peak such as (1, 10, 1) cannot be a settled total. (`settled_occ_le_neighbours`, `no_settled_one_ten_one`) *Corrected: the natural guess, that some bias reproduces exp(βΦ) in the total for every field, is false.*
7. **With no turning it is a pure wave, field or no field.** Everything travels, reflects at the ends, and is exactly back where it started after 2(N + 1) steps. (`noSwitch_walk`, `noSwitch_period`)
8. **The total has no law of its own in general.** With turning that depends on place, two states with the same totals at two successive steps can have different totals at the next. The total does obey a closed second-order law, a wave law with damping and drift, where the turning chances balance on the two neighbouring places (shown sufficient, not shown necessary). (`no_closed_law`, `second_order`, `second_order_closed`) *Corrected: the natural guess, that the total always obeys a telegraph law with drift, is false.*

In plain words: yes, a field can set the gradient of something that travels as a wave. It does so through a bias in turning, and in the settled pattern, if the run reaches it, the gradient it sets is the field's own, exactly, in each heading. But the total at a place is the sum of two headings one place out of step, so it follows the field exactly only where the field is straight, and it can never be sharper than its two neighbours together. And once turning depends on place, what a place holds in total is not enough to say what happens next: the headings carry information the totals do not.

## Why it matters for tests

- Item 6 is a bound any record can be checked against with no knowledge of the field or the turning chances: at settled state, no place holds more than its two neighbours together. A settled record that violates it is not this walk.
- Item 3 against item 4 separates a field that changes how often things turn from one that changes which way: the first leaves an even total, the second a gradient.
- Item 8 says a record of totals alone is not enough to predict the next step where turning varies from place to place; a test of this walk needs the two headings told apart, or places where the turning balances.

## Proof status and limits

- Lean: `theory/proofs/lean/Obelisk/FieldWave.lean`, outside the core build, 147 declarations, no gaps, only the three standard axioms; `check/FieldWaveAxioms.lean`. Results, the exact small-case computation that found the statements, and corrections: `records/runs/20261111-formal-edition/FieldWave-RESULTS.md`.
- True by construction: conservation, and the pure wave of item 7 (the field acts only on turning, so with no turning it does nothing). Item 4's field form is a consistency result, like C-046 item 4. Items 6 and 8 are not built in.
- Not proved: that runs converge to the settled pattern (they do not when there is no turning, or when all turning is certain); the second-order law at the four places nearest the ends; any continuum limit; anything about energy or the cone's own region.
- The walk is on a line with reflecting ends. How it sits in a place's strip between its two cast points is C-042.
- Not yet independently reviewed at the time of writing. *Note 2026-11-13 (agent-written; head session `b7231f99`, tracker #211):* since reviewed at `55092362` (finding 27 in `records/runs/20261111-formal-edition/review.md`) and found closed on recheck at `13bbce4b` (Part B of the review of `8ee78de7`: findings 24 to 28 closed).
