# Does preserving distinguishable futures force interchangeability?

**No.** In the minimum fifteen-gap problem, every one of the $2^{60}$ named tables preserves every distinguishable pair through every common word, for every view. Only $2^{10}$ of them allow interchange of all gaps by a symmetry of the products. Those $2^{10}$ differ only in the names of the two readings over each gap.

The counterexample below retains all thirty states even when the only observation is a sign bit. One common four-turn experiment identifies the state after any prefix. Changing the actor names to interchange an internal and a crossing gap is impossible.

[Sources and verification](INDEX.md) · [Native experiment](native/FUTURES.md) · [Previous symmetry theorem](../makers/SYMMETRY.md)

## Which future is being preserved?

Start from the [minimum reading](../makers/README.md) of the [fifteen gaps](../makers/EDGES.md). Each gap has two readings. The product of an active pair records both makers recoverably given the other, and reversal changes the answer. There are 120 ordered active pairs of gap labels. In arbitrary bit names the product adds both bits and a table entry $c(g,h)$. Opposite entries differ by one. Hence there are 60 free entries. We study the existing right turn $R_a(x)$, which is $x*a$ on active pairs and $x$ on silent pairs. All thirty signed actors are available as tests, with repetition. This is the full deterministic menu. No trace is selected.

For a view $v$, write $Q_x(t)=v(R_t x)$ for the answer after executing the finite word $t$ from left to right. The empty word reads $v(x)$. This is [F21](../../../1-obl-language/20261222-repo-obelisk-obl-foundations/sources/spec/F21/text.md) applied at a current reading. Every reading is reachable from every other in two turns, via a common neighbour, for every table.

The question about survival is whether, for every common prefix $p$,

$$Q_x\ne Q_y\quad\Longrightarrow\quad Q_{R_p x}\ne Q_{R_p y}.$$

Each side compares the two candidates using the same continuation on both. The distinguishing continuation may change after the prefix. Equivalently the shift on the future classes is injective. [Future.lean](Future.lean) proves that this is also exactly recovery of **every** old future-observable question by one decoder given the prefix and the new class. The general profile criterion already appears in the [Future Comparison Theorem](../../../3-studies/exchange-and-witnesses/future-encounter/README.md).

## Why the test selects no table

On labels the turn is the involution from [F18](../../../1-obl-language/20261222-repo-obelisk-obl-foundations/sources/spec/F18/text.md). Two applications return to the same two-element fibre. On that fibre they add one bit independent of the starting sign. Repeating twice more cancels it. This works even before imposing order separation.

Given $p$, read it backwards and repeat each actor three times. Call the result $p^{-}$. Then

$$R_{p^{-}} R_p=I,\qquad Q_{R_p x}(p^{-}t)=Q_x(t).$$

This restores every old answer with the **same** prefix correction, independent of the state, view, table, or test. It can restore an entire adaptive experiment by prepending the correction. No observations from $p$ are needed. The proof uses the availability of the repeated actors. It makes no prediction for a menu that forbids them. [Turns.four](Turns.lean) and [Undo.restore](Undo.lean) are Lean proofs.

Consequently even simultaneous preservation for every view puts no further restriction on any of the $2^{60}$ tables. The [edge transitivity theorem](../makers/SYMMETRY.md) and the [edge renaming count](../makers/COLOURS.md) give the much smaller count of interchangeable tables.

## A fully observable counterexample

Use the existing [two-wire realization 11](../makers/native/FOUR.md). A real signed word is $(-1)^s X^x Z^z$ with two-bit $x,z$ and a nonzero combined mask. Take each of the two signs. The turn multiplies on the right where the two orders disagree and leaves the reading alone elsewhere. Read only $s$.

Use the four signed actors

$$+XI,\qquad +IX,\qquad -ZI,\qquad -IZ.$$

Read the sign initially and after every turn. Consecutive differences are

$$(z_1,z_2,x_1+z_1,x_2+z_2).$$

They recover both masks. The initial bit recovers the sign. The thirty transcripts are the thirty nonconstant five-bit strings. For instance $+IZ$ and $+IJ$ give 00110 and 00111. Four binary observations have only 16 possible records. Five are therefore optimal even for adaptive strategies with the same observation budget. After any common prefix the same five observations still separate all thirty initial possibilities. Knowing the prefix allows decoding the initial label. The experiment itself is independent of that prefix.

Now start from $+ZI$. Two turns by $+JX$ give $-ZI$. Two turns by $+XI$ give $+ZI$. In fact both lifts of $XI$ square to the identity **on every reading**, while both lifts of $JX$ change 16 readings on squaring. A product symmetry would conjugate one turn to the other, which cannot change its order. Even allowing a separate renaming of states and actors fails for this pair.

[Compact.counterexample](Compact.lean) combines the claims in Lean. [Futures.obl](native/Futures.obl) computes the readings, [FuturesRows](native/FuturesRows.lean) verifies them with the actual dictionary products, and the [replay](native/replay_futures.log) checks the match with the previous edge labels. The sign readout belongs to this example. It is extra information relative to an unsigned profile.

## What if the prefix is hidden?

There are two distinct quantifiers. For every fixed prefix all originally distinct rows remain distinct. A decoder that receives no prefix label would also have to resolve collisions **between** different prefixes.

[Undo.label_iff](Undo.lean) gives the sharp threshold. For any allowed family of words, their disclosed labels suffice to restore every old future class exactly when two words with the same disclosed label act identically on the future classes. Sufficiency uses invertibility. For necessity, bring one final state back by either of the candidate words' inverses and use the common decoder.

Even one undisclosed actor with known step count, no intervening outputs and all actors available leaves only constant questions recoverable from the final class. Each state has an actor fixing it. Comparing that possibility with arrival from a neighbour forces the old question to agree across the step. Two steps connect every pair. [Undo.hidden](Undo.lean) proves this without needing the empty word among the possible prefixes.

Thus requiring a prefix-blind decoder for all old distinctions would exclude the interchangeable model too whenever any nonconstant distinction is observable. There is no inference here that an actor must occur, that an observer is supplied, or that the signed reading is physically chosen.

## What a stronger future test can recover

[The complete classification](PROFILES.md) shows why every partition-based test misses the choice of products. Any fixed observation has exactly 1, 15 or 30 future classes, independent of the table. Depth two always suffices. Requiring a single renaming of individual actors across all actual answer rows recovers the product symmetry up to one global sign. [Forgetting actor names](ANONYMOUS.md) loses that conclusion even with cyclic return everywhere.

## What a single evolving reading costs

[Optimal schedules](native/SCHEDULE.md) expose a difference that the partition misses. Reading the initial sign and then one sign after each turn gives these exact worst-case costs.

| Table and sign convention | Fixed turns | Adaptive turns |
|---|---:|---:|
| Interchangeable 00, any assignment of opposite bits over each gap | 6 | 5 |
| Compact 11, X-before-Z dictionary sign | 4 | 4 |

Thus even achieving the information bound with this sign observation rules out full interchangeability. The statement concerns these experiments and their observation budgets. It does not posit a preference for shorter experiments.

## Actual equality on the two histories of F19

[The exact threshold](THRESHOLD.md) separates a stronger question from survival. If the two crossed histories agree under the supplied view on every triple, interchangeability is guaranteed precisely when the sign-sensitive gaps span the four-bit space. Four independent gaps suffice. A [seven-gap observer](native/THRESHOLD.md) can miss every discrepancy in a table where all symmetries fix a particular gap. With one additional turn tried in all ways, sensitivity at any one gap suffices. These are implications about observable equalities, with no extra rule of execution.

## Smallest failure

[The exact minimum](DISTANCE.md) is 608 failed signed crossings out of 27,000 whenever there is any failure. The [sharp example](native/DISTANCE.md) changes just one unordered pair in the interchangeable table. The two affected orders still separate, all future distinctions survive, yet squared turn counts forbid exchanging 01 and 02. All minimizers are of this form after renaming.

## Testing an unknown table

[These 50 crossing comparisons](SUITE.md) decide symmetry with the sign at just one gap. [The list](suite.tsv) works for every minimum order-separating table. Fifty is necessary even for adaptive tests returning one equality bit each. Lean checks the full sufficiency implication for the list.
