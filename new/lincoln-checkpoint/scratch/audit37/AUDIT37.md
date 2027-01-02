# Audit 37 of ORDER.md, Order.lean, order.obl, order.py; and of Places.lean, alike.py

Dec 31, 2026 (UTC). Agent-written. Rebuilt: no `sorry`; `order.obl` passes; both programs give what the text says. `Audit37.lean` is new, core only, no `sorry`, axioms at most propext, Classical.choice, Quot.sound.

## Verdict
- **The Lean holds, and the way from the turn to the comparison is real.** For finished worlds, read by meanings, the two starts have the same worlds.
- **"With no comparison" is false.** Asking whether the order matters means asking whether two results are *the same*. That is a comparison. F2's lines 1 and 2 and the two answers come in with it.
- **"Neither can be told to be first" is too strong.** Three things tell: how a thing was made, a world before all is made, and the register itself, which lists the turn as derived.
- The table leaves out four things that turn first has to put in.

## The points

**(1) "By what the words mean".** It is in the definition.
- Put any "sameness" E in place of "=". Line 1 holds because a thing is the same as itself, line 2 because sameness goes both ways (`lines_from_sameness`). With a sameness that goes one way, line 2 fails (`sameness_one_way`).
- *There is a better way to say it.* Say that u is other to w when u *changes* w. Then neither line is in the words. Both follow from the carrying (`changed_not_itself`, `changed_both_ways`), and fail without it (`without_the_carrying`). So line 2 is bought with F19. That is a result.

**(2) Two answers.** Put in by asking *whether*. Ask how much, and there may be five answers, with b to a the opposite of a to b (`by_how_much`, on the file's own `mirror`). Round 33's marked ends come back.

**(3) The table.**

| Row | Verdict |
|---|---|
| two answers | not "follows": put in, by asking yes or no (D1 does the same) |
| lines 1 and 2 | "follows from the carrying", if other is said as "changes"; else put in with "the same" |
| silence makes nothing | follows, but because "what u and v make" is *said* to be "v as u changes it" |
| what is made is new | "does the same as neither" needs no 3 (`new_without_fair`); "other to both" needs 3 |
| the sum | unfair: comparison first also gets it from less (steps 184, 188; round 36). Its last piece, 4, is the last piece of the table |
| some two are other; carry; undone | right |

*Left out, all put in by turn first:* when two things are the same; that what two make is the one as changed by the other (step 83 and F18 on the other side); that R u w is there for every two ("all of it"); that a thing is what it does.

**(4) What is lost.** The things, as decision 2 has them. For things that are how they were made the demands fail (`not_for_things`): a start item is nothing changed, so "undoable" fails, and [u, [v, w]] is not [[u, v], [u, w]]. Copies, the trace and the order sign's record are gone as well. So `back_again` is about meanings, always, and not only "else".

**(5) Part way.** This is the weakest point, as you say. With x and y there and nothing made, the comparison says that they are other. The changes cannot say it: for each k one of the two results is still missing (`before_the_first_making`). One could read "missing" as the answer, but that is one more reading. On one pair the meanings are complete after one step. In a larger start it takes longer.
There is one more thing. "The order matters" asks about every third thing, against "only those two". Among the four mirrors of a square two are not other, and among the nine of a cube the same two are (`numbers/company.py`; 1 and 2 hold there, not 3). With all demands met, the two are enough: it shows on u itself (in the proof of `back_again`).

**(6) `carry`.** Put in. "A thing is what it does" does not give it: seven things, each with its own change, undoable, no maker preferred, twice is no change, and no carrying (`doing_is_not_carrying`). It says something else: that a change is only a change of names (step 44).

**(7) D1.** Marked as your reading, and that is the most it can bear. D1's query "tests an argument" (line 7). It changes nothing.

**(8) Already there?**
- Step 26: "Otherness is anticommutation". That is "other = the order matters", for the words. Cite it first. Step 24 and F19 as you say.
- D6, line 12: Turn, "Derived". Line 29: "The core stays: probes (supplied comparison)". So the register does say which is first.
- Not there: the way back, and the three demands that give the sum.

**(9) Names.** *Rack:* right for 1 and 2. *Quandle* also asks that a thing leaves itself as it is; that is not asked here. The same for *kei*: "twice is no change" *and* a thing leaves itself. [from memory]

**(10) The moves.** "The least, so forced": no. "Not told apart, so the same": yes, in line 13 and step 3, see (4) and (5).

## Places.lean and alike.py
- *Stands:* one answer everywhere comes neither from F19 nor from "no place is preferred" (`not_from_the_crossing`; 45 things).
- *Not right:* that `threes_alike` "is the table in other words". It asks more. Take the changes of two of five letters beside those of two of six, silent to each other. The rule is the sum, so there is one answer. But no change that keeps all comparisons takes a three of the one part to a three of the other [on paper: such a map is one to one here, and the parts have 10 and 15 things]. Say: "it is more than enough".
- *A slip in TURN.md, step 4:* the six changes of two of four letters do not show the answer no. There (1 4) is the same to all as (2 3) = [(1 2), (1 3)], so by `Uniform` the question never comes up. Take five letters, ten things.

## Exact new wording
- **Lines 7 to 11:** "**Yes, for finished worlds and by meanings. Start with things that change each other. Say that u is other to w when u changes w. If what a thing does moves along with it (F19), that is the same as: it matters in which order the two are done** [`changes`]**. Then nothing is other to itself, otherness is the same both ways, no change changes who is other to whom, and what two others make does the same as neither.** That there are two answers is not a result: we ask whether, and not how much [`by_how_much`]. And "the same" is taken for granted."
- **Line 13:** "**And the other way: in every finished world of the sum in which no two things are the same to all, "other" and "the order of their turns matters" are the same** [`back_again`]**. By meanings, then, the two starts have the same worlds.** What does tell them apart: how things were made [`not_for_things`], and a world before all is made [`before_the_first_making`]. The register puts the comparison first (D6, lines 12 and 29)."
- **Steps 3 and 4:** "*Collision.* None among finished worlds read by meanings. *Required?* Decision 2 asks for more: how a thing was made. That only comparison first keeps, as things stand."
- **Table:** as in (3), with four rows added: "when two things are the same: read off the comparison / put in", "what two make: F18 with step 83 / put in: the one as changed by the other", "every two others make: put in ("all of it") / put in", "a thing is what it does: not asked / put in".
- **Line 51:** add "A quandle and a kei also ask that a thing leaves itself as it is."
- **Line 54:** "It does not say that the turn could be first in the chain. It says that meanings in a finished world do not show it."

## New, and not
- *New in the note:* `back_again`; the sum from F19 with 3 and 4; `on_one_pair` in this form.
- *Not new:* other as "the order matters" (step 26), F18, F19, racks.
- *New here:* the lines of F2 from the carrying alone, `lines_from_sameness`, `by_how_much`, `new_without_fair`, `not_for_things`, `doing_is_not_carrying`, `before_the_first_making`.
