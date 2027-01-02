# Where the joint record comes from

Agent-written, Dec 28, 2026. Twenty-third run, by the Obelisk algorithm, in the words of `ELLIS-grounded.md`. No Python. Nothing in the repository was changed.

The question left by `SQUARE.md`: Bell's number needs one record that two far sides share. Firing on each side by itself never makes it. What is the least that does?

A **side** is a bare pair (step 92): x, j and y, all three charged. A **record** is a set of four places (`ELLIS-four.md`): the words that a reading keeps. Sides **share** a record when it does not split into one record for each side. A **fixed table** gives every item on every side its answer beforehand.

**[Lean]** = proved by the kernel. **[.obl]** = decided by `obelisk-lang`. **[Mine]** = my reading, or a proof by hand.

---

## The answer

1. **It comes from one item that is on three sides at once.** It cannot be on just two. [Lean: `never_on_two`]
2. **That item need not be in the start.** By steps 98 and 102 it is the first thing ever made, once both results of the first firing are disclosed. [.obl: R2]
3. **So two far sides share through a third.** When the third side is read by itself, the other two are fully matched. [Lean: `two_share`]
4. **When all three share, there is a stronger test than Bell's.** Fixed tables give 2 at most, and the record gives 4. It uses signed words only: no ports and no squares. [Lean: `tables_give_two`, `loop_is_minus_the_place`]
5. **Nature passes that test.** Three photons gave **2.77 ± 0.08**. Quantum theory says the same, so this is no new prediction.

---

## 1. Never on just two

Of the 36 charged items on three sides, 9 are on one side and 27 are on all three. None is on two. [Lean: `never_on_two`] Firing keeps charge (step 61). So no firing makes an item that links two sides and nothing else.

*The condition.* This holds for sides that are bare pairs. An uncharged link between two sides, such as "xx", is possible when one supplies it. Step 92 names what forbids it: a reading of the order sign, turns that keep squares, and no i from outside.

## 2. The first thing made

Step 102 starts from one pair, x and y. The first firing makes t = [x, y] and s = [y, x]. When each of the two is disclosed by its own reader, there are three bare pairs.

**t is on all three of them, and so is s.** [.obl: R2] Step 98 had this already: "The disclosed trace is the join."

So the shared record costs no new start item. It costs step 102's three answers: the first firing is disclosed, its two results are told apart, and nobody is given priority.

## 3. Three kinds of record

There are 135 records on three sides. [Lean: `three_kinds`]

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

- **Here the words do express the measurement.** The two settings on each side are two meanings of one pair. They are not directions between words.
- **It is below 4,** because their source was not perfect. By their own estimate it could give 3.08 at most.
- **It is not free of all doubt.** They closed two known gaps, but assumed that the photons which they caught are a fair sample.
- The first test of this kind was by Pan and others (Nature 2000). I did not read that paper.

## 6. Known, and mine

- The record of section 4 is the state of Greenberger, Horne and Zeilinger, and the count is Mermin's (1990). That one side's reading leaves the other two sharing is also well known. So is the list of 27, 54 and 54, in other words.
- **Mine is the reading:** the law of the cell is their argument, and the item that joins the sides is the first thing ever made.
- **Where it could mislead.** In a laboratory, two particles can share a record with no third one in sight. Here a third side always belongs to it. I found no measurement that tells these two apart, since the third side may simply be unread.

## 7. What is supplied now

For the test on three sides:

1. A step has happened (decision 1). The start is one pair, which step 60 forces.
2. Both results of the first firing are disclosed, with no priority (step 102).
3. A view reads the order sign. The record holds the sign (step 100).
4. A laboratory reading is such a view. That is a claim about nature.

For Bell's number on two sides, two more: the view counts how a thing was built (`PORT.md`), and each reply has one weight (`SQUARE.md`). **The joint reply is off the list.** Item 2 stands in its place.

**The next reduction is between items 1 and 2.** No comparison can tell that a step has happened (step 60), unless something discloses it. So are "a step has happened" and "it is disclosed" two supplied things, or one?

## 8. How it was checked

- Lean 4.15.0, core only. One file, `Joint.lean`, 8 theorems, no gaps, only standard axioms.
- Two `.obl` files, 14 and 20 judgments, all satisfied. A planted false judgment in each was rejected. They ran on the stand-in core.
- `Joint.lean` checks lists for one set of three sides. It is not a proof for every frame.
- My first guess in section 4 was wrong, and Lean refused it: I thought that only the third kind has the minus. In the second kind it is there in 27 of the 54, and there a table can copy it.
- Steps 60, 61, 92, 98, 100, 102 and 104 were read, and not rerun.

| File | Holds |
|---|---|
| `Joint.lean` | Sections 1, 3 and 4 |
| `R1_three_sides.obl` | Section 3, and the law of section 4 by twos |
| `R2_first_made.obl` | Section 2 |
| `gen.sh`, `gen2.sh` | Write them |
