# Must anything be given, or could everything have been made?

Date: Dec 30, 2026 (UTC). After audits 28 and 29. `Begins.lean` and `begins.obl` were written after audit 29 and have not been audited. Earlier versions: `FIRST.before-audit28.md`, `FIRST.before-audit29.md`. Nothing in the repository was changed.

## Answer
**Every record in which anything was made begins with a difference that it does not explain: two things, other to each other, whose making is not in it. One is not enough.** [Lean: `Begins.every_record_begins`, `one_is_not_enough`]
**Whether those two were given, or were made before, nothing in the record tells.** [`.obl`: `begins.obl`]
It rests on the rules of comparison, on "only two others make something", on "nothing went into its own making", and on F20: a trace is a finite sequence. It does not assume that the world had a beginning.

## By the algorithm
1. *Admissible.* Any world that obeys the rules, with a beginning or without. Without: there is one in which nothing is given and every rule holds, "all of it" too [`Begins.no_beginning`, by the auditor].
2. *Kept.* A record: finitely many things, who is other to whom, and what was made of what among them (F15, F20, decision 2).
3. *Collision.* Two worlds with the same record. In one its first two things were given, in the other they were made before.
4. *Required?* No. No rule reads how a thing was made (decision 4), and what is made of the two is the same world either way [`Least.copies`; step 180].
5. *Least added distinction.* None. So "given" is said of a record: **given means not made in it.**
6. *Repeat.* Take a longer record, further back. It begins with two others again.

By the letter of the register the matter is shorter: a thing is a finite construction (D3 line 11, F11 line 3). Then going back stops, and two given things are other to each other [`First.so_two_are_given`].

## What is supplied in the bare frame
A fact and a rule; neither holds the other [`Audit28.rule_without_fact`, `fact_without_rule`].
- **The fact:** something is other to something (F2's third line; the start, in its least form).
- **The rule:** all that can be compared gets compared ("Yes, all of it").
Decision 1 follows from the two. What more is in a start (which net, copies, silent items) is supplied besides.

## If one wants to say more than the record says
- *In the order "holds a copy of" (step 180) the world of one x and one y is the least.* Every world without loops in which two are other holds a true copy of it, and no world with an endless past lies in it [`Least.least_of_all`, `Audit29.xy_is_one`]. A copy keeps making and otherness, not "given". By the number of given things it is not the least: an endless world has none. So this does not decide the question. It holds in that order only.
- *What an endless past costs.* If finitely many things of a loop-free world make all of it, every past in it stops [`Audit29.few_make_all`]. There are more endless worlds than any list holds, and none is in all the others [`no_list`, `none_is_least`]. They differ in nothing finite [`nothing_finite_tells`]. So whoever says "no beginning" has to supply which one, and no record will ever show it.

## Limits
- One difference is one pair. A second pair can not come from inside (step 180).
- Loops are out because a maker comes before what it makes; F13 line 21 says "DAG".
- This is about the register's things. It says nothing about whether the universe had a first moment.
- Not settled: whether every world with loops that has "all of it" holds a true copy of the world of one x and one y.

## What I had wrong
- *First version:* "no making brings about the first difference; silence obeys every rule on any past" (I had left out that only others make something); "in a world with no beginning the difference is put in from outside" (the making itself tells it: `Audit28.ladder_tells`); "the start and decision 1 are one supply" (a fact and a rule); a line on copies; F13 for "finite".
- *Second version:* "the algorithm picks a beginning, for it is the least of all worlds". That holds in one order only, and step 4 had already said that nothing requires the answer, so step 5 had nothing to do. The example of a loop was wrong too.
