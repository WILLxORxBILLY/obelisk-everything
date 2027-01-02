# Audit 33 of ANSWERS.md, Answers.lean, scan.py, scan2.py

Dec 31, 2026 (UTC). Agent-written. Rebuilt: no `sorry`. The two scans give what the text says; the last line of `scan.py` (four answers) did not finish in my one-minute limit, and I got the same result another way (`numbers/alg.cpp`). `Audit33.lean` is new, core only, no `sorry`, axioms at most propext, Classical.choice, Quot.sound.

## Verdict
- **"Never three" stands,** and it is stronger than the text says: one start is enough.
- **"So the answers are two" does not follow.** 2, 4, 8 do. Two is what the register says (D1), or the least.
- **"Because neither has priority" is F2's own line 2** in other words. Decision 3 does not give it.
- **scan2's finding is true for three answers and false for four.** What is true for any number is proved below.
- **"A silent maker changes nothing" is not needed for "never three".** Two demands the chain already has do that. It is needed for "several yes-or-no questions at once".

## The points

**(1) `Works`, "in every start".**
- It does not carry "never three". Take one start: x is to y the one kind of other, y to w the other kind, x to w anything. No table on three answers works in it (`one_start_is_enough`). So the demand can be: "in one start where both kinds are met by one thing".
- Something like that is needed. If the two kinds of other are only met in two parts that are silent to each other, then nothing ever joins them, and three answers live side by side. [on paper]
- For the full list ("the answers can be added") every start is used. That is fair: the chain takes any net as a start.

**(2) "A silent maker changes nothing".**
- *Alone, "new" does not replace it.* If the first maker leads, three answers work at every depth, and each made thing can be told from nothing and from each of its makers (`first_maker_leads`).
- *With no priority of a maker as well, it does.* That is in the chain: no comparison tells [x, y] from [y, x] (step 96), and "new to its own two makers" (round 32). Then:
  - each answer is still its own opposite (`each_its_own`);
  - call two answers of one kind if they make silence together. Two kinds of other always bring a third (`four_kinds`). So the *kinds* are never three. In number they are 2, 4, 8, ... [the power of two: on paper];
  - answers of one kind can not be told apart two makings on (`one_kind`).
- *"Between start items only" is false in general.* For three answers it is right, at every depth (two equations decide it: `works_if`, `opened_both_ways`, `silent_to_itself`). With four answers there is a table where, if u is 3 to v, then [u, v] is 2 to u and never 1. So a third answer is met one step down (`third_one_step_down`).
- *What it does that nothing else does:* without it, four answers can work that are no yes-or-no questions at once. Silence turns 1 into 2, 2 into 3, 3 into 1, and no yes-or-no reading goes with the table (`turning`). So `one_question` needs it. Said in words: an answer means the same at every depth.

**(3) "The least is two".** Yes, it is the move of rounds 29 and 32 again. Nothing required tells two from four. Say that the count stops at 2, 4, 8, and that the register asks one question at a time: "yields exactly one bit" (D1, line 7).
Also, four answers are not two worlds of the chain side by side. Something is made if *any* of the questions says other. By one question alone, silent things would then make something, against round 32.

**(4) Priority.**
- F2, line 8, assumes `D(a,b) = D(b,a)`. The note uses that. `no_mark` only says it again for two items.
- Decision 3 is about the law: it "uses no anchor beyond the pair it decides". A law that looks at the two only can well find that a is 1 to b and b is 2 to a. So it does not give "the same both ways".
- *What is new then:* of the parts of F2 one is no longer free. Given "nothing is other to itself", "the same both ways" and the table, `{0,1}` is cut down to 2, 4, 8.

**(5) The order sign.** No clash. The sign is about what was *made*: [a, b] and [b, a] have opposite words (step 26d). What a is *to* b stays the same both ways with the sign on. And the sign is its own opposite too (step 128, `order_is_two`). So a view that reads it reads who was first in a making, and marks no end of a difference.

**(6) `any_group_works`.** Right. "New to its own two makers" comes for free there, for silence and d make d. But line 17, "the list of all comparisons there can be", holds only with "a silent maker changes nothing"; see `turning`.

**(7) In the chain already?** Not this question. Its relatives are there: step 110 ("Two is forced", for readings of how a thing was made), and step 128, which lets the answers be "in any commutative group", finds that the order of the makers "is its own opposite", and that "a third answer ... needs a round that someone supplies". The reason is the same: going over is going back. Cite both. Step 184 has the case of two answers.

## Exact new wording
- **Lines 6 to 7:** "**Never three. If what a is to b is what b is to a (F2, line 2), then each answer is its own opposite, and such answers come in 2, 4, 8, ... That it is two is then the register's word: a query "yields exactly one bit" (D1). More than two are several yes-or-no questions asked at once.**"
- **Line 14, add:** "In words: an answer means the same at every depth."
- **Line 17, end:** "So this is the list of all comparisons that meet point 1."
- **Step 5:** "*The same both ways* (F2, line 2: an assumption, and not decision 3, which is about the law). Then each answer is its own opposite ... Three is out [`never_three`], and one start is enough to see it [`one_start_is_enough`]."
- **Step 6:** "*Nothing here picks two over four.* D1 does. With two the rule is ... With more, every yes-or-no reading that goes with the sum is a comparison of F2. But something is made if any of them says other, so they are not worlds of this chain side by side."
- **Line 26:** "*A silent maker changes nothing.* Put in its place "no priority of a maker" (step 96) and "new to its own two makers" (step 184, round 32). Then the kinds of answers are still never three, where two answers are of one kind if they make silence together [`four_kinds`], and answers of one kind can not be told apart two makings on [`one_kind`]. With three answers the third is met between start items only. With four it can be met one step further down [`third_one_step_down`]. What is lost is "yes-or-no questions at once" [`turning`]. With priority of a maker three answers do work [`first_maker_leads`]."
- **Add to Limits:** "Steps 110 and 128 have the like for readings of how a thing was made."
