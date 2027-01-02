# Audit 34 of ONEFACT.md, OneFact.lean, onefact.obl, models.py, models2.py, mixed.cpp

Dec 31, 2026 (UTC). Agent-written. Rebuilt: no `sorry`; `onefact.obl` passes. `Audit34.lean` is new, core only, no `sorry`, axioms at most propext, Classical.choice, Quot.sound. Step 188 and its `Ways.lean` were read and rebuilt too.

## Verdict
- **The theorems are right as stated. The main worry is right too:** if "told" also counts what u and v are to c, the claim is false. Three things are enough to break it.
- **There is a repair, and it is stronger than the note.** Let the table hold on both sides, as `round` in step 188 has it. Then step 188's own demands do the work ("no maker preferred", "not nothing"), and there are exactly two kinds of world: all two-way with the sum, or stone, paper, scissors with copies.
- So the fact "two things are other to each other" is enough for F2's line 2. It is still a fact, not a result.

## The points

**(1) What "told" means.** `Makes` looks at what c is to u and to v, and the text does not say so.
- *Counterexample* (`told_either_way_mixes`). Things 0, 1, 2. 0 and 2 are other to each other. 1 is other to both, and neither is other to 1. 0 and 2 make 1, 1 and 0 make 2, 1 and 2 make 0. The rule is the sum. Each made thing is told from nothing and from its makers, if one may also ask what they are to it. One-way and two-way stand together.
- *With the table on both sides* (what w is to c is fixed by the same table) the result is back, for the weaker "told" as well (`both_sides`).

**(2) If only two-way others make something,** the claim is false, not empty. The same three things break it (`two_way_only_mixes`), and with the table on both sides four things do (`two_way_only_both_sides`). So "one way is enough to make something" is a demand, and must be listed.

**(3) Demand 1** is F2's line 1 under a name. By `naming`, flip the answers if need be and it is line 1. It saves nothing.

**(4) The table** is half of what step 184 uses. There "the same both ways" gives the other side for free. Here it must be asked, or left out, in words.

**(5) The trade.** Fair in one point, too kind in others.

| Step 184 | Now |
|---|---|
| line 1 | the same, up to a name |
| line 2, for all pairs | for one pair |
| line 3 | that same pair |
| two others make something | one way is enough |
| the table | the table, said for both sides |
| the first made thing is new | one made thing is not nothing, and no maker is preferred |

So one thing is saved: "for all" becomes "for one pair". The row on F4 and D2 is step 184's, not new. As written the note also asks "new" of every made thing, which step 184 does not. The repair needs it for one only.

**(6) Known?**
- The ring is the cyclic tournament of three. What two make, the third point, is the one block of the Steiner triple system on three points, or the quandle of order three.
- *With the table on one side there is another one-way world:* seven things, each other to three, with the rule "both or neither" (`seven`). It is the Paley tournament of order seven on the lines of the Fano plane. Its arrows are the signs with which seven octonion units multiply [checked by computer], as the ring's are those of i, j, k. If any two different things are related one way or the other, 3 and 7 are the only sizes [on paper]. No others turned up among all worlds of up to six kinds [`numbers/oneway.cpp`].
- With the table on both sides the seven are out, and only the ring is left (`one_way_world`).
- The objects are known. I do not know the statement "never mixed" from print; I did not search.

**(7) Beside step 188.**
- *Already there:* stone, paper, scissors, found first in 188 (`round`), and that "what a is to b, b is to a" is a choice between two worlds, for one x and one y. "Only other world on x and y" is a scan there.
- *Do its demands do the work?* With the table on one side, no: the three things above meet them all (`one_side_is_not_enough`). With the table on both sides, yes, and "not nothing" is asked of one made thing only (`two_way_world`, `one_way_world`). "Told from u" and "told from v" are then not needed.
- *New in ONEFACT:* the two never mix, so one two-way pair settles line 2 for all. *New here:* the one-way worlds are the ring with copies and nothing else, for any start. That turns 188's scan into a theorem and its choice into one fact.
- *A line of step 184 needs a correction:* without "what a is to b, b is to a", "unless both are" is said to be left beside the sum. It is out as soon as there is a thing that neither of two others is other to: then the rule and "nothing is other to itself" can not both hold (`unless_both_out`).

**(8) "The least is ..., so it is forced".** I do not see it here. "The start in its least form" is only a name. Line 43 says plainly that a fact picks the world, not the logic. Keep that line.

## Exact new wording
- **Line 7:** "**Line 2 need not be assumed for all things. There are just two kinds of world. If some two things are other to each other, otherness is the same both ways everywhere, and what is made is other to w just when exactly one of its two makers is. If some difference goes one way only, the world is stone, paper, scissors, with copies.** [`two_way_world`, `one_way_world`]"
- **Line 8:** "Line 1 stays. (Which answer is called "silent" is only a name.)"
- **What is asked:** "1. Nothing is other to itself. 2. If u is other to v, they make a thing c; one way is enough. One table says what c is to w, and what w is to c. 3. No maker is preferred. 4. What some two of them make is not nothing, as the two see it." Add: "These are the demands of step 188 but for "what a is to b, b is to a"."
- **Step 6:** "*What tells them apart is one fact:* are some two things other to each other? Step 188 found the two worlds on one x and one y, and calls it a choice. It is one choice for the whole world, made by any one pair."
- **Premises removed, add:** "*The table on one side only.* Then one-way and two-way mix [`one_side_is_not_enough`], unless made things are told from each maker by what they are to it [`never_mixed`]. And there is a one-way world of seven [`seven`]. *Only two-way others make something.* Then they mix [`two_way_only_mixes`]."
- **Line 33:** "So lines 2 and 3 become one fact: two things are other to each other. That is what is saved, and it is all."
- **Line 42:** "Step 188 had stone, paper, scissors first. New: the two kinds never mix, and there is no third."
