# Round 5 check: the smallest rule with both of Will's "never" properties

Two readings of "symmetric under rotations about the cone's axis" in the prompt:

- **Literal (Perplexity's):** each W(p) is itself a ring, invariant under axial rotation. Then the sector in the construction is the full circular sector E(p) (all azimuths, tilt ≤ tilt(p), distance ≤ s_p).
- **The repo's (equivariant):** W(Rp) = R·W(p) for rotations R about the axis; a cell's region turns with the cell. Then the same argument gives the teardrop sector Sec(p) = Cdir{p} ∩ ball(s_p) ∩ Σ of `CellRules.lean` in place of E(p), and the candidate is **V(p) = conv(K ∪ Sec(p))**.

Perplexity flagged its reading explicitly. The prompt was ambiguous; the repo's reading is the one that matters, and the checks below are for V. Everything is for cells (points outside K in the slab), as the paste also states.

## (i) Minimality (the paste's "Why it is smallest"), rechecked by hand

Let W be hereditary (q ∈ W(p) ⇒ W(q) ⊆ W(p)), with p ∈ W(p), satisfying
- P1: q on a segment from p to a point of K ⇒ W(q) ⊆ W(p);
- P2: s_p ≤ s_q and dir(p) ∈ fan(q) ⇒ W(p) ⊆ W(q).

For a cell x ∈ Sec(p): s_x ≤ s_p and dir(x) ∈ Cdir{p} = fan(p), so P2 gives x ∈ W(x) ⊆ W(p). Heredity: W(x) ⊆ W(p). P1 at x: every cell on every segment from x to K lies in W(x) (it lies in its own region), hence in W(p). The union of those segments over x ∈ Sec(p) is conv(K ∪ Sec(p)) because K and Sec(p) are both convex (`convex_Sec`), and the hull of a union of two convex sets is the set of segments between them. Closedness fills the boundary. So W(p) ⊇ V(p) ∖ K. **Correct**, under either reading (with E(p) in the literal one, where "axial symmetry supplies all other azimuths" is the step that puts the whole ring into W(p)).

## (ii) Existence: V satisfies P1 and P2 given heredity

- P2: ADom(p, q) ⇒ Sec(p) ⊆ Sec(q) (`Sec_hereditary` route in Lean: `Cdir_singleton_subset` and the ball) ⇒ V(p) ⊆ V(q). ✓
- P1: q on a segment from p to K lies in conv(K ∪ {p}) ⊆ V(p); heredity then gives V(q) ⊆ V(p). ✓
- Containment of p, closedness, slab, equivariance: immediate. ✓

So everything rests on **heredity of V**: q ∈ V(p) ⇒ V(q) ⊆ V(p), i.e. Sec(q) ⊆ V(p) for every q ∈ V(p) (then conv(K ∪ Sec(q)) ⊆ V(p) by convexity of V(p)).

## (iii) Heredity: the easy case and the reduction

- s_p ≥ √2: K ⊆ Sec(p) (K ⊆ ball(√2) ∩ Cdir{p} ∩ Σ), so V(p) = Sec(p), hereditary by `Sec_hereditary`. ✓ (Matches the paste's first case.)
- s_p < √2: then V(p) ⊆ ball(√2) and V(p) ⊆ Cdir{p} ∩ Σ (both convex and containing K ∪ Sec(p)). For q ∈ V(p): fan(q) ⊆ fan(p), and s_q ≤ √2. Sec(q) reaches the floor only at tilt τ with s_q ≥ 1/cos τ > √2, so never (except the rim); hence Sec(q) ⊆ V(p) iff for every unit direction d ∈ fan(q) the point A + s_q d lies in V(p), because V(p) is convex and contains A. Writing ρ_V(d) for the radial extent of V(p) from A along d, this is ρ_V(d) ≥ s_q, and since s_q ≤ ρ_V(dir(q)) it is implied by

  **(RM) ρ_V(d) ≥ ρ_V(d′) whenever d ∈ fan(d′)** ("turning a direction toward the cone never shortens the reach").

  This is exactly the paste's "main geometric fact", which it proves for the literal ring version by a meridian-plane case analysis (I checked the three cases: for R < √2 the outer boundary from the rim point B to P is the segment BP when P·B ≥ R², along which the distance from A decreases because the squared distance is a convex quadratic with nonpositive derivative at P; otherwise it is the tangent from B to the circle of radius R and then the arc, along which the distance decreases then stays constant). In the ring version each meridian section is the 2-D hull of the triangle and the circular sector, so the argument is complete there. **For the teardrop V the meridian sections off p's azimuth are not hulls of sections, and (RM) is not proved by the paste.** It is checked numerically in `check_round_5.py` part A: random direction pairs d′ ∈ fan(p), d ∈ fan(d′), at three cells with s_p < √2, comparing ρ_V (from sampled tents of Sec(p) points and bisection on `in_shadow_of`, refined by hill-climbing). Output in `check_round_5-output.txt`.

## (iv) What V is, in words

For a cell farther from the tip than the rim of the base (distance ≥ √2): V(p) is the sector itself. For a nearer cell: the straight tent from the cell over the cone, together with the cell's sector and every straight segment between the two. For the near cells of #10 the sector is tiny and V is within a few percent of the tent (part B of the output).

## (v) Where V stands on the record's properties

| | V = conv(K ∪ Sec) |
|---|---|
| hereditary union rule, closure operator (evidence Thm 2.2) | yes if (RM) holds (numerically supported) |
| R6 (changes along rays from A) | yes: Sec(p) grows with s_p |
| D16 (no bridge) | yes: union rule |
| straight pull (P1) | yes, by construction |
| A-frame (P2) | yes, by construction |
| footprint | holds for s_p ≤ √2 (V ⊆ ball(√2) does not reach the floor outside the disc); fails for s_p > √2 (V = Sec) |
| convex per cell | yes |
| one-cell gap | = sector's for s_p ≥ √2; ≥ max(shadow, sector) always |

Nothing here selects V; it is the canonical answer to "what if Will says never to both", which #10's RESULTS left as "no candidate survives".
