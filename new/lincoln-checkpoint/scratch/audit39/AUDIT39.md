# Audit 39 of QUIET.md, Quiet.lean, quiet.obl, quiet.cpp

Dec 31, 2026 (UTC). Agent-written. Rebuilt: no `sorry`; `quiet.obl` passes; `quiet.cpp` gives the counts in the text. `Audit39.lean` is new, core only, no `sorry`, axioms at most propext, Classical.choice, Quot.sound.

## Verdict
- **The claim holds, and with less.** Of the four clauses in the demand, two do all the work. Those two treat the makers differently, and the sides too. So "both sides alike" and "no favourite" are not put in under another name.
- **What is put in is most of the table.** "A silent maker changes nothing" *is* three of the four places, the same everywhere. "No table was asked" is not right.
- Everything on "both ways" rests on "one way is enough to make something".

## The points

**(1) Is it smaller?** Yes, and it can be cut in half.
- The two that count (`Half`): *if v is silent to w, c is to w what u is to w*; and *if w is silent to u, w is to c what w is to v*. One maker for the one side, the other maker for the other.
- They alone give "if u is other to v, v is other to u", for any number of answers (`half_both_ways`, no axioms). With two answers they then give the other two clauses (`half_gives_all`, no axioms).
- Both are needed. No set that lacks one of them works, not even the other three (`three_not_enough`; all sixteen sets, worlds of two to four things: `numbers/parts.cpp`).
- So "both sides alike" and "no favourite" really come out. As now written, with four clauses, a reader will say that they went in.

**(2) "The premises of step 196 give this demand."** Right, with its start pair, and for any number of answers (`step_196_gives`). Not the other way: round 36's nine things meet the demand and no table fits them (`not_the_other_way`). So it is really weaker. Without the start pair it is not so: stone, paper, scissors.

**(3) One way is enough.** All of `both_ways` rests on it. If only two that are other to each other make something, a one-way difference stands beside two-way ones (`only_two_way_make`). Step 196 asks it too, so it is no new cost. But it belongs in the list.

**(4) The last place.** It is asked of c itself as well, and that alone settles it: "nothing is other to itself" says no there. Leave c out, as `Turn.Uniform` does, and "yes" is possible (`last_place_yes`, the nine). So round 36's question is not answered here. It is closed by the way it is asked. That is how a table asks it, so it is fair, but it has to be said.

**(5) `one_rule`.** Right. "For any four answers" needs a start in which all four are given, for every four: "in every start", as in round 33. That is not said. The credit is right: two ways of combining with one unit and the exchange law are one, and commute (B. Eckmann, P. Hilton, 1962). [from memory]

**(6) D2.** Weak as a source. The identity law speaks of the query that is silent on everything. The demand speaks of one w. That follows from line 5 itself, "p(x) ⊕ q(x)", which is the sum. So D2 has the demand because it has the sum. It also speaks of one side only. Say "D2 agrees", not "D2 says so".

**(7) "Silent".** Here one letter does two jobs: the answer a thing gives itself, and the answer that changes nothing. Step 196 starts from the first and proves the second (`carry`). One can start from the second: call "silent" the answer that changes nothing. Then "nothing is other to itself" says something: that this is the answer each thing gives itself. That is the clearer way here.

**(8) Already in the chain?** The demand: step 188 (`carry`), round 33 (`quiet`), round 36 (`three_places`), as the note says. The effect in part: round 34's `out_of_silence_nothing` gets "all two-way" from the one place "both silent", but with a table and with "told from each". New is that no newness, no fourth place and no start pair is needed.

**(9) "The least, so forced".** Not seen. But "one small demand" stands for four clauses. Say how many.

**(10) The table.**

| Row | |
|---|---|
| some two are other | right; for F2's lines it is not needed at all |
| nothing is other to itself | right |
| new to its makers | right |
| one table for both sides | half right. Three places are put in by the demand. What follows is that both sides agree, for two answers |
| no maker is preferred | right, if the demand is cut to two clauses; for all w only with the last place |
| no names; the last place; a silent maker | right |
| missing | "one way is enough to make something": put in, both |

## Exact new wording
- **Lines 7 to 8:** "**Yes, with two answers. All four are forced by two clauses. Let u be other to v, and let them make c. If v is silent to w, c is to w what u is to w. If w is silent to u, w is to c what w is to v.** In words: a silent maker changes nothing, asked of the one maker from the one side and of the other from the other [`Half`]. The other two clauses follow [`half_gives_all`]. Neither clause can be left out [`three_not_enough`]."
- **Line 13:** "This is three of the four places of a table, the same everywhere. The fourth is not asked, nor newness, nor a start pair that can change places."
- **Line 14:** "**If besides the last place has one answer everywhere, also for c itself, it is no: ...**" Add: "If c itself is left out, as in round 36, "yes" stays possible [`last_place_yes`]."
- **Row "one table for both sides":** "put in | three places put in; that the two sides agree follows".
- **New row:** "one way of being other is enough to make something | put in | put in".
- **Line 36:** "The premises of step 196, with its start pair, give this demand, for any number of answers [`step_196_gives`], and not the other way round [`not_the_other_way`]."
- **Line 39:** "D2 agrees: where p(x) is silent, p(x) ⊕ q(x) is q(x). But D2 is the sum, so this is no separate source."
- **Line 50:** "... for any four answers, that is, in every start, ..."

## New, and not
- *New in the note:* that silence changing nothing forces line 2, newness and agreement of the sides, with no table for the last place.
- *Not new:* the demand itself (188, 33, 36); that a place of silence keeps stone, paper, scissors out (34).
- *New here:* the cut to two clauses, `step_196_gives` for any number of answers, `not_the_other_way`, `only_two_way_make`, `last_place_yes`.
