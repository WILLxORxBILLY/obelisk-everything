**Saved by the framework session, Dec 28. Notes before reading:**
- **Qualified by the tenth run (`related/ELLIS-step.md`):** the turn by the edge alone makes the place u into u + e and never reaches w. A step that carries u to w is two firings (turn by u + e, then by e + w). With it the order matters again, and the size of the net depends on what is asked: 4, 24 or 1,536. So this page's "the order is forgotten" and its 32 places hold if a step is the turn by the edge alone. Every theorem here stands.
- The report matches the sha256 the session gave (`16f9cb5e…`; built here from `f4fe66b0…` with the session's four edits after its review of step 87, and matched). It was written at Billy's "Force the route order", independently of `CHAIN.md` step 87, which reaches the same net.
- Lean: `checks/EllisRoute.lean` (Mathlib v4.15.0), `checks/EllisTwos.lean` (core, 58 s) and `checks/EllisFours.lean` (core). All match the session's sha256 and compile (exit 0, no `sorry`, standard axioms only).
- `.obl`: `checks/ellis/obl/ninth/` holds R1, its generator, and R2 (by hand, `00224028…`). `gen.sh` (read before running, text only) rewrites R1 byte for byte. `obelisk-lang run` decides all 38 judgments, and a planted false judgment in each file is rejected (exit 2). They ran on the stand-in core.
- Limits, as the report states them: that a step is the turn by the edge's charge is a premise; "two directions" rests on `two_directions` plus a short argument in its comment; the torus follows from `closed_sheet` and `two_sides`; that the net is the Dyck graph rests on Wikipedia and a hand argument; the physics reading (empty space does not curve with two directions of space) is from memory. Its use of step 85 for "the trace keeps the count" holds under either reading of step 85. Whether any of it enters the chain is Billy's decision.

# What is left of a route

Agent-written, Dec 28, 2026. Ninth run, by the Obelisk algorithm, in the words of `ELLIS-grounded.md`. An *edge* is what `ELLIS-endless.md` calls a line. No Python. Nothing in the repository was changed.

The question left by `ELLIS-endless.md`: why should the order of a route be forgotten? The register keeps it (F20).

**[Lean]** = proved by the kernel. **[.obl]** = decided by `obelisk-lang`. **[Mine]** = my reading, or a proof by hand.

---

## The answer

1. **The order is forgotten, and this is forced.** The edges are separate charge planes, so their turns do not affect each other.
2. **The count is forgotten too, except by twos.** That is also forced. A turn done twice is the same as nothing (step 26e).
3. **So the tetrahedron does not unroll into endless space.** It unrolls into **32 places** and closes. Near every place it looks like the flat net, with three loops of six edges, one for each pair of edges. Over all, it is a closed sheet with two directions.
4. **`ELLIS-endless.md` said that the least net unrolls into three directions. In the bare register it does not.** Three endless directions need a count that goes up and down, and the register has none.
5. **The law gets better.** On the 32 places it holds in its first form, each place with its three loops. The net and its size are no longer chosen one by one: they follow from the least net.

---

## 1. Admissible

- **A step** along an edge is the turn by that edge's charge (F18). A route is a list of steps. This is a premise. [Mine] A step could be more than that, and then this page does not apply.
- **A place reached is a state, not a trace.** F22: "The state is the equivalence class of traces with identical observable futures". The trace keeps the order and the count (F20; step 85). The state keeps what makes a difference later. So two routes reach the same place when they end at the same place of the tetrahedron and are the same transformation of every profile.
- **This is an equation between transformations, and not a change of the items present.** By step 83 items stay. Walk an edge twice, and the first step has left an item that standing still does not leave. [.obl: R2] So the present items can tell the two apart. What cannot is the transformation, or the meaning of the route taken as one derivation: the fusion of its edges (F13). Both keep the uses by twos.
- **The profile alone does not unroll anything.** The eight places that lie over one place of the tetrahedron all have the same profile on its six edges. So to count them as eight is a premise: a place is told by the route to it. [Mine]

## 2. What survives

- **Only the uses by twos.** A route changes each item by the edges it used an odd number of times. [Lean, every net: `walk_is_uses`]
- **So two routes with the same uses by twos do the same to everything.** [Lean, every net: `order_and_count_forgotten`; .obl: R1]
- **Nothing more is lost.** The places alone tell which edges were used an odd number of times. [Lean, every net: `places_see_twos`]
- **The order sign does not help the places.** On words, a turn done twice flips a sign (step 26c). But a closed route comes in to each place as often as it goes out, and the flips at each place cancel. [Lean, every net: `sign_sees_no_more`]

On the tetrahedron: a triangle walked twice is the same as standing still. So is one triangle, another, back round the first, back round the second. One triangle walked once is not. [.obl: R1]

## 3. The net this gives

The tetrahedron has three independent loops. Each can be used an even or an odd number of times. That is 8 times 4 places. (The uses of the other three edges follow from where the route ends.)

| | By twos (forced) | Counting without end (`ELLIS-endless.md`) |
|---|---|---|
| Places | **32** | endless |
| Shortest loop | 6 edges: a triangle, twice | 10 edges |
| At each place | 3, one for each pair of edges | 15, five for each pair |
| Half of a loop | 3 edges: charged | 5 edges: charged |
| Directions | **2, closed** | 3 |

[Lean, all 32 places: `one_for_each_pair`, `triangle_twice`]

- **It is a closed sheet.** 32 places, 48 edges, 16 loops of six, and each edge is in exactly two of them. 32 − 48 + 16 = 0. It has two sides. So it is a torus. [Lean: `closed_sheet`, `two_sides`]
- **It has two directions.** There are 17 independent loops, and the loops of six give 15 of them. Two are left: the two ways round. [Lean, with a short argument in its comment: `two_directions`]

The net is known. It is the Dyck graph, drawn on a torus as 16 hexagons.

## 4. The law on it

- Every closed route uses each edge of the tetrahedron an even number of times, so **every loop is even**. The two halves work, as in `ELLIS-endless.md`, section 2.
- The halves of the shortest loops have three edges. They are charged, and firing makes them. [Lean: `Slide.slide`, `half_is_made`]
- **Each pair of edges has exactly one loop.** So `ELLIS-net.md`, section 4, holds as it was first written: if no edge is singled out, each place goes with all three of its loops, or with none.
- **The places fix all the small loops.** Each loop of six is a sum of what some places gain. [Lean: `places_fix_the_loops`] So if every place is even, all 16 loops are flat. On this net empty space does not curve near any place. Only the two ways round are left free.

*Physics reading.* [Mine] With one time and two directions of space, Einstein's equation does the same: where there is no matter, there is no curvature, and only the ways round are free. That is known physics. With three directions of space, empty space can curve. So the forced net matches the smaller case, and not the world we see.

**One comparison is lost.** `ELLIS-net.md`, section 4, set the three loops of a place next to the three planes of space in Einstein's density equation. On this net the three loops lie side by side in one sheet. So that match does not hold here.

## 5. What would give three directions

Count by n's instead of twos, forward less back:

| Count by | Places | Shortest loops at a place |
|---|---|---|
| 2 | 32 | 3 of six edges |
| 3 | 108 | 3 of nine edges: odd, so they have no halves |
| 4 | 256 | 15 of ten edges, as in the endless net |

[Lean: `one_for_each_pair`, `by_threes`, `by_fours`]

So counting by fours is enough to look like the space net near every place. What could supply that?

- **Words with a sign, and a reference on each edge.** By step 26c, "with a sign reference, the present state tells firings by a known actor apart mod 4". The places are not such a reference (section 2). An item with x alone on each edge would be: it is flipped by every second turn of its own edge. But then going back must undo going forward, and that needs a direction, which the bare register does not have (step 26d). [Mine]
- **The trace.** It keeps how often each act was done (step 85). But it only grows, so going back never undoes going forward. A formulation would have to read it, and subtract.

**So three directions are a formulation's gift, and not forced.** The least one I found is a sign reference on each edge, and a direction.

## 6. What this changes, and what is supplied

- `ELLIS-endless.md`: every theorem stands. The boxed sentence in section 4 needs "if uses are counted without end". Its item 1 of what is supplied is now two items: the order is forced to go, and the count is what is supplied.
- `ELLIS-endless.md`, section 5, says that the space net can be empty and curved. The forced net cannot, near any place.

**Supplied now:**

1. A step is the turn by the edge's charge, and nothing more.
2. The tetrahedron: the least net, with no edge singled out.
3. That places are told apart by the route to them, read as a transformation. By their profile on the tetrahedron alone there are four.
4. One charge on each edge that is not the places' own.
5. The names.

**The next reduction is item 1.** On a route you pass places as well as edges. A place is other to its edges, so its turn does not commute with theirs. If a step also turns by the place it passes, the order matters again. The question to force is: what is a step?

## 7. How it was checked

- Lean 4.15.0. Three files, 13 theorems, no gaps, only standard axioms where printed. `Route` uses Mathlib v4.15.0. `Twos` and `Fours` are core only.
- Two `.obl` files, 38 judgments, all satisfied. A false judgment was planted in each, and both were rejected. They ran on the stand-in core.
- The framework session forced the same question on its own, as step 87 of `CHAIN.md`, and found the same 32 places with its own proofs (`RouteByTwos.lean`, `TwoCover.lean`). It also shows that the net of two places and three edges gives the cube by twos. By `Slide.two_are_one`, those two places have one and the same profile.
- `Twos.lean` checks all 32 places. `Fours.lean` checks one place of each kind; the others are shifts of it.
- `Slide.slide` and `half_is_made` are from the eighth run. They need the third edges of a loop's places to be different. Here they are, because there is no loop under six edges.
- F18, F20, F21 and F22 were read at the source, and steps 26c to 26e and 85 in `CHAIN.md`. Their proofs were not rerun.
- That the net is the Dyck graph rests on two things: it is the only net of its kind with 32 places (Wikipedia, from the Foster census), and ours looks the same from every place and along every edge, which I showed by hand from the renamings of the tetrahedron.
- The statement about Einstein's equation with two directions of space is standard, from memory.

| File | Holds |
|---|---|
| `Route.lean` | Section 2, every net |
| `Twos.lean` | Sections 3 and 4, the 32 places |
| `Fours.lean` | Section 5 |
| `R1_routes.obl` | Section 2, on the tetrahedron |
| `R2_twice_with_items_kept.obl` | Section 1, by hand |
| `gen.sh` | Writes R1 |

## Source

- "Dyck graph", Wikipedia: https://en.wikipedia.org/wiki/Dyck_graph (32 vertices, 48 edges, girth 6; on a torus with 16 hexagons; the only cubic symmetric graph with 32 vertices).
