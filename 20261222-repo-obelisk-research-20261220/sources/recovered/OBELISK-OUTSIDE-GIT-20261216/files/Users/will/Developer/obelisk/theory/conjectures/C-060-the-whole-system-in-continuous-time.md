# C-060 The whole system in continuous time: order kept without a step size, and what it needs

```text
id: C-060
status: proved
approval: W-106
aliases: []
claim-map: []
lean: [Obelisk/WholeSystemFlow.lean, Obelisk/WholeSystemRuns.lean, Obelisk/WholeSystem.lean, Obelisk/CoupledMemory.lean]
assumptions: [the joined system of C-052 with its assumptions (patches harden; places' answers bounded and never decreasing); time continuous, each place moving toward its answer at its own rate and each store by its law; for the comparison, a bound on how steeply each answer and each share can rise, on the ranges the box allows; solutions are taken as given, their existence is not proved]
```

Agent-written 2026-11-12 (Claude Code session `e13cf057`, tracker #176). `proved` means the statements below are Lean theorems under the stated assumptions. The relaxation law is an encoding choice of C-049, C-052 and C-056, not a law of the theory. No law is chosen and nothing is adopted. Independently reviewed at `5753f986` (pass with changes, findings 129 to 134 in `records/runs/20261111-formal-edition/review.md`); the corrections were rechecked and found closed at `bb897aef`.

## What it adds

C-056 proves how the joined system of places and hardening stores moves, in discrete steps, and its first limit is that every statement depends on a step being small enough. C-049 has continuous time, for one worked example, near each resting state. This record proves C-056's statements for the relaxation law itself, with no step size, and joins them to C-049.

**A picture first.** Two copies of the same cone are started, one at or below the other at every place and every store. Raising any sending or any store never lowers the rate of any other quantity, so the lower copy cannot overtake the upper one, provided a run is determined by its start. That proviso is real. Give one place an answer that rises from zero like a square root, and let its patch send back everything. From silence that place can stay silent for ever, or light up; both obey the law from the same start, and the lit one overtakes the silent one. A bound on how steeply answers and shares can rise removes the split, and then the picture of C-056 holds without a step: the copy started from silence only rises, the copy started from the top only falls, and every other copy stays between them.

## Statement

A solution is a state of the whole (every place's sending, every store) as a function of time t ≥ 0 whose rate at every time is the law's: each place moves toward its answer at its own rate constant, each store by C-045's law. Every theorem is about solutions it is given.

1. **The box is kept, with no further assumption.** Under C-052's standing assumptions and non-negative rate constants, a solution that starts with sendings between zero and their bound and stores between zero and their top stays there at every later time. No bound on slopes is used. (`flow_inBox`, `nonneg_of_deriv_ge`)
2. **Order is kept, under a slope bound.** Assume also that each answer rises by at most a fixed multiple of the rise in what returns, over the range the box allows, and that each share rises by at most a fixed multiple of the rise in its store, for stores between zero and the top (the second is C-056's own bound). Then two solutions that start in the box, one at or below the other at every place and store, stay so at every later time. No step size appears, and rate constants need only be non-negative. The stores need no slope bound of their own. (`flow_compare`, `compare_fields`, `field_lip`)
3. **Without the bound on answers, order can fail.** One place and one patch, the patch sending back everything, the answer the lesser of one and the square root of what returns: every standing assumption of C-052 holds and the answer is continuous; from silence there are two solutions, one silent, one lit, equal at time zero, and at time one the lit one is strictly above. (`comparison_needs_slope_bound`)
4. **A resting state is a floor and a ceiling.** With non-zero rate constants and the assumptions of item 2, a solution that starts in the box at or above a resting state stays at or above it, and one that starts at or below stays at or below. More generally any state of the box that the law pushes up is a floor, and any it pushes down is a ceiling. (`rest_le_flow`, `flow_le_rest`, `le_flow_of_up`, `flow_le_of_down`)
5. **From silence up, from the top down.** With positive rate constants, continuous answers and the assumptions of item 2, and for solutions that are given (their existence is not proved): a solution started from no sending and empty stores never decreases, and converges to C-052's quietest resting state; one started from the top of the box never increases, and converges to the loudest. More generally a solution from a start the law pushes up rises to the least resting state at or above the start, and one from a start it pushes down falls to the greatest at or below. (`flow_from_bottom`, `flow_from_top`, `flow_up_limit`, `flow_down_limit`)
6. **Every solution is held between those two.** Given a solution from silence and one from the top, any solution started in the box lies between them at every time; with positive rate constants and continuous answers, any state it keeps returning near lies between the quietest and the loudest resting state; and if those two are the same state, every solution in the box converges to it. (`flow_between`, `flow_limit_between`, `flow_tendsto_of_unique`)
7. **The memory family.** For one patch and one place with gain at least one and above the fold (C-051 item 7), and assuming a solution exists from every start in the box: a solution starting strictly above the middle state in both sending and store converges to the upper state, and one starting strictly below in both converges to silence. (`fam_flow_upper_quarter`, `fam_flow_lower_quarter`, `fam_flowLip`, `fam_flow_rest`)
8. **The join with C-049.** C-049's worked example is the family with uptake constant one, loss rate three quarters and gain three, and a run of C-049 that starts with its share between zero and one and its sending non-negative is a solution of the whole in the sense used here. So, for every positive rate, and under the same existence assumption: a run of C-049 that starts with share above 2/5 (and at most one) and sending above 1/2 (and at most three) tends to the lit state (2/3, 3/2); one that starts with share at least zero and below 2/5 and sending at least zero and below 1/2 tends to silence. (`c049_upper_quarter`, `c049_lower_quarter`, `ofRun_isFlow`, `run_mem`, `c049_field`)

In plain words: the movement results no longer depend on a step size. For the relaxation law itself, a cone whose surface only hardens keeps order in time, rises from nothing to its quietest resting state and falls from its fullest to its loudest, as long as no answer and no share can rise arbitrarily steeply. Where an answer can, a single start can have more than one future, and then order between solutions can fail (the box is still kept). All of this is about solutions that are given: that a solution exists from a given start is not proved in this record (it is in C-063, *added 2026-11-12*). For the worked memory example, a start above the divide in both the place and the patch ends lit and one below in both ends silent, at every rate; starts above in one and below in the other are undecided.

## Why it matters for tests

- Item 2 against C-056 item 2: the discrete result needs a small step and no bound on answers; the continuous one needs a bound on answers and no step. A record compared with either must meet that one's assumption.
- Item 3 gives one answer law, rising from zero like a square root, under which a place can light from silence with nothing driving it; item 2's bound excludes it. Whether a declared answer law has a bounded slope is therefore something to check before item 2, or anything resting on it, is used. (One example; no general statement about steep answer laws is proved.)
- Item 8 widens what C-049 gave for the worked example from small neighbourhoods of each resting state to two whole quarters.

## Corrections this record makes

1. The brief expected the box to need a slope bound or to be assumed. It needs neither (item 1).
2. The brief asked for the comparison "under stated assumptions". Stated: it is false without the bound on answers (item 3); the bound on shares is C-056's.
3. C-056's limit "Discrete time only. The continuous-time comparison theorem was not attempted." is superseded by this record; C-056 is updated to point here.

## Proof status and limits

- Lean: `theory/proofs/lean/Obelisk/WholeSystemFlow.lean`, outside the core build, 127 declarations by environment scan (122 in the axiom report; the other five are unnameable private auxiliaries of one definition), no gaps, only the three standard axioms (rebuilt by this session); `check/WholeSystemFlowAxioms.lean`. Results and build receipt: `records/runs/20261112-continuous-time/RESULTS.md`.
- **Existence of solutions is now proved in C-063** (*added 2026-11-12*): under item 2's bounds, from every start in the box a solution exists for all later time and is the only one, and items 5 to 8 are restated there without any existence assumption. This record's own standing before that: existence of solutions was not proved; items 5 and 6 take the solutions from silence and from the top as given; items 7 and 8 assume that a solution exists from every start in the box, and use that for two starts each.
- **Neither time is derived from the other here.** C-056's discrete statements are not obtained from these, nor these from C-056. A convergence theorem for the stepping scheme would carry the discrete results over to continuous time; no module has one.
- Item 7 leaves the two mixed quarters undecided, as C-056 does, and the continuous analogue of C-056's statement that no moved start ends at the middle state was not attempted. (*Added 2026-11-12*: C-065 proves, in continuous time, that every mixed start ends at one of the three resting states, that the starts ending at the middle state separate the two fates on every path, and, for the worked example, that an increasing path crosses them exactly once. Which side a given mixed start falls on is still not proved.)
- That two solutions from one start in the box agree follows from item 2 applied both ways; it is not written as its own theorem.
- That C-049's exponential approach then takes over once a run of item 8 is close to its end state is argued from C-049's theorems, not chained into one Lean theorem.
- A solution is required to have a two-sided rate at time zero, as in C-049; that asks slightly more than a rate from the right.
- In item 3, that the only assumption failing is the slope bound at zero is stated in words.
- For many places and patches, which resting states hold what is near them is still not proved. Patches that soften are not covered.
- *Added 2026-11-13 (agent-written; alpha-trion for the head session `b7231f99`, tracker #211, workstream P5):* the module `WholeSystemFlow` is in the build root since 2026-11-13, as one the trunk (C-080) uses (tracker #211, workstream P4; `theory/proofs/lean/Obelisk.lean`), so "outside the core build" above is overtaken for it; being in the root adopts nothing. Nothing proved here changes.

## Known law

Systems in which each part's rate never falls when the others rise are called cooperative; that their solutions keep order is the comparison theorem of Kamke and Müller, and that bounded monotone solutions converge to resting states is the starting point of Hirsch's theory of monotone flows. That a square-root law gives more than one solution from zero is the standard example of non-uniqueness. The proof here is from first principles, using a Grönwall inequality from the library. No source was opened for this record.
