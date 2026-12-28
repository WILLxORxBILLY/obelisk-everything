# C-050 Balanced or driven: what the settled pattern cannot show and a current round a loop can

```text
id: C-050
status: proved
approval: W-106
aliases: []
claim-map: []
lean: [Obelisk/BalancedOrDriven.lean, Obelisk/DriftDiffusion.lean, Obelisk/DriftDiffusionConvergence.lean]
assumptions: [the laws of C-046: a finite set of fixed places; amounts passing along links at fixed rates, so any field is held fixed; change in discrete steps of size τ; where stated, rates non-negative, the places connected, and a condition on the step]
```

Agent-written 2026-11-12 (Claude Code session `e13cf057`, tracker #164). `proved` means the statements below are Lean theorems under the stated assumptions. No law is chosen here: these are statements about what one family of laws implies and how it could be told from another. Nothing is adopted. Independently reviewed at `739f6355` (pass with changes, findings 47 to 55 in `records/runs/20261111-formal-edition/review.md`); the corrections were rechecked and found closed at `db43bb2c`.

## Where it comes from

C-046 proves what a field does to expression at fixed places under *balanced* laws: at the settled state as much passes each way along every link. A research session's reviewed findings (tracker #162) reasoned, with small exact examples, about what separates such a law from a *driven* one: settled, but with something circulating. This record checks that reasoning as a theorist would and proves what is true. Five statements in the input or in C-046 were false as worded and are corrected below.

**A picture first.** Three places in a triangle, the same amount at each. Add a steady stir round the triangle: a little more passes one way round than the other on every link. Each place still receives exactly what it sends, so the amounts never change. What changed cannot be seen in the amounts: a current now goes round the loop for ever.

## Statement

Write the net current from place i to place j at a state v as what passes from i to j minus what passes back.

1. **The settled pattern does not show balance.** The triangle with rate 3/2 one way round and 1 the other has the even pattern settled, and is balanced against no pattern except zero. In general: take any law balanced against a positive pattern, with non-negative rates on a connected set, and add a circulation round any three distinct places. The settled pattern is unchanged, and the new law is balanced against no positive pattern at all. (`tri_settled_even`, `tri_balanced_eq_zero`, `driveLoop_settled`, `driveLoop_not_balanced_any`)
2. **Balance is zero current; a driven law has a loop of current.** Balance against a state is exactly zero net current on every pair of places. A state that is settled and not balanced has a closed walk of places along which the net current is positive on every link; for a settled state, balance holds exactly when no such walk exists. No sign condition on the rates or the state, and no connectivity, is needed. (`balanced_iff_current_zero`, `settled_not_balanced_loop`, `loop_current_pos`, `settled_balanced_iff_no_loop`)
3. **The rates alone can show it, in one direction.** If a law is balanced against a positive pattern, then round every closed walk the product of the rates one way equals the product the other way. On three places with all six rates positive this is an equivalence, proved here; on any finite set of places connected in the direction of flow, with non-negative rates, it is an equivalence too, proved in C-055 item 17 (*added 2026-11-12*). The triangle of item 1 has products 27/8 and 1. (`balanced_loop_product`, `triangle_balanced_iff_loop`, `tri_loop_products`)
4. **Turning proves a law driven; not turning proves nothing.** A disturbance that turns as it fades (a rotation pattern) rules out balance against any positive pattern. The converse fails: there is a driven law on three places whose every disturbance changes by the real factors 1 − 2τ and 1 − 3τ per step, with no turning at any step size, and so shrinks without turning for steps below 2/3. (`rotation_not_balanced_step`, `tri_rotation`, `real_run`, `real_balanced_eq_zero`)
5. **Driven laws settle too.** With non-negative rates, every place reachable from every other along links in the direction of flow (a one-way chain does not qualify), and the step small enough that every place keeps some of what it holds (τ times the rates out of each place below one), and with no balance assumed: there is exactly one settled pattern of total one, it is positive at every place, every run from every start converges to its total times that pattern, and every settled state is a multiple of it. (`flowRun_tendsto_any`)
6. **At the boundary step, how a law can cycle tells which kind it is.** If a balanced law's run ever returns to its start, it returns after two steps: a balanced law can repeat only by alternating. A driven one-way loop of three places, at the boundary step, repeats with period three. Beyond the boundary a run can grow without bound. (`balanced_periodic_two`, `swap_period_two`, `oneway_period_three`, `swap3_unbounded`)
7. **Easing changes how a disturbance fades, though not where it settles.** On three places in a line, changing the ease on one link from 1 to 2 leaves the settled pattern even and changes both the slowest rate of fading and the pattern that fades slowest. That each named factor is the slowest is proved for steps up to 1/2 (eases 1, 1) and up to 1/3 (eases 1, 2); the comparison of the two factors holds at every positive step. (`line_settled_even`, `line11_slow_run`, `line11_step_bound`, `line12_slow_run`, `line12_step_bound`, `line_slowest_differ`)
8. **Inside the step condition a pattern can still alternate while it fades.** On a ring of four places, all rates 1, step 0.49, the slowest pattern is the alternating one and it changes sign at every step as it dies away. (`ring_run`, `ring_alternating_sign`, `ring_alternating_tendsto`)

In plain words: where expression has settled says less than it seems. On three or more connected places, every settled pattern a balanced law can give, including the one in which the field's gradient is the settled gradient (C-046 item 4), is also given by driven laws. (On two places there is no loop, and every settled state is balanced.) What separates them is not in the amounts at places. It is in what passes along links, or in how a disturbance dies away.

## Why it matters for tests

- **To reject a balanced law**, amounts at the settled state are not enough (item 1). A record must show one of: a lasting net current round a loop of places at the settled state, which is the exact mark (item 2) and needs what passes along links to be recorded; rates whose products round some loop differ (item 3); a disturbance that turns round a loop as it fades (item 4; in a record this is a reading of two patterns that rotate into each other exactly, which is what the theorem is about); or, with non-negative rates and the step at or inside the boundary, a run that repeats with a period other than one or two (item 6). The absence of turning shows nothing (item 4).
- **To reject the whole first-order kind** with a fixed field, a record must show a run that does not settle: a cycle or wave that persists, two settled states of the same total that differ, a settled state of positive total with an empty place, or a total that changes (item 5 and C-046 item 3). All of these suppose the conditions of item 5: non-negative rates, every place reachable from every other in the direction of flow, and the step strictly inside the boundary. Two cautions: at the boundary step, alternation and rotation that persist are inside the kind; and a field that changes over time, or depends on the amounts, is outside the kind altogether, so a persistent cycle then rejects only the fixed-field reading.
- Item 7 gives easing a test of its own: a field that only eases passage is invisible at rest (C-046 item 5) and visible in how disturbances fade. Not every change of ease shows: doubling every ease keeps the same patterns and only speeds them (checked by arithmetic, not in Lean).

## Corrections this record makes

1. C-046 said these laws "cannot carry a lasting wave". True under the step condition (item 5); false at the boundary step (item 6). C-046 is corrected.
2. C-046's test sentence said persistent cycles or a lasting current round a loop reject "this whole family". They are two different tests: a lasting current rejects balance; persistent cycles, inside the step condition, reject every law of the kind, balanced or driven. C-046 is corrected.
3. The input's statement that easing "changes the slower patterns and their timescales", read for every easing field, is false (doubling every ease). Elementary; not in Lean.
4. "Settles to one pattern" needs the places connected. Elementary; not in Lean.
5. "Fades as a sum of real, non-oscillating terms" is right for balanced laws and false for driven ones: the triangle of item 1 turns at every step size.

## Proof status and limits

- Lean: `theory/proofs/lean/Obelisk/BalancedOrDriven.lean`, outside the core build, no gaps, only the three standard axioms (rebuilt by this session); `check/BalancedOrDrivenAxioms.lean`. Results, exact-arithmetic checks and build receipt: `records/runs/20261112-balanced-or-driven/RESULTS.md`.
- Since proved in C-055 (*added 2026-11-12, C-055*): the converse of item 3 on any finite set connected in the direction of flow (item 17 there), and a driven law repeating with every period of three or more at the boundary step (item 19 there).
- Not proved: a driven law with period two in Lean; that the walk in item 2 can be shortened to a loop with no repeated place; anything in continuous time; convergence when the places are not connected.
- Item 7's "rate of fading" is a statement about runs at a fixed step: one disturbance shrinks by exactly that factor each step, and no disturbance shrinks more slowly (for the step ranges given in item 7). It is not stated as a minimum over all patterns.
- Fixed rates mean a fixed field. Nothing here covers a field that answers the amounts; C-044 and C-049 are records of that kind.
- These are first-order laws. They say nothing about energy, and nothing here bears on the wave walk of C-043 and C-048.
- *Added 2026-11-13 (agent-written; alpha-trion for the head session `b7231f99`, tracker #211, workstream P5):* the module `BalancedOrDriven` is in the build root since 2026-11-13, as one the trunk (C-080) uses (tracker #211, workstream P4; `theory/proofs/lean/Obelisk.lean`), so "outside the core build" above is overtaken for it; being in the root adopts nothing. Nothing proved here changes.

## Known law

Item 3 is one direction of Kolmogorov's loop criterion for detailed balance (Kolmogorov 1936, read in the original for C-046; the criterion's general converse is classical; it is not proved in this record's module and is proved in C-055 item 17). Item 5 is the classical convergence of a connected chain that keeps weight at every place, proved here from first principles for amounts. Its positive settled pattern is the positive vector of Frobenius 1912 (read for C-044); the convergence itself was not located in the pages read and is attributed to no source here. That a steady state out of balance carries currents round loops is the starting point of Schnakenberg's network theory (not opened; see `records/runs/20261111-defense-prior-art/PRIOR-ART.md`). No search was made for items 1, 4 or 6 in the form given here.
