# The bare frame with a supplied tie-break (Dec 28, corrected Dec 28)

Agent-written, 2026-12-28 (UTC). Corrected the same day after audits M1, M2 and M5. Billy: "yeah go ahead and figure it out mathematically and forcibly using obelisk algorithm and grounded in .obl and primitives etc". Billy, Dec 28: "force everything with math and logic there are no adopted laws". So nothing here is adopted, and each ingredient is named. Check: `../tools/obl_tiebreak_check.py` (argument 80; log beside it).

This file follows single runs. Its results hold given three supplied things: a tie-break, an obligation to act, and new items that may act later (enlistment) or repeats. None of them is forced (`NO-ADOPTED-LAW.md`, section 3). (corrected Dec 28, audit M1-23, M2-19)

## What is supplied, and what is read

- **Register, D7** (l.39), under "Determinism requirements for A1/A2 (to be imposed when they are admitted)" (l.36): "Selection must be a total function of the agent's record with a fixed, specified tie-break." D7 constrains a selection once one is admitted. It supplies no selection and no priority. (corrected Dec 28, audit M1-20, M2-08)
- **.obl, core invariant 5** ("Canonical First-Index Selection (Eliminating `Classical.choice`)", `fundamental-9d56c052/DICTIONARY.md`, l.20-25): every finite domain `case([x_0, ..., x_{N-1}])` "carries a fixed linear index order `0 .. N-1`". Then "Every collision refutation selects the **lexicographically least twin pair** $(i_0, j_0)$", and the same order fixes forcing splits, `Covers` decoders, `compile` quotients and `derive`. Each of these fixes which witness is reported. None is the choice of which act is enacted.
- **So ".obl supplies D7's tie-break" is a reading.** Reading .obl's case order as the tie-break for acts is a reading, not something .obl supplies. The collection says the opposite: "This is why ID order is never a hidden universal tie-break." (`obl-settlement-20261220/Settlement.md`, l.111). (corrected Dec 28, audit M1-19, M2-08, M5-07)
- **The new item's index.** Each new item takes the next index. F13 says "The trace uses textual (program) order" for a derivation, and a .obl case domain has a fixed, finite order `0 .. N-1`. Adding new items at the next index of a growing domain is a convention added here. Result 2 depends on it. (corrected Dec 28, audit M1-21)
- **The other ingredients:** the act form `produce` on a positive pair; reading I, extended to new meanings, so each act leaves a new item with the summed profile; enlistment, so that item may act later; and an obligation to act: while some act is admitted, one is performed. (corrected Dec 28, audit M1-22, M1-23, M2-19: this listed "Billy, decision 1", "Decision 2 (reading I)" and "Decision 4" as grounds of the results)
- **Not used:** premise P2 ("no priority") and the rounds. A tie-break is a priority, so P2 cannot hold here.

## The fibre: what is left open

- **The execution law A1.** The register leaves it to a formulation (F12: "**home of A1 (execution law) and A2 (selection)**"; F20: "Still open: **which** actions may extend h"). Two readings:
  - REPEAT: a performed pair may be performed again, as F20's free monoid permits syntactically.
  - ONCE: each pair is performed once.
- **The case order** of the starting items: every labelled starting table with an edge, 2 to 5 items, 1,094 cases. So the fibre mixes different tables with different case orders.
- **The pair order.** Four fixed, specified orders were run: lexicographic (the order .obl states for twin pairs), colexicographic (pairs among older items first), least index sum (i + j, then i), and newest pairs first (largest j, then least i). (corrected Dec 28, audit M2-17, M5-05: two orders before)

## What `force` returns over the whole fibre (80 steps each)

| A1 | Pair order | No last step within 80 steps | Every meaning of the positive closure by step 80 | More than one new meaning by step 80 |
|---|---|---|---|---|
| REPEAT | lexicographic | ForcedTrue | Free | ForcedFalse |
| REPEAT | colexicographic | ForcedTrue | Free | ForcedFalse |
| REPEAT | least index sum | ForcedTrue | Free | ForcedFalse |
| REPEAT | newest first | ForcedTrue | Free | Free (204 starts) |
| ONCE | lexicographic | ForcedTrue | Free | Free |
| ONCE | colexicographic | ForcedTrue | ForcedTrue | Free |
| ONCE | least index sum | ForcedTrue | Free by step 80; all 1,094 starts by step 112 | Free |
| ONCE | newest first | ForcedTrue | Free | Free |

- A step happens in every run by construction: every start has a positive pair, and the run must act. So that column is dropped. "No last step" is checked only as "still running at step 80"; result 1 is the proof. (corrected Dec 28, audit M5-05)
- The fibre mixes tables and case orders, so Free often means "depends on the table". For ONCE with the lexicographic order, whether the closure is reached depends on the case order for only 1 of the 47 unlabelled tables; 20 always reach it and 26 never do. (corrected Dec 28, audit M1-27)
- Under ONCE with the colexicographic order, "more than one new meaning" is Free only because 208 starts have at most one new meaning in their closure (76 have none). With the lexicographic order it is also Free because one item leads every step (result 2): in 334 more starts the closure has two or more new meanings, but the run makes at most one. (corrected Dec 28, audit M1-27, M2-26: this said it is Free "only because some starts ... have only one new meaning to reach")
- With REPEAT and the lexicographic, colexicographic or least-index-sum order, the first act stays the least admitted pair, so one act repeats for ever and at most one new meaning appears. With newest pairs first, REPEAT makes more than one new meaning in 204 starts. So growth does not need ONCE. (corrected Dec 28, audit M2-17, M5-05)

## Three results, given a supplied tie-break, an obligation to act, and enlistment or repetition

**1. No last step, in the sense "never stops".** (corrected Dec 28, audit M1-23, M1-25: this said "from the register, .obl and decisions 1 and 2, without P2")
- Under ONCE with enlistment, a performance of a pair (i, j) leaves t = i + j, and B(i, t) = B(i, i) + B(i, j) = 0 + 1 = 1. So the pair (i, t) is new and admitted.
- Under REPEAT, the act just performed stays admitted.
- Either way an admitted act always exists ("never stuck"). The supplied tie-break then selects one, and the obligation makes it happen. So the run never stops.
- Without the obligation, nothing makes an act happen: "Static comparison admits a model with a supplied menu and no occurrence." (Settlement, l.113). Without enlistment, every ONCE run stops after its starting positive pairs (`NO-ADOPTED-LAW.md`, section 4b). (corrected Dec 28, audit M2-11)
- The worry that symmetry defeats choice without a priority stays. D7 asks an admitted selection for a fixed tie-break; it does not supply one. A formulation that admits a selection must supply the priority. (corrected Dec 28, audit M1-20: this said "is answered by D7 itself: the tie-break is that priority, and .obl names it")

**2. A tie-break is a priority: the lexicographic order lets one item lead.** Under ONCE with the lexicographic order, every step is led by the same item a0, the lowest-indexed item with a positive partner. Checked in all 1,094 starts, and proved: items below a0 have no positive partner at the start, so their profile is zero and they never compare positively. a0 leads the first step. Once a0 acts with some j, it is positive with the new item a0 + j (result 1), so a pair led by a0 is always admitted, and the lexicographic order always takes it first. So every starting positive pair that does not contain a0 is never performed, at any length. 1,052 of the 1,094 starts have such a pair, and these are exactly the starts where a starting pair goes unperformed. (corrected Dec 28, audit M2-27: this said that "positive pairs present from the start are never performed"; those that contain a0 are performed) This shows what a fixed tie-break does once a selection is supplied: it decides who acts. It depends on the next-index convention.

**3. The session's round process equals one run, as multisets of items per round.** In each round, the round process performs every positive pair among the items present at the round's start that has not been performed; each new item acts from the next round on. It has no order inside a round. After each round it has the same items, as a multiset, as the ONCE run with the colexicographic order ("older pairs first") cut at the same count. This holds for any order inside a round. Item by item the two agree only when each round takes its acts in the same colexicographic order. The check: 728 starts tested over three rounds, and 366 of the 1,094 starts skipped because they pass 400 items. Same multisets in 728 of 728 for three orders inside a round; item by item in 728 of 728 with the colexicographic order, and 0 of 728 with the lexicographic or the reverse order. (corrected Dec 28, audit M1-28, M2-18, M5-06: this said "item by item" without the condition on the order inside a round)

Proof, by induction on rounds. Every positive pair among items present at the start of a round is performed by its end. So round r + 1 performs exactly the positive pairs that include an item made in round r. The colexicographic run takes pairs in order of their later item, and each new item gets a later index. So it performs all of round r + 1's pairs before any pair that includes an item made in round r + 1. Cut at the end of round r + 1, it has performed exactly the pairs of rounds 1 to r + 1. With another order inside a round, the items of a round are the same multiset at other indices, so the next round's pairs, and the items they make, are the same multiset.

The rounds stay a session-built process (`../PREMISE-LEDGER.md`, rows S0 and S1). ONCE and the colexicographic order are both supplied. Being one D7-compliant run does not make the rounds the register's. (corrected Dec 28, audit M1-24, M2-09: this said "They are inside it")

**Why any fair order reaches every meaning (short proof).** Call an order fair if every pair that becomes admitted is performed eventually. Take ONCE with enlistment. Each meaning of the positive closure is the sum of two positive meanings made earlier, so by induction a fair run makes an item of every closure meaning. So every fair run reaches the same meanings: the positive closure. In the limit the order changes only when each item appears, but at any finite cut it changes the items and the counts per meaning, and so the shares. Without enlistment the proof fails: fair runs reach only the sums of starting positive pairs. (corrected Dec 28, audit M2-11, M2-30)
- The colexicographic order is fair: only finitely many pairs have a smaller later item. The least-index-sum order is fair for the same reason: only finitely many pairs have a smaller sum. It is not older-pairs-first, and it reaches every meaning of the closure in all 1,094 starts, by step 112 at the latest (22 starts need more than 80 steps). So reaching every meaning does not need an order that does older pairs first. (corrected Dec 28, audit M2-17, M5-05)
- The lexicographic order is not fair (result 2). That is one reason its reach is Free; the other is that the fibre mixes tables.

## What this file shows, and what it does not (corrected Dec 28)

- Nothing here is adopted, and nothing here is the register's selection or .obl's. The rows describe single runs under a supplied law, a supplied order and an obligation to act. With nothing supplied, whether a step happens is Free (`NO-ADOPTED-LAW.md`, section 2).
- "No last step" has two senses. "Never stuck" (some act is always admitted) holds with enlistment or with repeats; it needs no tie-break. "Never stops" (an act at every step) is result 1; it also needs the tie-break and the obligation. (corrected Dec 28, audit M1-25: this said "'No last step' is forced for the machine itself")
- Repeat or once is part of the execution law A1, which the register leaves to a formulation (F12, F20). With no law supplied, the question is Free. Which order, and whether a run is fair, belong to the supplied selection. (corrected Dec 28, audit M1-26: the earlier note withdrew "a choice the register leaves to a formulation", which is the register's own point, together with "Billy's to make", which asked him to choose)

## Withdrawn (versions 90 and 91)

- ".obl supplies the tie-break that D7 asks for": a reading (M1-19, M2-08, M5-07).
- "The earlier worry ... is answered by D7 itself: the tie-break is that priority, and .obl names it" (M1-20).
- "So a new item takes the next index", as a consequence of F13 and F20: a convention (M1-21).
- The results as resting on "Billy, decision 1", "Decision 2 (reading I)" and "Decision 4" (M1-22, M1-23, M2-19).
- The rounds "are inside" the register (M1-24, M2-09).
- "'No last step' is forced for the machine itself" (M1-25).
- "Decisions 1, 2 and 4, named above, are now forced by the register and .obl" (M2-19; `NO-ADOPTED-LAW.md`, "Withdrawn from version 91").
- "'More than one new meaning' is Free under ONCE only because ..." (M1-27, M2-26).
- "item by item" for the rounds, without the order inside a round (M1-28, M2-18, M5-06).
- "positive pairs present from the start are never performed" (M2-27).
- In the check's PASS line: "growth needs A1 = once" and "reaching every meaning needs an order that does older pairs first". With REPEAT and newest pairs first, runs grow in 204 starts; the least-index-sum order reaches every meaning in all 1,094 starts (M2-17, M5-05).

## Limits

Starting tables up to 5 items, 80 steps each; the least-index-sum reach up to 400 steps; the join: three rounds, up to 400 items (366 starts skipped). Results 1 and 2, the round-process equality as multisets, and the fair-order argument are proofs; the rest is checked. Ingredients: the act form `produce`, reading I extended to new meanings, enlistment, an obligation to act, a supplied tie-break, and the next-index convention.
