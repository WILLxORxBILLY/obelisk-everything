**Saved by the framework session, Dec 28. Notes before reading:**
- The report matches the sha256 the session gave (`47347e33…`). It was written at Billy's "Force the four places".
- Lean: `checks/EllisPlanes.lean` (Mathlib v4.15.0); `checks/EllisFour.lean` (core, 18 s) and `checks/EllisWorld.lean` (core, 62 s; the session's `World.lean`, written by `checks/ellis/computed/gen_world.sh`, which was read first and rerun here, and rewrites it byte for byte). All match the session's sha256 and compile (exit 0, no `sorry`, standard axioms only).
- `.obl`: `checks/ellis/obl/eleventh/` holds F1 and its generator. `gen.sh` (read before running, text only) rewrites F1 byte for byte. `obelisk-lang run` decides all 16 judgments, and a planted false judgment is rejected (exit 2). It ran on the stand-in core.
- Limits, as the report states them and as the framework session's attack found: "P − 1 charge planes" is read off `unseen_iff` by hand; calling them "directions" is the session's reading, and is not the same notion as the two directions of `ELLIS-route.md` (independent loops left over); the sign on words in section 5 is by hand. The framework session disputes point 2 of the answer (see its reply, recorded in CHAIN step 87 when settled): the 32 places of step 87 are states told by route, and the report's own `eight_forms` makes 32 items within the three planes. Whether any of it enters the chain is Billy's decision.

# Four places are enough

Agent-written, Dec 28, 2026. Eleventh run, by the Obelisk algorithm, in the words of `ELLIS-grounded.md`. No Python. Nothing in the repository was changed.

The question left by `ELLIS-step.md`: every net since the eighth run tells a place by the route to it. By its profile alone there are four places. Does anything in the register ask for more?

**[Lean]** = proved by the kernel. **[.obl]** = decided by `obelisk-lang`. **[Mine]** = my reading, or a proof by hand.

---

## The answer

1. **No. Nothing asks for the route.** A question is a comparison with an item, and no comparison reads a route.
2. **The bigger nets cannot grow out of the four places.** A net with P places needs P − 1 charge planes. Firing never adds a plane. So the nets of 32, 96 and endlessly many places are other starts, and not what this start becomes.
3. **The four places are already three directions.** They make exactly three charge planes. Firing fills them: it makes all 63 meanings that three planes have.
4. **But they are three directions at one spot,** like one small tetrahedron. Nothing here extends.
5. **And nothing here can see curvature.** With this start, a place and the place with its loops are one and the same meaning.

---

## 1. Does anything ask for the route?

- A query is a comparison with an anchor: `q_a(x) = D(a, x)` (F3). The meaning of an item is its row of comparisons (F7).
- A route is a trace. Step 60: "no query tells the fired world from the frozen one". So no query reads a trace.
- To let one read it, a formulation must supply a `view` (F21).

So by the preservation rule (F15), nothing requires two routes to be kept apart. **The route is not needed.** [Mine]

What a route does to a place is not lost. The place p with one of its own edge charges added is a new item, and firing makes it. Each place has eight such forms, 32 in all, and comparisons tell them apart. [Lean: `eight_forms`; .obl: F1] But they are not 32 places of one net. They are the places of **64 nets of four**. Each net is silent inside, and the turns by the edges carry any one to any other. [Lean: `sixty_four_nets`, `no_more_nets`]

## 2. Places and planes

Let the start be the places and the edge charges of a connected net.

- **An edge sees only whether its two places are taken alike. A place sees only how many of its edges are taken, by twos.** [Lean, every net: `edge_sees`, `place_sees`]
- **So what nobody sees is this: all places at once, and closed sets of edges.** [Lean, every net: `unseen_iff`]
- Count what is left. With P places there are 2^(P−1) rows from the places, and as many from the edges. By F7 that is **P − 1 charge planes**. [Mine, from `unseen_iff`]

| Net | Places | Charge planes needed |
|---|---|---|
| The tetrahedron | 4 | **3** |
| `ELLIS-route.md` | 32 | 31 |
| `ELLIS-step.md` | 96 | 95 |
| `ELLIS-endless.md` | endless | endless |

Step 56: "The firing rule never adds a direction, so the start fixes how many pairs there are." So the start of four places stays at three planes for ever.

## 3. The whole world of four places

- **Three charge planes:** the sums of the ten start items have 64 different rows. [Lean: `sixty_four_rows`]
- **Firing makes all of it:** 252 items, with all 63 rows that are not "neither", four items for each. [Lean: `all_made`, `world_rows`, `world_closed`]
- **The places are a full silent set.** What is silent to all four is a sum of places: neither, the four places, and the three ways to pair them. [Lean: `two_full_sets`]
- **The edges are another.** Neither, the six edges, and one more. [Lean: `two_full_sets`]
- (Step 66 also asks that the members of a silent set are uncharged. Here I ask only that they are silent to each other and that nothing else is silent to all of them.)

Nothing is left over, and nothing is missing.

## 4. Three directions

Three planes, because four places are three independent ones and one that follows. The four add to nothing. [.obl: F1]

- **The six edges are a symmetric table of three by three.** Such a table has six independent numbers. Here each is one bit: which of two meanings the edge has. All 64 choices occur, and there are no others. [Lean: `sixty_four_nets`, `no_more_nets`; Mine, the table]
- *Physics reading.* [Mine] In three-dimensional space, the six edge lengths of a small tetrahedron fix its shape, and with it the metric inside: the same symmetric table of six numbers. Regge built gravity from such cells (1961). Here there are no lengths, only one bit for each edge.
- **Among nets with three edges at each place, only this one has it.** A table for P − 1 directions needs an edge for each pair of places, and with three edges at each place that means four places. [Mine]

So `ELLIS-endless.md` found three directions for the right net and the wrong reason. They do not come from unrolling. They are there in the four places.

**This is one cell.** It has no far and near, and no way to go on.

## 5. Loops

- **With this start a loop is "neither".** The eight closed sets of edges have the empty row, and nothing else has. [Lean: `loops_are_neither`; .obl: F1]
- **So the law of `ELLIS-net.md` says nothing here.** The place with its loops has the same row as the place. [.obl: F1] The bit "law or no law" is not supplied and not forced: there is no such bit.
- **Firing never makes a loop alone, even or odd.** [Lean, every net: `never_made`] `ELLIS-net.md` said that odd loops are an exception. That is so with all three charges on each edge, and not with this start.
- **To see a loop, one needs an item with the places' own meaning alone on one edge.** [.obl: F1] The start has none, and firing never makes one, because it would need another plane.
- *On words a loop is not nothing.* If charged words square to −1 (step 61), the three edge words round a triangle multiply to something that squares to −1 and is silent to everything. That is i or −i, the kept item of step 62. So each triangle carries one sign. Three of the four are free. They belong to the start, and no turn changes them. [Mine]

**So in the bare register curvature is three signs that nobody in the net can read.**

## 6. What this changes, and what is supplied

- `ELLIS-net.md`: "whether the law holds is one supplied bit" needs a start that can see loops, such as all three charges on each edge.
- `ELLIS-endless.md`, `ELLIS-route.md`, `ELLIS-step.md`: every theorem stands, for the nets they describe. None of those nets grows out of the four places.
- `ELLIS-route.md` found two directions, and I called three "not forced". For a net told by routes that stands. For the four places themselves it is three.

**Supplied now:**

1. The start: four places and six edges. This is where the three planes come from.
2. Which of the 64 nets, if anyone asks. No comparison tells one from another by itself.
3. The three signs of section 5.
4. The names: direction, cell, metric, curvature.

**The next reduction is item 1.** The four places came from asking for three edges at each place. Take only two places and one edge, and it is one pair, which is all that the bare register forces (step 56). Three places give two planes, and four give three. So the question to force is: does anything pick three? The chain says that the start is one of the only two things the bare register is given (step 63). I expect the answer to be no.

## 7. How it was checked

- Lean 4.15.0. Three files, 17 theorems, no gaps, only standard axioms where printed. `Planes` uses Mathlib v4.15.0. `Four` and `World` are core only.
- One `.obl` file, 16 judgments, all satisfied. A planted false judgment was rejected. It ran on the stand-in core.
- `World.lean` fires with the start items only. That firing among made items leads no further follows from charge (step 61) and `never_made`.
- F3, F7, F8, F15 and F21 were read at the source. Steps 56, 60 to 63 and 66 were read in `CHAIN.md`, and not rerun.
- The record of Regge's paper was checked on OpenAlex. That six edge lengths fix a tetrahedron is standard. I did not read the paper.

| File | Holds |
|---|---|
| `Planes.lean` | Sections 2 and 5, every net |
| `Four.lean` | Sections 1, 3, 4 and 5 |
| `World.lean` | Section 3, all that firing makes |
| `F1_four_places.obl` | Sections 1, 4 and 5 |
| `gen.sh` | Writes it |

## Source

- T. Regge, "General relativity without coordinates", *Il Nuovo Cimento* 19, 558 (1961).
