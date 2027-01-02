# One helper for each word

Agent-written, Dec 26, 2026. Billy said to keep going rigorously. Step 80 settled one pair, and left two pairs and more to a proof by hand that leaned on a textbook fact. It also did not say how many helpers are needed, or how special they must be. I attacked both.

**Result:** for n pairs the number is exact: **2ⁿ − 1 helpers, one for each word of a full set.** And one kind of helper is enough, used again and again. It is the first reply that is not a word: **1 of one thing, 2 of the other.**

---

## 1. The question that does it

Take n pairs and a full set of facts about them: n independent words that are silent to each other. With their sums they make 2ⁿ − 1 words. Give each word its own helper, and ask:
- does helper s agree with word s? (one tie for each helper)
- n more joint words, one for each pair, that hold the helpers together.

All these words are silent to each other, so this is one word question. [exact, 1, 2 and 3 pairs: `HelperScan.py`; two pairs: `.obl`, `20_three_helpers.obl`]

A record of n pairs is a list of 2ⁿ numbers. **Choose the helpers' tables well, and this question asks any record you like.** [no entry zero; the others are limits]

**Why.** Two different places in the list get the same answer from exactly half of the words. A place agrees with itself in all of them. So, when the helpers' numbers are multiplied, every other place cancels into one common factor, and what is left at each place is its own number. [every n: `agree_in_half`, `same_counts`; two pairs written out: `three_helpers_two_pairs`, `Helpers.lean`; in whole numbers, 1, 2 and 3 pairs: `HelperScan.py`]

So a table on n pairs that is not quantum is always refused: it gives some record a negative share, and this question asks that record.

## 2. Fewer never do

Each helper's table is a point on a ball, so it has 2 free numbers. A record of n pairs has 2(2ⁿ − 1). With fewer helpers, some record u is out of reach of every word question. Then the table "everything except a little too much of u" passes them all, and is not quantum. [by hand]

For two pairs: such a table passes two helpers, and three refuse it. [`HelperScan.py`]

| Pairs | Helpers needed, exactly |
|---|---|
| 1 | 1 |
| 2 | 3 |
| 3 | 7 |
| n | 2ⁿ − 1 |

This corrects step 80, which says only "enough helpers".

## 3. One kind of helper is enough

**Where it comes from.** Step 9 pools replies (a, b). A reply with counts −1, 0 or 1 is always a word. [`small_replies_are_words`] The reply **(1, 2)** is the first that is not. It gives t = 5, x = 4, z = −3: the 3-4-5 triangle. [`reply_one_two`]

**Without it, nothing new is asked.** If all helpers hold only words, every joint question is just a word question about the witness. [any size, no axioms: `words_only_ask_words`] On one pair those never refuse the bad table 1, 1, 1. [`word_pools_refuse_nothing`]

**With it, everything is.** Proof by hand:
1. Tie k such helpers to one word. They turn the question by k times the 3-4-5 angle. That never comes back to a word, for any k. [`never_returns`, `never_a_word_direction`]
2. So two of the first M turns are within 360/M degrees of each other. Their difference is a turn that small, and its repeats leave no larger gap. So every angle is reached as closely as you like.
3. Turns by mutually silent words combine freely. Some change only the phases of a record. Others mix only two of its entries. [exact, 1, 2 and 3 pairs: `HelperScan.py`] Step by step, these bring any record to a word record, and back.

In the sample, helpers of this one kind refused all 25 bad tables on two pairs that pass two copies.

## 4. What is supplied, at every size

Word questions give Born's rule for n pairs from three premises:
1. Shares are never negative, add up in a menu, and belong to the answer alone.
2. Witnesses can be started separately, and then shares multiply.
3. A witness from the reply (1, 2) can be started as often as needed.

For one pair, a second copy of the witness itself can replace premise 3 (step 80).

So the whole distance between words and Born's rule is one reply that counts something twice.

## 5. I tested my own tests

- I planted 124 errors in my scans. The first round showed a hole. Some scans *print* a number that `CHAIN.md` uses, but do not check it. A wrong number would still have said "ALL PASS".
- **Fix, ready to save:** `run_all.sh` also compares each scan's output with its saved log. About nine in ten planted errors are then caught. I looked at every one that was not, and all are harmless.
- `BornScan.py` (step 78) could print a failure and still count as a pass. Fixed in the version sent here.
- `TwoCopyScan.py` (step 80) gave slightly different sample numbers on each run. Fixed in the version sent here.
- No result changed.

## Limits

- Sections 2 and 3 are proofs by hand. Section 1's counting is in Lean for every size; that the count gives the record is exact for 1, 2 and 3 pairs, and by hand for n. It uses that every number has a root.
- Lean 4.15.0 core, no `sorry`. The `.obl` file passes, and all 8 judgments are refused when flipped.
- The number in section 3 is not fixed: closer needs more helpers.
- That words plus one kind of helper reach everything is known (Bravyi and Kitaev, [quant-ph/0403025](https://arxiv.org/abs/quant-ph/0403025)). I did not find the exact number 2ⁿ − 1 stated this way, but I did not search for it fully.
- That a start can hold the reply (1, 2), and be repeated, is a reading of steps 9 and 58.

## Changes I would make

1. Add this as **step 82**: "One helper for each word."
2. Step 80: replace "enough helpers" with the exact number, and point to step 82.
3. The supplied list: the weights between the forced points become premises 2 and 3 above.
4. Save `Helpers.lean`, `HelperScan.py` and `20_three_helpers.obl`. Save the repaired `BornScan.py` and `TwoCopyScan.py`, and the new lines in `run_all.sh`.
