# C-043 Waves on the lattice: a walk that runs from wave to averaging

```text
id: C-043
status: proved
approval: W-106
aliases: []
claim-map: []
lean: [Obelisk/WaveOnLattice.lean, Obelisk/MediumWalk.lean]
assumptions: [a field on a grid of fixed places whose two grid directions are the two arms of the cast; for the walk, an amount on a line with two headings that keeps its heading with chance 1 − a and switches with chance a each step, with finite total]
```

Agent-written 2026-11-11 (Claude Code session `e13cf057`, tracker #160). `proved` means the statements below are Lean theorems under the stated assumptions. The wave reading is a reading of the cast, not a law of the theory, and nothing here is adopted.

## His words it formalizes (a statement, not a ruling)

"the space is lattice coordinates that is characterized by waves of charge or expression." (ledger `dec-20261111-cylinder-talk-typed-messages-backfill`; part of a longer sentence)

## Statement

**The cast's two arms are the directions a wave travels along.**

1. **The lattice rule.** A field φ on the grid satisfies φ(i+1, j+1) = φ(i+1, j) + φ(i, j+1) − φ(i, j) at every unit square if and only if it is a sum of two profiles, φ(i, j) = F(i) + G(j): one carried unchanged straight down, one carried unchanged straight across. F and G are unique up to a constant. (`latticeRule_iff_split`, `split_unique`)
2. **Two lines fix everything.** Such a field is determined everywhere by its values on one row and one column: φ(i, j) = φ(i, 0) + φ(0, j) − φ(0, 0). (`latticeRule_explicit`, `latticeRule_determined`)
3. **The continuous form.** A field whose rate of change along one arm does not change along the other splits the same way, φ = F(r) + G(h), and conversely. This needs only that the rate along one arm exists and that its rate along the other exists and is zero; no continuity and no symmetry of second derivatives. (`mixed_zero_iff_split`)

**One parameter runs from wave to plain averaging (for a between 0 and 1/2).**

4. **The exact law of the two-heading walk.** The total amount p_t(x) at place x and step t satisfies, exactly and for every starting state,
   p_{t+2}(x) = (1 − a)·(p_{t+1}(x − 1) + p_{t+1}(x + 1)) − (1 − 2a)·p_t(x).
   Equivalently: second difference in time + 2a × first difference in time = (1 − a) × second difference in space. (`telegraph`, `telegraph_difference`)
5. **At a = 0 it is a pure wave.** The amount is two unchanged profiles moving apart: a split in x − t and x + t, one space coordinate and time. Item 1's split is in two space coordinates. Identifying the two needs a change of variables that no theorem here contains. (`walk_zero_split`)
6. **At a = 1/2 the memory term vanishes** and each step is a plain averaging over the two neighbours, the simplest spreading law. For a between 0 and 1/2 the law is a wave that is damped at rate 2a.
7. **What is kept and what fades.** The total is conserved. The imbalance between the two headings after t steps is (1 − 2a)^t times what it was, and tends to zero for 0 < a < 1. (`total_conserved`, `imbalance_decay`, `imbalance_tendsto_zero`) *Corrected from the scratch statement: the exponent is t, and both results need the total to be finite.*

In plain words: under this walk, travelling as a wave and spreading by averaging are the two ends of one law with one number in it, how often what is travelling changes heading. The walk carries no field. Nothing proved here connects it to the field-biased law of C-046, in which a field sets the gradient that expression settles to; joining the two is an open problem. Whether expression in the theory travels this way at all is also open.

## Why it matters for tests

- Under the relaxing laws of C-046 every run converges, so nothing persists. This walk at small a carries fronts that travel a long way before fading (the share still at the front after d steps is (1 − a)^(d−1), `cast_point_share` in C-042). A record of expression at linked fixed places that shows travelling fronts at short range and smooth spreading at long range fits item 4; fronts that persist do not fit C-046 alone.
- The crossover is measurable: the heading imbalance decays as (1 − 2a)^t, so the distance over which a disturbance still travels as a wave gives a directly.
- Item 2 is a strong claim wherever it applies: if expression in a region follows the lattice rule, measuring it along two lines predicts it everywhere in that region.

## Proof status and limits

- Lean: `theory/proofs/lean/Obelisk/WaveOnLattice.lean`, outside the core build, 47 declarations, no gaps, only the three standard axioms; `check/WaveOnLatticeAxioms.lean`. Results and corrections: `records/runs/20261111-formal-edition/WaveOnLattice-RESULTS.md`.
- Item 6 is read off the recurrence of item 4; it is not a separate Lean theorem. The axiom report lists every declaration except a few compiler-generated private helpers.
- Not proved: the continuum limit (the telegraph equation) and its closed-form solutions; the wave law on the cone's own region with its boundaries, as against the whole grid (narrowed, not closed: on the triangular grid of the records' worked example the unit-square rule holds exactly when the field splits, and a region with a hole fails; C-055 item 23, *added 2026-11-12, C-055*); the statement that no three-dimensional wave law confines influence to one direction's half-plane.
- The walk is on a line. How it sits in a place's strip between its two cast points is C-042.
- Open and his: whether expression in the theory obeys a wave law at all, and with what switching rate. Nothing here chooses.
- *Added 2026-11-12:* the algebra of the change of variables that item 5 says no theorem here contains is C-072 item 7, for functions on the whole plane. It does not relate this walk to those coordinates, and it does not say that the difference of the two arm coordinates is time.

## Known law

Items 1 to 3 are d'Alembert's two travelling profiles (1747, read in the original), after the change of variables the record itself flags. Items 4 to 7 are the persistent random walk and the telegraph equation (Goldstein 1951; Kac 1974); those originals could not be opened, so the attribution rests on later sources and is unconfirmed. Sources, and how much of each was read: `records/runs/20261111-defense-prior-art/PRIOR-ART.md`.
