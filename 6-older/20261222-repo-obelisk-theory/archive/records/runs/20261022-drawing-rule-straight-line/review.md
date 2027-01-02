# Review: a straight-line test separating the shadow and sector rules

Reviewer: starscream. Reviewed the run folder as it stands in worktree `drawing-rule-straight-line` (base main `87ee839`, run folder untracked, no other changes in the tree). Owner: lead.

## Verdict: pass with changes

The numbers are right. I reproduced all of them, and recomputed the shadow, sector and Minkowski volumes at p and q by methods that do not use `polar.py`. Both nesting proofs are correct. Changes are still needed before this goes to Will, for three reasons. First, RESULTS gets the property's relation to heredity wrong. Once that is corrected, the property turns out to be close to the shadow rule's own construction restated. Second, the question for Will gives only the shadow-side universal property. There is an equally plain A-frame property that the sector satisfies (already proved in Lean) and the shadow violates. Third, the fin family is not open: the evidence file's closed forms settle it on this very example. Nothing in RESULTS adopts or recommends a rule outright. The leaning comes from these omissions and from one framing paragraph (§"What it establishes" item 5).

## Findings, by severity

### 1. Medium-high: heredity does imply the property for shadow and Minkowski; the property amounts to "each cell's region contains its shadow tent"

RESULTS item 4 says heredity "concerns q inside W(p) … so heredity says nothing about it". That holds for the sector, where q lies outside Sec(p). It is false for the two rules that satisfy the property: for them, heredity *is* the proof.

- **Shadow.** q = (1−λ)p + λc with c in the cone lies in conv(K ∪ {p}) by convexity. Heredity then gives shadowOf q ⊆ shadowOf p. Heredity of the shadow is already proved in Lean (`shadowOf_hereditary`, `CellRules.lean`) and stated in the evidence file (§4.2). The external report's "two-line proof" is this corollary.
- **Minkowski.** The evidence file (§4.4) states that M(p) is hereditary and contains conv(K ∪ {p}). Together these give the property at once. The lead's item 2 algebra is a correct direct proof of the same thing (finding 6).
- **General form.** For any hereditary union rule W, the set-inclusion form of the property, for every p, every c in K and every λ, is equivalent to conv(K ∪ {p}) ⊆ W(p) ∪ K. Proof: (⇐) is the argument above. For (⇒), q ∈ W(q) ⊆ W(p) ∪ K for every q on a segment [p, c], and those segments fill conv(K ∪ {p}).
- **Consequence for the sector.** Lean already proves `shadowOf_subset_Sec`: for a cell at distance ≥ √2 from A, its shadow lies inside its sector. So the sector *satisfies* the property for every cell at distance ≥ √2 from A. Its violation is confined to cells within √2 of A, where the ball cap cuts the tent short of the base rim.

Why this matters for Will: answering "never" to the sharper question is, for union rules, the same as requiring every cell's drawn region to include the straight tent from the cell to the cone. That is the shadow rule's construction, set as a lower bound. Will should be told this plainly, because it is the content of his yes. S54 is relevant here, since a property that restates one candidate's construction is close to choosing on that candidate's merits. RESULTS should replace item 4's heredity sentence and add this equivalence. The statement "not among the theorems" is true only literally: the property is a one-step corollary of a Lean-proved theorem.

### 2. Medium: the question for Will is one-sided; an equally plain A-frame property separates the rules the other way

Item 4 of the brief asked for a straight pull with the opposite sign disagreement (sector shrinks, shadow grows). None exists: by the proof, the shadow gap cannot rise under any straight pull toward the cone. But the mirror question in A's frame does have a counterexample.

**Sector-side property:** "if a cell moves no closer to A and its old direction stays within its new fan, the excess cannot shrink." This is `ADom` monotonicity. The sector satisfies it for any number of cells (`Cells.sector_gap_le`, Lean-proved). The shadow satisfies it for one cell, since that follows from D2 and (Rad) in the evidence file. It **violates** it with two cells. My example:

- Cell o = (2.985, 0, 0.5025) stays put.
- Cell p′ = (2.9652, 0, 0.4772), at tilt 80° and distance 0.99·s_q from A, moves to q = (3, 0, 0.5), at tilt 80.5° and s_q = 3.041.
- ADom(p′, q) holds, so Sec(p′) ⊆ Sec(q).
- p′ ∉ conv(K ∪ {q}) and p′ ∉ conv(K ∪ {o}). o lies on q's ray at 0.995 of q's distance, so its shadow covers almost all of q's.
- Measured by fresh Monte Carlo from the raw definitions (150,000 samples, counting points gained and lost separately):
  - shadow gap: +0.00028 gained, −0.00514 lost, net **−0.0049, falls**;
  - sector gap: +0.00427 gained, 0 lost, net **+0.0043, rises**, as its law requires.

So the asymmetry is real but narrower than RESULTS implies. The straight-pull test separates the rules with **one** cell. The A-dominance test needs **two** cells, with cells far from A (I found Sec(q) ⊄ conv(K ∪ {q}) mainly for s_q > 1). RESULTS' "second, sharper form" gives Will only the shadow-favouring universal property. It should either pair it with this A-frame one, or state the asymmetry explicitly.

Item 5's framing should be rebalanced at the same time. It calls departure *and the interior residual* "the project's compatibility measure" and says shadow moves "with both", sector "against both".

- The interior share is a companion quantity, not a compatibility measure (`polar.py` docstring: "not a reading and not L2"). A12/P4 names only departure.
- The paragraph omits R7, Will's "We can use distance from A as the way to measure", which points toward the sector's coordinate.

By itself, "By S54 this is evidence for Will, not a reason to select" does not undo the lean of that paragraph.

### 3. Medium-low: the fin family is settled on this example, not open

The evidence file gives fin one-point gaps λc(t)³V(θ) (depth cap) and λs³V(θ) (ball cap), with V = ι·π/3. On p → q:

- depth-capped fin, c(t) = t: 0.000400λ → 0.003484λ, **rises**;
- ball-capped fin: 0.004471λ → 0.011638λ, **rises**.

Both fail the property, so the survivors are hull, shadow and Minkowski. This rests on Letta's fin identity, which the earlier session listed as unchecked, but the sign holds by a wide margin: the t³ factor alone grows 91-fold. Item 3 and the "does not establish" bullet should say so. The same bullet says the no-bridging ruling "and (Rad)" narrow the field to shadow and Minkowski. In fact D16 removes the hull, and (Rad) removes nothing here, since all three satisfy it.

### 4. Low: what exactly is proved (brief item 3)

The proved statement: for any place p in the slab, any c in the solid truncated cone K (apex, interior, base disc or rim) and any λ ∈ [0, 1], q = (1−λ)p + λc gives conv(K ∪ {q}) ⊆ conv(K ∪ {p}). Hence the union gap with q is at most the union gap with p, for any fixed set of other cells. It also holds when several cells are each pulled toward their own cone points at once.

- It holds for all c and λ, not only the base rim. Once the segment enters K, q is no longer an admissible cell (R1), so for cells the statement is for λ up to the surface crossing. As sets it continues trivially, with conv(K ∪ {q}) = K.
- RESULTS item 1's "whatever the others do" is wrong as worded. If another cell moves outward at the same time, the gap can rise. It should read "with the other cells held where they are (or each also pulled toward the cone)".
- The result is proved in prose only, not in Lean. RESULTS does not claim Lean, which is correct.

### 5. Low: label errors

Item 5 calls the ray ruling "Ruling 1" and the no-bridging ruling "Ruling 2". In TC-020, R1 is "nothing can be placed inside the cone" and R2 is height fixity. The intended rulings are **R6** and **D16**. In a document for Will this will confuse.

### 6. Low: two-routes sentence and Minkowski proof details

- **Two-routes sentence.** "p → q is a move away from A, so that law permits the sector gap to grow" is accurate against `Cells.sector_growth_routes_cell` (`ADrewOut` holds because s_q > s_p). But the move is mixed: `ADrewIn` also holds, since p ∉ Cdir{q} (p's tilt of 63.4° exceeds q's 48.0° at the same azimuth). So the law permits either sign and is silent here. Say that rather than "permits growth".
- **Item 2 algebra.** Correct. μ′ = μ + λ − μλ gives 1 − μ′ = (1−μ)(1−λ), and the residual term (1−μ)λ(c − A) has a nonnegative coefficient. C (the vector cone at A, apex at the origin, so that c − A ∈ C for c ∈ K) is the right object.
  - The proof also uses C + C ⊆ C (C is a convex cone) to absorb the original summand. That step is unstated.
  - It omits the slab: the evidence file's rule is ([A, p] + C) ∩ Σ. Intersecting both sides with Σ preserves the inclusion, so the slab cut breaks neither proof. For the shadow, K and p already lie in the convex slab.
  - Write both steps in.

### 7. Low: small inaccuracies

- **Path claim.** "Holds for the first six tenths of the path": the sector gap stays above its starting value until λ ≈ 0.758 (bisection on the closed form) and rises until about 0.4. "About three quarters" is the accurate figure.
- **Runtime.** "About four minutes" at 300,000 samples: 100,000 samples took 4.3 s here.
- **"First configuration in the record where two surviving candidates disagree on the sign of L3."** I could not confirm this. The worlds-viewer planted world computes shadow and sector changes over many windows (`depart_in`, `fall`, `tilt_in_draw_out`, …) and does not report shadow-vs-sector sign comparisons, so such windows may already exist unreported. Soften to "the first written down".

### 8. Information: where the disagreement lives

The disagreement sits near A. Over 125,730 random straight pulls toward random cone points at random azimuths (one cell, closed forms), the shadow and Minkowski gaps never rose, and the sector gap rose in 49 cases. Restricted to start cells with s_p ≤ 0.3, it rose in 5%. For pulls from cells with s_p ≤ 0.5 toward a random point of the base rim, it rose in 37%. One sentence on this would help Will see that the test picks out cells close to A pulled toward the far rim.

## What I reproduced and how

- **verify.py.** `python3 records/runs/20261022-drawing-rule-straight-line/verify.py 100000` from the worktree root (`/usr/bin/python3`, 4.3 s). The closed forms, sector quadrature, sign table, path table and the "reproduced to 1e-8: True" line all match `verify-output.txt` exactly. Monte Carlo at 100k samples: shadow 0.02736 ± 0.00104 and 0.00608 ± 0.00049; sector 0.00112 ± 0.00021 and 0.00220 ± 0.00030. All are within 1σ of the closed forms.
- **Independent recomputation.** My own scripts in the scratchpad, not committed, with no import of `obelisk`:
  - **Shadow.** I used the exact section of conv(K ∪ {p}) at height z, the convex hull of two discs (centres 0 and λ_max·p_xy, radii 1 − z and 1 − z − λ_max(1 − h_p)). I took its closed-form area, (π − φ)r₁² + φr₂² + (r₁ + r₂)√(d² − (r₁ − r₂)²) with cos φ = (r₁ − r₂)/d, and integrated with Simpson's rule split at h_p. Result: **0.02853555, 0.00624287**, identical to 1e-8.
  - **Sector.** I tested fan membership from the definition (w ∈ Cdir{p} iff w − b·u ∈ C for some b ≥ 0, by concave maximization in b). I found the fan's tilt reach by bisection at 3,000 azimuths, giving Ω(p) = 0.162845 and Ω(q) = 0.011204. Then s³Ω/3 = **0.00118532, 0.00222028**, matching to rounding. A raw 3D Monte Carlo from the definition (200k samples) gives 0.001202 ± 0.000023 and 0.002116 ± 0.000159.
  - **Minkowski.** Section integration, a disc-plus-point hull below depth t and a two-disc hull above, gives 0.0753517 and 0.0101690, matching evidence §4.4.
- **Hand checks.**
  - Departure: r − (1 − h) = 0.125 and 0.0625.
  - Interior share: (arccos a − a√(1 − a²))/π with a = 1/R, at R = 2 and R = 10/9, gives 0.1955 and 0.0187.
  - External 2D areas: 1/16, 1/32, (5/128)·arctan(1/3), (181/512)·arctan(1/19).
  - External 3D bounds: V_S(p) ≤ 0.0017626 and V_S(q) ≥ 0.001976. These give a rigorous sector reversal that does not depend on Ω.
  - External formulas: the shadow and Ω formulas are algebraically the repo's.
- **Lean, read and not rebuilt.** I read `CellRules.lean` for `Hereditary`, `shadowOf_hereditary`, `Sec`, `ADom`, `ADrewIn`/`ADrewOut`, `sector_gap_le`, `sector_two_routes_cell`, `sector_growth_routes_cell` and `shadowOf_subset_Sec`, and `Interior.lean:1370` for `shadowOf := convexHull ℝ ({p} ∪ cone)`. That definition matches the per-cell region in RESULTS and in `polar.in_shadow_of`. No Lean file changed in this run, so I did not rebuild.

## What I did not check

- Monte Carlo at 300,000 samples (I ran 100,000).
- The external report's figures in `external/images/`.
- Letta's fin identity (finding 3 relies on it; only the sign is used).
- Whether Sec(q) ⊆ conv(K ∪ {q}) holds exactly for s_q ≤ 1. In 3,000 samples I found one exception, possibly tolerance. It would make the A-frame mirror impossible for near cells, and I did not pursue it.
- A search of the planted-world outputs for earlier shadow/sector sign disagreements.
- The tracker issue, `pytest`, and the Lean build.
