# THEORY.md section 8: the interior accounted for by cells, as it stood
> **History, not current.** Section 8 of THEORY.md, the construction of the interior from the angle test from A, with its notes of 2026-11-10 and 2026-11-14. Taken out of theory/THEORY.md on 2026-11-14 by [TC-046](../changes/TC-046-history-out-of-the-active-pages.md) (tracker #224); the rulings that ended it are W-091 (TC-036: "the angle test from A has no meaning. it does not belong in the theory."), W-085 to W-087 (TC-032, for its subsection on the exterior) and W-090 (TC-035, for the cells that move along rays and turn); one condition built on the pairing is in the approved text's proved results (W-103, item 5). The current statement is [theory/CURRENT-POSITION.md](../CURRENT-POSITION.md), the approved text; [theory/current.md](../current.md) says where everything else stands.

Agent-written frame (alpha-trion subagent of the head session `b7231f99`). Every passage below is copied word for word from `theory/THEORY.md` at commit `5ad45be9`, inside a text block, so its links and formulas are kept as they stood and are not live here. Nothing here is theory.

```text
## 8. The interior accounted for by cells

*Archived 2026-11-10 ([TC-036](changes/TC-036-angle-test-from-a-out.md); W-091):* Will: "the angle test from A has no meaning. it does not belong in the theory." (W-091). Note by the Claude Code session `62d1a55c` (agent-written): this section, from here to the next section heading, states the angle test from A (the pairing measured from A, "opposes", the dual interior, the interior residual with its volume and share, the self-duality the construction uses, the consequences of the construction and the direction-containment certificate) and what the interior share does not mean; it is no longer part of the theory and is kept below word for word as history, as its counterpart in `CURRENT-POSITION.md` moved to `history/CURRENT-POSITION-superseded.md`. Its subsection on the links with the exterior was archived earlier the same day (TC-032). Two things in it are not the angle test: departure is measured along the horizontal line from the lateral surface at the cell's height (section 4, unchanged), and the facts about cones under an inner product are mathematics. Tilt from A and the coordinates measured from A stay in the repository as quantities only: on the measures along lines from A he said: "what are the measures? are they just measures? nothing binding? idk, leave them in the repo? just don't say that they mean anything or that they impose any constraints?" (ledger dec-20261110-measures-from-a-kept-no-meaning); no meaning and no constraint is attached to them here.

*Note 2026-11-14 ([TC-045](changes/TC-045-carriers-restate-the-approved-text.md); W-103, W-105; agent-written).* One condition from this construction is back in the approved text: among the proved results, the cone, continued without end below $A$, is its own dual under the pairing that weights depth by one, exactly at 45° (W-103: "yes with the fourth 45° equivalence added too"); for that one point W-103 sets aside W-091, and no meaning is given to the pairing. What the inside of the cone is, the approved text now says in Will's words: the interior field of notional factspace, with its own dynamics and a quasi boundary, no law of it chosen (W-105; §3 above). The history below also pictures cells that move along rays and turn; that picture ended with W-090.

*The section as it stood:* The cone's interior is not modeled as an independent collection of occupants. Its accounted part is determined by the cells through a fixed geometric pairing.

Measure horizontal distance and height in the same unit. For points $p=(x_p,h_p)$ and $q=(x_q,h_q)$, define

$$
B(q,p)=\langle x_q,x_p\rangle+(1-h_q)(1-h_p).
$$

This is the dot product of their vectors measured from $A$. A cell at $p$ **opposes** a cone point $q$ when $B(q,p)<0$. Their directions from $A$ are then more than a right angle apart. A zero pairing is not opposition.

These directions from $A$ must not be confused with the horizontal line along which departure is measured from the lateral surface at the cell's height. Because the pairing sees a cell only through its direction from $A$, a cell moving along a ray from $A$ changes nothing in the accounted interior; it does change $L3$ (TC-020, W-021), so the interior share can never stand in for $L3$.

The **dual interior** of state $\sigma$ is

$$
I(\sigma)=\{q\in C:\ B(q,\operatorname{place}(c))\geq0
\text{ for every cell }c\text{ in }\sigma\}.
$$

It contains the cone points that no cell in the state opposes. The **interior residual** is $C\setminus I(\sigma)$. Its volume and share are

$$
IRV(\sigma)=\operatorname{vol}(C\setminus I(\sigma)),\qquad
\iota(\sigma)=\frac{IRV(\sigma)}{\pi/3},\qquad 0\leq\iota\leq1.
$$

This construction uses the self-duality of the full 45° cone under the stated Euclidean pairing and common unit. The full cone extends from A beyond the base. The bounded reference solid is a truncation; it is not itself that self-dual cone. The construction adds no independent interior drawing rule and does not compute $A$ from the expressions. See the [exact geometric connection](CONNECTED-RESEARCH.md#8-exact-geometry-gives-connections-without-physical-identity).

### Consequences of the construction

For valid cell positions under this pairing:

- The interior residual is zero exactly when every cell has zero departure.
- One cell opposes at most half the cone's volume.
- Tilt dominance: at the same azimuth, a cell at a larger tilt from $A$ opposes every cone point that a cell at a smaller tilt opposes. Moving farther out on a horizontal line at fixed height is the special case in which the earlier "ray dominance" was stated (TC-020; Lean `exprInterior_tiltDom`).

*Superseded for cells, 2026-10-22 (TC-020, W-017, W-025):* "For a finite state with fixed content rays, only each content's outermost expression affects the dual interior" is vacuous for cells, which have one position per moment.

*Superseded for cells, 2026-10-22 (TC-020, W-017, W-024, W-025):* "An increase in interior residual requires some content to appear or move out; a decrease requires some content to cease or move in" is not a complete route list once height and azimuth are free:

- one cell moving from $(3,0,0)$ to $(0.05,0,0.99)$ raises the interior share while its departure falls, with no appearance or cessation;
- two cells at one tilt whose azimuths turn from equal to opposite double the share with no appearance, cessation or tilt change.

Both are witnesses in Lean (`Obelisk/Cells.lean`). The Lean theorems for the fixed-ray encoding stand; they are inapplicable to cells. Comparisons across records require a declared cell identity; at the level of the theory, identity is by label (TC-020, W-026).

A direction-containment certificate orders interior residuals. Let $D(\sigma)$ be the closed cone generated by the reference-cone and cell directions, all measured from $A$. If every cell direction of $\sigma$ lies in $D(\tau)$, then $IRV(\sigma)\leq IRV(\tau)$. This comparison requires no exterior drawing rule, and it is the ordering that survives for cells.

### Conditional links with the exterior

*Archived 2026-11-10 ([TC-032](changes/TC-032-archive-tent-and-envelope-measure.md); W-085, W-086, W-087):* Will: "the tent is dead. kill the tent. kill the measurement of the envelope its all entirely premature. if we can't figure out dynamics activation coordinate positioning etc then none of it matters anyway."; "no i mean kill it entirely. archive it. no longer part of the theory. a historical artifact"; "[...] i said the tent and the envelope measurement basis we had landed on have to go. L3 is L3 nothing has changed." (from his second sentence; full words in theory/APPROVALS.jsonl, W-087) Note by the Claude Code session `62d1a55c` (agent-written): everything in this subsection, from here to the next heading, states the drawing rules or results that hold only under them; it is no longer part of the theory and is kept below word for word as history, as its counterpart in `CURRENT-POSITION.md` was moved to `history/CURRENT-POSITION-superseded.md`. An exterior drawing rule is **dominance-respecting** when it preserves the ordering from moving farther out on a horizontal line at fixed height. The rule must also satisfy the relevant closure, measurability, and finite-volume conditions.

*Superseded for cells, 2026-10-22 (TC-020):* for the fixed-ray encoding, using the same such rule at both records gave the exterior gap necessary appearance, cessation and movement conditions, and strictly opposite changes of the two residuals required a mixed window with both a growth and a shrink event. For cells these claims fail under the hull and shadow rules: the single move $(3,0,0)\to(0.05,0,0.99)$ raises the interior share while the hull gap falls, with no appearance or cessation (Lean `Obelisk/Cells.lean`). The Lean theorems stand for the fixed-ray encoding and are inapplicable to cells.

Two candidate rules were named for finite states:

- The **hull rule** takes the convex hull of the cone and all cell points. On 2026-10-22 Will answered "no i don't believe so" to whether the space bridged between two cells on opposite sides counts as gap (TC-020, W-028); the hull is therefore no longer a candidate for the rule $L3$ is built on. It stays as mathematics and as the witness for the zero-set results below.
- The **shadow rule** takes the union of the cone and each cell's separate convex hull with the cone.

A convex hull is the smallest convex set containing the supplied points and regions. No candidate is selected as the general drawing rule. A rule whose gap is constant along rays from $A$ cannot be the rule $L3$ is built on (TC-020, W-021). Every remaining candidate (shadow, sector, Minkowski, fin) is a union of what each cell adds; the field is recorded in TC-020 and stays open. **TC-025 (2026-10-27, W-040):** to which drawings stay in play, Will answered "The four": the shadow (the tent), the sector (the own-distance drawing), the Minkowski sweep (the slid cone) and the fin (the blade) are the candidates. The reach rule (each place's own straight-down 45° cone) is not a candidate; it stays as a witness inside the proofs. For places in the slab the reach drawing lies inside the Minkowski drawing, the straight-down cone being the slid cone's last position (Lean `drawn_reach_subset_sweep`, Obelisk/ReachInSweep.lean). No candidate is selected (W-031).

Under the hull or shadow rule, with its stated volume conditions,

$$
g(\sigma)=0\quad\Longleftrightarrow\quad IRV(\sigma)=0
\quad\Longleftrightarrow\quad \text{every cell has zero departure}.
$$

This equivalence does not hold for every admissible drawing rule. The chosen rule therefore remains part of an application's declared method.

### What the interior share does not mean

**The interior share $\iota$ is never a reading.** It does not enter $L3$, $V$, or the State Law. It is not called compatibility. It can order cells differently from departure when heights differ.

The accounted interior does not supply an empirical interpretation of the cone's interior. Resource, physical, and other interpretations require their own application evidence.
```
