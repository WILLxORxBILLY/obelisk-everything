**Saved by the framework session, Dec 28. Notes before reading:**
- The report matches the sha256 the session gave (`85a4b835…`). It was written at Billy's yes to "force what a step is".
- Lean: `checks/EllisCarry.lean` (Mathlib v4.15.0), `checks/EllisStep.lean` (core, 14 s) and `checks/EllisSheet.lean` (core, 69 s). All match the session's sha256 and compile (exit 0, no `sorry`, standard axioms only). `checks/ellis/computed/StepComputed.lean` (the session's `Computed.lean`) is a program, not a proof, and was not rerun here; the table of section 5 and the 1,536 rest on it.
- `.obl`: `checks/ellis/obl/tenth/` holds S1 and its generator. `gen.sh` (read before running, text only) rewrites S1 byte for byte. `obelisk-lang run` decides all 35 judgments, and a planted false judgment is rejected (exit 2). It ran on the stand-in core.
- Limits, as the report states them: "a step must carry" rests on the least added distinction (section 3, the session's reading, and its weakest link); "who is asked" is F21's `view`, a formulation's; the Nauru graph is by citation; the 24 acts were listed on one edge. Whether any of it enters the chain is Billy's decision.

# What is a step?

Agent-written, Dec 28, 2026. Tenth run, by the Obelisk algorithm, in the words of `ELLIS-grounded.md`. No Python. Nothing in the repository was changed.

The question left by `ELLIS-route.md`: a route passes places as well as edges. What does one step do?

**[Lean]** = proved by the kernel. **[.obl]** = decided by `obelisk-lang`. **[Computed]** = a compiled Lean program, not a proof. **[Mine]** = my reading, or a proof by hand.

---

## The answer

1. **A step that really takes you from one place to the next is two firings:** the place you leave with the edge, then the edge with the place you reach. Each firing leaves an item, and you turn by that item. No other single turn carries the one to the other.
2. **The step of `ELLIS-route.md` does not do this.** The turn by the edge alone makes the place u into u + e. It never reaches w. I had written the end of the route beside it by hand.
3. **With a step that carries, the order matters again.** On the places, a step exchanges two of them. So `ELLIS-route.md` is right only for the turn by the edge alone.
4. **How big the net is then depends on who is asked.** The traveller alone sees 4 places. The four places together see 24. If nothing is left out, there are 1,536.
5. **No reading gives three directions.** What the places see is again a closed flat sheet. What everything sees is not flat, and near each place it looks like a tree.

---

## 1. Admissible

A step goes from a place u to a place w along their shared edge e. By decision 3 (P2), it may use only these three. So it is made of three turns: by u, by w, and by e.

**They make 24 different acts, and no more.** [Lean: `all_acts`]

## 2. What survives

An edge has no direction in the bare register (step 26d). So the step back, which is the same act with u and w exchanged, must undo the step. **Ten acts are left.** [Lean: `ten_and_four`, `the_other_six`]

| Acts | How many | Does it take u to w? |
|---|---|---|
| The edge is never used | 2 | no |
| The turn by the edge, with or without turns by the places round it | 4 | no |
| **Acts that carry** | **4** | **yes: they exchange u and w** |

All four that carry do the same to the places. [Lean: `same_on_places`]

## 3. The least one

- **Only one turn carries x to y: the turn by x + y.** That is the item which the firing of x and y leaves. [Lean, every net: `only_one_turn`, `exchanges`]
- **Two places are silent to each other, so nothing fires between them.** No single turn takes u to w. [Lean, every net: `places_need_the_edge`] The way goes by the edge, which is other to both.
- **So the step is u, then e, then w:** turn by u + e, then by e + w. It takes u to w and w to u. The step back undoes it. Every other place stays. [Lean, every net: `carries`, `back`, `others_stay`; .obl: S1]

Why must a step carry? With the edge's turn alone, the act does not say where the route ends. That has to be written beside it. With a step that carries, the act says it: the end is where the first place has gone. So one thing less is supplied. [Mine]

## 4. What this does to a route

- **Once round a triangle** brings you back and exchanges the two places you passed. [Lean: `triangle`; .obl: S1]
- **Twice** is nothing for the places, but not for the edges. **Four times** is nothing for everything. [Lean: `triangle`; .obl: S1]
- **Order matters.** Round 0120 and then 0230 is not the same as the other way about, even for the places. With the edge's turn alone it is the same. [Lean: `order_matters`; .obl: S1]

## 5. The net, and who is asked

Tell a place by the route to it, as in `ELLIS-route.md`. Two routes are the same when they do the same to what is asked. [Computed; the 24 also in Lean]

| Asked | Turn by the edge alone | A step that carries |
|---|---|---|
| The place you started from | 16 | **4** |
| All four places | 32 | **24** |
| Places and edges: nothing left out | 32 | **1,536** |

All four steps that carry give the same numbers.

**The places see 24.** They tell who is where: four places for the traveller, times six arrangements of the other three. [Lean: `twenty_four`]

- No loop is shorter than six edges, and each place has three loops of six, one for each pair of edges. [Lean: `one_for_each_pair`] So a half of a loop has three edges. It is charged, and firing makes it, as in the eighth run.
- 24 places, 36 edges and 12 loops of six make a closed sheet. [Lean: `closed_sheet`] The net is known as the Nauru graph. It lies on a torus as 12 hexagons.
- **Here empty does not mean flat.** With every place even, 4 patterns are left, and 3 of them are not flat, as on the cube. [Lean: `empty_patterns`] On the 32 places of `ELLIS-route.md`, empty did mean flat. So that result depends on what a step is.

**Everything sees 1,536.** That is 24 times 64. The 64 are the closed routes that put every place back. They are again by twos: each is nothing when done twice, and their order does not matter. [Computed]

- The first loops have 12 edges, six of them at each place: a triangle four times, or a square three times. [Computed]
- A half then has six edges. It is **not** charged, so firing does not make it. The two halves still give the law (`ELLIS-endless.md`, section 2), but not by charged turns that firing supplies.
- Up to five steps away, the net is a tree. It is closed, but it is not a sheet, and not space.

## 6. Which one is forced?

- *That a step carries:* by the least added distinction, in section 3. [Mine]
- *Who is asked:* F21 calls this `view`, and says that it "belongs to the formulation". If nothing may be left out without a reason (D7), the answer is **1,536**. To get the flat sheet, one must leave out the edges, and that is an added choice. [Mine]

**So the flat sheet is not forced, and neither is space.** What the register gives, with nothing added and nothing left out, is a closed net of 1,536 places with no clear number of directions.

## 7. What this changes, and what is supplied

- `ELLIS-route.md`: every theorem stands, for the turn by the edge. Its first answer, "the order is forgotten, and this is forced", needs "if a step is the turn by the edge alone". Its 32 places need the same. So does step 87 of `CHAIN.md`.
- `ELLIS-route.md`, section 4: "empty means flat" holds on the 32 places, and not on the 24.
- `ELLIS-endless.md`: its endless net counts uses of edges, forward less back. A step that carries does not count that way at all.

**Supplied now:**

1. The tetrahedron: the least net, with no edge singled out.
2. That a place is told by the route to it.
3. That a step carries, on the argument of section 3.
4. Who is asked.
5. The names.

**The next reduction is item 2.** Every net since the eighth run comes from telling a place by the route to it. By its profile alone there are four places. The question to force is: does anything in the register ask for more than four?

## 8. How it was checked

- Lean 4.15.0. Three files, 22 theorems, no gaps, only standard axioms where printed. `Carry` uses Mathlib v4.15.0. `Step` and `Sheet` are core only.
- One `.obl` file, 35 judgments, all satisfied. A planted false judgment was rejected. It ran on the stand-in core.
- The table in section 5 and the 1,536 are from `Computed.lean`. They are counts, not proofs.
- The 24 acts were listed on one edge of the tetrahedron. They depend only on how u, e and w compare, so they are the same on every net. [Mine]
- F21 was read at the source. Steps 26d and 87 were read in `CHAIN.md`. Decision 3 as P2 is taken from step 79.
- That the 24-place net is the Nauru graph: that graph is defined as the exchanges of the first entry with each of three others, which is what `next` does. I read this in the source below, and did not check it further.

| File | Holds |
|---|---|
| `Carry.lean` | Section 3, every net |
| `Step.lean` | Sections 2 and 4, the tetrahedron |
| `Sheet.lean` | Section 5, the 24 places |
| `Computed.lean` | Section 5, the table |
| `S1_a_step_that_carries.obl` | Sections 3 and 4 |
| `gen.sh` | Writes it |

## Source

- "Nauru graph", Wikipedia: https://en.wikipedia.org/wiki/Nauru_graph (24 vertices, 36 edges, girth 6; the exchanges (1 2), (1 3), (1 4) on four things; on a torus with 12 hexagons).
