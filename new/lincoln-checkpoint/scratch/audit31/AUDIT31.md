# Audit 31 of EVERYWORLD.md and EveryWorld.lean

Dec 30, 2026 (UTC). Agent-written. Rebuilt: no `sorry`; `wayback.obl` passes (exit 0); `folds.py` gives what the text says. `Audit31.lean` is new, core only, no `sorry`, axioms at most propext, Classical.choice, Quot.sound.

## Verdict
**The claim holds. The question left open in round 29 is settled: yes.** What needs repair is what the text says around it: "only the beginning" needs no loops is false, "least" in step 5 is not shown, and the example breaks one half of decision 2.

## (1) Does the Lean say what the text says? Yes.
- `World` asks for the rules and "all of it", for each two in either order. Decision 2 is not asked, so the theorem is stronger without it. No order, no clock, no beginning is asked. One thing is built in: a thing has at most one making.
- `go` sends x to a, y to d, and each made thing to what is made there. "True copy" is: makers kept, otherness kept, no two things fall together. "Given" is not kept, as the limits say.
- "a may be any thing that is other to something": yes. The d is made of a and c; it is never c itself, for at least one step up is taken.
- Line 8 leaves out "in which two are other". A silent world does not hold the copy.

## (2) Is `with_loops` a fair example? Half.
- Each two others make one thing only (`one_for_each_two`). The file does not say so; it is true.
- But at its source decision 2 reads "an item is a derivation; a trace is a new item with an old meaning" (CHAIN.md 299). In the example what B and C make is A, which had to be there already for B to be made. So it is not a new item. The example is a world of the rules and "all of it", not a world that decision 2 allows.
- For the theorem this does not matter. It holds for more worlds than needed.

## (3) What else needs that there are no loops?
More than the beginning.
- *When (step 176).* If anything went into its own making, no count puts each thing after its makers (`no_clock`). "As soon as both are there" would never come for the three.
- *Before and after, part and whole (steps 176, 182).* "Went into the making of" is no order any more: A is a part of itself.
- *"It starts again at every two others" (step 180).* False with loops: A and B are other, and [B, [A, B]] is A again (`not_every_two`). Some two do it, not every two.
- *A finite supply (FIRST.md, `few_make_all`).* False with loops: three things make all of that world, nothing is given, and no past stops (`three_make_all`).
- *Any record fits a world with a beginning (`given_fits`).* False with loops: the record of the three does not.

The theorems of steps 176, 180 and 182 stay true. They are about written-out things, and those have no loops. They just say nothing about a thing in a loop.

## (4) "What asks for a beginning is only this"
Nearly right, and it can be said exactly.
- A finite record that holds a difference begins with two others it does not explain, or it has a whole loop inside it (`begins_or_loops`). Loops elsewhere in the world do no harm.
- That it begins at all comes from "finite" and "no whole loop". That it begins with *two, other to each other*, comes from the rules of comparison.
- A record made act by act begins in every world, loops or none (`a_run_begins`). No premise on loops is needed: an act takes two things that are there.

## (5) `explains_itself`
Not a record in the sense of F20. It is a set of things with the world's makings read off.
- An act needs both its things there and adds a new one. So no run makes all the things of a loop (`no_run_makes_a_loop`). A run that holds A, B and C had two of them at the start (`two_were_there`), and those two are other to each other.
- F20 alone does not forbid it: a sequence could name the acts [A, B], [B, C], [C, A] and take what comes for things that are there. It is "a new item" (decision 2) that forbids it.
- So the remark is not empty, but it says something else: a mere list of things may explain itself; a run never does.

## (6) Step 5, "least that avoids it"
Nothing least is shown. The proof takes d far enough up, by a bound. It does not find the first d that works, nor show that one must go up. In the example the first that does not fold, up to 3 deep, is b2 [folds.py]. Say "What avoids it".

## Exact new wording
- **Line 6, end:** "A beginning is not needed for this, nor that nothing goes into its own making."
- **Line 8:** "... it is the least of all worlds in which two are other, with no premise on loops."
- **Line 16:** "5. *What avoids it.* Take c, other to a, and go up: ... Take d far enough up. ... (This gives one d that works, not the first.)"
- **Lines 19 to 22:** "What needs that nothing goes into its own making, and what does not. *The copy does not.* These do: before and after, and any count of when (step 176); part and whole (step 182); that *every* two others start a true copy (step 180); and that every finite list of things has some it does not explain. A finite list that holds a difference begins with two others, or has a whole loop in it [`begins_or_loops`]. The list of A, B and C has [`explains_itself`]. But that list is no run. An act takes two things that are there and adds a new one (F20, decision 2). So every run begins with two others it did not make, in every world [`a_run_begins`], and no run makes a loop [`no_run_makes_a_loop`]."
- **Add to Limits:** "The example with a loop obeys the rules, "all of it", and "one thing for each two" [`one_for_each_two`]. It does not obey decision 2 in full: there a making need not add a new thing."
