**Saved by the framework session, Dec 29. Notes before reading:**
- The report matches the sha256 the Ellis session gave (`57451f1d…`), after `checks/ellis/computed/fix_stand.pl` and `fix_stand_2.pl` (read first) were run here on `28dea3c7…`; the result matches. It was written at Billy's "Force what stands".
- Lean: `checks/EllisStand.lean` (Mathlib v4.15.0). It matches the session's sha256 and compiles here (exit 0, no `sorry`, standard axioms only).
- `.obl`: `checks/ellis/obl/thirtythird/` holds `E1_law_by_twos.obl` and its generator, which (read first, text only) rewrites it byte for byte. `obelisk-lang run` decides all 4 judgments, and a planted false judgment was rejected as unsatisfied (not as a parse error). It ran on the stand-in core.
- Program: `checks/ellis/computed/find.lean` (read first) was run here with `lean --run` and printed 13, 77 and 3,470 items at depths 1 to 3, with `[r2, [r4, r3]]` first.
- The framework session's review (step 95 beside decision 4; the counting reader reads derivations, which only the law may not; the three demands under one line, "counts in full" not forced) is worked into this version. Section 3 is the session's sorting. Whether any of it enters the chain is Billy's decision.

# What stands when a comparison counts

Agent-written, Dec 29, 2026. Thirty-third run, by the Obelisk algorithm, in the words of `ELLIS-grounded.md`. No Python. Nothing in the repository was changed. Corrected the same day after the framework session's review: sections 1, 3, 4 and 5.

The question left by `COUNT.md` and `BRANCH.md`: nature asks for a comparison that gives a number, and not only yes or no. I wrote that more pairs fire then, and that all earlier results must be looked at again. Which of them stand?

The **law** says which pairs fire. A **reading** says what somebody learns of a thing that is made. The **counted comparison** of two things is a whole number. By twos it is the yes or no of the register: odd is yes.

**[Lean]** = proved by the kernel. **[.obl]** = decided by `obelisk-lang`. **[Program]** = counted by a compiled Lean program. **[Mine]** = my reading, or a proof by hand.

---

## The answer

1. **Everything about what is made stands.** The law does not count. Decision 4 says that it "reads the meanings (profiles) of the present state, not derivations", and a count is a fact about the derivation. I was wrong to write that more pairs fire.
2. **It would stand even if the law did count.** The same meanings are made, at the same depth, from every net. [Lean, every net: `same_meanings_same_depth`]
3. **A plain row still fails.** `BRANCH.md` stands.
4. **A law that counts would break F18.** The same turn twice would no longer lead back. [Lean: `twice`, `never_back`] That is a second reason why the law does not count.
5. **So counting belongs to the reading from outside,** and the two are one line of the list. The minus is the count by fours (`COUNT.md`), and Bell's number on two sides needs the full count.

---

## 1. The law does not count

Take x and z = [[x, j], j]. Their counts are (1, 0) and (1, 2), and their counted comparison is 2. By yes or no they are silent: z answers as x does, and the turn of one by the other changes nothing. [.obl: E1]

To see the 2, one must know that z was built with two j. That is the derivation. Decision 4 keeps the law from reading it. Step 95 made the same move: x and [[x, j], j] have one profile and different costs. So x and z do not fire, whatever a laboratory may count.

## 2. If somebody let the law count

This is a formulation, and not the bare register. Let every two fire whose counted comparison is not 0, and let the turn of v by u add u that many times.

| | With a law that counts | |
|---|---|---|
| Which meanings are made, and at which depth | **the same** | [Lean, every net: `same_meanings_same_depth`] |
| What is not linked is never joined | **stands** | [Lean, every net: `unlinked_stays`] |
| A turn keeps every comparison (F18, second law) | **stands**, also for the counted one | [Lean: `keeps`] |
| The same turn twice leads back (F18, first law) | **falls.** It adds the actor twice more. Repeated, it never leads back | [Lean: `twice`, `never_back`] |
| The world is finished after some depth | **falls** for the things, and stands for the meanings | `Told.counts_see_every_step` |

*Why the meanings do not change.* If the count is odd, the turn does by twos what the register does. If it is even and not 0, the turn adds the actor an even number of times, and by twos that is nothing.

*The row.* With such a law, a row of five makes at depth 2 an item that is linked with the first, the third and the fifth: r2 with [r4, r3]. [Program] Its counted comparisons with the three have the sizes 1, 2 and 1. The 2 is even, so by twos it is silent there. It joins two sides, and not three. So the row still fails the test, which is about words.

## 3. Run by run

| Runs | About | |
|---|---|---|
| 11 to 13: four places, three planes, 16 cells | meanings that are made | **stand** |
| 14: the step | the turn by meanings | **stands.** One sentence changes, see below |
| 15 to 17: reach, near, one half at each depth | links and depths by meaning | **stand** |
| 18, 32: the start net | meanings that are made | **stand** |
| 20, 23, 27: words on two and three sides | readings by fours | **stand** |
| 21, 22, 30: ports, squares, no message | readings that count | they already count |
| 24 to 26: steps seen, the reader | yes-or-no comparisons between items | **stand** for those |
| 28, 29: the i | words and readings | **stand** |

**The sentence that changes.** Run 14 says: the same step taken twice leads back, and no comparison shows that it happened. Read "no yes-or-no comparison". A reading that counts does show it: the thing is back in meaning, and it holds the actor twice more. So for a reader that counts, a step is never lost. Such a reader reads how a thing was made. Decision 4 forbids that to the law, and only to the law.

## 4. Two lines become one

`READER.md` found that no item can tell a thing from its opposite, so that reading comes from outside. `COUNT.md` found that this reading is the count by fours. Now the law cannot count either. So no item compares by counts, and every count comes from outside.

**So the list has one line for both: a reading from outside, and it counts.** [Mine] The line holds three demands:

| Demand | Where it comes from |
|---|---|
| It tells a thing from its opposite. That is the count by fours | Needed for the test on three sides (`READER.md`, `COUNT.md`) |
| It sends no message to a silent side | A demand of mine, which nature meets (`WEIGHT.md`) |
| It counts in full | **Not forced.** Supplied (step 78). Nature asks for it, by Bell's number on two sides |

## 5. What is supplied now

1. **The start.** It hangs together, and it branches.
2. **A step has happened.**
3. **A reading from outside, which counts,** with the three demands of section 4. That a laboratory is such a reading is a claim about nature.

**What is open in line 3.** For one side and for two sides the counted reading is written out (step 78, `PORT.md`). For more sides nobody has done it: step 82 says so for more than one pair.

**The next reduction.** By yes or no a finished world forgets its net, and with it the number of dimensions (`START.md`). A reading that counts sees more. **So the question to force is: can a reading that counts tell how many dimensions the start has?** That would be the first thing about space that somebody could measure here.

## 6. How it was checked

- Lean 4.15.0, Mathlib v4.15.0. One file, `Stand.lean`, 5 theorems, no gaps, only standard axioms. The first two hold for every net, with any number of start items.
- One `.obl` file, 4 judgments, all satisfied. A planted false judgment was rejected. It ran on the stand-in core.
- The program counts the row of five: 13, 77 and 3,470 items up to sign at depths 1, 2 and 3, if the law counts.
- Section 3 is my sorting of the reports. The framework session ran all saved files again on Dec 29, with those of runs 1 to 33 among them: 462 checks passed and none failed (`NEXT.md`). That covers the files, and not the sentences of the older reports.
- Decision 4 was read at its source (`NEW-RESULTS.md`, 14o). F18, F19 and steps 78, 82 and 95 were read, and not rerun.

| File | Holds |
|---|---|
| `Stand.lean` | Section 2 |
| `E1_law_by_twos.obl` | Section 1 |
| `find.lean` | The program for the row |
| `gen.sh` | Writes E1 |
