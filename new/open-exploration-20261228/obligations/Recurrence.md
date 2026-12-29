# What does it mean to lose a distinction for good?

[Fixed display model](Survival.md) · [Lean](Recurrence.lean) · [Checks](Recurrence.py) · [Replay](replay.log)

Take the pending majority model and exactly the same positive acts and complete display as in [Survival](Survival.md). Start from any finite history. We can insist that every finite word of positive acts occurs infinitely often. Even with that extra condition there is a history on which **each fixed pair of continuations eventually gives identical displays forever**, and another on which **every pair that can ever be distinguished gives different displays infinitely often**. The histories can have exactly the same permanently attainable displays.

These are comparisons from the same prefix, without performing both alternatives on a single population. In the first result the time of merger depends on the pair. No one time works for all pairs.

## No finite past makes an individual pair impossible to distinguish

Write a(s,y) for the change to margin y caused by a finite continuation s. A display bit at y is positive exactly when the present margin m(y) plus a(s,y) is positive. For a nonzero y with a(s,y) < a(t,y), the pair is distinguished at y exactly for integer margins in

    1 − a(t,y) ≤ m(y) ≤ −a(s,y).

Reversing s,t handles the other inequality. Equal contributions give no such margins. The zero probe is always negative.

**Revival theorem.** A common further preparation u can make s,t give different displays iff they have different contributions at some nonzero probe. This is independent of the finite past. To hit the right endpoint in the interval, raise the current margin one unit per act by making a product other to y, or lower it one unit per act by producing y itself. Both remain available. This proves the claim. [Recurrence.revive and independent](Recurrence.lean) check the equivalence and its independence of the past against the original Q. The new preparation precedes both alternatives. It leaves the old population intact and need not restore any earlier display.

Equivalently the product counts of s,t differ. In fact summing a(s,y) over y other to x gives D times the number of occurrences of x in s, since every different nonzero product divides those votes equally. Here D is half the size of the meaning space.

## An exact test along one history

For each nonzero probe y list the integers its margin visits infinitely often. A pair of finite words is distinguished infinitely often iff at some probe that list meets its separating interval above. This follows since there are finitely many probes and each interval is finite. Hence eventual equality along a history is completely determined by these recurrent integer thresholds.

**Realization theorem.** Choose any set R of nonzero probes, including the empty or full set. From any finite past there is one infinite history with the following properties.

* At each y in R, every integer margin recurs infinitely often.
* At every other nonzero probe the margin tends to positive infinity.
* Every nonempty finite word of positive acts occurs infinitely often.

Thus two continuations remain distinguishable infinitely often exactly when their contributions differ somewhere on R. In particular the original comparison of reading now against performing the full batch by y recurs exactly for y in R. All subsets are possible for recurrence. In contrast, [uninterrupted survival from birth](Survival.md) requires the protected probes to span a proper subspace.

**Construction.** At stage n ≥ 1 schedule a request (y,j,w), where y is in R, j is an integer and w is a nonempty finite word. Schedule each triple infinitely often by repeating growing finite lists. If R is empty schedule just the words. The aim is to start w with margin j at y. This even lets us prescribe a particular following word at the visits.

1. Let T be the absolute difference between j and the present margin at y, or zero without a requested probe. For each nonzero z outside R perform enough full batches by z to bring its margin to at least n + T + length(w). Each completed batch raises just that margin by D. In particular it leaves the requested margin unchanged.
2. Correct y by T single votes in the required direction. Each other margin falls by at most T. Then perform w. Each outside margin finishes at least n.
3. During the batches an outside margin can dip at most D below its value at the start of the stage, since complete batches never decrease it. From the second stage onwards it therefore stays at least n−1−D throughout the stage. This gives divergence at every outside probe, including between stage boundaries. Each stage is finite and advances by at least one act. ∎

For R empty, every fixed finite collection of continuations eventually gives just the all-positive display on nonzero probes. Yet from each such point a suitably chosen finite continuation can still change the display. For R full, even a distinction absent for a long time must reappear on the constructed history if it is possible at all. Both statements are existence results. Nothing in the law schedules these actions.

## The same irreversible losses in every one of these histories

A whole display A remains attainable just when every past product is other to some member of A, by [Persistence.reachable](../occurrence/Majority.md). Each constructed history soon contains every nonzero product. From that time on the attainable sets of yes answers are exactly the sets spanning the meaning space, since those alone have no nonzero common silent product. This is the same family for every R.

There is also a simple example of alternative **irreversible** losses with unrestricted histories. In the four-meaning example call the three nonzero probes a,b,c. All three singleton displays are initially attainable. Once a is produced, the display with just a positive is impossible ever after, while the other two singletons remain attainable. Repeating a preserves both options indefinitely. Producing b or c first permanently removes a different singleton. The query that asks whether the whole display equals a given singleton can therefore lose one of its two possible answers permanently. No additional operation for asking that question is assumed.

**Conclusion.** Eventual invisibility along a history, impossibility of future separation by any preparation, and permanent loss of a possible whole display have different answers even in one fixed expression. The model can impose sharp constraints without selecting one surviving family.

## Checks

The revival equivalence is formalized in Lean 4.15.0, with propext, Classical.choice and Quot.sound. The infinite construction and its consequences are written proofs. [Recurrence.py](Recurrence.py) tests 59,520 revival witnesses by direct vote counts for words and pasts of length at most three on one plane. It checks finite stages for all eight probe sets there and five sample sets on two planes. The prefix bounds are checked after every act, including inside batches. These bounded tests do not prove an infinite claim.
