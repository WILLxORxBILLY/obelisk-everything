**Saved by the framework session, Dec 28. Notes before reading:**
- The report matches the sha256 the session gave (`8f1dc24b…`). It was written at Billy's "Force the three planes", and corrected twice the same day: after the framework session's attack (`fix_three.pl`, giving `c7b16708…`) and after CHAIN step 91's correction by the Pusey session (`fix_three_2.pl`). Both scripts are in `checks/ellis/computed/`, were read first (text substitutions only), and were run here from the first version (`b11117f2…`); the result matches.
- Lean: `checks/EllisLoops.lean` (Mathlib v4.15.0) and `checks/EllisThree.lean` (core, 8 s). Both match the session's sha256 and compile (exit 0, no `sorry`, standard axioms only).
- `.obl`: `checks/ellis/obl/twelfth/` holds T1 and its generator. `gen.sh` (read before running, text only) rewrites T1 byte for byte. `obelisk-lang run` decides all 25 judgments, and a planted false judgment is rejected (exit 2). It ran on the stand-in core.
- Limits, as the report states them and as the framework session's attack found: the four conditions of section 1 are readings, and two of them carry the result. If edges may be uncharged, two planes suffice (an uncharged jj on two planes is other to both places x· and ·x); if a set of places may leave some out, more planes allow edges with two ends. The number of places on r planes is by hand. The Einstein comparison is by shape only. CHAIN step 98 finds that, as frames, three bare pairs are the one bare pair disclosed twice, so a cell costs two disclosures. CHAIN step 91 finds that "exactly three" needs the places read as all charged members of a full silent set: with the places the start gives, charged edges with two ends exist on every number of planes from three. Whether any of it enters the chain is Billy's decision.

# Why three

Agent-written, Dec 28, 2026. Twelfth run, by the Obelisk algorithm, in the words of `ELLIS-grounded.md`. No Python. Nothing in the repository was changed. **Corrected the same day:** "three" is exact only on one reading of what a place is (found by the Pusey session).

The question left by `ELLIS-four.md`: does anything pick three charge planes? I expected the answer to be no.

**[Lean]** = proved by the kernel. **[.obl]** = decided by `obelisk-lang`. **[Mine]** = my reading, or a proof by hand.

---

## The answer

1. **An edge needs at least three.** An edge is an item that joins exactly two places. On one plane and on two, no charged item does that. On three planes, every pair of places is joined. This is forced. **It picks exactly three on one reading:** the places are *all* charged members of a full silent set. Then, on four planes or more, no item joins exactly two. That reading is supplied (section 1).
2. **With three planes the rest follows.** There are four places. Firing joins each pair of them.
3. **Each triangle of edges adds up to the place opposite it.** This is forced: all 16 ways to choose the edges do it, and it is proved for every frame.
4. **So the law is no longer a supplied bit.** Each place *is* the sum of its three loops. Curvature and matter are one thing here, seen twice.
5. **What is still supplied:** that there is a joint item at all, on all three planes. The bare register alone has one plane, one place and no edge.

---

## 1. Admissible

Four conditions. Each says that nothing is added or left out.

- **Every item is charged.** On the bare pair all three meanings are charged (step 23). Firing makes only charged items from charged ones (step 61). An uncharged item in the start would be a new kind of item.
- **Charge counts planes.** An item is charged when it is not "neither" on an odd number of planes (step 66).
- **No place is left out.** The places are charged items, silent to each other, and no further charged item is silent to them all.
- **An edge joins exactly two places,** and edges that meet at a place are silent to each other, so no order is needed there.

These are readings. [Mine] The framework session attacked two of them:

- *Every item is charged.* On two planes the uncharged item jj is other to both places, so it would be an edge with two ends. Firing never makes jj. But firing never makes the joint item xxx either, so that does not decide it. What decides is the kind: xxx is charged, like the items of the bare pair, and jj is not. Also, two planes have only two places, so no loop is possible there, with any kind of edge. The first loop needs three planes in any case.
- *No place is left out.* This is a supplied reading, and "exactly three" needs it. Take as places only those that the start gives, x on one plane each. Then jjx is a charged edge that joins exactly two of them, on every number of planes from three up. [found by the Pusey session; checked here by the kernel for 3 to 8 planes, not kept] The start tells its own items apart, so this adds no mark. My earlier reason, that the eight places on four planes are alike, does not hold.

## 2. Why not one, or two, or four

**An item is other to none of the places, to all of them, or to exactly half.** [Lean, every frame: `none_half_all`]

On r planes there are 2^(r−1) places. [Mine: a full silent set has r independent members, and charge adds up on it, so half of its sums are charged]

| Planes | Places | Half of them | Does a charged item join exactly two places? |
|---|---|---|---|
| 1 | 1 | – | no: there is only one place |
| 2 | 2 | 1 | no. An item other to both is uncharged [Lean: `no_step_on_two`] |
| **3** | **4** | **2** | **yes, every pair** [Lean: `pairs_are_joined`] |
| 4 | 8 | 4 | no: it joins four at once |
| 5 | 16 | 8 | no |

**So "an edge has two ends" needs at least three planes. If all places are counted, as in this table, it picks exactly three.**

It also means that a step from one place to another, by way of a charged item, needs three planes at least.

## 3. What three planes hold

- **Four places.** Any three charged items that are silent to each other have one more, their sum. The four add to nothing. [Lean: `always_four`, `four_places`; .obl: T1]
- **36 charged meanings:** the 4 places, 24 edges (four for each pair of places), and 8 items other to all four places. No item sees one place or three. [Lean: `pairs_are_joined`]
- **Firing makes all 36,** from two items on each plane and one joint item on all three. [Lean: `all_made`; .obl: T1 for the edges] This is step 68: "One charged profile on all three planes is enough for firing to make every charged profile."

## 4. A loop is a place

Choose one charged edge for each pair of places, so that edges that meet are silent. There are 16 choices. They are all one, up to the turns by the places themselves. [Lean: `sixteen_are_one`]

> **In every one of them, the three edges round a triangle add up to the place opposite the triangle.** [Lean: `loops_are_places`; .obl: T1]

This does not need the list. It holds on every frame with four such places. [Lean: `loop_is_the_opposite_place`]

*Why.* A triangle is silent to all four places. It is charged, because its three edges are charged and silent to each other. So it is one of the four places. Two different triangles must be silent to each other, as places are. That leaves only the opposite one.

What follows:

- **Each place is the sum of its three loops.** The three triangles that meet at a place are opposite the other three places, and the four places add to nothing. [Lean: `the_law`; .obl: T1]
- **The loops add to nothing, as the places do.** Each edge is in two triangles.
- **Opposite edges are other to each other.** [Lean: `loops_are_places`; .obl: T1] So the six edges can never all be silent.

## 5. What this changes

- **`ELLIS-net.md` found one supplied bit:** law or no law. Here there is no bit. The law is an identity.
- **`ELLIS-four.md` found that nobody sees loops.** That was for six edges that are all silent to each other. On three planes such edges cannot all be charged. When they are charged, the loops are the places, and other items see them. Both pages have the same 63 meanings on three planes, but they count charge in different ways: there on the six edges, here on the three planes. There a triangle is charged and still "neither", so that charge cannot be read from the meaning.
- **`ELLIS-route.md` lost the comparison with Einstein's three planes. It is back.** The energy density at a point is the sum of the curvatures of the three planes of space. [Lean: `Law.density_is_three_planes`; the formula is standard] At a corner of a tetrahedron three faces meet, in three different planes. Here the place is the sum of its three faces.

| Einstein | Three charge planes |
|---|---|
| density = K₁₂ + K₂₃ + K₁₃ | place = its three triangles |
| conserved, because of the Bianchi identity | the places add to nothing, because each edge is in two triangles |
| the law is a separate equation | the law is an identity |

*What this is not.* It is one cell, by twos. There is no size, no distance and no time. It is one of Einstein's ten equations, by its shape only. The names matter and curvature are mine.

## 6. What is supplied

1. **One joint item on all three planes.** Firing never makes one from items on single planes: they are silent to each other, so nothing fires between them. Without it there are only separate pairs, and no edge.
2. The four conditions of section 1.
3. The names.

Given these, three is no longer on the list. Neither are the four places, the six edges, or the law. Without "no place is left out", what is left is "at least three".

**The next reduction: how do two cells meet?** Everything here is one tetrahedron. By section 2, more planes give more places, but then no edge has two ends. So space cannot grow by adding planes to one frame. The question to force is: how can two cells of three planes share a triangle, and does the law still hold where they meet? `MEET.md` takes it up.

## 7. How it was checked

- Lean 4.15.0. Two files, 14 theorems, no gaps, only standard axioms where printed. `Loops` uses Mathlib v4.15.0. `Three` is core only.
- One `.obl` file, 25 judgments, all satisfied. A planted false judgment was rejected. It ran on the stand-in core.
- `Three.lean` lists the choices for one set of four places. That every other set behaves in the same way follows from `loop_is_the_opposite_place`, which needs only the four conditions.
- The number of places on r planes is by hand. The rows for 4 and 5 planes rest on it and on `none_half_all`.
- Steps 23, 61, 66 and 68 were read in `CHAIN.md`, and not rerun. An earlier run of mine (report 3) already had that on three planes or more any two charged items are joined by a third.
- One short search did not find this identity. That is weak evidence that it is new.

| File | Holds |
|---|---|
| `Loops.lean` | Sections 2 and 4, every frame |
| `Three.lean` | Sections 2, 3 and 4 |
| `T1_three_planes.obl` | Sections 3 and 4 |
| `gen.sh` | Writes it |
