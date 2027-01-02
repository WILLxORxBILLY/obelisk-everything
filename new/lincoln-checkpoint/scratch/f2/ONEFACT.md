# Do F2's first two lines have to be assumed?

Date: Dec 31, 2026 (UTC). After audit 34 (`audit34/AUDIT34.md`). Nothing in the repository was changed.
**Why this was open.** F2 lists three conditions and says: "These are the assumptions of the comparison model". Line 1: nothing is other to itself. Line 2: "Otherness is reciprocal". Line 3: at least one distinction exists. Round 33 leaned on line 2 and could give no reason for it.

## Answer
**Line 2 need not be assumed for all things. There are just two kinds of world. If some two things are other to each other, otherness is the same both ways everywhere, and what is made is other to w just when exactly one of its two makers is. If some difference goes one way only, the world is stone, paper, scissors, with copies.** [`Audit34.two_way_world`, `one_way_world`]
Line 1 stays. (Which answer is called "silent" is only a name.)

## What is asked
Things, and an answer yes or no for "a to b". Not asked: that "b to a" is the same. Asked:
1. Nothing is other to itself (F2, line 1).
2. If u is other to v, they make a thing c; one way is enough. One table says what c is to w, and what w is to c.
3. No maker is preferred.
4. What some two of them make is not nothing, as the two see it.
These are the demands of step 188 but for "what a is to b, b is to a".

## By the algorithm
1. *Admissible.* A difference may be two-way (u other to v, v other to u) or one-way.
2. *Kept.* Who is what to whom.
3. *Collision.* A two-way difference is met by the table only if one maker that is other to w is enough (t(0,1) = 1). A one-way difference is met only if two makers that are silent to w make something other to w (t(0,0) = 1) [the step with the 16 tables: `onefact.obl`]. Both at once lead to a thing that is other to itself [`clash`, no axioms].
4. *Forced: two kinds of world, and no third.* All two-way, and the rule is the sum: F2 and F4. Or all one-way, and each thing is one of three kinds, each other to the next only; what two make is the third.
5. *What tells them apart is one fact:* are some two things other to each other? The logic does not pick. Step 188 found the two worlds on one x and one y, and calls it a choice. It is one choice for the whole world, made by any one pair.

Second road, for the first form of the demands (`OneFact.lean`): `mixed.cpp`, all worlds of 3, 4 and 5 kinds, all 16 tables: none mixed.

## What is saved
Line 2 "for all pairs" becomes "for one pair", and lines 2 and 3 become one fact: **two things are other to each other.** That is what is saved, and it is all. So line 2 is not gone: what is saved is "for all". Supplied beside line 1, which step 184 did not need: one way is enough to make something, and one and the same table holds on both sides. The second is not forced by "no maker preferred": with a table of its own for each side, neither preferring a maker, the two kinds mix (`sides.cpp`: 3, 58 and 1,520 mixed worlds of 3, 4 and 5 kinds; with one table for both sides none). In words: the rule does not care which way one asks.

## Each premise removed
- *The table on one side only.* Then one-way and two-way mix [`Audit34.one_side_is_not_enough`], unless each made thing can be told from each maker by what it is to them [`OneFact.never_mixed`]. And there is a one-way world of seven, each other to three [`seven`]: the tournament of Paley, whose arrows are the signs with which seven octonion units multiply.
- *Only two-way others make something.* Then they mix [`two_way_only_mixes`, `two_way_only_both_sides`].
- *Out of silence nothing* (two makers silent to w make something silent to w) can stand in place of the fact: it rules the one-way worlds out [`OneFact.out_of_silence_nothing`].

## Beside the chain
- Step 188 had stone, paper, scissors first. New: the two kinds never mix, and there is no third.
- Step 184 says that without "the same both ways" the rule "unless both are" is left beside the sum. It is out as soon as a thing is there that neither of two others is other to [`Audit34.unless_both_out`].

## Limits
- The logic does not pick the two-way world. A fact does, or an extra demand.
- `.obl` can not state a one-way comparison: its `compare` must be the same both ways.
- The objects are known (the cyclic tournament of three, Paley's of seven). Whether "never mixed" is in print: two searches (Dec 31) for a theorem on relations with a table and a third point found tournaments and games like stone, paper, scissors, and not this statement. That is not proof that it is new.

## What I had wrong in the first version
- "New" was read by what c is to its makers only, and I had not said so. If what they are to c counts too, three things mix the two kinds [`told_either_way_mixes`]. The table on both sides repairs it.
- "Each thing gives itself the same answer" saves nothing against line 1. It is line 1 under a name.
