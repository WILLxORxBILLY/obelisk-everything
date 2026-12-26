# A change is a question, and its answer is an order

Agent-written, Dec 26, 2026. The run after step 72, one level deeper.

*Note on saving, Dec 26:* Billy said to push this result. It is step 74 of `CHAIN.md`, and steps 11, 26f and 72 and the supplied list point to it. The checks are `checks/QuestionAndAnswer.lean`, `checks/AskScan.py`, `checks/obl/17a` and `17b`.

Step 72 left two things supplied: **which fact is let go**, and **whether the act fires once or three times**. I asked whether either is a new thing.

**Neither is.**
1. **The question decides which fact goes, and which act fires.** Nothing else has to be chosen, in a closed world or an open one.
2. **The answer is an order.** It says which came first in the act: the question, or the old fact.
3. **Chance is no priority.** If neither comes first, the two answers have equal weight.
4. **Learning is free until you are full. After that, each new answer costs one old one,** and the old one cannot be read back.
5. **Only a left-over witness can change the question without changing a fact.**

"Closed" and "open" mean that no witness, or one witness, is left when every fact is held (step 70).

**[Lean]** = every size. **[.obl]** = decided by `obelisk-lang`. **[Scan]** = every case or a random sample, for 2 to 5 witnesses. **[Mine]** = my reading.

---

## 1. The question decides

A question is a readable word g. You hold a full set of facts, and you ask g.

- **If the answer is held,** nothing changes. [Scan]
- **If not,** every held fact that is other to g has to go, because it cannot be held together with an answer to g. If two are other to g, their sum is silent to g, and it stays. So **exactly one independent fact goes**, and g alone says which. [Lean: `question_says_which_fact_goes`; .obl: "forced" for all 36 pairs of a full set and an open question, two witnesses]

Call it f. Then f + g is the act of step 72. [Lean: `fact_and_question_make_an_act`] It turns f into g.

So "which act fires", "which fact is let go" and "which of the four ways" are one thing: **which question is asked.**

## 2. The answer is an order

The act is made from the question g and the old fact f. On signed words there are two orders:

| The act | What the old fact becomes |
|---|---|
| g·f | g: the answer is **yes** |
| f·g | −g: the answer is **no** |

[Lean: `two_orders_two_answers`; Scan: every pair tried, with all other facts kept]

The two acts differ only by the sign that order leaves (step 26a). Firing one of them once is the same as firing the other three times. So the last thing that step 72 left open, once or three times, is this order.

**A yes or a no is not something the question finds. It is which way round the question and the old fact met.** [Mine]

## 3. Chance is no priority

Your decision 3 says that in the bare frame nothing has priority. Apply it here: the question does not come before the old fact, nor the other way round. Then both orders have the same weight, and the reading is 0: a fair coin. [Lean: `no_priority_is_a_fair_coin`]

Step 64 found the fair coin from acts that no reading may notice. This is the same coin, and now it has a reason you can point at. **Chance is what is left when there is no order between what you know and what you ask.** [Mine]

## 4. The price of an answer

- **From nothing, the first answers are free.** You can add facts until the set is full. [Scan]
- **After that, each new answer costs exactly one old one.** How much you hold never grows. [Lean and Scan, as in section 1]
- **What you gave up is gone.** Ask the old question again, and both answers are open once more. [Lean: `asking_back_forgets`; Scan]

An act can be undone: fire it three more times. An answer can be undone only if you kept the order. So acting has no arrow, and **asking does: one bit each time.** [Mine]

## 5. Who can change the question

In a closed world, no act leaves every held fact alone. In an open world, exactly one witness can act that way: the one that is left over. [Scan; step 70]

What do its acts do? **They change no fact. They change the question.** Such an act turns g into another question that asks for the same fact to go. [Lean: `leftover_changes_only_the_question`; .obl: 30 acts, "forced"] From any question it can reach all four that let the same fact go. [Scan]

So the witness that can never be known, and that changes nothing that is known, can still do one thing: **it can change what is asked.** [Mine] It cannot change which fact is at stake.

---

## What it changes in the chain

- **The criterion (step 11).** For held facts it is one thing: which question is asked.
- **The answer is the sign that order leaves (step 26a),** for the question and the old fact. *Corrected Dec 26:* this line first called it the same kind of record as step 26f, and leaned on step 69. Step 26f is about which actor fired first, and these two words do not act, so that link is only my reading. Step 69 has since been corrected and does not support it.
- **Your D1.** "There is one kind of expression: a query. A query is something that can cause a computation relative to an argument." Its reading adds that a query "yields exactly one bit". (`sources/spec/D1/text.md`) Here, every change of what is known is caused by a query, and it yields exactly one bit.

## What is known and what is new

The rule for facts is the standard one for measurements on such words (the stabilizer formalism), and the fair coin is standard too.

New here, as far as I found: that the answer is the order of question and old fact; that the fair coin is decision 3; and that the left-over witness can move the question and nothing else.

## Which premises are needed

| Remove | What happens |
|---|---|
| No priority (decision 3) | The coin need not be fair. |
| The sign bit is on (step 26c) | The two orders are the same act, and there is only one answer. |
| A full set of facts is held | The answer can be free, and nothing has to go. |
| One witness is left | The question cannot be changed without changing a fact. |

## Limits

- **Which question is asked stays supplied.** The left-over witness can change it only among four, and I did not find what makes it do so.
- Reading the answer as an order is exact for words. That a real measurement works this way is a reading, not a theorem.
- D1 also says that a query is total, with exact outcomes. Here an outcome that is not held is not fixed before it is asked.
- `obelisk-lang` ran in the same scratch build. These 132 judgments do not use the words that the stand-in supplies.

## Changes I would make

1. A new step 74: sections 1 to 5.
2. Steps 11, 26f and 72, and the supplied list: the criterion is the question, and the answer is an order.
