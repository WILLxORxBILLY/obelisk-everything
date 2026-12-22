# C-053 The wave and the first-order law joined: what is left when headings carry no memory

```text
id: C-053
status: proved
approval: W-106
aliases: []
claim-map: []
lean: [Obelisk/WaveToFlow.lean, Obelisk/FieldWave.lean, Obelisk/BalancedOrDriven.lean, Obelisk/DriftDiffusion.lean]
assumptions: [the walk of C-048: places 0 to N on a line, an amount at each place on one of two headings, a right-heading amount turning with chance aR(x) and a left-heading amount with chance aL(x), then everything moving one place, the two ends reflecting; the first-order flow laws of C-046; where stated, a field acting through the turning odds as in C-048 item 4]
```

Agent-written 2026-11-12 (Claude Code session `e13cf057`, tracker #168). `proved` means the statements below are Lean theorems under the stated assumptions. This record is about how two candidate laws are related. It chooses neither and adopts nothing. Independently reviewed at `75b520d8` (pass with changes, findings 76 to 81 in `records/runs/20261111-formal-edition/review.md`); the corrections were rechecked and found closed at `35b84ba5`.

## What it joins

Two records answer his question "Wouldn’t the field basically just determine the diffusion gradient?" (ledger `dec-20261110-field-determines-diffusion-gradient-question`) with different laws. C-046 has first-order flows along links, which under a collecting bias settle to the field's gradient. C-048 has a walk with two headings whose turning a field biases; it travels as a wave, and its headings each settle to the field's pattern. The dependency-order page listed the relation between them as open. This record proves it.

**A picture first.** Put one unit at the first of three places, heading right, and let nothing turn. It travels, reflects, and is back where it started after six steps: the headings remember which way they were going. Now let the chance of leaving to the right be the same whichever way an amount arrived. The unit spreads: (1, 0, 0), then (1/2, 1/2, 0), then (1/2, 1/4, 1/4), and in this small case computed onward it approaches an even spread (that such a walk converges is not proved in general; see the limits). For given turning chances that carry no memory, the pattern the first-order law is settled at is the pattern the wave is settled at: the two have the same settled states.

## Statement

Say the walk has **no memory** when aR(x) + aL(x) = 1 at every place: an amount leaves to the right with chance aL(x) and to the left with chance aR(x), whichever way it came.

1. **No memory is exactly when the totals have a law of their own.** If the walk has no memory, the total at each place after a step is a fixed linear function of the totals before it, for every state: each place receives the right-going share of its left neighbour and the left-going share of its right neighbour, and at each end the share that would leave the line stays put. Conversely, on two or more places, if the totals obey any closed one-step law at all, the walk has no memory. (On a single place the total is always kept, so the converse fails there.) (`occ_step_nm`, `closedLaw_of_noMemory`, `noMemory_of_closedLaw`, `closedLaw_zero_not_noMemory`)
2. **That law is a first-order flow of C-046's kind, at its largest step.** The totals step is exactly C-046's step of size one with rate aL(x) to the right neighbour and aR(x) to the left. Every inner place sends out everything it holds each step, which is the boundary step of C-050 item 6. The two ends send out only part and keep the rest. (`flowStep_nm`, `occ_walk_eq_flowRun`, `nm_out_inner`, `nm_out_zero`, `nm_out_last`)
3. **It is balanced, and its settled pattern is the wave's.** When no chance is 0 or 1 the law is balanced against a positive pattern, the settled states of the flow are exactly the multiples of that pattern, and the total of every settled state of C-048's walk is a multiple of that same pattern. (Balance needs every right-turning chance above zero; positivity of the pattern and the statement about settled states need every left-turning chance above zero too.) (`nm_balanced`, `nmProfile_pos`, `flow_settled_iff`, `settled_occ_eq_profile`)
4. **With a field.** If a field sets the turning odds as in C-048 item 4 and the walk has no memory, the field fixes both chances, and the law is balanced against the sum of the field's pattern at a place and at the next place. It is balanced against the field's own pattern exp(βΦ), C-046 item 4's, exactly when β times the field's step is the same along the whole line: a straight field, or no coupling to the field at all (β = 0). That is one condition on the whole line, not a place-by-place one. At a straight field the law is exactly C-046's collecting law, with a link strength 1/(2·cosh(s/2)) set by the field's step s. (`field_nm_chances`, `field_nm_balanced`, `field_nm_balanced_exp_iff`, `straight_field_drift`)
5. **Whether it alternates depends on the ends.** If the ends keep nothing (aR(0) = 0 and aL(N) = 0), an amount that starts on places of one parity is on the other parity after every step; started from a single unit at one place, the totals then do not converge. If an end keeps a share, the parity is broken; on two places with even chances the totals are even from the first step on. A lazy version, in which each amount stays put with a fixed chance between 0 and 1 and otherwise walks, is strictly inside C-046's step condition, and every run of it converges to its total's share of the settled pattern. (`parity_alternates`, `parity_not_tendsto`, `end_keeps`, `two_places_settle`, `occ_lazyWalk_eq_flowRun`, `lazy_tendsto`)
6. **Every walk with a uniform memory is a mixture of the two.** Where the memory share k = 1 − aR − aL is the same at every place, one step is (1 − k) times a no-memory step with the same bias, plus k times a step of the pure wave. With equal chances a at every place this is 2a times the plain averaging step plus (1 − 2a) times the pure wave. On two or more places a walk with equal chances has a law in its totals exactly when a = 1/2. (`memory_mix`, `occ_memory_mix`, `uniform_mix`, `uniform_closed_iff`)

In plain words: the first-order law is not a rival to the wave. It is the wave with the memory of direction taken out, exactly, and for the same turning chances it has the same settled states. Between the pure wave and the first-order law, each step is a weighted mixture of the two, weighted by how much memory the headings keep. And the first-order law is the only point on that line at which what a place holds is enough to say what happens next.

## Why it matters for tests

- Item 1 gives a one-sided test for memory of direction that needs no model of the turning: if two records with the same totals go on differently, there is memory. Agreement among the records seen does not show there is none; only a counterexample decides.
- Items 3 and 4 say the settled pattern cannot separate the two laws: with a field, both have the same settled states. What separates them is how a disturbance travels (item 6: a share k of each step is pure wave).
- Item 4 corrects an easy overstatement of his question's answer: under the wave walk without memory, the settled total is the field's pattern summed over a place and its neighbour, which is the field's own pattern only when the field is straight along the whole line.

## Corrections this record makes

1. The brief asked whether a first-order law for the totals forces no memory. It does on two or more places, and not on one.
2. The brief said the no-memory walk alternates for ever because every place sends out everything. False in general: the ends keep a share. It alternates exactly when they keep nothing.

## Proof status and limits

- Lean: `theory/proofs/lean/Obelisk/WaveToFlow.lean`, outside the core build, 152 declarations, no gaps, only the three standard axioms (rebuilt by this session); `check/WaveToFlowAxioms.lean`. Results, the exact small cases checked first, and build receipt: `records/runs/20261112-wave-to-flow/RESULTS.md`.
- Not proved: that the no-memory walk without laziness converges when an end keeps a share (it does in the small cases computed); that the alternating run settles into a two-step cycle; any continuum limit.
- Item 6's mixture is of single steps. It is not a statement about whole runs: a run of the mixed walk is not the mixture of a no-memory run and a wave run.
- For a walk with memory, C-048's turning odds and the bias of item 6's no-memory part differ; they agree only when there is no memory. So the no-memory part of a walk with memory does not have that walk's settled pattern: "the same settled states" above is for the same turning chances, not for the mixture of item 6. That remark is not in Lean.
- The walk is on a line with reflecting ends, as in C-048. Nothing here places it in the cone's own region.

## Known law

A walk whose next move does not depend on how it arrived is a birth-and-death chain, and such chains on a line are always balanced; item 3 is that fact for amounts. The walk with memory of direction is the persistent walk behind the telegraph equation (Goldstein 1951, Kac 1974; not opened, as recorded in C-043). No source was opened for this record, and no search was made for item 6 in the form given here.
