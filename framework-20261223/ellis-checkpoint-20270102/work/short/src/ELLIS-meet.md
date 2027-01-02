**Saved by the framework session, Dec 28. Notes before reading:**
- The report matches the sha256 the session gave (`5e530edf…`). It was written at Billy's "force how cells meet", and corrected the same day after the framework session's attack. It is built here from the first version (`1a79966d…`, matched) by `checks/ellis/computed/fix_meet_md.pl` (read first; text substitutions only).
- Lean: `checks/EllisMeet.lean` (Mathlib v4.15.0; built from the first version `136e2c7a…` by `fix_meet_lean.pl`, which adds `frame_is_the_cell`; matches `98152c53…`) and `checks/EllisCells.lean` (core, 12 s). Both compile (exit 0, no `sorry`, standard axioms only).
- `.obl`: `checks/ellis/obl/thirteenth/` holds M1 and its generator. `gen.sh` (read before running, text only) rewrites M1 byte for byte. `obelisk-lang run` decides all 23 judgments, and a planted false judgment is rejected (exit 2). It ran on the stand-in core.
- Limits: the 16 cells are reached by turning by places, so the sphere is the shape of how cells share walls, made of 24 edge items; of places there are four. "Share a wall" means three places and three edges; cells meeting only at an edge or a place were not studied. The comparisons with Einstein (1917), Collins and Williams (1973) and Ellis and Schreiber (1986) are by shape only. Whether any of it enters the chain is Billy's decision.

# How cells meet

Agent-written, Dec 28, 2026. Thirteenth run, by the Obelisk algorithm, in the words of `ELLIS-grounded.md`. No Python. Nothing in the repository was changed.

The question left by `ELLIS-three.md`: how can two cells share a triangle, and does the law still hold where they meet?

A **cell** is one tetrahedron of `ELLIS-three.md`: four places, and one charged edge for each pair of them. A **wall** is a triangle that two cells share: three places and the three edges between them.

**[Lean]** = proved by the kernel. **[.obl]** = decided by `obelisk-lang`. **[Mine]** = my reading, or a proof by hand.

---

## The answer

1. **There is only one way to meet.** The cell on the far side of a wall is the first cell, turned by the place opposite the wall. Nothing is chosen, and nothing new is supplied.
2. **The far place is the same place.** Go through any wall, and the fourth corner is the corner that you left behind.
3. **So space closes.** There are 16 cells. Each has four walls, and each wall has a cell on both sides. No wall is left open.
4. **The law holds in all 16.** The loops are the same four items in every cell.
5. **What this does not give:** a large space. However many cells are joined through walls, there are four places.

---

## 1. The far place is forced

In a cell, the three edges round a triangle add up to the place opposite. [Lean: `loop`, now for all four triangles of any cell, each cell in its own frame] A cell's own frame is exactly its three planes. Nothing else fits in it. [Lean: `frame_is_the_cell`]

Two cells that share a wall share those three edges. So the sum is the same, and **the place opposite is the same item in both cells.** [Lean: `same_far_place`; .obl: M1]

This does not depend on how many charge planes there are. In every frame, a chain of cells, each joined to the next through a wall, has the same four places all along. [Lean: `four_places_for_ever`]

## 2. The far cell is forced

Only the three edges at the far corner can be different. Let e be one of them in the first cell, and f the same one in the second cell.

- **All three change by one and the same item.** [Lean: `one_bit`]
- **There are two cases, and the comparison of e with f says which.** If e and f are silent, the change is seen by no item of the two cells. By F7 it is "neither", and the two cells are one cell. If e and f are other, the change is the far place itself, and again nothing else that anybody sees. [Lean: `one_bit`, `other_side`]

> **So the second cell is the first one turned by the far place: f = e + p.** That is the turn of F18.

- The turn keeps the wall and all four places, and it moves only the three edges at the far corner. [Lean: `through_is_a_turn`; .obl: M1]
- **Firing makes the new edges.** The far place is other to each edge that ends at it. Fire the two, and the edge on the other side comes out. [Lean: `through_is_a_turn`; .obl: M1] So the next cell does not have to be supplied.
- With more than three planes, two cells could also differ by something uncharged that neither of them sees. [Lean: `one_bit`] That is more than the four conditions of `ELLIS-three.md` allow, and it still gives no new place.

## 3. The shape

Go on through every wall.

| | How many | Checked |
|---|---|---|
| Cells | 16 | [Lean: `the_shape`] |
| Walls | 32, each with two cells | [Lean: `two_at_a_triangle`] |
| Edges | 24, each with four cells in a ring round it | [Lean: `the_shape`, `ring_of_four`] |
| Places | 4 | |

- **The order of the walls does not matter, and the same wall twice leads back.** [Lean: `order_is_free`; .obl: M1]
- **The farthest cell is four walls away.** All its edges are different, and its four places are the same. [Lean: `farthest`]
- **Each place has two sides.** Going through the wall opposite a place takes you to its other side. A cell is one choice of side for each place: 2 · 2 · 2 · 2 = 16. An edge is told by the sides at its two ends. [Lean: `the_shape`]

This is a known shape. Count the two sides of each place as two corners. Then the 16 cells are the surface of the *16-cell*, one of the regular solids of four dimensions, and that surface is a three-dimensional sphere. [Mine; the shape is standard]

**But no item tells the two sides of a place apart.** The place is one item with one row (F7). Only the edges at it are different. So by meaning, the opposite corners of the sphere are one place, and two parts of space touch there.

So the sphere is the shape of how the 16 cells share walls. It is made of 24 edges, which are 24 different items. It is not a shape of places. Of places there are four. (The framework session asked for this to be said.)

## 4. The law where cells meet

- **It holds in every cell.** Each place is the sum of its three loops, as in `ELLIS-three.md`.
- **The loops do not change through a wall.** The loop opposite the place p is p, in all 16 cells. [Lean: `same_loops`]
- So in the reading of `ELLIS-three.md`, where loops are curvature and places are matter, both are the same everywhere. No cell differs from another. [Mine]

## 5. Beside Ellis and Einstein

| Known | Here |
|---|---|
| Einstein's first world model (1917): space is a three-dimensional sphere with matter spread evenly | The 16 cells close up as a sphere, and the loops are the same in all of them |
| Collins and Williams (1973) built closed model universes from 5, 16 or 600 tetrahedra | 16 is forced |
| Ellis and Schreiber (1986), small universes: space is so small that one source is seen as several images | Through any wall, you meet the same place again |

*Where it fails.* The match is in shape only. Those models have sizes, and they change in time. Here there is no size, no distance and no time. In a small universe the images can be told apart by their direction and age. Here nothing tells the two sides of a place apart.

## 6. What is supplied

Nothing new. The list is the one of `ELLIS-three.md`: one joint item on three planes, the four conditions, and the names. Which of the two cells you are in is not told by any place. It shows only when an edge of one is compared with the same edge of the other.

**What is left over.** Three planes hold 36 charged items: 4 places, 24 edges, and 8 more. The 8 come from the only thing in a cell that has not fired yet:

- Opposite edges are other to each other. Fired, they make an item that is other to **all four** places. [Lean: `opposite_edges_fire`]
- The turn by that item moves all four places at once, to four new places. [Lean: `opposite_edges_fire`]

Going through walls never moves a place. This does, and it moves the whole space in one step.

**The next reduction: is that a step of time?** The question to force is: does this step have an order, and does it come back to where it started? `TIME.md` takes it up.

## 7. How it was checked

- Lean 4.15.0. Two files, 19 theorems, no gaps, only standard axioms where printed. `Meet` uses Mathlib v4.15.0 and lists no cases of profiles. `Cells` is core only.
- One `.obl` file, 23 judgments, all satisfied. A planted false judgment was rejected. It ran on the stand-in core.
- That the 16 cells are all the cells on these four places is from `Three.lean` (`loops_are_places`, `sixteen_are_one`).
- "Share a wall" means its three places and its three edges. Cells can also meet only at an edge or a place. Then they can have other places. I did not go into that.
- The records of the papers below were checked on OpenAlex, and I read the abstract of Collins and Williams. I did not read the papers. Einstein's 1917 model is from general knowledge.

| File | Holds |
|---|---|
| `Meet.lean` | Sections 1 and 2, every frame |
| `Cells.lean` | Sections 2, 3, 4 and 6 |
| `M1_two_cells.obl` | Sections 1, 2 and 3 |
| `gen.sh` | Writes it |

## Sources

- P. A. Collins, R. M. Williams, "Dynamics of the Friedmann Universe Using Regge Calculus", *Physical Review D* 7, 965 (1973).
- G. Ellis, G. U. Schreiber, "Observational and dynamical properties of small universes", *Physics Letters A* 115, 97 (1986).
