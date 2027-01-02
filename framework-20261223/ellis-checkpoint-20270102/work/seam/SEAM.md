# How do a fine part and a coarse part of space join?

Agent-written, Dec 31, 2026. Sixty-third run, by the Obelisk algorithm, in the words of `ELLIS-grounded.md`. No Python. Nothing in the repository was changed. Corrected the same day, after a review: the answer and sections 1, 4, 5 and 8. **For the cube net with five cells points 1 and 4 of the answer no longer hold** (`THIRDS.md`, 69): there a part can be made finer in thirds, and the cells do not get thinner from round to round.

The question left by `WAY.md`: all of space can halve its links together. But space is not alike everywhere, so some parts must get finer sooner than others. How do they join?

Sections 1 to 3 are about the register's own acts, on a net that was chosen. Lengths, and with them sections 4 and 5, belong to the added formulation. Whether to keep that is Billy's to say.

**[Lean]** = proved by the kernel. **[.obl]** = decided by `obelisk-lang`. **[Program]** = run by a compiled Lean program. **[Mine]** = my reading, or a proof by hand.

---

## The answer

1. **A part cannot be halved with the links that the fine net itself has.** Across the face only 14 of 74 links still read right. [Program]
2. **A sheet of new places cannot have a rim.** But it can close on itself, and then it can go in anywhere. The least one goes round a single cell: four new places, by four acts. [Lean: `no_rim`, `closed_sheet`, `one_act`; .obl: Q1, Q2]
3. **The least way is still the linked pair of `WAY.md`.** Pairs go in where links are too long, and nowhere else. All old places then read right, on both sides and across. [Program] So there is no seam to mend. It is only the place where pairs stopped going in.
4. **The cells stay fairly healthy if the places may move,** through the first halvings. They get thinner all the same, and it is the pairs that do it, not the seam. The loss gets smaller with each halving. If it ends is not shown. [Program]

---

## 1. Why a part cannot simply be halved

The program took the plain net of 6 × 6 × 6 places and made the inner 2 × 2 × 2 places into blocks of eight. Inside, all 38 links read right. Across the face only 14 of 74 do. [Program: `part.lean`]

This holds for one rule: each whole neighbour is linked to every new place that would be next to it, had all been halved. The count by twos alone does not forbid a halved part. If each whole neighbour had an odd number of links, all would read right. But then the fine net would not have its own links. Pairs and closed sheets (sections 2 and 3) give both.

The reason is short. Let the old place a become two new ones, and let its neighbour c stay whole. If c is next to both, a no longer reads c: twice is nothing. [Lean: `no_rim`; .obl: Q2] An old place that stays whole at the face sees four new ones, or two, and that is even. Only at the corners it sees one.

In `WAY.md` a whole sheet went in without trouble, since there each neighbour in the sheet is cut too. So the trouble is the rim of the sheet, and only that.

## 2. A sheet that closes

So let the sheet have no rim. Take any part of space, a ball or a single cell, and take the places on its border. Each of them becomes two, an outer one and an inner one. Between the two layers there are new cells. Then every old link is of one of three kinds:

- outside only: it is there once;
- inside only: it is there once;
- in the sheet: it is there twice, outside and inside, and there is one slanting link between the layers. That makes three.

All these are odd. **So all old places read as before.** [Lean: `closed_sheet`] It takes one act and one spare item for each place of the sheet. [Lean: `one_act`]

The least closed sheet goes round one cell. Its four corners become eight, and there is a small cell inside the old one. [.obl: Q1, all ten places against all ten]

## 3. Pairs do it with less

A linked pair goes in on one link by two acts, and nobody else notices (`WAY.md`). It needs no sheet and has no rim. So one can put pairs in just where one wants. The part with many pairs is fine and the part without them is coarse.

By the rule of the least that is the answer: two spare items and two acts, against four or more. With the rule of room (`UNFOLD.md`) it reads: **where a link is too long, a linked pair goes in on it.**

## 4. How the cells fare

In `WAY.md` pairs made very thin cells. There each new cell was a flat piece of an old one, and nothing moved. Now the places may move: after each cut the places near it shift a little, so that the worst cell round each gets better. That rule is mine. It is not the law of the store.

The start is a box of 729 places. In a ball round the middle no link may be longer than the limit. "Shape" is 1 for the regular cell. In the start all cells have 0.27. [Program: `shell.lean`]

| New places | Longest link asked for in the middle | Places in the end | Worst shape | Mean shape | Old pairs that read wrong (the start has 4,184 links) |
|---|---|---|---|---|---|
| **Pairs** | 0.95 (reached 0.99) | 1,505 | 0.11 | 0.21 | **0** |
| **Pairs** | 0.5 (reached 0.56) | 1,707 | 0.06 | 0.19 | **0** |
| **Pairs** | 0.25 (reached 0.29) | 2,529 | 0.04 | 0.16 | **0** |
| One alone | 0.95 (reached 1.02) | 1,084 | 0.19 | 0.26 | 164 |
| One alone | 0.5 (reached 0.65) | 1,211 | 0.11 | 0.24 | 44 |
| One alone | 0.25 (reached 0.33) | 1,629 | 0.06 | 0.20 | 11 |
| Closed sheets, each round one link | 0.95 (reached 1.17) | 4,931 | 0.01 | 0.10 | **0** |

(After the last cut all places move once more, so the longest link can end a little above the limit.)

- **Pairs and closed sheets read right in every case here. One alone does in none.** That is `WAY.md` and section 2 at work.
- With places that move, pairs do much better than before: the worst cell in the box was 0.010 there, and is 0.11 here.
- **But each halving makes the cells thinner.** I let the places move six to ten times as long, and that did not stop it.
- **It is the pairs, and not the seam.** A review asked for this test. Count only the cells in the inner half of the fine ball, far from the change between fine and coarse:

| New places | Limit | Cells counted | Worst shape | Mean shape |
|---|---|---|---|---|
| (the start) | | | 0.27 | 0.27 |
| Pairs | 0.95, larger ball | 1,131 | 0.11 | 0.17 |
| Pairs | 0.5 | 593 | 0.08 | 0.16 |
| Pairs | 0.25 | 1,147 | 0.07 | 0.15 |
| Pairs | 0.14 (stopped at 0.24) | 1,472 | 0.05 | 0.14 |
| One alone | 0.95, larger ball | 476 | 0.20 | 0.28 |
| One alone | 0.25 | 616 | 0.08 | 0.19 |

  At the first step one alone keeps the cells as they were, and pairs do not. After that the mean falls by less each time: 0.10, 0.02, 0.01, 0.01. So it may come to rest near 0.14. That is not shown.
- Without any moving the worst cell is 0.002 at the first step already. So the moving is needed.
- Small sheets make many places and thin cells. They are not the way.

## 5. What a closed sheet is good for: a heavy body

Round a heavy body only the way outward is longer than flat space says. The ways along each shell are not (`SHELLS.md`, 54). A closed sheet round the body does just that: one more layer outward, and nothing new along the shell. [Mine]

From the edge of the sun to us the way is about 8 km longer than flat space says. [By hand: half of 2.95 km, times the logarithm of 215] So there are as many shells more as links go into 8 km. If a link is as short as Planck's length, that is about 5 times 10 to the power 38.

The program put four closed sheets round the middle of the box, one in the other. All 4,184 links read right. But the box is flat and has no room for them, so the cells there were crushed, one of them inside out. So that run shows that the net reads right, and not that it is a real cutting-up of space. With the lengths of a heavy body there is room. That I did not run.

## 6. What this corrects

- **`WAY.md` said:** "the least way that keeps space healthy is: all links are halved together". That still is the only way shown here that keeps the cells just as they were. But it is not the least that works. Pairs work too, at least through the first halvings, and they work where space is not alike.
- **I began this run in the belief that closed sheets were the answer.** They read right, but pairs need less and give better cells.

## 7. Beside Ellis and others

- **Ellis and T. Buchert (2005)** name the "Swiss–Cheese universe models": round holes with heavy bodies, in a space that grows. In Einstein's theory such parts join only if the lengths fit at the border. Here the *net* joins without any condition. That the *lengths* do too is not shown.
- **Those who cut space into cells for computing** call the trouble of section 1 hanging nodes. J. Bey (1995) mends it by special cuts on the coarse side. S. Mitchell and T. Tautges (1995) put closed sheets into nets of blocks and call it pillowing. New here is only the count by twos: it forbids the one place in the middle, and lets pairs and closed sheets through. [By their records and from memory]

## 8. What is not shown

- If the cells stay healthy through many halvings, or if the mean comes to rest. Space as we see it would need about 205 of them.
- That the law of the store moves the places in a way that helps.
- What a pair leaves behind when it is born. `UNFOLD.md` has it for one place in a row.
- That there is a spare pair with the right links wherever one is needed. As before the start must hold it.

## 9. The next reduction

The net now goes over from coarse to fine without loss: what is compared comes out the same. But the lengths have a law of their own, the store. **So the question to force is: does the law of the lengths come out the same on the coarse net as on the fine one?** Ellis and Buchert warn that in general it does not.

## 10. How it was checked

- `Seam.lean`: 4 theorems, Lean 4.15.0 with Mathlib. No gaps, only the standard axioms.
- Two `.obl` files, 12 judgments (10 and 2), all satisfied. A planted false copy of each was rejected. They ran on the stand-in core.
- `part.lean` runs in a second, `shell.lean` in half a minute to a minute for each line of the table.
- Papers: G. F. R. Ellis and T. Buchert, Phys. Lett. A 347, 38 (2005), arXiv:gr-qc/0506106, read in part. J. Bey, Computing 55, 355 (1995); S. A. Mitchell and T. J. Tautges, "Pillowing doublets" (1995): from memory.

| File | Holds |
|---|---|
| `Seam.lean` | No rim, the closed sheet, one act for each place |
| `Q1_round_one_cell.obl` | The least closed sheet |
| `Q2_no_rim.obl` | A sheet with a rim loses a link |
| `part.lean` | The count of section 1 |
| `shell.lean` | The table of section 4, and the four sheets of section 5 |
| `gen.sh` | Writes Q1 and Q2 |
