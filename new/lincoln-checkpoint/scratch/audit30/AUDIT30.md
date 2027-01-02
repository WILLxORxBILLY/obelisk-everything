# Audit 30 of FIRST.md (third version), Begins.lean, begins.obl

Dec 30, 2026 (UTC). Agent-written. Rebuilt: no `sorry`; `begins.obl` passes (exit 0). `Audit30.lean` is new, core only, no `sorry`, axioms at most propext, Classical.choice, Quot.sound.

## Verdict
The main sentence holds, and more generally than it was shown. "Nothing in the record tells" was shown for one pair of worlds; it is now proved for every finite record of every loop-free world. Two sentences need repair: "in which anything was made", and "the same world either way", which is right for two first things and false for three.

## (1) Do the theorems say what the text says?
- *Almost.* `every_record_begins` needs a making in the record: both makers of some thing. The text says "in which anything was made". A record that holds only one thing, which was made, is a counterexample to the text and not to the theorem.
- *The makers are not needed.* If any two things in a record are other, then two are other whose making is not in it (`a_difference_begins`). So it does not matter if a maker is missing or was dropped. This covers the old theorem, for the two makers are other.
- *F20.* Its record always holds both. An act names its two, and a trace only gets longer ("h' = ha", line 2). A formulation that uses things up (F13, line 12) takes them from what is present, not from the trace.
- *"Two"* means at least two. A record may have more first things.
- *Small:* the comment on `Explains` says "c and both its makers". The definition does not ask for c. That only makes the theorems stronger.

## (2) Does nothing in the record tell?
*Shown before:* for one record of ten things. *Now proved for all.* Take any finite record of any loop-free world that obeys the rules.
- It is also the record of a world with a beginning, where every past stops and just the unexplained things are given (`given_fits`).
- It is also the record of a world where every one of its things that is other to something was made (`made_fits`).
- "All of it" holds in both. Otherness and the makings among the things of the record are the same in both.

`cut_stops` alone did not give this: it leaves "all of it" out.

*Limit: a longer record can tell, if there are three first things.* Let d be made of a and b, and c of d and b. The record a, b, c explains nothing. In one world c is what a and b make by way of d. In another c is given, and a and b make a different thing in its place (`three_first`). With two first things only, this can not happen (`Least.no_two_fall_together`).

## (3) Is "not required" right?
Yes for the law, but the reasons given need care.
- *Decision 4* covers the law only. Steps 112 and 120 leave a view free to read "whether a thing was made or was there at the start". Read as "made in this record", the record answers it. Read as "ever made", it asks for something more: one yes or no for each first thing. That would have to be supplied.
- *Decision 2 should not be cited for the record.* It says that a thing is how it was made. Written out so, a first thing that was made shows its two makers, and the two records differ. The record of step 2 holds less: what was made of what *among its things*. That is F20's trace, which starts empty.
- *Step 180* does not conflict. "The world shows its start" is said of a whole world and means the same: not made in it.
- *"The same world either way"* is right if the record has just two first things. For more it fails, see (2).

## (4) "Look further back and you find another pair like it"
Not always. The text's own line 16, "It begins with two others again", is right.
- A given thing stays first in every record, however long (`given_stays`). A longer record that adds only later things keeps the pair too.
- If the making of one of the two is added, the other may stay. In the row of audit 29, c0 and c-1 are followed by c-1 and c-2.
- If all first things were made, some longer record has none of them among its first (`all_go`).

## Exact new wording
- **Line 6:** "**Every record that holds any difference holds one that it does not explain: at least two things, other to each other, whose making is not in it.**"
- **Line 7:** "**Whether those two were given, or were made before, nothing in the record tells.** Every finite record of a loop-free world is also the record of a world where its first things were given, and of one where those that are other to something were made [`given_fits`, `made_fits`]."
- **Step 2:** "... what was made of what among them (F15, F20)." Leave out decision 2, and add: "A thing written out in full (decision 2) would show its makers; the record does not hold that for its first things."
- **Step 4:** "*Required?* Not by the law: it does not read how a thing was made (decision 4). If the record has just two first things, what is made of them is the same world either way [`Least.copies`; step 180]. With three or more, a longer record can tell [`three_first`]. A view that asks "was it ever made?" needs an answer supplied for each first thing (step 120)."
- **Step 6:** "Take a longer record. It begins with two others again. They may be the same two: a given thing stays first in every record. If all first things were made, some longer record begins elsewhere."
