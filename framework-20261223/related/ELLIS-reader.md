**Saved by the framework session, Dec 28. Notes before reading:**
- The report matches the sha256 of its latest version as the Ellis session gave it (`78f79e73…`).
- Lean: `checks/EllisReader.lean` (Mathlib). All match the session's sha256 and compile here (exit 0, no `sorry`, standard axioms only).
- `.obl`: `checks/ellis/obl/twentysixth/` holds `V1_reader_inside.obl`, `V2_the_minus.obl` and the generator(s). Each generator (read before running, text only) rewrites its file byte for byte. `obelisk-lang run` decides every judgment, and a planted false judgment in each file was rejected as unsatisfied (not as a parse error; the output was read). It ran on the stand-in core.
- Limits found by the framework session, taken into the report: That a laboratory answer is D7's recover is a reading; the_cut_can_be_moved uses step 64's multiplying answers; an inside reader of order needs a formulation in which a turn changes its probe (step 83). Whether any of it enters the chain is Billy's decision.

# Who reads?

Agent-written, Dec 28, 2026. Twenty-sixth run, by the Obelisk algorithm, in the words of `ELLIS-grounded.md`. No Python. Nothing in the repository was changed.

The question left by `READ.md`: something must read how things were made, and the test on three sides needs the order sign. No item's answers can tell [x, y] from [y, x]. But laboratories are made of items. So who reads?

A **turn** by a changes an item p to p + a, if a and p are other (F18). A **probe** is an item that is turned and then compared. The **minus** is what tells a word from its opposite, as with X Z and Z X.

**[Lean]** = proved by the kernel. **[.obl]** = decided by `obelisk-lang`. **[Mine]** = my reading, or a proof by hand.

---

## The answer

1. **A reader inside the world can tell who was first.** Let the two makers act on a probe, one after the other. Then compare. The result shows the order. [Lean, every frame: `who_was_first`; .obl: V1]
2. **No reader inside can tell the minus of a finished thing.** Not by any comparison, after any turns, and not by any function of comparisons, linear or not. [Lean: `no_function_sees_it`]
3. **Passing it on does not help.** Each new reader takes the minus over and cannot show it either. [Lean: `passing_on`]
4. **So the reader of the minus is not an item, and no chain of items.** The register has one place for it: `recover(record, query)`, which D7 calls an "external judgment".
5. **This is the cut of quantum theory,** between what is measured and what measures. It cannot be taken off the list from inside.
6. **`READ.md` said too much.** The sign is still supplied. But it is one line together with the claim about laboratories, not two.

---

## 1. A reader inside

Take x and j, other to each other, and a probe p.

- First x acts on p, then j. Or first j, then x.
- The two results differ exactly when p is other to at least one of the two makers.
- The makers themselves can read the difference: x sees it when x and p are other, and j sees it when j and p are other. [Lean: `who_was_first`]
- If x and j are silent to each other, there is no order to see. [Lean: `silent_makers`]

This is F21 at work: "Trace becomes a query". Nothing is supplied for the reading itself, only comparison and turn. Step 26f had the same fact from the other side: "The order sign is the order of firing."

**For such a reader every turn is a step, without end,** though it has only a limited number of states. [Lean: `every_turn_is_a_step`] A clock hand does the same: few places, and never a last tick.

*What it costs.* A probe that is changed and not kept needs a formulation (step 83). And an order needs something that fires one before the other. In the bare register both orders fire, so there is nothing to tell.

## 2. What stays dark inside

When the thing is finished, only its word is left. X Z and Z X are opposite words. Every word that is compared with them answers both alike. [.obl: V2]

**This holds whatever is done first.** Take any reversible change that keeps products and the minus. Turns are of this kind. After it, all comparisons are still the same for w and for minus w. [Lean, every group of words: `no_comparison_sees_the_minus`]

**There is a reason.** Going round w with a word c that is other to it changes w to minus w, and keeps every comparison. [Lean: `mirror`] So plus and minus are mirror images. Inside, it is no fact which one is which. Steps 26e, 81 and 100 say this for comparisons alone.

**Suppose a second item reads the first, and a third the second.** The last one carries the minus, and its comparisons do not show it. [Lean: `passing_on`]

## 3. Where the reader is

The test on three sides asks whether answers of finished words agree or are opposite. By section 2 nothing inside gives that.

D7 names what the register has besides queries: "one external judgment: `recover(record, query)`". Its own comment says that it "judges programs and is not itself a query, so it cannot appear inside `q`". F21 says of the view that it "belongs to the formulation".

**So the register itself puts the reader outside.** [Mine: that a laboratory answer is such a judgment]

**It does not matter where the outside begins.** Let a chain of readers stand ready at plus. Then the last of them has the same answer as the thing itself. [Lean: `the_cut_can_be_moved`] In quantum theory this is well known: the cut can be moved along the chain, but not removed.

## 4. Beside Ellis

Ellis takes up this question in "On the limits of quantum theory" (arXiv:1108.5261).

| Ellis | Here |
|---|---|
| An apparatus is made when "linearly acting quantum systems are assembled in a non-linear way" | **Not enough, in the register.** A non-linear function of comparisons is still a function of comparisons, and the minus is in none of them [Lean: `no_function_sees_it`] |
| This "does not of course solve the issue of what if anything determines the specific outcome" | The same here |
| Measurement is an effect of the context, from above | **Near.** The reading comes from outside the items. But the register does not say that it comes from a larger thing made of items |

*Be fair to him.* He speaks of real detectors, with thresholds and loss. My theorem covers anything that is computed from comparisons. It does not cover a law that reads the minus itself. Such a law would have to be supplied, and decision 4 excludes it for the bare register. [Mine]

## 5. What is supplied now

| For | Supplied |
|---|---|
| The test on three sides | 1. The start. 2. A reading from outside that tells a word from its opposite. That is what a laboratory answer is |
| Bell's number on two sides | The same two. The outside reading also counts (`PORT.md`), and each reply has one weight (`SQUARE.md`) |

**Line 2 cannot be derived from inside.** It is the first line of these lists for which I can show that. All others that fell were read off from the start or from the decisions.

**What this says about nature.** It is no new prediction. It says that Obelisk does not solve the measurement problem of quantum theory. It has the same gap, in the same place.

**The next piece of work is the short list itself.** `SHORT.md` stands at the nineteenth run. Seven runs have changed it since.

## 6. How it was checked

- Lean 4.15.0, Mathlib v4.15.0. One file, `Reader.lean`, 11 theorems, no gaps, only standard axioms where printed. Section 1 holds for every frame, and section 2 for every group of words with a minus that swaps freely.
- Two `.obl` files, 5 and 3 judgments, all satisfied. A planted false judgment in each was rejected. They ran on the stand-in core.
- `the_cut_can_be_moved` takes answers that multiply (step 64), for words that are all kept.
- D7, F18 to F22 and steps 26e, 26f, 81, 83, 89 and 100 were read, and not rerun. Ellis's paper was read in the version arXiv:1108.5261v4, sections 2, 3, 6 and 7 in part.
- That a chain of measuring devices does not end by itself is von Neumann's (1932). I did not read him for this run.

| File | Holds |
|---|---|
| `Reader.lean` | Sections 1 to 3 |
| `V1_reader_inside.obl` | Section 1 |
| `V2_the_minus.obl` | Section 2 |
| `gen.sh` | Writes them |
