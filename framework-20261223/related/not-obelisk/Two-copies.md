# Ask two copies

Agent-written, Dec 26, 2026. Billy said to keep going rigorously. Step 78 rests on three premises. The weakest is "pooled records can be answers". I attacked it with the last step of the algorithm: *repeat after composition*.

*Note on saving, Dec 26:* Billy said to push this. It is step 80 in `CHAIN.md`. Steps 27 and 78 have a short note, and step 72 has its new label.

**Result:** for one pair that premise is not needed. Start the same witness twice, ask only word questions, and the ball is forced.

---

## 1. The collision

Step 67 has a table that passes every word question: X, Y and Z all read +1 for sure. It is not a quantum table.

Now start that witness **twice**, separately. Ask both copies one joint question: *are you other on X, on Y and on Z?*

- "Other on all three" is a real answer of two witnesses (step 66). "The same on all three" is not. That is the sign of step 26c.
- For readings x, y, z out of a whole D, its share is **D² − x² − y² − z²**, out of 4D².
- For the table 1, 1, 1 that is 1 − 3 = **−2**. A share cannot be negative. So the table is refused.

## 2. What it forces

**Exactly the ball.** Two copies pass every word question if and only if x² + y² + z² ≤ D². [every size of whole number: `two_copies_force_the_ball`, `ball_passes_every_translation`, `TwoCopies.lean`; all 2,555 tables with D up to 5: `TwoCopyScan.py`; `.obl`: `19a`, `19b`]

No pooled answers, no real numbers and no cited theorem.

**Pooled answers come back for free.** Hold a helper with a table in the ball, and ask "other on all three" of the helper and a witness. That *is* a pooled answer about the witness, with the share that step 78 gives. [`helper_asks_the_pooled_answer`] So what can be held and what can be asked have the same shape.

## 3. The light cone is a share

D² − x² − y² − z² is the light-cone form of step 27. So, for two copies of one record:

> **The light-cone form is the share of "other on every question".**

On the cone itself that share is zero: two copies are never other on everything. For the pooled counts of step 9 it is AD − B², out of (A + D)². [`the_interval_is_a_share`]

With any number of pairs, the same question has the share (squares of the readable words) − (squares of the words that act). So in a table that can be started twice, the acting words never outweigh the readable ones ("neither" counted as readable). [signs checked for 1, 2 and 3 pairs: `TwoCopyScan.py`; they cancel at every size: `doubled_signs_cancel`]

## 4. Each premise is needed

| Taken away | What then passes |
|---|---|
| The second copy | The table 1, 1, 1 |
| The sign (step 26c) | The table 1, 1, 1. These are the fixed answers of Spekkens' toy theory |
| Separate starts | Two linked witnesses that each read 2, 2, 2 out of 3, with every joint word reading 1. That is outside the ball: 12 > 9 |

[`alone_it_passes`, `without_the_sign_it_passes`, `linked_copies_pass`]

So for one pair, what is supplied is about the **start**: the same witness can be started twice, separately, and then shares multiply. How many witnesses there are was already a fact about the start (steps 56 and 66).

## 5. Where it stops: tables on two pairs

Here I tried to break my own result, and it broke.

- Two copies refuse step 67's two-pair table: −4 of 64.
- But of 111 random tables that are not quantum and pass one copy, 32 also pass two copies. One helper does not catch them. Two helpers miss 2 of the 32, as far as my search found.

**Enough helpers always do.** Proof by hand:
1. A helper with a table on the ball lets a question be turned by *part* of any word, by any angle. The joint question is still a word question. [40 random cases, `TwoCopyScan.py`]
2. Part turns by all words, one after another, reach every record. This is standard: the words span all directions.
3. A table that is not quantum gives some record a negative share. So some chain of helpers refuses it.

In the sample, part turns refused all 32.

So for two pairs and more, the premise is: helpers with any table in the ball can be started, as many as needed, separately.

## 6. One more gap closed

Step 72 says that the least number of acts between two full sets is the number of facts in which they differ. That many are enough: that was proved. That fewer never are was only checked in small cases. Now it is proved for every size. [`one_act_at_most_doubles`, `least_number_of_acts`, `NeverKnownAway.lean`]

## Limits

- The Lean proofs are core only, with no `sorry`. The `.obl` files pass, and all 8 judgments are refused when flipped.
- Section 5 is a proof by hand that leans on a textbook fact, plus samples in floating point.
- One witness has readings x, y, z only in a formulation with a kept i (steps 27 and 62), and both copies must use the same one. In the bare frame a lone word acts and is not read.
- The parts are known. In quantum theory this share is the determinant of the state. Fiorentino and Weigert ([2511.15607](https://arxiv.org/abs/2511.15607)) also get one qubit from a composite system, but they use Gleason's theorem on the larger one. I found no paper that forces the ball from two copies and word questions alone. That was one search, not a full one.
- That "started twice, separately" is what Obelisk allows is a reading.

## Changes I would make

1. Add this as **step 80**: "Two copies force the ball."
2. Step 78: add that for one pair the premise on pooled answers can be replaced by a second copy. Its text stays right for a witness on its own.
3. Step 27: add that the light-cone form is the share of "other on every question" for two copies.
4. Step 72: replace the small-case label with the proof.
5. Save `TwoCopies.lean`, `TwoCopyScan.py`, two `.obl` files and the longer `NeverKnownAway.lean`.
