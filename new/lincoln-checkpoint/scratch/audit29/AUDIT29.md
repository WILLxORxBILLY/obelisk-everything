# Audit 29 of FIRST.md (new version) and Least.lean

Dec 30, 2026 (UTC). Agent-written. All rebuilt from the sources: no `sorry`, axioms at most propext, Classical.choice, Quot.sound.

## Verdict
- **The theorem holds.** In every loop-free world that obeys the rules and "all of it", any two others start a true copy of the world of one x and one y. No world with a past that never stops goes into that one.
- **"The algorithm picks a beginning" does not follow.** It holds in the order "holds a copy of", and only there. The six steps, D4 and F15 do not name that order, and by their own words they leave the question open.
- **There is a better argument for a start, without that order** (points 2, 6): a start and one rule give a whole world. No finite number of things of an endless world do. Which endless world it is would have to be supplied as well, and there are more of them than any list holds. This argument does use "finite" (F17).

## The points

**(1) Is `World` right?** Yes.
- Leaving out decision 2 makes the theorem stronger, not weaker. With it there is only one way to carry the copy from a given a and b.
- One gap: nowhere is it said that the world of one x and one y is itself a `World` without loops. "Least of all" needs that. It is true: `xy_is_one`.
- Line 6, "inside every other world", needs "in which two are other". A silent world does not hold it.

**(2) Is it the right order for "least"?** The claim is relative to the order.
- *What the order measures.* What a world contains, not what was supplied. In step 180 the two go together, because there every world is made of its start. For a world with no start they come apart.
- *By number of given things the endless world wins:* 0 against 2, and one given thing is enough too (`Audit28.one_given`). FIRST.md uses this very count in line 29 to choose among equals ("The least has the fewest given things"). So two orders are used, first copies, then the count. The other way round gives the other answer.
- *The six steps* (FRAMEWORK.md 641). Step 5 is "Derive the least additional distinction that separates them", and it comes after "Determine whether they disagree on something required". FIRST.md step 4 says that the rules ask for neither. Then step 5 has nothing to do. If it had, the least distinction would be one bit, "start or no start", and that costs the same for both answers.
- *D4, line 29:* "Find the coarsest sufficient representation". *F15, line 13:* "the coarsest sufficient record". Both are about records. If only finite questions are required, they put the two worlds together (point 7). They do not choose.
- FRAMEWORK.md 265 already lists as open "Which minimality the method means". "Holds a copy of" is a third meaning.
- *Does the endless world supply less?* Fewer given things, yes. Less supplied, no. If finitely many things of a loop-free world make all of it, every past in it stops (`few_make_all`). So beside "all of it" one must supply the endless row itself. F17 speaks of "a finite family S" (line 2). A fair reader may answer that a finite rule can describe some endless rows ("always the later one first"). That is right, but it is a second rule.

**(3) Is it a copy, when "given" is not kept?** By step 180's own definition, yes: it keeps "making and otherness", and step 180 itself sends x and y to made things. But step 180 also says that a world shows its start (`start_seen`), and this copy loses that. If given must go to given, the world of one x and one y is in no world where nothing is given (`if_given_stays_given`). Then neither is below the other, and "least of all" is gone. Among worlds with a start it stays (`First.they_start_it_all`).

**(4) `no_way_back`.** Right as it is. It denies even a poor copy, so asking little makes it stronger. It holds for every world made from any start, not only this one.

**(5) Loops.** The ban is earned, and not only from "before": F13, line 21, says "the same DAG admits several orders", and a DAG has no loops. (It may be endless.) But the example in line 30 is wrong. Three things in a loop leave out [C, B], so "all of it" fails, and the world of one x and one y does not go in, not even folded (`three_leave_out`). It does go in folded where the loop is closed under "all of it" [on paper]. The second half of `least_of_all` needs no ban.

**(6) Many endless worlds? Yes, proved.**
- Take one thing for each whole number, each made of the two before it. An endless string f of yes and no says in which order. Add all that is made of these. Each f gives a world with every rule obeyed and nothing given (`row_is_a_world`).
- Two of them have a world with nothing given in common only if their strings are the same from somewhere back, up to a shift (`tails_agree`). So no list holds them all (`no_list`).
- None is least: no world with nothing given is in all of them (`none_is_least`). Even the two most even ones, "always yes" and "always no", are two (`mirror`).
- So among starts there is a least one, and among endless worlds there is none. An endless world would have to be picked.
- *Limits.* This rests on [u, v] and [v, u] being two things (step 96). If they are one, let f say "two back" or "five back" for the second maker [on paper]. And D7's "no unspecified choice" (line 38) is about the law of what happens, not about what is supplied. The line that fits is 17: it would need "an additional model assumption".

**(7) Can anything finite tell? No.**
- Every finite part of these endless worlds lies in a true copy, inside them, of the world of one x and one y (`nothing_finite_tells`). They are that one world, inside itself again and again, without end.
- For any loop-free world: a finite part, taken alone, obeys the rules of making and has a beginning (`cut_stops`).
- It is one-sided. If a thing shows that it was given, that tells of a start. That nothing was given never shows in a finite part.

## Exact new wording
- **Line 6:** "**A world in which nothing is given can obey every rule, and nothing finite tells it from a world with a start. So the rules do not decide. But every world without loops in which two are other holds a copy of the world of one x and one y, and no world with an endless past lies in that one. In the order "holds a copy of" (step 180) it is the least. By the number of given things it is not: an endless world has none.**"
- **Heading, line 12:** "**By the order "holds a copy of" (without the word "finite").**"
- **Step 4:** "*Required?* The rules ask for neither, and no finite part tells [`nothing_finite_tells`, `cut_stops`]. So the six steps stop here."
- **Step 5:** begin "*If one takes the least all the same,* the order must be named. By "holds a copy of" ...", and add: "A copy keeps making and otherness, not "given"."
- **New, after step 6:** "*What speaks for a start without that order.* One difference and one rule give a whole world. No finite number of things of an endless world make all of it [`few_make_all`]. Which endless world it is would have to be supplied: no list holds them all, and none is in all the others [`no_list`, `none_is_least`]. This uses "finite", as F17 does."
- **Line 29:** "... Among these equals, the fewest given things is two."
- **Line 30:** "Three things in a loop, each made of the two others, obey the rules of comparison but not "all of it". Loops are out because a maker comes before what it makes; F13 says "DAG"."

## Not settled
Whether every world with loops that has "all of it" also holds a true copy of the world of one x and one y, for some two of its things.

## Proved here (`Audit29.lean`, core only, no `sorry`)
`xy_is_one`, `if_given_stays_given`, `few_make_all`, `row_is_a_world`, `tails_agree`, `no_list`, `none_is_least`, `mirror`, `all_from_two`, `nothing_finite_tells`, `cut_stops`, `three_leave_out`.
