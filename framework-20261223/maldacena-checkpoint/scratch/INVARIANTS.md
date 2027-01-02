# What the comparison alone can say, and what it alone can make

Agent-written, Dec 26, 2026, for Billy. This starts from the primitives only: labels, the comparison B, and turns. No physics is used. No repository file was changed.

## Answer

The chain keeps asking one thing: "does it look the same after every turn?" (steps 26a, 46, 47, 48). It never says what *all* such things are. Now it can.

1. **What can be said.** A question about some items looks the same after every turn exactly when it is read from two things: the table of their comparisons, and which of their sums are nothing.
2. **What can be made.** An item made from given items, with nothing chosen, is always a sum of some of them. The table says which.
3. **Acting all at once.** Start from one x and one y. If every other pair acts at once by rewriting, x and y merge in the first round.

**Corrected later on Dec 26.** I first said here that a firing therefore can only add an item, so that decision 2 is forced. That is wrong. If the two rewrite one after the other, nothing merges and no comparison shows which went first. So decision 2 is a real choice from that start. See `related/Grounding.md`, Run B.

All three are proved in Lean. Points 1 and 2 hold for any number of items and any finite number of pairs.

**Labels:** **[Lean]** kernel-checked. **[computed]** exhaustive Python. **[mine]** my reading.

The general fact behind point 1 is old (Witt's theorem). I did not find it stated for turns in the chain or in a text search of the collection.

## 1. What can be said

Take two lists of n items. These are the same statement:
- some shared list of turns carries the first list to the second;
- the two lists have the same comparisons, and the same sums vanish.

[Lean: `complete_invariants`]

**At most 2n turns are needed** [Lean: `carry`], and that bound is reached: 2, 4 and 6 turns for 1, 2 and 3 items on three pairs. [computed]

So the table is the record, and step 10's test applies. A question is unchanged by turns exactly when the table recovers it. [Lean: `question_reads_table`]

*Check:* every list of items for 11 sizes, up to three items on three pairs (262,144 lists). "Same table" and "same after turns" never differed. [computed]

## 2. What can be made

A rule makes an item from n items. It chooses nothing if turning first or turning afterwards gives the same result. Then:
- the result is a sum of the given items [Lean: `made_is_a_sum`];
- lists with the same table use the same sum [Lean: `coefficients_from_table`].

**Two items.** If neither comes first, two items that are other can only leave nothing, or x + y. [Lean: `pair_leaves_its_sum`]

**No actor from silence.** If every given item is silent to a target, everything made from them is silent to it too. [Lean: `no_actor_from_silence`] So an actor must come from something already other to the target.

## Steps this gathers

| Step | What it says | How it follows |
|---|---|---|
| 22 | two turns carry any nonzero profile to any other | point 1, one item |
| 46, 48 | the comparison cannot choose an actor | point 2, target given alone |
| 47 | a record a leaves the pair {a, a + x} | the only sums of a and x that are other to x |
| 51 | a pair law is a constant, or B, or both | two different nonzero items have one table entry |
| 53, 56 | a step adds x + y, and never a new direction | point 2, two items |

The main claim of each row is now derived from points 1 and 2. [Lean: `case_22`, `case_46`, `case_47`, `case_51`, `pair_leaves_its_sum`] The steps say a little more in places (step 46 also covers weights, step 48 also covers marks), and I did not redo those parts.

These steps were already proved. What is new is that they are one fact seen five times.

## 3. Acting all at once

The chain leaves this open (under "How this fits steps 46–48"): firing every positive pair "still needs an order, or a reading in which they act together". The second reading can now be tested.

Let every item other to u add itself to u at the same moment.

- **In general:** this keeps all comparisons exactly when a second pass would add nothing. [Lean: `together_keeps_iff`] Items that are silent to each other always pass. [Lean: `silent_together`]
- **On one pair:** only odd or even counts matter. It merges nothing exactly when at most one of the three meanings has an odd count. Then it is nothing, or a single turn. [Lean: `safe_iff`, `safe_is_a_turn`]
- **In the process of step 58:** the counts start at (1, 1, 0), and the process never changes which counts are odd. [Lean: `odd_stays`] So acting at once would merge x and y at whatever round it is tried. [Lean: `always_merges`]

**What follows.** Only that rewriting *at the same moment* is excluded. Rewriting one after the other is not. See the correction at the top.

This depends on the start. If at most one meaning starts with an odd count, acting at once is safe, for ever.

## Where the sign comes in

Points 1 to 3 use labels only, so they hold with the order sign off. With the sign on, there is one exact identity behind `CROSSING.md`. The exchange readings of two crossing cuts fail to be silent by **twice the sum over all pairs that are other**. [Lean: `crossing_is_the_other_pairs`; the usual scale factor is left out]

So crossing areas disagree because there are other pairs, and for no further reason. That puts the result on step 1, without gravity.

## Limits

- Labels are over GF(2), with finitely many pairs, and nothing nonzero is silent to everything.
- "Nothing chosen" means unchanged by shared turns. A rule that also reads names, order or history is outside this.

## Correction to the earlier reports

I had listed "no energy law" and "no dynamics" as gaps. They are not gaps in Obelisk. They are places where it differs from gravity. I changed those lines. "Moving loops" also only meant turns that take one loop state to another.

## Files

- `Invariants.lean` (Mathlib, about 40 seconds). Standard axioms.
- `Together.lean` (Lean 4.15.0 core, a few seconds). `propext` and `Quot.sound` at most.
- Neither uses `sorry`.

## In the chain

Points 1 and 2 are steps **75** and **77** (drafted as 61 and 62; the chain had passed those numbers).
