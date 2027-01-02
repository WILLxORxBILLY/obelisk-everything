# Why does a comparison have just two answers?

Date: Dec 31, 2026 (UTC). After audit 33 (`audit33/AUDIT33.md`). Nothing in the repository was changed.
**Why this was open.** Step 184 shows that the sum is the one rule for made things. It then says what is still put in: "that a comparison has two answers, F2, and that a made thing is new." F2 writes D : U × U → {0,1} as an assumption.

## Answer
**Never three. If what a is to b is what b is to a (F2, line 2), then each answer is its own opposite, and such answers come in 2, 4, 8, ... That it is two is then the register's word: a query "yields exactly one bit" (D1). More than two are several yes-or-no questions asked at once.**

## By the algorithm
1. *Admissible.* A comparison with answers in any set, one of them "silent". Asked, in every start, of everything that is there:
   - what b is to a is fixed by what a is to b, the same way everywhere (not yet: that it is the same);
   - nothing is other to itself (F2);
   - what [u, v] is to w is fixed by what u is to w and what v is to w, the same way everywhere (step 184's table);
   - a maker that is silent to w changes nothing: [u, v] is to w what the other maker is. In words: an answer means the same at every depth.
2. *Kept.* Who is what to whom.
3. *Collision.* [u, v] can be compared with [w, x] in two ways, by the makers of the one or of the other. Both must give one answer.
4. *Forced: the answers can be added,* in any order, and what b is to a is the opposite of what a is to b [`a_group`]. *And nothing more is forced:* every way of adding with opposites works, in every start [`any_group_works`, no axioms]. So this is the list of all comparisons that meet point 1.
5. *The same both ways* (F2, line 2: an assumption, and not decision 3, which is about the law). Then each answer is its own opposite: d and d make silence [`its_own_opposite`]. A third answer brings a fourth [`no_third_alone`, no axioms]. Three is out [`never_three`], and one start is enough to see it [`Audit33.one_start_is_enough`]. [That the number is a power of two is well known for such groups.]
6. *Nothing here picks two over four.* D1 does. With two the rule is "exactly one of the two" [`two_is_xor`], as in F2, F4 and F8. With more, every yes-or-no reading that goes with the sum is a comparison of F2 [`one_question`]. But something is made if any of them says other, so they are not worlds of this chain side by side.

Second road (`scan.py`): every rule on 2 and 3 answers, tried on every start of two and three items, on all things two steps deep. Two answers: one rule. Three answers, the same both ways: none. Three answers with marked ends: one. Four answers, the same both ways: one, two comparisons at once.

## Each premise removed
- *The same both ways.* Then three answers work: a is 1 to b, and b is 2 to a [`three_if_marked`]. Each two others then have a first and a second.
- *Nothing is other to itself.* Then the answers may be counts, 0, 1, 2, 3, ... [`counting_if_self`].
- *A silent maker changes nothing.* Put in its place "no priority of a maker" (step 96) and "new to its own two makers" (step 184, round 32). Then the kinds of answers are still never three, where two answers are of one kind if they make silence together [`Audit33.four_kinds`], and answers of one kind can not be told apart two makings on [`one_kind`]. With three answers the third is met between start items only. With four it can be met one step further down [`third_one_step_down`]. What is lost is "yes-or-no questions at once" [`turning`]. With priority of a maker three answers do work [`first_maker_leads`].

## Beside physics
Two answers that are their own opposite are the plus and minus sign when two actions change places (step 184's frames; OF.3 in F4). With marked ends one gets three-way signs, as for systems with three levels. So the yes-or-no of a two-level system goes with "the same both ways". [a likeness; known mathematics]

## Limits
- Steps 110 and 128 have the like for readings of how a thing was made. The order sign marks who was first in a making, not an end of a difference, and it is its own opposite too (step 128).
- `.obl` can not ask this: every answer in it is one of two.
- "A silent maker changes nothing" is a demand. For two answers it follows from the others (step 184).
- Known before: that two ways of adding that agree with each other are one, and commute, is B. Eckmann and P. Hilton's argument (1962). [from memory, not looked up]

## What I had wrong in the first version
- "Because neither has priority": that is F2's own line 2, not decision 3.
- "The least is two" as the last step: nothing required tells two from four. The register's D1 says one bit.
- "A third answer is lost at the first step": true for three answers, not for four.
