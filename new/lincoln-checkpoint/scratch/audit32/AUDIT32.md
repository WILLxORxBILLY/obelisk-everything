# Audit 32 of SILENCE.md, Silence.lean, silence.obl, silence.py

Dec 31, 2026 (UTC). Agent-written. Rebuilt: no `sorry`; `silence.obl` passes; `silence.py` gives the numbers in the text. `Audit32.lean` is new, core only, no `sorry`, axioms at most propext, Classical.choice, Quot.sound.

A: only others make. B: silent ones make too.

## Verdict
- **All the Lean statements are right.** The step from them to "it follows" is not.
- **Step 5 as written fails.** Its requirement is not earned: in B no outcome is lost.
- **A does follow from something the chain already has:** decision 2 as step 184 reads it ("really new"), with "only those two". That is a reading, but not a new one.
- So one premise is not gone. It is seen to be part of another.

## The points

**(1) Is the requirement in step 5 earned? No.**
- *The outcome is kept in both ways.* It is in u and v, which stay. Step 2 of the note itself keeps "who is other to whom". Step 5 then drops it.
- *O6.1 does not say what is quoted.* The register asks: "Is an interaction = applying a query to an argument and recording the outcome? If so, ..." (D6, line 33). It is an open question.
- *Your answer on [u, v] and u.* It is sound for a narrower claim: what was *made*, taken alone, tells nothing in B. Said exactly: each making gives an equation between outcomes, never an outcome, and all the equations hold if every outcome is "silent". That is `silence_hides`, for all makings at once, so no regress is needed.
- *But one seed ends it.* In B the start's table settles every comparison at every depth (`start_tells_all`). From one x and one y there are just two tables, "all silent" and the right one (`one_bit`). So F2's "something is other to something", which is supplied anyway, settles it (`the_fact_is_enough`).
- So "recorded besides, once for each two" is wrong. It is once for each two *start items*: B's makings are the same for every net on the start (`any_net_fits`). And the net is just what a start supplies (step 180).
- *What is left is an economy:* in A the makings show the net, in B it has to be kept beside them. That is true and worth saying. It is not a requirement.

**A better step 5.** "Only those two": whether comparing u and v leaves something may not look at a third thing. Decision 2, as step 184 reads it: a made thing is really new, it "can be told from nothing". u and v can tell what they make from nothing just when they are other (`told_from_nothing`, no axioms). So others make, silent ones do not. The d that can tell [a, c] from nothing is a third thing. *The one reading in it:* step 184 asks this of the first made thing only. Here it is asked of every made thing, by its own two makers.

**(2) "By the letter two of Billy's answers go against it."** Not fair.
- "Yes, all of it" says that silent ones get compared too. A grants that in full.
- "A performed act leaves a new item" is not Billy's wording, nor the chain's. It is a session's paraphrase (branch `claude/modest-ramanujan-xt1cwm`, `deep-pass-20261222/STATE.md`, line 10). Billy typed "Adopt reading I". The chain has "A performed trace is a new item, compared through its profile" (line 114).
- At its source "performed" is said of others only: "A performed comparison of x against y (x and y distinct, since it is positive) has trace profile x + y, not 0" (branch `claude/charming-lamport-jwhw0a`, `beal-pickup-20261223/NEW-RESULTS.md`, lines 975 to 976).
- So no answer is overruled. But nobody asked him about silent ones. Say that, and do not call A his answer.

**(3) Is it old?** The conclusion is, the ground is not.
- *Old:* step 51 has c = 0 from "no constant", and D3, line 17, has "no names, literals, constants or binders". Step 63 repeats it. Step 81 calls it a separate premise under weaker conditions ("these conditions are weaker than P2"). Step 61 has that silent sums are never made.
- *New:* a ground that does not need the law to be written in the grammar; `the_world_tells` and `one_table`; `on_one_pair`; `two_pairs_tell` as a test between A and B; the list of what hangs on it.

**(4) One state?** By comparisons, yes. Not simply.
- The counts differ from the first step on: (1, 1, 2) and no neither in A; (2, 1, 1, 2) in B. "One pair swings" in the note uses these counts. It can not be one state in step 4 and two worlds in line 25.
- F22's state depends on what one looks at (F21, "view"). Say "no comparison tells them apart", and leave F22 out.
- Also: if nothing required tells them apart on the least start, the six steps stop there. That was the fault of FIRST.md's second version.

**(5) `Loud`, `silence_hides`.** Fair as "the rules of comparison and nothing else". But B would have F2's third line too, and with it nothing is hidden on the least start. The text must say so.

**(6) What hangs on it.**
- Steps 58, 178 and 182 do rest on A. So do step 61 (charge is kept: "a silent pair gives nothing"), step 91 (the joint item is never made), and rounds 28 to 31 (a start needs two others).
- *"All four kinds are equally common from the third step on" is false.* Neither and both are each one more than x and y after every step, for ever (`never_equal`): 10, 9, 9, 10, then 362, 361, 361, 362. The shares go to a quarter each and look equal to three digits.
- Line 24: 16 kinds with neither, and 64. Right.

**(7) Larger frames.** A loses nothing the chain uses. The chain is built on A. In B two charge planes would meet at once, and sums of silent charged items would be uncharged things. What A costs is known: an item on several planes has to be supplied. A sum of silent ones can still be *asked* (D3's grammar takes any two); it is only not there as a thing.

**The language.** "The language says the same" is half. `produce` gives a profile of silent ones, "neither" (DICTIONARY, line 126). That is the note's third way, not "nothing". And `other`, D3's one constructor, gives of silent ones their sum, as `silence.obl` shows.

## Exact new wording
- **Line 4, end:** "Step 51 gets it from "no constant". Under weaker conditions step 81 calls it a separate premise. "Yes, all of it" says that silent ones get compared too. Whether that leaves something, nobody has asked Billy."
- **Line 7:** "**No, if a made thing has to be really new to the two that make it. Silent things get compared too, and the answer is "silent". Only a difference makes something.**"
- **Step 4, first point:** "... So no comparison, now or later, tells A from B. Counts do."
- **Step 5:** "*Least added distinction.* Whether a comparison of u and v leaves something may look at u and v only ("Yes, only those two"). What is made is really new: it can be told from nothing (decision 2, as step 184 reads it). u and v can tell what they make from nothing just when they are other [`told_from_nothing`]. So others make something, and silent ones nothing."
- **Step 6:** "*And then* the world is the full record of its own comparisons: u is other to v just when [u, v] is there [`the_world_tells`]. In B the makings alone do not tell; the start's net has to be kept beside them, and that is enough [`silence_hides`, `start_tells_all`, `any_net_fits`]."
- **Line 19:** "The language's word for an act, `produce`, gives of silent ones neither. Its `other` gives their sum, but as a question, not as a thing."
- **Line 25, end:** "In B the four kinds come ever closer to a quarter each and are never equal: neither and both are always one more than x and y [`never_equal`]."
- **Line 29:** "Step 5 rests on one reading: that every made thing must be told from nothing by its own two makers. Step 184 asks it of the first one."
