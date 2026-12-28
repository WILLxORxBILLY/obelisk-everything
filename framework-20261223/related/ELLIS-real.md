**Saved by the framework session, Dec 28. Notes before reading:**
- The report matches the sha256 of its latest version as the Ellis session gave it (`f8d2cfd3…`), after `checks/ellis/computed/fix_real_2.pl` (read first) was run here on `6f462d29…`; the result matches. Built here from the first version (`f0289c66…`) by `checks/ellis/computed/fix_real.pl` (each read first; text substitutions only); the result matches.
- Lean: `checks/EllisReal.lean` (Mathlib). All match the session's sha256 and compile here (exit 0, no `sorry`, standard axioms only).
- `.obl`: `checks/ellis/obl/twentyeighth/` holds `X1_two_sources.obl` and the generator(s). Each generator (read before running, text only) rewrites its file byte for byte. `obelisk-lang run` decides every judgment, and a planted false judgment in each file was rejected as unsatisfied (not as a parse error; the output was read). It ran on the stand-in core.
- Limits found by the framework session, taken into the report: The 7.66 bound is Renou and others'; it applies because a separate i per source is the real simulation without the shared rebit; own_i_fails covers one strategy only. Whether any of it enters the chain is Billy's decision.

# Real or complex?

Agent-written, Dec 28, 2026. Twenty-eighth run, by the Obelisk algorithm, in the words of `ELLIS-grounded.md`. No Python. Nothing in the repository was changed. Corrected the same day by the twenty-ninth run (`ONE.md`): point 3 of the answer, and section 5.

The question left by `SHORT.md`: Obelisk counts with whole numbers, which are real. Quantum theory counts with complex numbers. An experiment with two separate sources tells the two apart. On which side is Obelisk?

An **i** is an item J that is silent to what it is used with, and whose word squares to minus one. A **source** makes one record that two far sides share. **Separate** sources have no item in common and no link.

**[Lean]** = proved by the kernel. **[.obl]** = decided by `obelisk-lang`. **[Mine]** = my reading, or a proof by hand.

---

## The answer

1. **If each source has its own i, Obelisk loses.** Then its score is at most 7.66. Measured: **8.09 ± 0.01**. That version is wrong.
2. **If there is one i for all, it passes.** The first port beyond the words already gives 8.4. [Lean: `one_i_passes`]
3. **So one more thing is supplied: one i for all laboratories,** also for sources that have nothing to do with each other. Nothing in two separate starts gives it. [Lean: `the_other_record`, `nothing_tells_the_two_i`; .obl: X1] **Corrected:** in one net that hangs together it need not be supplied. Laboratories can pass the agreement on from one to the next (`ONE.md`).
4. **There is a price.** If this i comes from outside, the claim that far sides always share through a third side loses its support.
5. **It is no new prediction.** With one i the numbers are those of quantum theory.

---

## 1. Why an i is needed

On a bare pair, x, j and y are alike, and each squares to minus one (steps 23 and 64). An answer is plus or minus one, so what is read must square to plus one. Hence none of the three can be read by itself. With an i all three can: J x, J j and J y square to plus one. [Lean: `needs_an_i`]

Step 62 found where the i is: a kept item. So each source can have one.

## 2. The experiment

There are two sources and three places.

- Source one sends to A and to the middle. Source two sends to the middle and to C.
- The middle reads its two parts together. After that A and C share a record, though they never met.
- A reads three letters. C reads directions between the letters.
- The score is the sum of three Bell numbers.

| | Score |
|---|---|
| Fixed answers | at most 6 |
| Real numbers, separate sources | at most 7.66 (a numerical bound, Renou and others 2021) |
| **Measured** (Chen and others 2022) | **8.09 ± 0.01** |
| Complex numbers | up to 6√2 = 8.49 |

## 3. What goes wrong with two i's

**The middle does its work.** It knows whether A's letter and C's letter agree, for all three letters. [Lean: `the_ends_are_joined`; .obl: X1]

**But A reads with J₁, and C reads with J₂.** So the product of their answers has one factor too many, the answer of J₁ J₂. It is the same for all three letters. [Lean: `the_ends_read_with_their_own`]

**And that answer is open.** For every record there is another one in which J₁ J₂ is turned round and all else is the same. [Lean, every group of words: `the_other_record`] The item that J₂ is other to makes the change. It is silent to all that the sources keep of the pairs, and to all that the middle reads of them. [Lean: `nothing_tells_the_two_i`; .obl: X1]

This is the mirror of `READER.md` again. Each start can say "plus i". No two separate starts can say whether they mean the same one.

**What is lost.** Half of the time all three products are turned round. Let the middle read J₁ J₂ as well. Then it sees when this happens, but it has only four words to answer with, and these put right two letters of the three. [Lean: `two_of_three`] The best score in this way is 4 + 2√2 = 6.83. [Lean, all directions: `own_i_fails`]

*Is there a better way?* Perhaps. But none gets above 7.66. An i of its own for each source is the usual way to imitate complex numbers with real ones, but without the one part that all sides must share. Renou and others show just this: separate sources cannot share that part. So their bound covers this version. I did not recompute the bound.

## 4. With one i

If A and C read with the same J, nothing is left over. [Lean: `one_i_nothing_open`; .obl: X1] All three letters come out right.

| Port that C uses | Score |
|---|---|
| (1, 2) and (2, 1), the first beyond the words | 42/5 = 8.4 |
| (5, 2) and (2, 5) | 246/29 = 8.483 |

[Lean: `one_i_passes`]

## 5. What this does to the list

**The one i can be had in two ways.**

| | What it is | What it costs |
|---|---|---|
| **An item** | One item, silent to all that is read, and the same one for every laboratory | In one endless net there are many such items. Nothing singles one out (decision 3). So the choice is supplied |
| **From outside** | A number that comes with the reading | Step 92 needs "no i from outside" for its claim that bare pairs meet in threes. Then two pairs can meet directly |

~~Either way one line is added.~~ `ONE.md` finds a third way, which adds none: many i's in agreement. It also shows that the first way cannot work, since no item is silent to everything.

**So `JOINT.md` has a weaker place now.** It said that a shared record always has a third side, under step 92's conditions. If nature's i comes from outside, nature does not meet them. That sources seem to give shared pairs with no third part in sight fits this. [Mine]

**What stands: the test on three sides.** It has one source, and that source can give each side its own i. I checked it again on bare pairs, where every letter squares to minus one. The minus is still there. [Lean: `three_sides_stand`]

## 6. The way out for one start

Obelisk's own start is one net, in which everything hangs together. In it no two sources are fully separate. They may share a record of their i's from the common past. Renou and others name this gap themselves: "a quantum state shared by the three parties as a result of a past quantum interaction".

**So one start is not refuted. Separate starts without a common i are.** But the way out has a price as well: the agreement on i would have to hold between any two sources anywhere.

*About the experiment.* The four parts sat in a row on one chip. That the two sources are independent is assumed. I read only this experiment.

## 7. The next reduction

What could be the same for everything, and have two directions? The register has one such thing: the record grows, and "the order sign is the order of firing" (step 26f). In quantum theory, to change i into −i goes with turning time round.

Ellis has the same problem with the direction of time. To have it "everywhere in a consistent way", he says, it needs "some coordinating mechanism ensuring it is the same everywhere in a connected spacetime domain". His answer: "The direction of time must be derived by a top-down process from cosmological to local scales." (arXiv:1302.7291, sections 3.2.4 and 3.3)

**So the question to force is: is the one i the one direction of time?** If it is, the fourth line falls into the second: a step has happened.

## 8. How it was checked

- Lean 4.15.0, Mathlib v4.15.0. One file, `Real.lean`, 10 theorems, no gaps, only standard axioms where printed. `the_other_record` holds for every group of words. The theorems on the two sources are for the pairs of this experiment.
- One `.obl` file, 6 judgments, all satisfied. A planted false judgment was rejected. It ran on the stand-in core. It works by twos.
- `own_i_fails` covers one way to play, with any directions. It is not the bound of 7.66.
- Read: Renou and others, arXiv:2101.10873v2 (main text and parts of the appendix). Chen and others, arXiv:2103.08123v3. Steps 23, 26f, 28, 62, 64 and 92 were read, and not rerun.
- That i and the direction of time go together in quantum theory is general knowledge. Ellis, arXiv:1302.7291v2, was read in part.

| File | Holds |
|---|---|
| `Real.lean` | Sections 1, 3, 4 and 5 |
| `X1_two_sources.obl` | Section 3, and the last judgment for section 4 |
| `gen.sh` | Writes it |
