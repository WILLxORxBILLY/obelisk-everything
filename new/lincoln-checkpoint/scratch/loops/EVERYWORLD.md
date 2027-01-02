# If things may go into their own making, does a world still hold the whole x-and-y world?

Date: Dec 30, 2026 (UTC). After audit 31 (`audit31/AUDIT31.md`). Nothing in the repository was changed. This was the one question left open by audit 29.

## Answer
**Yes, always. The world of one x and one y has a true copy in every world in which two things are other and every two others make a thing. A beginning is not needed for this, nor that nothing goes into its own making.** [Lean: `EveryWorld.a_copy_in_every_world`]
More exactly: let a be other to anything at all. Then a is one of two things whose making gives a true copy.
No world with a past that never stops goes into the world of one x and one y [`no_way_back`]. So, in the order "holds a copy of" (step 180), it is the least of all worlds in which two are other, with no premise on loops [`least_of_all`].

## Why
Not any two others will do. In the world of three in a loop (A made of B and C, B of C and A, C of A and B) take A and B: [B, [A, B]] is A again, so things fall together.
1. *Admissible.* Any world with the rules and "all of it".
2. *Kept.* Who is other to whom; what was made of what.
3. *Collision.* Two written-out makings of a and d that give one thing. It can only come about if a or d is itself made of a and d (`true_copy`).
4. *What a fold needs.* Look at the things that are other to a. When such a thing was made, just one of its two makers is other to a [`.obl`: `wayback.obl`]. So there is one way back among them, and it never meets a. A fold would need a way back that comes to d [`way_to_d`].
5. *What avoids it.* Take c, other to a, and go up: c, [a, c], [a, [a, c]], ... If the way back from c comes round to c after P steps, it misses every P-th of these [`c_misses`]. If it never comes round, it misses them all. Take d far enough up. Then no way back from c, or from a maker of a, comes to d. (This gives one d that works, not the first.)
Second road: `folds.py`. In the world of three in a loop, a = A, c = B: with d = B or d = [A, B] = C things fall together at once; with the next five none do among all makings up to 3 deep.

## What needs "nothing goes into its own making", and what does not
- *The copy does not.*
- *These do:* before and after, and any count of when (step 176) [`Audit31.no_clock`]; part and whole (step 182); that *every* two others start a true copy (step 180) [`not_every_two`]; that a finite supply makes every past stop [`three_make_all`]; and that every finite list of things has some it does not explain. A finite list that holds a difference begins with two others, or has a whole loop in it [`begins_or_loops`]. The list of A, B and C has [`explains_itself`].
- *But that list is no run.* An act takes two things that are there and adds a new one (F20, decision 2). So **every run that adds anything begins with two others that it did not make, in every world** [`a_run_begins`], and no run makes a loop [`no_run_makes_a_loop`].

## Limits
- "Copy" keeps making and otherness, not "given" (audit 29).
- "Least" is in that one order.
- It needs "all of it". Three in a loop and nothing more is a world of comparison without it, and holds no copy (`Audit29.three_leave_out`).
- The example with a loop obeys the rules, "all of it" and "one thing for each two" [`one_for_each_two`]. It does not obey decision 2 in full: there a making need not add a new thing.
