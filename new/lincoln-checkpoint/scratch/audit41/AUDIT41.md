# Audit 41 of MANY.md, Many.lean, many.obl, many.cpp

Dec 31, 2026 (UTC). Agent-written. Rebuilt: no `sorry`; `many.obl` passes; `many.cpp`, run to six, gives the counts in the text. `Audit41.lean` is new, core only, no `sorry`, axioms at most propext, Quot.sound.

## Verdict
- **The theorems hold. The answer changes.**
- **What any number make at once is always the same thing: some things made by twos, all silent to each other, laid side by side** (`side_by_side`). One of them: it was made by twos anyway. Two or more: it is just what silent ones would make.
- And back: what two silent ones would make, three at once do make (`three_make_the_silent`).
- So "more than two at once" is round 32's question over again. If silence makes nothing, "by twos" is forced. If silent ones may make, it is not, and nothing is lost by saying "two".

## The points

**(1) The test.** It hides nothing for the makers' own world: what the makers answer alike, all that can be made of them answers alike (`in_their_world`). So "new to someone in the world of the makers" gives the same. Someone outside can notice: x, y, z each other to the two others, and w other to all three. What the three make at once is nothing to them, and other to w (`three_for_others`). But it is x laid beside [y, z], and those are silent. So that is again what silent ones make.

**(2) `three_rule`.** Right, and "some two are other" is needed: with three makers all silent to each other "nothing" meets the demand as well (`some_two_needed`).
One thing is in the demand and not said: when u is silent, c is to w what v and t are *together*, by odd and even, also if v and t are silent to each other. Say "as if the silent maker were not there".

**(3) Four or more.** It can be proved, for any number, and the makers need not hang together. It is enough that some two of them are other (`any_number_rule`, no axioms). *Why:* let w be other to u and v, and u other to v. Take what w and u make. v is silent to it. So c's answer to it is known, and with it c's answer to w. So odd and even need not be put in at all.

**(4) Is every new case shut out by silence?** Yes, all of them, for any number (`at_once_or_silent`). *Why:* take the makers one by one. Lay each beside what is there. If it is other to some of the parts, join it with them one after the other. Each join is of two others. What is left is silent to the rest.
Two things to keep apart:
- The text shows it for [x, y] and [z, t]. In general it can take more than two parts. New things *with* charge, from five at once on, are never the sum of two made things. They need three silent parts at least.
- Round 32's ground does not do it by itself. To [x, y] and [z, t] the thing is nothing. To x, y, z and t it is new. So "new to its own makers" gives two answers for one meaning, by who is called the maker. What shuts it out is "only others make" as a word on what is *there*: silent things, however many, laid together, make nothing.

**(5) Charge.** Right, and in the chain already: step 61, "Firing keeps charge", and "Never made: ... the sum of two silent charged items". But the cause is "others", not "two": two silent ones, together, have no charge either. And charge is not the whole mark: 80 of the 300 new cases of five have it.

**(6) P2.** It does not settle it. The question asked of Billy is about two things, so it takes "two" as given, like D1, D2 and F2.

**(7) "The least, so forced".** Not seen.

## Exact new wording
- **Line 7:** "**"Two" is in the word "compare". But it is also forced, once silence makes nothing. What any number make at once is some things made by twos, all silent to each other, side by side [`side_by_side`]. So more than two at once would give just what silent ones would make, and nothing else** [`three_make_the_silent`]. It is round 32's question again."
- **Row "four":** "sometimes something new to the four. It is always silent things laid together, here [x, y] and [z, t]."
- **Line 15:** "Two others keep the charge (step 61). Two silent ones do not, and so four at once do not. It is "others" that keeps it, not "two"."
- **Line 18:** "For any number this is enough, if some two of the makers are other [`any_number_rule`, no axioms]. Odd and even need not be put in."
- **Step 4:** "*Required?* By "new": two at least. Four is not shut out by "new". It is shut out by "silence makes nothing", said of any number of silent things. This holds for every new case [`at_once_or_silent`]."
- **Step 5:** "So "two" follows from "only others make", if that is said of what is there. If silent ones may make, more at once adds nothing further."
- **Limits, first point, add:** "In the world of the makers alone nobody does [`in_their_world`]."

## New, and not
- *New in the note:* the question; one and three add nothing; four can, to their own makers.
- *Not new:* that others keep charge and silent sums are never made (step 61); that on one pair nothing hangs on it (round 35, `on_one_pair`).
- *New here:* `side_by_side`, `at_once_or_silent`, `three_make_the_silent`, `any_number_rule`.
