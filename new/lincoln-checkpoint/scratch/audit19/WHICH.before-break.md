# Decision 4: "which", not "how many"

Date: Dec 30, 2026 (UTC). Run as the algorithm. Not yet attacked by a separate session. Nothing in the repository was changed.

## The question
Billy, Dec 26: "Present state only". Does the selection read *which* meanings are present, or *how many* things there are of each?

## What the record says
- "This adopts P1 (14m): the law of what is performed reads the meanings (profiles) of the **present state, not derivations**. A policy that reads history belongs to a formulation" (`NEW-RESULTS.md`, 14o, as quoted in step 95 of the chain).
- F22: a state must carry over. "if `h ~ h'` then ... `[h]·a = [ha]` does not depend on the representative". What is read now, with the next act, fixes what is read next.
- Decision 2: "two items with one profile differ only by derivation".

## The six steps
1. **Admissible.** Read which meanings are present. Or read how many of each.
2. **Kept.** Both are read off the present, not off order or time.
3. **Collision.** Take x, y, [x, y], and take x, y, [y, x]. The counts are the same. Now x acts on y. In the first nothing is added; in the second one thing is. So the counts were the same and are not the same after the same act. "How many" does not carry over: it is not a state. [Lean: `count_collides`, `count_no_state`; `.obl`: `which.obl`]
   "Which" has no such collision. [`which_is_state`] It also carries over when two parts are joined (`which_joins`); counts do not (`count_does_not_join`).
4. **Required?** Decision 4 says "state", so it must carry over.
5. **Least repair.** To make "how many" carry over, one must add whether that very thing was made already. Going on like that, one must add everything: **a reading that carries over and shows even "odd or even" knows every thing that was made, and how.** [Lean: `odd_knows_all`, `count_knows_all`] That is reading derivations, and decision 4 says "not derivations".
6. **Again.** What is left of the counts when they have to carry over: which meanings are present, and whether a made thing is among those that mean x or y. [script, all 5,390 worlds with fewer than 8 things] The second part tells a start thing from a made one with the same meaning, which is a derivation again (decision 2). So it goes too.

**Answer: which.** "How many" cannot be both "state" and "not derivations".

## The other sense of "how many"
How *often* a thing was made does carry over (`events_carry_over`). But it is read off the trace: do x with y twice, and the same things are there (`events_read_the_trace`). "A policy that reads history belongs to a formulation."

## What follows
- With decision 4 as recorded, a finite mind that steers one mark by a rule always leaves something out (`News.capped_misses`). It cannot be mended inside decision 4.
- The one yes-or-no that mends it, "did that just make something new?", also depends on which things were made. If it is read off a state, that state knows every derivation (`new_knows_all`). So it is a formulation's supply, not the bare register's.
- The law still allows everything. This is about what one steering mind gets done.

## How firm
- Proved: steps 3 and 5, for one x and one y.
- By script: the first half of step 6.
- Billy's own words are "Present state only". "Not derivations" is the recording session's wording (14o). Without it, two readings are left, and "how many" is still not one of them: *which* meanings are present, or *everything* that was made and how. The algorithm takes the least that does the work, and that is again "which".
- The branch `claude/modest-ramanujan-xt1cwm` treats "reads only the profiles" as a premise, not a decision (`STATE.md`, line 12). If it is dropped, "everything" is open too.
