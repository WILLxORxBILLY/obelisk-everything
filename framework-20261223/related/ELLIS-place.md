# Three edges joined by one member, and a net of them

Agent-written, Dec 26, 2026, by the Ellis session (fifth run). Rewritten Dec 27 by the Pusey session, in Obelisk's own words and premises, at Billy's request. The first version is in `not-obelisk/ellis/ELLIS-place.md`.

**[Lean]** = `checks/EllisJoin.lean`, `checks/EllisCube.lean` (core), `checks/EllisNet.lean`, `checks/EllisPlaceWays.lean`, `checks/EllisPlaceTime.lean` (Mathlib). **[.obl]** = `checks/ellis/obl/fifth/H1` to `H3`. **[Mine]** = a reading.

---

## Words

- **Edge.** Two charge planes with one member between them, the same meaning a on both. By step 68 that is a disclosure. Up to that member, four profiles are left: neither, J, X and Y = J + X. **J is charged. X and Y are uncharged.** [Lean: `two_planes_with_one_member_is_an_edge`] The first version called this a line. In `.obl` a `line` joins two ports, so that word is taken.
- **Corner.** Where three edges meet. In this report nothing is put there except members on the three edges.
- In `ELLIS-net.md` an edge is simply one charge plane, and there all three of its charges are charged. The two are different frames.

## What is shown

1. Three edges with three different meanings cannot be joined by profiles on two planes.
2. One more member joins them. If no edge is singled out, it is X on all three.
3. With it, the three edges are again two charge planes: the two ways round.
4. On any net, these members at all corners are silent to each other and to every loop.

---

## 1. What does not join them

Take one plane of each of two edges, with meanings a and b. A profile on those two planes is silent to both members in one way only: it uses a and b themselves. [.obl: H1, all nine] That is step 68. Then all four planes are joined by one meaning each, so the two edges are one group. It leaves no way to bring in a third, different meaning.

## 2. The least that does

Three edges have 35 uncharged profiles, neither apart. [Lean: `thirty_five`] Ask that no edge be singled out:

- Eight are left: X or Y on each edge. [Lean: `alike_means_all_uncharged`, `eight_alike`]
- Move the edges round, 1 to 2 to 3 to 1. Two are left: X on all, or Y on all. [Lean: `moved_round`]
- Trade two edges by a quarter turn. The Y profile changes sign, and the X profile does not. [Lean: `only_X_is_left_alone`]

**One is left: X on all three edges.** Call it the joint member. That no edge is singled out is the premise that picks it.

## 3. What it makes

- **Two charge planes again.** Up to the joint member, 6 charged and 9 uncharged profiles are left. [Lean: `again_two_planes`]
- **They are the two ways round.** Take J on one edge with Y on the next. Going 1, 2, 3, 1 gives three charged profiles, and going back gives the other three. Inside a set all are other, across the sets all are silent. [Lean: `two_ways_round`; .obl: H1] As matrices they are exactly the words of two planes. [Lean: `round_is_L`, `back_is_R`]
- So everything in `ELLIS-two-halves.md` and `ELLIS-frame.md` holds for them.
- X on two edges, with the joint member, gives X on the third. [Lean: `two_force_the_third`; .obl: H1] These three are the matched members of the two ways round. [Lean: `x_is_the_matched_member`]
- J on one edge is other to the joint member. J on two edges is silent to it. [Lean: `one_step_undoes_it`]

**Why three.** With d edges and the joint member on all of them, the charged profiles left are 1 for two edges, 6 for three and 28 for four. [Lean: `only_three_gives_two_planes`] Two charge planes have 6. For more edges the number only grows. [Mine: 4^(d−1) profiles are left]

*A limit.* Two edges with nothing joining them are two charge planes already. [Lean: `two_edges_are_two_planes`]

## 4. A net

Let edges meet at corners in any net, with a joint member at every corner.

- All joint members are uncharged and silent to each other. [Lean, every net: `places_together`]
- J on a set of edges is other to the joint member of a corner exactly when an odd number of those edges meet there. [Lean: `path_undoes_its_ends`; .obl: H2]
- The joint members add up to neither, so in any record that adds up, the odd corners come in twos. [Lean, every net: `all_places_together`, `odd_places_come_in_twos`, `a_path_has_even_ends`]
- A loop (J on a closed path) is silent to every joint member and to every other loop. [Lean, every net: `loops_leave_places_alone`] With an even number of edges it is uncharged. With an odd number it is charged, so it is no member. [Lean, every net: `loop_charge`; .obl: H2]
- No joint member is a loop. [Lean, every net: `places_and_loops_independent`]

On a cube, seven joint members and five faces are twelve independent members. Twelve is all that twelve edges allow (step 66), so the set is full. [Lean: `twelve_together`, `twelve_independent`]

**From one end** of an edge that runs on to other planes, a profile on this end alone can be J or a member. X needs every plane on the edge. [.obl: H3]

Trading two edges by a quarter turn trades the two ways round. [Lean: `quarter_trades_the_ways`]

## 5. What is supplied

1. The start: six planes for three edges, and which planes are joined.
2. That no edge is singled out.
3. Which net.
4. Which silent set, and the signs of its members.

## 6. Next to physics (a comparison only)

- Section 4 is the known structure of Kitaev's toric code (2003) and of lattice gauge theory (Wegner 1971, Kogut 1979). There X at a corner is Gauss's law, an odd corner is a charge, and a loop is flux.
- The first version called u "time", J a "step along an axis", X the question "time or axis?", a loop "curvature" and an odd corner "matter". The algebra has none of these. They are names.
- It also said that a law tying loops to corners cannot be in a silent set. That was too strong. `ELLIS-net.md` works it out.

**Checked again on Dec 27, after the rewording:** `EllisJoin.lean` and `EllisCube.lean` compile here, and H1 to H3 pass, 41 judgments. They use `compare`, so they ran on the stand-in core. The three Mathlib files compile.

## Sources

Records checked by the Ellis session on OpenAlex or arXiv; not read.

- A. Kitaev, "Fault-tolerant quantum computation by anyons", *Annals of Physics* (2003), arXiv:quant-ph/9707021.
- F. Wegner, *J. Math. Phys.* (1971); J. B. Kogut, *Rev. Mod. Phys.* 51, 659 (1979).
