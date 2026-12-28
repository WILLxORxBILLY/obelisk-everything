**Saved by the framework session, Dec 28. Notes before reading:**
- The report matches the sha256 of its latest version as the Ellis session gave it (`46a6ab2f…`). Built here from the first version (`ae266ca0…`) by `checks/ellis/computed/fix_read.pl`, `checks/ellis/computed/fix_read_2.pl` (each read first; text substitutions only); the result matches.
- Lean: `checks/EllisTold.lean` (Mathlib). All match the session's sha256 and compile here (exit 0, no `sorry`, standard axioms only).
- `.obl`: `checks/ellis/obl/twentyfifth/` holds `U1_what_a_round_adds.obl` and the generator(s). Each generator (read before running, text only) rewrites its file byte for byte. `obelisk-lang run` decides every judgment, and a planted false judgment in each file was rejected as unsatisfied (not as a parse error; the output was read). It ran on the stand-in core.
- Limits found by the framework session, taken into the report: Reading step 54's step as F22's, and one firing as one step, are readings (step 90: event counts need a schedule); the view is in the formulation (F21), so the reading stays supplied, as run 26 finds. Whether any of it enters the chain is Billy's decision.

# Must anything read the sign?

Agent-written, Dec 28, 2026. Twenty-fifth run, by the Obelisk algorithm, in the words of `ELLIS-grounded.md`. No Python. Nothing in the repository was changed. Corrected the same day by the twenty-sixth run (`READER.md`): points 4 and 6 of the answer, section 4, and a credit in section 6.

The question left by `DISCLOSED.md`: the test on three sides needs a view that reads the order sign. The law does not read it (decision 4), and the record holds it (step 100). Is the reading supplied, or is it forced?

A **view** is any way to answer things (F21). A **round** fires every other pair, both ways round (steps 51 to 54). A step is **seen** when it brings an answer that was not there. A **count** says how many x and how many j a thing was made from.

**[Lean]** = proved by the kernel. **[.obl]** = decided by `obelisk-lang`. **[Mine]** = my reading, or a proof by hand.

---

## The answer

1. **Something must read something.** By F22 a step that no view sees is not a step. So with no reading at all, nothing has happened. [Lean: `no_reading_no_step`]
2. **To see one step, the sign is not needed.** It is enough to read which meanings are there. In `DISCLOSED.md` I said more than that, and it is corrected.
3. **But then nothing more is ever seen.** Meanings see one step on one pair. The sign sees two. A view with N answers sees at most N, for ever. [Lean]
4. **Decisions 1 to 4 say that no step is the last (step 54).** So together with F22 they need a view with endless answers. (This reads the step of step 54 as F22's step. Step 54 itself means a new construction.) Counting does it: it sees a step at every depth. [Lean: `counts_see_every_step`] This is for a world that keeps its things (step 83). A reader that is itself turned sees steps without end with few states (`READER.md`).
5. **If each single firing is a step, the view must read everything:** no two made things may have one answer. That includes the sign. [Lean: `every_firing_told`]
6. ~~So the sign is not one more thing to supply.~~ **Corrected:** the decisions call for such a view, once each firing counts as a step. But nothing inside the world can be that view, as far as the sign goes (`READER.md`). So the reading stays supplied.

---

## 1. How many steps a view can see

One pair, x and j, fired round after round:

| What the view reads | Steps that it ever sees |
|---|---|
| nothing | 0 [Lean: `no_reading_no_step`] |
| which meanings are there | exactly 1 [Lean: `meanings_see_one`; .obl: U1] |
| meanings with the sign | exactly 2 [Lean: `sign_sees_two`; .obl: U1, both rounds] |
| any view with N answers | at most N [Lean, every start: `finite_view_finite_steps`] |
| counts | one at every depth, without end [Lean: `counts_see_every_step`] |

*Why it stops.* Round one brings the third meaning. After that every firing gives a meaning that is already there. With the sign there are six signed meanings, and round two brings the last of them.

**A view that lasts and once misses a step never sees one again.** [Lean, every start: `once_missed_never_again`] So for such a view the world has stopped, though firing goes on.

## 2. What the decisions ask for

- Decision 1: a distinction has been witnessed. At least one step.
- Step 54, from decisions 1 to 4: no step is the last.
- F22, in the words of the decisions' own source: "A step that adds no distinction is not a step."

**Together:** steps without end need a view that sees steps without end. Then no view with a limited number of answers will do. Meanings are not enough, and the sign is not enough either. The view must read, without limit, how things were made. [Lean for the limit; Mine for putting the three together]

That is what `PORT.md` had to supply for Bell's number: "that a reading counts what a thing was built from". **Now there is a reason for it.** But counts are not the least such view. How many firings a thing took, together with its meaning, is also endless and says less. [Mine]

## 3. One firing at a time

F20 says: "Extending a trace by an action gives h' = ha". So a trace grows by one firing at a time, and not by a whole round.

**Suppose that each firing of something new is a step.** So at every stage it brings an answer that was not there. Then no two made things have one answer. [Lean, every start: `every_firing_told`]

*How.* Take two different made things. Let the world hold all things up to the size of the larger one, but not the larger one itself. The next firing makes it. Its answer must be new, so it differs from the answer of the other.

So the view tells [x, y] from [y, x], and everything else besides. **Then the view and the record are the same thing.** Nothing may be forgotten.

**The fork.** If a whole round counts as one step, counts are enough and the sign is not forced. I take F20 at its word: one firing, one step. This is a reading and is not forced: by step 90 a count of events needs a schedule that is supplied. [Mine]

## 4. What is supplied now

| For | Supplied |
|---|---|
| The test on three sides | 1. The start: three sides, and one item that joins them. 2. A laboratory reading is a view of this kind |
| Bell's number on two sides | The same two, and one weight for each reply (`SQUARE.md`) |

~~The sign and the counting are off the list.~~ They are what the reading from outside does. So they are one line with the claim about laboratories, and that line stays (`READER.md`).

**What this rests on.** F21 says that the view "belongs to the formulation". So the register does not say that there is one. One can still have a world with no view. Then the decisions hold of the record, but nothing in that world makes a difference to any answer.

## 5. Where it gets harder

**The line about laboratories now carries more.** A view that reads everything is not a laboratory. No instrument reads how a thing was built, down to its first maker.

**And no item can be the reader.** An item's answers add up, so no item tells [x, y] from [y, x]. [Lean: `Disc.no_item_tells`] But a laboratory is made of items, and Bell's test was done inside the world.

**So the question to force is: who reads?** Can anything that is made in the world do what the view does, and how much of it? F21 gives a way in: a trace itself becomes a query.

## 6. How it was checked

- Lean 4.15.0, Mathlib v4.15.0. One file, `Told.lean`, 12 theorems, no gaps, only standard axioms where printed. Theorems 1, 2, 3 and 5 hold for any start and any rule for which two things fire. Theorems 4, 6 and 7 are for one pair.
- One `.obl` file, 7 judgments, all satisfied. Two planted false judgments were rejected. It ran on the stand-in core.
- `every_firing_told` needs that the view tells the start items apart. A stage is any set of made things that holds the start and the makers of all it holds.
- The sign on one pair is that of the words X and Z, which square to one. With words that square to minus one the number of signed meanings is the same, six. I did not count the steps for that case.
- Step 89 had part of this already, and I found it only afterwards: with comparisons only, exactly one step ever happens (`one_step_only`), and a firing is no step exactly when what it makes has a twin (`no_step_iff_twin`).
- F20, F21, F22, the decisions' source (sections 10 and 14o) and steps 51 to 54, 60, 89, 100, 104 and 106 were read, and not rerun.

| File | Holds |
|---|---|
| `Told.lean` | Sections 1 and 3 |
| `U1_what_a_round_adds.obl` | Section 1, meanings and sign |
| `gen.sh` | Writes it |
