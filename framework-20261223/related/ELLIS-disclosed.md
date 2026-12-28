**Saved by the framework session, Dec 28. Notes before reading:**
- The report matches the sha256 of its latest version as the Ellis session gave it (`95d52d62…`). Built here from the first version (`85a48bab…`) by `checks/ellis/computed/fix_disc.pl`, `checks/ellis/computed/fix_disc_2.pl` (each read first; text substitutions only); the result matches.
- Lean: `checks/EllisDisc.lean` (Mathlib). All match the session's sha256 and compile here (exit 0, no `sorry`, standard axioms only).
- `.obl`: `checks/ellis/obl/twentyfourth/` holds `S1_what_is_new.obl`, `S2_no_item_tells.obl` and the generator(s). Each generator (read before running, text only) rewrites its file byte for byte. `obelisk-lang run` decides every judgment, and a planted false judgment in each file was rejected as unsatisfied (not as a parse error; the output was read). It ran on the stand-in core.
- Limits found by the framework session, taken into the report: The merge of 'a step has happened' into 'a view reads the sign' holds given step 104's demands on the view, which are readings; a disclosure and a larger start are one supply under two names, up to what the record says (CHAIN step 59). Whether any of it enters the chain is Billy's decision.

# Is "a step has happened" the same as "it is disclosed"?

Agent-written, Dec 28, 2026. Twenty-fourth run, by the Obelisk algorithm, in the words of `ELLIS-grounded.md`. No Python. Nothing in the repository was changed. Corrected the same day by the twenty-fifth run (`READ.md`): the sign is not the only way to see a step. Point 2 of the answer, and sections 1 and 4.

The question left by `JOINT.md`: its list of supplied things has "a step has happened" and "both results of the first firing are disclosed". Are they one thing or two?

A **thing** is how it was made (decision 2). Its **meaning** is what comparisons see. A view **tells** two things apart when it answers them differently. A thing is **disclosed** when an item reads it otherwise than its meaning (step 59).

**[Lean]** = proved by the kernel. **[.obl]** = decided by `obelisk-lang`. **[Mine]** = my reading, or a proof by hand.

---

## The answer

1. **They are two different things. But neither needs a line of its own.**
2. **"A step has happened" goes with the sign.** If any view tells two things with one meaning apart, a step has happened. [Lean, every view: `told_apart_means_made`] And the sign does tell. [Lean: `the_sign_tells`] It is not the only way: see section 1.
3. **"It is disclosed" goes with the start.** A disclosed thing was not made from the old items, by any firing, with either sign. [Lean: `not_made_from_the_old`] It is a new item that looks like the made one from the old side.
4. **So `JOINT.md` was wrong in one point.** The item that joins three sides is not the first thing ever made. It is supplied. `JOINT.md` is corrected.
5. **The list gets shorter: from four things to three.** The start, a view that reads the sign, and the claim that a laboratory reading is such a view.

---

## 1. A step that nobody tells

By step 60 no comparison tells that a step has happened. So by itself, "a step has happened" changes no answer. It counts only when some view tells it.

**When is it told?** One way: when a view answers two things of one meaning differently. Take a start in which no two items have one meaning. So one of the two things was made, and a step has happened. [Lean: `told_apart_means_made`]

**There is a simpler way, which I had missed.** A view that only reads which meanings are there sees x + y come. So it sees the first step, with no sign. On one pair it never sees another. [Lean: `Told.meanings_see_one`]

**What can tell it?** The sign: [x, y] and [y, x] have one meaning and opposite signs, when x and y are other. [Lean: `the_sign_tells`] Step 104 says that the sign is the only one, if the view must last, lose nothing and single out no meaning.

**So "a step has happened, and a view of that kind tells it" and "a view reads the sign, and finds two opposite things" are one line.** [Mine, from these theorems and step 104] This holds given those three demands on the view, and they are readings (steps 104 and 106). Without them a view that reads names, or who came first in the last firing, tells it too.

The test on three sides needs exactly this. Its minus sign tells a loop from the place opposite: one meaning, made in two ways. So a number above 2 already says that a step has happened.

## 2. A thing that is disclosed

**No item tells [x, y] from [y, x].** An item's answers add up over firing. [Lean: `no_item_tells`; with the sign: `no_word_tells`; .obl: S2, every way to answer x and y]

So when a reader W does tell them apart, it is not reading what x and y made. Step 102 says this itself: the disclosure "takes t and s as items of their own from then on".

In the model of step 102 [.obl: S1]:

| Item | Sides it is on |
|---|---|
| [x, y], which x and y really make | side 1 only |
| t, disclosed | all three |

**What is new is exactly the rest, k = t less [x, y].** The old items x and y are silent to it. The reader W is other to it. So k and W are a new pair, and that is all that a disclosure adds. [Lean, every item that sees t and [x, y] alike: `the_rest_is_new`; .obl: S1]

**A disclosure is a supply of new items.** Whether one says that they were in the start or came later, no comparison and no sign can tell. Step 98 found the same for comparisons: one frame, two records.

## 3. What this corrects

`JOINT.md` said that the join is the first thing ever made, so that no start item is needed. That is wrong. What x and y make stays on one side at every depth, since each new reader is silent to all of it.

**What stands in `JOINT.md`:**

- the join is on three sides, never on just two;
- the three kinds of record;
- the forced minus sign, and 4 against 2;
- the measured 2.77 ± 0.08.

**What stands in steps 98 and 102:** the frame of one pair with two disclosures is the frame of three pairs. That is about frames. It does not say that one pair makes three. The price is two new pairs of items.

## 4. The short list

1. **The start.** Three bare pairs and one item that joins them. Step 92 says that nothing less joins bare pairs, under its conditions.
2. **A view that reads the sign.** This holds "a step has happened", as soon as it finds two opposite things.
3. **A laboratory reading is such a view.** That is a claim about nature.

For Bell's number on two sides, two more: the view also counts how a thing was built (`PORT.md`), and each reply has one weight (`SQUARE.md`).

`SHORT.md` had two supplied things: the start, and that a step has happened. That stays true for the bare register. **Here the second one is replaced by the sign, which holds it.** So the test on three sides needs one new claim: that something reads the sign.

**The next reduction is item 2.** Must anything read the sign? Decision 4 says that the law does not. The record holds it (step 100). What is lost if nothing ever reads it? ~~Then no lasting view tells that anything has happened.~~ That was wrong: the first step is still seen. `READ.md` takes the question up.

## 5. How it was checked

- Lean 4.15.0, Mathlib v4.15.0. One file, `Disc.lean`, 6 theorems, no gaps, only standard axioms where printed. They hold for any number of start items and for any group of words with a minus that swaps freely.
- Two `.obl` files, 12 and 1 judgments, all satisfied. A planted false judgment in each was rejected. They ran on the stand-in core.
- `told_apart_means_made` needs that different start items have different meanings. If the start holds two items that no comparison tells apart, a view that reads their names tells them apart with no step. The bare register's start, one x and one y (step 60), has no such pair.
- `not_made_from_the_old` is for a reader that is silent to the old items, as in step 102. For any other reader, `no_word_tells` says that it does not tell [x, y] from [y, x].
- Steps 59, 60, 98, 100, 102, 104 and 106 were read, and not rerun.

| File | Holds |
|---|---|
| `Disc.lean` | Sections 1 and 2 |
| `S1_what_is_new.obl` | Section 2, the table and the rest |
| `S2_no_item_tells.obl` | Section 2, no item tells |
| `gen.sh` | Writes them |
