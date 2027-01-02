# The short list

Agent-written, Dec 28, 2026. Nineteenth run, by the Obelisk algorithm. It puts the eighteen Ellis runs side by side. No Python. Nothing in the repository was changed. Corrected the same day after the framework session's review: the headline, and four rows of the first table.

**[Lean]** = proved by the kernel. **[.obl]** = decided by `obelisk-lang`. **[Mine]** = my reading. Run numbers are in brackets.

---

## The answer

**Two things are supplied: a start, and that a step has happened.** A start says which items there are, and which of them are other to each other. This is the list of step 63. It holds *given decisions 2, 3 and 4*. The register leaves those three questions open, and Billy closed them. Eighteen runs about Ellis added nothing to this.

**One start is enough for everything below.** Take an endless net of two or more dimensions. Round every place in it there is a whole cell. [Lean: `a_cell_round_every_place`] So the small results and the large ones come from the same start.

**No number of Ellis's universe follows.** What follows is a set of shapes.

---

## 1. Where the other items went

| On the eighteen lists | What it is |
|---|---|
| How many charge planes, three among them. Joint items. The four places and six edges. The tetrahedron. Which net. That it has no end. How many dimensions | **The start.** All of it is read off from which items are linked (steps 56 and 75). So the *three* of the cell is in the start and is not derived |
| "Every item is charged" | **A way of counting.** Firing reads only whether two items are other, and never their charge. So nothing that is made depends on it. Count each start item as charged, and there is exactly one charge for all the rest [Lean, every net: `one_charge`]. Then every item that is made is charged (step 61) |
| One joint item on three planes. "No place is left out" | **Part of the start, or not needed.** Six start items make the whole cell: a place, its three edges, and two of the next places [Lean: `Forget.a_cell_from_six`; .obl: O1] |
| What is called a place, an edge, a loop, matter, curvature. Which silent set is taken, when all are alike | **Names** |
| Decisions 2, 3 and 4 | **Choices among readings that the register admits.** They say what an item is and what a law may read. Every result in section 2 that speaks of "all that is made" uses them |
| Places told by their route | **A reading.** It changes no law, and nothing in section 2 needs it (step 87) |
| Signs. A step that carries. A turn that replaces. Only start items act. A limit on size. Which way round | **Formulations.** Nothing in section 2 needs them |

Neither of the two can go. Without a step nothing is made, and no comparison shows the lack (step 60). And no step tells what the start should be: every net can be one (18).

## 2. What follows

**From any start**

- What is not linked is never joined. What is linked is near in the end (16).
- Links reach twice as far at each depth, and they carry no message (15).
- The same step taken twice leads back, and no comparison shows that it happened. Only the record has a direction: it grows (14).

**Round every place, if the net has two or more dimensions**

- A cell: four places, and an edge for each pair. **Each loop of three edges is the place opposite,** so each place is the sum of its three loops (12).
- Go through the walls, and there are 16 cells. They close up like a sphere, with the same loops everywhere (13).
- A step takes the whole cell from the faces of the tetrahedron to its corners (14).

**In the large, if the net has no end**

- Every distance shrinks by the same factor, one half at each depth. The number of dimensions stays (17).

## 3. Beside Ellis's universe

| | |
|---|---|
| **The same shape** | Time as growth, where the later holds the earlier. A law with three loops at each place, as the energy density has three curvatures (this is the weakest of the likenesses). A closed space with everything spread evenly. One factor for all distances. No direction of time at a higher level, if the law below can be undone (1) |
| **Not given** | Three dimensions (they are put in with the start). Any length or duration. How fast the factor changes. Matter that differs from place to place. A fixed speed of light. Chances |
| **Against him** | His future is open. Here the start decides it. His space expands. Here distances in links shrink. For him a small region has shaped us. Here everything that is linked takes part |

The same shape is not the same thing. Each match is between a pattern of comparisons and a pattern in an equation, and the names on the Obelisk side are mine.

## 4. What I had to take back on the way

- That the law comes and goes by itself in time (7).
- That the least net unrolls into endless space of three directions (8, 9).
- That a step must carry (10).
- That exactly three planes are forced: only "at least three" is, without a reading (12).
- That the cell is a free limit on size, and that a lasting space needs a limit (15, 16, 17).

## 5. The next reduction

Ellis asks of every theory what evidence could show it wrong. My first report said that Obelisk names none. For the universe at large that is still so: there is no length, no duration and no rate. The question to force is: **is there any number here that does not depend on the start, and that a measurement could contradict?** The candidates are few: one half for each depth, three marks on the clock, 16 cells, and three loops at a place. `TEST.md` takes it up. The answer is yes, against what I expected here: Bell's number, which needs no ruler. With signed words alone it is at most 2, and nature gives more. It says nothing about the universe at large.

## 6. How it was checked

- New in this run: `Short.lean` (Mathlib v4.15.0), 4 theorems, no gaps, standard axioms. `O1_one_start.obl`, 15 judgments, all satisfied. A planted false judgment was rejected. It ran on the stand-in core.
- The older results stand in their own reports, with their own checks. I did not run them again here. What the framework session reran is written at the head of each saved report.
- That the lists shrink in this way is my sorting. I read the "supplied" section of each report that has one. Steps 56, 60, 63 and 75 were read in `CHAIN.md`.
