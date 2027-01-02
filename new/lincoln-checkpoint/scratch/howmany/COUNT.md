# How many things are there in all?

Date: Dec 31, 2026 (UTC). After audit 44 (`audit44/AUDIT44.md`). Nothing in the repository was changed.
**Why this was open.** Billy: "Yes, all of it", "Every run". Something new is always left, so there is no last number. Round 43 found that odd or even never changes. That is the last binary digit. What of the next ones?

## Answer
**As an amount: without end, as many as there are whole numbers. But the remainders settle. Take a finite start. After t levels of making, the remainder of how many things there are, of each kind, divided by 2^(t+1), never changes again.** In binary: the last t + 1 digits stay. [`Audit44.any_start`, for the things of any start, copies too, on any net; `last_digits` for one x and one y]
**It does not say how many.** From three x and three y the settled total is 0, as for nothing at all, while the amount goes 6, 24, 240, 32,640 [`Audit44.three_and_three_things`].
- *What it rests on:* a thing with k makings has 2^k forms: turn round any of its makings, and it is another thing of the same meaning [`Audit44.how_many_forms`, `each_once`]. So what lies deeper comes in whole groups, and changes no small remainder.
- *Decision 2 does this:* [u, v] and [v, u] are two things. If the two were one, then from one x and one y the last digit would go 1, 1, 0 without end [`one_each`].
- *The end remembers the start:* the settled remainders of every kind tell the start exactly [`remembers`]. The total alone does not [`Audit44.total_does_not_tell`].
- From one x and one y the number of kind x solves a = 1 + 4a³, that of kind "both" is 2a² [`solves`].

## By the algorithm
1. *Admissible.* Reading a number that has no end: as an amount, or by its remainders.
2. *Kept.* What no further making changes.
3. *Collision.* As an amount none is kept. By remainders each one is, from some level on.
4. *Required?* No. That a number is read by its remainders is put in. That it is by twos comes from decision 2: only powers of 2 work for every start. By three it goes 1, 1, 2, 0 without end [`Audit44.base_three`]. [Lean for three; for the others on paper, and by program to 32]
5. *Added:* reading from the small end, and a limit without order. Step 71 left such limits out for shares.

## It does not hang on how one counts, as long as groups are kept whole
Two heaps of whole groups, each with all things of fewer than k makings, end in the same k digits [`Audit44.any_way_of_counting`]. One act at a time groups are not whole, and then no digit of the total settles [`Audit44.one_at_a_time`].

## Checks
- The things themselves, listed one by one: 2, 4, 12, 92 at levels 0 to 3 [Lean: `level_is`, `once`; program]. The rule counts the things of any start on any net [`Audit44.rule`]; my auditor also listed them: 5,698 levels, none wrong.
- Three and three: 0 to 200 digits. Bases 2 to 32, starts with 1 to 6 of each: only 2, 4, 8, 16, 32 settle for all [`zero.py`, mine].
- `.obl`: `count.obl`, the last four digits over eight levels.

## Known before
The rule: steps 58, 156. The equation: step 130, with weight 1. Numbers read in this way are the 2-adic whole numbers (K. Hensel) [from memory]. New, as far as we found in the chain: that the remainders settle, that it rests on whole groups, that "all of it" can settle to 0, and that only powers of 2 do it for every start.

## What I had wrong in the first version
- "All of it has a number": remainders settle. It is not how many.
- "It does not hang on how one counts": only with whole groups.
- "Nothing is added": two things are.
- "D1 asks for it": it does not.
- That the start is told: by every kind, not by the total.
