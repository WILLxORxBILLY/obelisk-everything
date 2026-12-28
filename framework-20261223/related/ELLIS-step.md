**Saved by the framework session, Dec 28. Notes before reading:**
- The report matches the sha256 the session gave (`9937aed2…`). It replaces the first version (`85a4b835…`, saved here for an hour) after the framework session's attack: "a step must carry" and "1,536 with nothing left out" are taken back.
- Lean: `checks/EllisCarry.lean` and `checks/EllisEnds.lean` (Mathlib v4.15.0); `checks/EllisStep.lean`, `checks/EllisSheet.lean` and `checks/EllisKept.lean` (core; `EllisKept.lean` is the session's `Kept.lean`, written by `checks/ellis/computed/gen_kept.sh`, which was read first and rerun here, and rewrites it byte for byte). All match the session's sha256 and compile (exit 0, no `sorry`, standard axioms only). `checks/ellis/computed/StepComputed.lean` and `Ninety.lean` (built from it as the session described, and matched) are programs, not proofs, and were not rerun here.
- `.obl`: `checks/ellis/obl/tenth/` holds S1 and S2 and their generators. `gen.sh` and `gen2.sh` (read before running, text only) rewrite them byte for byte. `obelisk-lang run` decides all 39 judgments, and a planted false judgment in each file is rejected (exit 2). They ran on the stand-in core.
- Programs: `checks/ellis/computed/StepComputed.lean` and `Ninety.lean` (programs, not proofs) were rerun here on Dec 28 with `lean --run`. StepComputed gives the four middle routes 32 places each and the four carrying routes 1,536 items, and Ninety gives 96 places for the carrying step, as the report says.
- Limits, as the report states them: whether a step carries is one supplied bit, and the least choice is that it does not; that a step of `Kept.lean` does not depend on the example route is argued in its comment; the loop counts on the 96 are computed; the Nauru graph is by citation. Whether any of it enters the chain is Billy's decision.

# What is a step?

Agent-written, Dec 28, 2026. Tenth run, by the Obelisk algorithm, in the words of `ELLIS-grounded.md`. **Corrected the same day** after the framework session attacked it. This page replaces the first version. No Python. Nothing in the repository was changed.

The question left by `ELLIS-route.md`: a route passes places as well as edges. What does one step do?

**[Lean]** = proved by the kernel. **[.obl]** = decided by `obelisk-lang`. **[Computed]** = a compiled Lean program, not a proof. **[Mine]** = my reading, or a proof by hand.

---

## What is taken back

- **"A step must carry" is not forced.** The first version said that the turn by the edge alone does not say where a route ends, so that the end must be written beside it. That is wrong. If you know where the route began, the edges it used an odd number of times tell you where it ended. [Lean, every net: `uses_tell_the_ends`]
- **"1,536 with nothing left out" is wrong.** It counted differences that no item present can see. The right number is **96**.

## The answer

1. **Two steps are left, and the register does not choose between them.** One is the turn by the edge. The other takes the place you leave to the place you reach. It is two firings: the place with the edge, then the edge with the next place.
2. **They give different nets.** The turn by the edge gives 32 places, and the order of a route is forgotten. The step that carries gives 96, and the order matters.
3. **Both nets are closed, and neither has three directions.** The 32 places are a flat sheet. The 96 are not a sheet.
4. **So one bit is supplied:** does a step turn the place you leave into the place you reach?

---

## 1. Admissible

By decision 3 (P2), a firing uses no anchor beyond the pair it decides. Two places are silent to each other, so the pair of places decides nothing. A step is therefore a chain of acts, and each act stays inside one pair: a place and an edge.

- **On one pair there are six acts.** Four are undone by the act back. Two of these take x to y, and one of the two is a single turn: the turn by x + y. [Lean: `one_pair`]
- More widely, take everything that can be made of the turns by u, by w and by their edge e. That is 24 acts, and no more. [Lean: `all_acts`]

## 2. What survives

An edge has no direction in the bare register (step 26d). So the step back must undo the step. **Of the 24, ten are left.** [Lean: `ten_and_four`, `the_other_six`]

| Acts | How many | Does it take u to w? |
|---|---|---|
| The edge is never used | 2 | no |
| The turn by the edge, with or without turns by the places round it | 4 | no: u becomes u + e, or stays apart from w |
| Acts that carry | 4 | yes: they exchange u and w |

The four in the middle give nets of the same size, and so do the four that carry. [Computed]

## 3. The two steps, side by side

| | Turn by the edge | The step that carries |
|---|---|---|
| Turns | one | two: by u + e, then by e + w |
| By what | an item of the start | two items that firing leaves |
| Is an order needed? | no | no: the two items are silent to each other [Lean: `no_order`; .obl: S2] |
| Does it say where the route ends? | yes, if the beginning is known | yes, if the beginning is known |
| Does u become w? | no | yes |

- **Only one turn carries x to y: the turn by x + y.** [Lean, every net: `only_one_turn`, `exchanges`] So no single turn takes a place to another place. [Lean, every net: `places_need_the_edge`]
- The step u, e, w takes u to w and w to u. The step back undoes it, and every other place stays. [Lean, every net: `carries`, `back`, `others_stay`; .obl: S1]

**By the least added distinction, the turn by the edge wins:** one turn, by an item already there. **If a step must turn the place you leave into the place you reach, the other wins.** I find nothing in the register that asks for this. [Mine]

## 4. What carrying does to a route

- **Once round a triangle** brings you back and exchanges the two places you passed. **Twice** is nothing for the places, but the edges still show it. **Four times** is nothing. [Lean: `triangle`; .obl: S1, S2]
- **Order matters.** Round 0120 and then 0230 is not the same as the other way about, even for the places. With the turn by the edge it is the same. [Lean: `order_matters`; .obl: S1]

## 5. The nets

Tell a place by the route to it, as in `ELLIS-route.md`. What can tell two routes apart? By step 83 the start items are kept. So each turned item can be compared with each kept one, and that is all the comparison can say (F21, F22).

| Asked | Turn by the edge | The step that carries |
|---|---|---|
| The place you started from | 16 | 4 |
| The four places | 32 | 24 |
| **All ten start items** | **32** | **96** |

[Lean: the 96 (`different`, `closed`, `reached`), the 24 (`twenty_four`), and the 32 (`EllisTwos`). Computed: the rest]

**Why not 1,536.** That is the number of different transformations. But 16 of them at a time differ only by loops of edge charges. A loop is silent to every start item, and so to everything made from them. [Lean, every net: `unseen`; `loops_unseen`; .obl: S2] Only an item with x alone on an edge would see it, and the start has none.

**The 96 places.** [Computed, except the number]

- The shortest loops have 8 edges. There are six at each place, two for each pair of edges.
- Half of such a loop has 4 edges. It is **not** charged, so firing does not make it. The two halves still give the law (`ELLIS-endless.md`, section 2), but not by charged turns that firing supplies.
- Each edge is in four of these loops, so the net is not a sheet. Of its 49 independent loops, these give 48. One is left.
- With every place even, 9 free bits are left. So it can be empty and not flat.

**The 24 places,** if only places are asked. They tell who is where. They make a closed flat sheet with three loops of six at each place, one for each pair of edges. [Lean: `one_for_each_pair`, `closed_sheet`] The net is known as the Nauru graph. With every place even, 4 patterns are left, and 3 are not flat. [Lean: `empty_patterns`] To get this net, one must leave the edges out, and that is an added choice.

## 6. What this changes, and what is supplied

- `ELLIS-route.md`: every theorem stands. Its answer needs "if a step is the turn by the edge". That step is the least one, so its 32 places keep their standing as the least net.
- `ELLIS-route.md`, section 4: "empty means flat" holds on the 32 places, and not on the 24 or the 96.

**Supplied now:**

1. The tetrahedron: the least net, with no edge singled out.
2. That a place is told by the route to it.
3. Whether a step carries. The least choice is that it does not.
4. The names.

**The next reduction is item 2.** Every net since the eighth run comes from telling a place by the route to it. By its profile alone there are four places. The question to force is: does anything in the register ask for more than four?

## 7. How it was checked

- Lean 4.15.0. Five files, 32 theorems, no gaps, only standard axioms where printed. `Carry` and `Ends` use Mathlib v4.15.0. `Step`, `Sheet` and `Kept` are core only.
- Two `.obl` files, 39 judgments, all satisfied. A false judgment was planted in each, and both were rejected. They ran on the stand-in core.
- `Kept.lean` lists the 96 classes with one example route's result for each. That a step does not depend on the example is argued in its comment.
- `Computed.lean` counts transformations of all 12 bits, so its "everything" includes x alone on an edge, which is not in the start. `Ninety.lean` counts what the start items see.
- The 24 acts were listed on one edge of the tetrahedron. They depend only on how u, e and w compare, so they are the same on every net. [Mine]
- F21 and F22 were read at the source. Steps 26d, 79, 83 and 87 were read in `CHAIN.md`.
- That the 24-place net is the Nauru graph: that graph is defined as the exchanges of the first entry with each of three others, which is what `next` does. I read this in the source below, and did not check it further.

| File | Holds |
|---|---|
| `Carry.lean`, `Ends.lean` | Section 3, every net |
| `Step.lean` | Sections 1, 2 and 4, the tetrahedron |
| `Kept.lean` | Section 5, the 96; section 1, one pair |
| `Sheet.lean` | Section 5, the 24 |
| `Computed.lean`, `Ninety.lean` | Section 5, the counts |
| `S1`, `S2` `.obl` | Sections 3 to 5 |
| `gen.sh`, `gen2.sh` | Write S1; S2 |

## Source

- "Nauru graph", Wikipedia: https://en.wikipedia.org/wiki/Nauru_graph (24 vertices, 36 edges, girth 6; the exchanges (1 2), (1 3), (1 4) on four things; on a torus with 12 hexagons).
