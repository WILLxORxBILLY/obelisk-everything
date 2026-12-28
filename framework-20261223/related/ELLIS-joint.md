**Saved by the framework session, Dec 28. Notes before reading:**
- The report matches the sha256 of its latest version as the Ellis session gave it (`d19b26b1…`). Built here from the first version (`0c1ecb29…`) by `checks/ellis/computed/fix_joint.pl`, `checks/ellis/computed/fix_joint_2.pl`, `checks/ellis/computed/fix_joint_3.pl`, `checks/ellis/computed/fix_joint_4.pl`, `checks/ellis/computed/fix_joint_5.pl`, `checks/ellis/computed/fix_joint_6.pl` (each read first; text substitutions only); the result matches.
- Lean: `checks/EllisJoint.lean` (core). All match the session's sha256 and compile here (exit 0, no `sorry`, standard axioms only).
- `.obl`: `checks/ellis/obl/twentythird/` holds `R1_three_sides.obl`, `R2_first_made.obl` and the generator(s). Each generator (read before running, text only) rewrites its file byte for byte. `obelisk-lang run` decides every judgment, and a planted false judgment in each file was rejected as unsatisfied (not as a parse error; the output was read). It ran on the stand-in core.
- Limits found by the framework session, taken into the report: The joining item is supplied (run 24), not the first thing made; 'a third side always belongs' is untested; the lab settings are words up to a fixed local turn; the 27/54/54 split is a count for one frame. Whether any of it enters the chain is Billy's decision.

# Where the joint record comes from

Agent-written, Dec 28, 2026. Twenty-third run, by the Obelisk algorithm, in the words of `ELLIS-grounded.md`. No Python. Nothing in the repository was changed. Corrected the same day by the twenty-fourth run (`DISCLOSED.md`): the joining item is supplied. Point 2 of the answer, and sections 2, 6 and 7.

The question left by `SQUARE.md`: Bell's number needs one record that two far sides share. Firing on each side by itself never makes it. What is the least that does?

A **side** is a bare pair (step 92): x, j and y, all three charged. A **record** is a set of four places (`ELLIS-four.md`): the words that a reading keeps. Sides **share** a record when it does not split into one record for each side. A **fixed table** gives every item on every side its answer beforehand.

**[Lean]** = proved by the kernel. **[.obl]** = decided by `obelisk-lang`. **[Mine]** = my reading, or a proof by hand.

---

## The answer

1. **It comes from one item that is on three sides at once.** It cannot be on just two. [Lean: `never_on_two`]
2. ~~That item need not be in the start. It is the first thing ever made, once it is disclosed.~~ **That item is supplied.** A disclosed thing looks like the first thing made, but it is a new item: what x and y make stays on one side. [Lean: `Disc.not_made_from_the_old`; .obl: S1]
3. **So two far sides share through a third.** When the third side is read by itself, the other two are fully matched. [Lean: `two_share`]
4. **When all three share, there is a stronger test than Bell's.** Fixed tables give 2 at most, and the record gives 4. It uses signed words only: no ports and no squares. [Lean: `tables_give_two`, `loop_is_minus_the_place`]
5. **Nature passes that test.** Three photons gave **2.77 ± 0.08**. Quantum theory says the same, so this is no new prediction.

---

## 1. Never on just two

Of the 36 charged items on three sides, 9 are on one side and 27 are on all three. None is on two. [Lean: `never_on_two`] Firing keeps charge (step 61). So no firing makes an item that links two sides and nothing else.

*The condition.* This holds for sides that are bare pairs. An uncharged link between two sides, such as "xx", is possible when one supplies it. Step 92 names what forbids it: a reading of the order sign, turns that keep squares, and no i from outside. `REAL.md` finds that nature has one i for all. If that i comes from outside, nature does not meet this condition. It need not come from outside: `ONE.md` gets it from many i's in agreement.

## 2. A disclosed thing is on all three

Step 102 starts from one pair, x and y. The first firing makes t = [x, y] and s = [y, x]. When each of the two is disclosed by its own reader, there are three bare pairs.

**The disclosed t is on all three of them, and so is s.** [.obl: R2] Step 98 had this already: "The disclosed trace is the join."

~~So the shared record costs no new start item.~~ But the disclosed t is an item of its own (step 102). The thing [x, y] itself is on side 1 only. So the join is supplied, either in the start or by a disclosure (`DISCLOSED.md`).

## 3. Three kinds of record

For one set of three sides there are 135 records. [Lean: `three_kinds`]

| Records | Who shares |
|---|---|
| 27 | nobody |
| 54 | two sides, and the third stands by itself |
| 54 | all three |

- **In the second kind,** the two sides are matched meaning for meaning: each of the three meanings on one side goes with one on the other. [Lean: `two_share`] This is the record that Bell's number needs. For example, keep d = xxx, x₃ and jjx. Then xx and jj are kept on sides 1 and 2. [.obl: R1]
- **In the third kind,** each two sides have exactly one tie. [Lean: `three_share`]

Which kind there is depends on what is read on the third side.

## 4. The minus sign

`ELLIS-three.md` found the law of a cell: the three edges round a triangle add up to the place opposite. That was by twos. With the order sign the law has a sign:

> jjx · jxj · xjj = **−** xxx [Lean: `loop_is_minus_the_place`]

**The minus is forced.** It is there in all 54 records that three sides share. [Lean: `the_sign`]

**No fixed table can copy it.** In such a record each side sees two meanings, and each of them twice. So in a table everything cancels, and the product is plus. [Lean: `who_can_carry_it`]

Count jjx + jxj + xjj − xxx:

| | Number |
|---|---|
| Any fixed table | at most 2 [Lean: `tables_give_two`] |
| The record | 1 + 1 + 1 + 1 = **4** |

For two sides alone, the words by themselves never beat a table on Bell's number (`TEST.md`). For three sides they do.

## 5. What nature says

Erven and others sent three photons to three places, two of them 801 m and 721 m from the source. They chose between two settings on each side, as in the count above. They measured **2.77 ± 0.08**, where fixed tables allow 2. (Nature Photonics 2014; read in the version arXiv:1309.1379.)

- **Here the words do express the measurement.** The two settings on each side are two meanings of one pair, up to a fixed turn of the instrument on that side. They are not directions between words.
- **It is below 4,** because their source was not perfect. By their own estimate it could give 3.08 at most.
- **It is not free of all doubt.** They closed two known gaps, but assumed that the photons which they caught are a fair sample.
- The first test of this kind was by Pan and others (Nature 2000). I did not read that paper.

## 6. Known, and mine

- The record of section 4 is the state of Greenberger, Horne and Zeilinger, and the count is Mermin's (1990). That one side's reading leaves the other two sharing is also well known. So is the list of 27, 54 and 54, in other words.
- **Mine is the reading:** the law of the cell is their argument.
- **Where it could mislead.** In a laboratory, two particles can share a record with no third one in sight. The register says, under step 92's conditions, that a third side always belongs to it. That is untested. I found no measurement that could see it, since the third side may simply be unread.

## 7. What is supplied now

For the test on three sides:

1. The start: three bare pairs, and one item that joins them.
2. A view reads the order sign. The record holds the sign (step 100). That a step has happened goes with this (`DISCLOSED.md`). Nothing inside the world can do this reading (`READER.md`), so it is one line with the next.
3. A laboratory reading is such a view. That is a claim about nature.

For Bell's number on two sides, two more: the view counts how a thing was built (`PORT.md`), and each reply has one weight (`SQUARE.md`). **The joint reply is a fact of the start.**

An earlier version had four things here, with "a step has happened" and "both results are disclosed" as two of them. `DISCLOSED.md` shows where each of them goes.

## 8. How it was checked

- Lean 4.15.0, core only. One file, `Joint.lean`, 8 theorems, no gaps, only standard axioms.
- Two `.obl` files, 14 and 20 judgments, all satisfied. A planted false judgment in each was rejected. They ran on the stand-in core.
- `Joint.lean` checks lists for one set of three sides. It is not a proof for every frame.
- Here x and j square to plus one. On a bare pair they square to minus one, and each side needs an i to read. `REAL.md` checks that the test stands then too.
- My first guess in section 4 was wrong, and Lean refused it: I thought that only the third kind has the minus. In the second kind it is there in 27 of the 54, and there a table can copy it.
- Steps 60, 61, 92, 98, 100, 102 and 104 were read, and not rerun.

| File | Holds |
|---|---|
| `Joint.lean` | Sections 1, 3 and 4 |
| `R1_three_sides.obl` | Section 3, and the law of section 4 by twos |
| `R2_first_made.obl` | Section 2 |
| `gen.sh`, `gen2.sh` | Write them |
