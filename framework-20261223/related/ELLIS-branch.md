**Saved by the framework session, Dec 29. Notes before reading:**
- The report matches the sha256 the Ellis session gave (`9d3f3752…`), after `checks/ellis/computed/fix_branch.pl` (read first) was run here on `57f2f63a…`; the result matches. It was written at Billy's second "Force the start net".
- Lean: `checks/EllisBranch.lean` (the report's `Net.lean`, renamed since `ELLIS-net.md` exists; Mathlib v4.15.0). It matches the session's sha256 (`3316a603…`, with `copies_do_not_help` and `adds_up` added) and compiles here (exit 0, no `sorry`, standard axioms only).
- `.obl`: `checks/ellis/obl/thirtysecond/` holds `D1_branch.obl` and its generator, which (read first, text only) rewrites it byte for byte. `obelisk-lang run` decides all 6 judgments, and a planted false judgment was rejected as unsatisfied (not as a parse error). It ran on the stand-in core.
- Program: `checks/ellis/computed/nets6.lean` (read first) was run here with `lean --run` (157 s) and printed the report's counts: 112 linked nets up to names, 32 carry the test, all making 36; the other 80 make 48, 40, 30 or 21.
- The framework session's review is worked into this version: rows with copies (any number, any length) are now covered in Lean by `copies_do_not_help` (`checks/ellis/computed/branch_rows.py`, written here, agrees for 6 to 9 items); section 3 is written out on paper; section 4 names that the start means everything supplied, disclosures included. Whether any of it enters the chain is Billy's decision.

# What nature says about the start net

Agent-written, Dec 29, 2026. Thirty-second run, by the Obelisk algorithm, in the words of `ELLIS-grounded.md`. No Python. Nothing in the repository was changed. Corrected the same day after the framework session's review: point 2 of the answer, and sections 2, 3, 4 and 6.

Billy asked for the second time: "Force the start net". The eighteenth run (`START.md`) answered: any net can be the start. Since then a measurement has come in. Three photons pass the test on three sides (`JOINT.md`), and that test needs one item that joins three sides. Which nets can give that?

A **row** is a net in which each item is linked with the next one only. An item **joins three sides** if it is other to three items that are silent to each other and that other items tell apart. A net **carries the test** if firing makes such an item, with the letters of the three sides.

**[Lean]** = proved by the kernel. **[.obl]** = decided by `obelisk-lang`. **[Program]** = counted by a compiled Lean program. **[Mine]** = my reading, or a proof by hand.

---

## The answer

1. **The register alone still admits every net.** That stands.
2. **Nature does not. No plain row can be the start,** however long, and also not an endless one. [Lean, every length: `a_row_never_joins_three`] Here the start means all items that are supplied, also by a disclosure (section 4). `START.md` found that the least endless net is a row. That one is ruled out.
3. **The net must branch.** The least net that passes has six items: five in a row, and a sixth at the middle one. That is the start of a cell.
4. **And the least start is one kind only.** Of the 112 linked nets of six items, 32 carry the test. All 32 make the same 36 items, up to names: every charged item of three bare pairs. The other 80 make 21, 30, 40 or 48. [Program]
5. **For an endless start nothing is left to choose in the finished world.** Every endless net that passes ends as the same world, under three conditions. [Mine, on paper, with a theorem from the literature]
6. **The number of dimensions is still not forced.** An endless row with one branch passes, and so do a sheet and a cube.

---

## 1. Why a row fails

Put points on a line. Let each start item be the pair of two neighbouring points. Two pairs are other when they have exactly one point in common. That is the net of a row. [Lean: `row_net`]

**Firing makes only pairs.** Take {1, 2} and {2, 3}. They have one point in common, and they make {1, 3}. So every item ever made is a pair of two points. [Lean, every length: `only_pairs`]

**A pair has only two points.** To be other to three items that are silent to each other, it would have to share a point with each of them. Those three have no point in common. So it would need three points. [Lean: `a_row_never_joins_three`]

*An example.* In a row, the second and the sixth item together would be other to the first, the third and the fifth. But the second and the sixth are silent to each other, so they never fire. [.obl: D1]

## 2. What passes

With one more item at the middle of a row of five, the middle item joins three sides at once. [.obl: D1] This is the net that the runs on the cell found: `a_cell_from_six`.

| Items made from six | Nets up to names | Carry the test |
|---|---|---|
| **36** | **32** | **yes, all** |
| 21, 30, 40 or 48 | 80 | no |

[Program: all 112 linked nets of six items. With fewer than six the test is not possible, since three sides have six letters.]

**Why there is one kind.** Every linked net can be turned into a tree by firing (Brown and Humphries 1986, as in steps 110 and 116). If the tree holds this net of six, firing makes every charged item that is not silent. If not, the net turns into a row whose last item is copied. Such a row fails too, for any number of copies of any item, and for every length. [Lean: `copies_do_not_help`] In the picture of section 1 a copy is a second item with the same two points. The two share both points, so they are silent to each other, and they are other to the same items.

**So: a linked net carries the test exactly when it holds a cell's start, after some firing.** [Mine, from the theorem of Brown and Humphries and `copies_do_not_help`]

## 3. The endless start

Take an endless net. Let it hang together, let it hold a cell's start, and let no sum of its items be silent to everything.

- Then firing makes every charged item. Take one. Enlarge a finite part of the net until it holds this item, the cell, an item that is other to this one, and the links between them. In that part the item is not silent, and the theorem of section 2 applies.
- The frame splits into endlessly many pairs that are silent to each other, one after the other. Each pair is a bare one or a disclosed one.
- By step 98 two bare pairs can be traded for two disclosed ones. If there are endlessly many bare pairs, trade them all, two by two: only disclosed pairs are left. If the number of bare pairs is finite and even, do the same. If it is odd, first trade endlessly many disclosed pairs for bare ones, and then all of them back. So every such frame is endlessly many disclosed pairs, and there is only one.

**So a sheet, a cube and an endless row with one branch all end as the same world.** No comparison can tell them apart. `START.md` had this for eight items, and here it is for endless nets. [Mine, on paper. It is not in Lean]

**What still tells them apart is the record:** which items were there first, and how far apart they were.

## 4. What this rests on

- **That three sides need one joining item.** This is run 23, under the conditions of step 92: bare pairs, a reading of the sign, and no i from outside.
- **That the start means everything supplied.** A disclosure supplies new items (step 59, `DISCLOSED.md`). So one could begin with a row, and let a disclosure bring the joining item later. No comparison tells that from a larger start. If one counts only the first items as the start, a row is still possible, and the join is then supplied by the disclosure.
- **That the experiment is read in this way.** Erven and others (2014) got 2.77 ± 0.08, and they assumed a fair sample. That a laboratory reads the register is a claim about nature.
- **That comparisons say yes or no.** `COUNT.md` found that nature asks for a comparison that counts as well. With counts more pairs fire, and then a row may make more than pairs. I have not looked at that.

## 5. What it means

| | Before | Now |
|---|---|---|
| Which nets the register admits | all | all |
| Which nets nature admits | not asked | those that hang together (`ONE.md`) and hold a cell's start |
| The least | one pair, or an endless row | **six items, one kind** |
| Three dimensions | supplied | supplied. Only the plain row is out |

**For Ellis:** his space has three dimensions, and nothing here gives them. But the cell, on which the runs about his three curvatures rest, is no longer only one start among many. It is the least that nature admits. [Mine]

**The next reduction.** The proof of section 1 lives on yes or no. So the question from `COUNT.md` is now the more pressing one: **which results stand when the comparison counts, and does a row still fail?**

## 6. How it was checked

- Lean 4.15.0, Mathlib v4.15.0. One file, `Net.lean`, 6 theorems, no gaps, only standard axioms where printed.
- One `.obl` file, 6 judgments, all satisfied. A planted false judgment was rejected. It ran on the stand-in core.
- The program goes through all 32,768 nets on six named items. 26,704 of them are linked, and 11,097 of those carry the test.
- The five numbers of made items (21, 30, 36, 40 and 48) fit the five kinds that step 110 counts for six items.
- `START.md` had seen part of this: no plain row of six holds a cell, and five in a row with a sixth at the middle do. New here are the proof for every length, the count of all nets of six, and that a measurement asks for it.
- Brown and Humphries was not read for this run. I use it as steps 110 and 116 give it.

| File | Holds |
|---|---|
| `Net.lean` | Section 1, and the copies of section 2 |
| `D1_branch.obl` | The example of section 1, and the branch |
| `nets6.lean` | The program of section 2 |
| `gen.sh` | Writes D1 |
