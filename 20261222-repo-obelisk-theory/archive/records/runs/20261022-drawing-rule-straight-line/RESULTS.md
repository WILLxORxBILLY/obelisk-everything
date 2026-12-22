# Results: a straight-line test separating the shadow and sector rules

Owner: lead. Reviewer: starscream (`review.md`, pass with changes; the changes are applied below). Main at `87ee839`. Tracker issue #10, feeding decision #8.

## In one paragraph

An outside research agent, given only the two rule definitions and no repository access, produced a plain-language property that the shadow rule satisfies and the sector rule violates: **moving a cell in a straight line toward any point of the cone cannot increase the gap.** Its two-point example reproduces exactly with the repo's own code and with the reviewer's independent integrals. A cell at p, just outside the cone near A, slides halfway toward the rim of the base to q. At q it is half as far from the cone's surface (departure 0.125 → 0.0625), but three times farther from A (0.28 → 0.84). The shadow gap falls by 78%; the sector gap rises by 87%. Review then showed two things that change how the result should be read. First, for union rules this property is equivalent to "each cell's drawn region contains the straight tent from the cell to the cone", which is the shadow rule's own construction set as a minimum, so a "never" answer from Will is close to choosing shadow on its construction. Second, there is an equally plain property in A's frame that runs the other way: the sector satisfies it (proved in Lean) and the shadow fails it with two cells. The two properties together give Will a balanced pair of yes/no questions, which is what decision #8 needed.

## The before and after picture

Take the vertical section through A at azimuth 0. The cone's right half is the triangle with corners (0,0), A = (0,1), and B = (1,0) on the base rim. The cell starts at p = (0.25, 0.875), a little outside the slanted side and close to A. It then moves in a straight line toward B and stops halfway, at q = (0.625, 0.4375).

Under the **shadow** rule the cell adds the tent from itself down to the cone: in this section, the triangle A–B–p. Since q lies on the segment from p to B, which is inside that triangle, the new tent A–B–q sits inside the old one. The gap can only shrink, and here it halves in the section and falls to a fifth in volume.

Under the **sector** rule the cell adds the wedge of directions from A between the cone's side and itself, out to its own distance from A. Moving to q makes the wedge narrower (the direction is closer to the cone) but three times longer (q is farther from A). Length enters as a cube, so the wedge's volume grows despite being thinner. The old and new wedges overlap but neither contains the other.

So the two rules disagree not on weight but on direction: shadow says the cell drew in, sector says it spread out.

## What was verified

Lead: `verify.py` recomputes everything with the repo's one-cell closed forms in `package/src/obelisk/polar.py`, cross-checked by the sector rule's azimuthal quadrature (`sector_rule`) and by `monte_carlo_gap` (300,000 samples). Output in `verify-output.txt`. Reviewer: the shadow and Minkowski volumes by exact section areas integrated over height, the sector solid angle from the raw fan definition by bisection at 3,000 azimuths, and a fresh 3D Monte Carlo, none importing `obelisk`; all agree (review.md, "What I reproduced").

| | p = (0.25, 0, 0.875) | q = (0.625, 0, 0.4375) | change |
|---|---:|---:|---|
| tilt from A | 63.4° | 48.0° | toward the cone |
| distance from A, s | 0.2795 | 0.8409 | ×3.0 |
| departure | 0.1250 | 0.0625 | halves |
| interior share (companion quantity, not a reading) | 0.1955 | 0.0187 | ÷10 |
| shadow gap (closed form) | 0.02853555 | 0.00624287 | **shrinks** |
| shadow gap (Monte Carlo) | 0.0277 ± 0.0006 | 0.0062 ± 0.0003 | |
| sector gap (closed form) | 0.00118533 | 0.00222029 | **grows** |
| sector gap (quadrature) | 0.00118533 | 0.00222029 | |
| sector gap (Monte Carlo) | 0.00112 ± 0.00012 | 0.00225 ± 0.00017 | |
| Minkowski gap (closed form, evidence file 4.4) | 0.07535 | 0.01017 | shrinks |
| fin, depth cap c(t) = t (evidence file 4.6, ÷λ) | 0.000400 | 0.003484 | grows |
| fin, ball cap (÷λ) | 0.004471 | 0.011638 | grows |

All four volumes quoted by the external report agree with the repo's closed forms to 1e-8. The external report's shadow-volume formula is the repo's after substituting R = r/depth, and its solid-angle formula is FINDINGS §11.2's Ω(R) rearranged. The external report also gives rigorous bounds, V_S(p) ≤ 0.0017626 and V_S(q) ≥ 0.001976, so the sector reversal does not depend on the Ω formula.

Along the whole straight path from p to B (table in `verify-output.txt`), the shadow gap falls monotonically while the sector gap rises until about 40% of the way and stays above its starting value until about 76% (bisection on the closed form). The disagreement is not a knife-edge at the halfway point.

Where the disagreement lives (reviewer, closed forms): over 125,730 random one-cell straight pulls toward random cone points, the shadow and Minkowski gaps never rose and the sector gap rose in 49 cases, all from cells near A. For start cells within 0.5 of A pulled toward a random point of the base rim, the sector gap rose in 37% of cases. The test picks out cells close to A pulled toward the far rim.

## What it establishes

1. **The straight-pull property.** Write K for the solid truncated cone and H(p) = conv(K ∪ {p}). For any place p in the slab, any point c of K (apex, interior, base disc or rim) and any λ ∈ [0, 1], the point q = (1 − λ)p + λc lies in H(p) by convexity, hence H(q) ⊆ H(p). Taking a union with any fixed collection of other cells' regions preserves the inclusion, so the shadow gap of a configuration cannot rise when one cell is pulled straight toward the cone with the other cells held where they are (or each also pulled toward the cone). Once the segment enters K, q is no longer an admissible cell (TC-020 R1), so for cells the statement runs up to the surface crossing. Proved in prose only; not in Lean, though it is one step from the Lean-proved `shadowOf_hereditary` in `CellRules.lean`.

2. **Minkowski satisfies it too.** With C the vector cone of directions at A (apex at the origin, so c − A ∈ C for every c ∈ K), the sweep is ([A, p] + C) ∩ Σ. A point of [A, q] is μA + (1 − μ)q = μ′A + (1 − μ′)p + (1 − μ)λ(c − A) with μ′ = μ + λ − μλ. The last term lies in C, and C + C ⊆ C because C is a convex cone, so [A, q] + C ⊆ [A, p] + C. Intersecting both sides with the slab Σ preserves the inclusion. (Checked by the reviewer.)

3. **The fin family fails it** on this very example: both fin variants' one-cell gaps grow from p to q (table above), because their depth or distance factor grows about 90-fold while the direction factor shrinks about 10-fold. This uses the Letta report's fin identity, which is itself unchecked, but the sign holds by a wide margin. So the straight-pull property leaves hull, shadow and Minkowski, and D16 (no bridging) then removes the hull.

4. **What the property amounts to.** For any hereditary union rule W, the set-inclusion form of the property is equivalent to conv(K ∪ {p}) ⊆ W(p) ∪ K for every cell p (review.md finding 1). In words: **every cell's drawn region must contain the straight tent from the cell down to the cone.** That is the shadow rule's construction, stated as a lower bound; the property does not add an independent requirement. Lean's `shadowOf_subset_Sec` shows the sector satisfies this for every cell at distance ≥ √2 from A; its violations are confined to cells within √2 of A, where the sector's ball cap cuts the tent short of the base rim. Heredity alone (Theorem 2.2 of the evidence file) does not imply the property, since the sector is hereditary and fails it; heredity plus containment of the tent does.

5. **The mirror property in A's frame** (reviewer, finding 2). "If a cell moves no closer to A and its old direction stays inside its new fan, the excess cannot shrink." This is A-dominance monotonicity, `Cells.sector_gap_le`, proved in Lean for the sector with any number of cells. The shadow satisfies it for one cell (from D2 and (Rad) in the evidence file) and **fails it with two cells**. Reviewer's example, confirmed by the owner in `verify_two_cell.py` with common random numbers (`verify-two-cell-output.txt`): cell o = (2.985, 0, 0.5025) stays put; cell p′ = (2.9652, 0, 0.4772) at tilt 80.0° moves to q = (3, 0, 0.5) at tilt 80.5°, slightly farther from A, with ADom(p′, q). The shadow gap falls (gained +0.0002, lost −0.0070, net −0.0068); the sector gap rises (+0.0036, nothing lost). The reason is that o sits on q's ray at 0.995 of q's distance and its tent already covers nearly all of q's, while p′'s tent stuck out beyond both.

   So the asymmetry between the rules is real but even-handed: the straight-pull test separates them with one cell near A; the A-frame test separates them with two cells far from A.

6. **Relation to the existing theorems.** Neither property is stated in `evidence/envelope-rules-characterization.md`; the straight-pull one is a one-step corollary of shadow heredity, the A-frame one is `sector_gap_le`. D1/D2 monotonicity (§3.2) hold tilt-at-fixed-distance or tilt-at-fixed-depth; the straight pull changes tilt, distance and depth together, which is why it can separate rules D1/D2 do not. The proved sector two-routes law is silent on p → q: the move is mixed (`ADrewOut` because s grew, `ADrewIn` because p's direction is outside q's fan), so the law permits either sign.

7. **Relation to the rulings.** Nothing in TC-020 decides this. R6 (motion along a ray from A must register) and D16 (no bridging) are satisfied by shadow, sector and Minkowski alike. Two rulings pull in different directions here: compatibility is departure (A12/P4), which halves from p to q, and under shadow the gap falls with it while under sector it rises against it; but R7 says distance from A is the way to measure, and distance from A is exactly the coordinate the sector weights. The interior share is a companion quantity, not a reading, and is not evidence either way. By S54 none of this selects a rule; it is evidence for Will.

## What it does not establish

- Neither property characterizes a unique rule. The straight-pull property leaves shadow and Minkowski (after D16); the A-frame property, as far as checked, leaves sector and the direction-only rules already excluded by R6. Whether a second plain property separates shadow from Minkowski is the natural follow-up.
- It does not show either rule wrong. Each rule is the one that satisfies its own property; Will's answers decide which property matters.
- The external report's cited reference is cited only for the definition of a convex hull; no prior-art claim is made or checked.
- The sentence "the first case in the record where two surviving candidates disagree in sign" from the earlier draft is withdrawn: the planted-world outputs compute both rules over many windows and were not searched for earlier sign disagreements. This is the first such case *written down*.

## The questions for Will

Two pictures, one yes/no each. They are the same choice seen from the two sides.

**Question 1 (the straight pull; shadow's property).** A cell sits just outside the cone near A. It slides in a straight line toward the rim of the base and stops halfway. It is now half as far from the cone's surface and points more nearly along the cone, but it is three times farther from A. *Did the drawn region's excess grow or shrink?* Shrank is shadow (and Minkowski). Grew is sector (and the fins). Equivalent sharper form: should pulling a cell straight toward the cone ever be able to increase the excess? Saying "never" means every cell's drawn region must contain the straight tent from the cell to the cone, which is the shadow construction itself.

**Question 2 (the A-frame move; sector's property).** Two cells sit far from A on nearly the same ray, one just beyond the other. The outer one steps slightly farther from A and turns slightly outward, so its old direction is still inside its new fan. *Can the excess shrink?* Saying "never" is the sector (its A-dominance law). Saying "it can, because the inner cell's tent already covered most of the outer one's" is the shadow.

If Will says "never" to both, no candidate survives as stated and a new rule is needed. If he says "never" to exactly one, that side's rule is selected, subject to S54's requirement that the reason be the meaning and not the convenience.

## Reproduce

```bash
python3 records/runs/20261022-drawing-rule-straight-line/verify.py 300000
python3 records/runs/20261022-drawing-rule-straight-line/verify_two_cell.py 200000
```

No third-party packages; about 13 s and 11 s respectively.

## Files

- `external/perplexity-report.md`, `external/images/` — the outside agent's report and its two section figures, verbatim from Will's upload (evidence, not a definition source).
- `verify.py`, `verify-output.txt` — the one-cell reproduction.
- `verify_two_cell.py`, `verify-two-cell-output.txt` — the owner's check of the reviewer's two-cell A-frame example.
- `review.md` — starscream.
