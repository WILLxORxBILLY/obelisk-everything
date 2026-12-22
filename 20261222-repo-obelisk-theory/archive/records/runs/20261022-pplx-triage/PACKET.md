# Packet: Perplexity triage for the L3 drawing rule

Owner: pplx-triage. Reviewer: starscream. Tracker #16, feeding #8. Base: main `1a773e1`.

Nothing here adopts or recommends a rule (S54). Each round records the prompt sent, the bins for every claim in the paste, the numbers verified, and what only Will can answer.

## Standing context (from #10, not re-derived here)

- Straight-pull property (shadow and Minkowski satisfy, sector and fins fail): `records/runs/20261022-drawing-rule-straight-line/RESULTS.md` items 1–4.
- A-frame mirror property (sector satisfies by `Cells.sector_gap_le`; shadow fails with two far cells): RESULTS item 5.
- Open follow-up named there: a plain property separating shadow from Minkowski.

## Rounds

### Round 1 (2026-10-22, Perplexity quick response, not deep research)

**Prompt sent:**

```
Unit cone, apex A at height 1, base radius 1, 45 degree sides, sitting on the plane z = 0. A point p outside the cone and strictly between the base plane and height 1 adds a region to the cone. Rule 1 ("shadow"): p adds the convex hull of the cone and p. Rule 2 ("sweep"): p adds every point of the form x plus v, where x lies on the straight segment from A to p and v is any vector that points from A into the solid cone, keeping only points with z between 0 and 1.
Find the simplest plain-language property of the added region that one rule always satisfies and the other always violates, for every admissible p. State the property in one sentence, then give one concrete p with the two added regions described in words, no literature review.
```

**Paste:** `external/round-1.md`. **Check:** `check_round_1.py`, output `check_round_1-output.txt` (about 10 s).

**Bins:**

| # | Claim in the paste | Bin | Note |
|---|---|---|---|
| 1 | Cone set-up, p outside iff radial distance exceeds 1 − p_z | (b) | Correct; TC-020 R1 and `in_cone` in `polar.py`. |
| 2 | The shadow region conv(K ∪ {p}) is convex | (b) | True by definition; `Interior.lean` defines `shadowOf` as a convex hull; evidence file §4.2. Note the *excess* conv(K ∪ {p}) ∖ K is not convex, so the claim holds only for the whole hull, which is how the prompt phrased it. |
| 3 | The sweep region is "generally not convex", "a ribbon with gaps between the swept copies" | **(c)** | False. [A, p] is convex, the vector cone C is a convex cone, a Minkowski sum of convex sets is convex, and the slab cut preserves convexity. Already recorded: evidence file §4.4 ("convex per point"). Numeric check from the raw definition: 0 of 2000 midpoints of random pairs of M(p) points fall outside M(p), at p = (2, 0, 0.5) and at p = (0.25, 0, 0.875). The "gaps" picture is wrong because the sweep is continuous along the segment. |
| 4 | Convexity separates the two rules | **(c)** | Falls with claim 3. Both per-cell regions are convex; M(p) also contains conv(K ∪ {p}) (evidence §4.4; 0 of 2000 sampled hull points outside M(p)). So convexity cannot separate them, and no property of the form "Rule 1 has it, Rule 2 lacks it" can be a containment-type property in that direction. |
| 5 | Example p = (2, 0, 0.5) is admissible | (b) | Correct (tilt 76.0°, s = 2.06 > √2, depth 0.5). The descriptions of the two regions at p are prose only and the sweep description is wrong per claim 3. |

No number in the paste to recompute; the paste gave none. For the record at p = (2, 0, 0.5): shadow one-cell gap 0.4258 (closed form; Monte Carlo 0.4289 ± 0.0058), Minkowski 0.7452 (evidence §4.4 closed form), sector 0.6432 (quadrature, s > √2; Monte Carlo 0.6474 ± 0.0070).

**Framing check:** nothing presented as adopted; no S54 lean. The two cited references are for the definition of a convex hull only.

**What the check turned up beside the paste (owner's observation, not from Perplexity, unverified beyond this script):** the base-plane sections differ sharply at this p. The shadow's z = 0 section is exactly the base disc (p lies above the plane, so no hull point at z = 0 uses p). The sweep's z = 0 section is the hull of the base disc and a disc of radius 0.5 centred under p, reaching radius 2.5. The sector's z = 0 section, in p's azimuth, runs from radius 1 to 1.80 (base points within distance s of A). A property of the form "the excess never touches the base plane outside the cone's base disc" would hold for shadow always, fail for the sweep always (every outside cell has r + h > 1), and fail for the sector exactly when s > √2. Left as a candidate for a later round, not asserted.

**Outcome:** nothing survives into bin (a). Round 1 was a quick response, not a deep pass, and it reasoned from the word "union" instead of the definition.

**Next:** re-ask with the convexity dead end closed off and the containment stated, in deep-research mode.

### Round 2 (2026-10-22, Perplexity deep research)

**Prompt sent:**

```
Unit cone K, apex A at height 1, base radius 1, 45 degree sides, resting on the plane z = 0. A point p outside K with height strictly between 0 and 1 adds a region. Rule 1 ("shadow"): the convex hull of K and p. Rule 2 ("sweep"): all points x plus v with x on the segment from A to p and v any vector from A into K, keeping z between 0 and 1. Both regions are convex and Rule 2's region contains Rule 1's, so convexity and containment do not separate them.
Find the simplest plain-language geometric property that Rule 1's region has for every admissible p and Rule 2's region lacks for every admissible p. One sentence for the property, a short proof, and the worked case p = (2, 0, 0.5) with exact numbers.
```

**Paste:** `external/round-2.md`. **Check:** `check_round_2.py`, output `check_round_2-output.txt` (under 1 s).

**Bins:**

| # | Claim in the paste | Bin | Note |
|---|---|---|---|
| 1 | **Footprint property.** The shadow leaves the cone's base-plane footprint unchanged; the sweep always enlarges it. | **(a)** | Reproduces; not stated anywhere in the record as a property of either rule. (The owner's round-1 check had computed the same two footprints at p = (2, 0, 1/2) as a candidate; the paste supplies the general proof and the witness.) |
| 2 | Shadow proof: a hull point (1−t)k + tp at height 0 forces t = 0 and k_z = 0 because h > 0. | (a) | Correct and complete; uses only h > 0. Sampled check: hull points within 2e-3 of the base plane stick out by at most 0.015, falling with the height. |
| 3 | Sweep witness: v = (h e, −h) is an admissible direction vector (A + v on the cone's side), and q = p + v = ((r + h) e, 0) is a base-plane point at radius r + h > 1. | (a) | Correct; r + h > 1 is exactly "p outside the cone". Checked from the raw definition for 2000 random admissible cells: the witness lies in M(p) and outside the disc in all 2000. |
| 4 | Worked case p = (2, 0, 1/2): shadow footprint D(0, 1); sweep footprint conv(D(0,1) ∪ D(2, 1/2)); rightmost point (5/2, 0, 0); the discs D(2t, 1 − t/2) fill that hull. | (a) | Reproduces: 0 of 20,000 base-plane points disagree between the raw sweep membership and the two-disc hull; rightmost sampled sweep point x = 2.499. Areas for the record: disc 3.1416, two-disc hull 5.0577. |
| 5 | Eighteen sources. | (d) | Only [1] (a convex-sets lecture note) is used, for the definition of a convex combination. [2]–[18] are unrelated padding (convex-hull algorithms, extension complexity, one arXiv paper on "choric masking"). No prior-art claim is made and none is checked. |

**Framing check:** no rule presented as adopted; no S54 lean; the paste answers only what was asked.

**Extension (owner, not from the paste; `check_round_2.py` part 4):** where the other candidates stand on the footprint property.

| Rule | Footprint property | Why |
|---|---|---|
| shadow | holds for every cell above the floor (h > 0) | claim 2 |
| Minkowski sweep | fails always | claim 3 |
| sector | fails iff s_p > √2 | the sector reaches the base plane only within distance s_p of A; the rim is at √2. In p's azimuth the base-plane reach is √(s² − 1): 1.80 at p = (2, 0, 1/2) (`in_sector_of((1.02,0,0))` True); none at s = 1.30, 1.14, 0.28. |
| fin, depth cap c(t) = t | holds always | every point has depth ≤ t_p < 1 (evidence §4.6), so the fin never reaches z = 0 |
| fin, ball cap | fails iff s_p > √2 | capped at distance s_p like the sector |

Put beside #10's straight-pull property (shadow ✓, Minkowski ✓, sector ✗, both fins ✗) this separates every pair among shadow, Minkowski, sector and the depth-capped fin; the ball-capped fin is not separated from the sector by these properties. Shadow is the only candidate with both the straight-pull and the footprint property; Minkowski has straight-pull only; sector has the A-frame property only (`Cells.sector_gap_le`); the depth-capped fin has footprint only. These are facts about the candidates, not a ranking (S54).

**The question for Will, in plain words (per his 2026-10-22 rule, no labels):** A cell floats above the floor, outside the cone. Should the drawn region ever be allowed to spread along the floor beyond the cone's own base, under and around the cell? Under the shadow rule, never: the drawn region touches the floor only on the cone's base. Under the sweep rule, always: a round patch appears on the floor under the cell (at p = (2, 0, 1/2), a half-radius patch centred under it, reaching 2.5 from the axis). Under the sector rule, only when the cell is farther from the tip than the rim of the base is.

**Outcome:** claims 1–4 survive into bin (a).

**Next:** a name and reference for the sweep construction (one construction per prompt), so the record can cite rather than prove; or, if Will prefers to stay on properties, whether the sector's footprint failure beyond √2 has a plain picture of its own.

### Round 3 (2026-10-22, Perplexity deep research)

**Prompt sent:**

```
Let C be a closed convex cone in three dimensions with apex at the origin, and let S be the straight segment from the origin to a point p. Consider the set of all sums x plus v with x in S and v in C, that is, the Minkowski sum of the segment and the cone. Is there a standard name for this construction, or for the operation that sends a set to its Minkowski sum with a fixed convex cone, in convex geometry or in ordered vector spaces? Give the most standard name, one textbook or paper reference with the page or section, and one sentence on what is known about it. No proof needed.
```

**Paste:** `external/round-3.md` (body verbatim; the 127-link tail summarized). **Check:** `check_round_3.md` (Keimel's paper read at pages 3–6).

**Bins:**

| # | Claim in the paste | Bin | Note |
|---|---|---|---|
| 1 | S + C is the upward closure (upper set generated by S, saturation) of S under x ≤_C y iff y − x ∈ C; ↑_C S = S + C. | **(a)** | Correct by definition; not in the record. The sweep M(p) is the C-upward closure of the segment [A, p], cut to the slab. |
| 2 | Keimel 2008, Semigroup Forum 77, §2 defines ↑S and calls it saturation; §3 records that saturation preserves convexity. | (a), with a caveat | Both quotes verified on pp. 3 and 6 of the linked PDF. Caveat: Keimel's cones are abstract ordered monoids with any compatible partial order; the cone-induced order on a vector space and the identity ↑S = S + C are not in the paper. The reference backs the terminology and the convexity fact, not the identity. |
| 3 | "Smallest C-upper set containing the input, i.e. U with U + C = U." | (a) | Correct: C + C = C for a convex cone with 0. Trivial; not from the reference. |
| 4 | Sources [3]–[130]. | (d) | [3] is a Google Scholar profile. [4]–[130] are unrelated padding, including medical papers matched on the word "upper" and an industrial data sheet. Reference lists in deep mode on naming questions are not usable as prior-art evidence without reading each one. |

**Framing check:** nothing adopted; no lean toward a rule. The naming is for the Minkowski candidate only.

**What it buys (owner):** sweep heredity (evidence §4.4; #10 RESULTS item 2) has a two-line citable proof: ↑_C[A, p] is convex, so q ∈ M(p) gives [A, q] ⊆ ↑_C[A, p], and upward closure is monotone and idempotent. Written out in `check_round_3.md`. No new theorem.

**Outcome:** claims 1–3 survive into bin (a) as naming, with the citation caveat on 2. No question for Will arises from this round.

**Next:** the same naming question for the shadow candidate's per-cell region, the convex hull of the cone and one outside point.

### Round 4 (2026-10-23, Perplexity deep research)

**Prompt sent:**

```
Let K be a solid convex body in three dimensions, for example a solid cone, and let p be a point outside K. Consider the convex hull of K together with the single point p. Is there a standard name for this body in classical convex geometry, and for the general construction of taking the convex hull of a convex body with finitely many outside points? Give the most standard name, one textbook or paper reference with the page or section, and one sentence on what is known about such bodies. No proof needed.
```

**Paste:** `external/round-4.md` (body verbatim; 213-link tail summarized). **Check:** `check_round_4.py` (+ output), `check_round_4.md` (two cited sources read).

**Bins:**

| # | Claim in the paste | Bin | Note |
|---|---|---|---|
| 1 | No special name; "the convex hull of K and the points"; the join in the lattice of convex sets. | (b) for the hull; (a), trivial, for the lattice remark | True but incomplete: the paste's own source [4] names the one-point hull (spike, cap) and the union of such hulls (spiky ball). |
| 2 | Schneider 1993 §1.1 as the reference for the definition. | (d) | Appropriate reference; the section title quoted is unverified. |
| 3 | Support function h_{conv(K ∪ P)}(u) = max(h_K(u), ⟨u, p_i⟩). | (a) | Standard and correct; verified numerically on the repo's cone to 4e-7. Not in the record. |
| 4 | Caution: for a ball the one-point hull is a spike or cap; "cap body" requires every segment between added points to meet the ball, so it is not the general name. | (a) with a (c) edge | Spike/cap confirmed from [4]'s abstract. "Cap body = convex spiky ball" confirmed from [4] Definition 1; the segment condition as the definition is not verified here. The restriction "ball-based" is contradicted by the paste's own source [206], Stoll 1930, "Ueber den Kappenkörper eines konvexen Körpers" (of a convex body); and [4] attributes cap bodies to Minkowski. |
| 5 | Sources [5]–[218]. | (d) | Padding; 213 links, none cited in the body. |

**What the sources give the record (owner, `check_round_4.md` §iii):** with the cone for the ball, Bezdek–Ivanov–Strachan 2022 Definition 1 names the shadow rule's drawn set a *spiky body* (union of spikes conv(K ∪ {p_i})), the hull rule its convex hull, and a *cap body* the case where the two coincide. TC-020 D16's bridge is exactly the difference, so Will's ruling against counting the space between two cells is, in that vocabulary, the spiky body over its convex hull (the two coincide, a cap body, exactly when the union of tents is convex). The paper's *vertex* (a cell whose spike is not covered by the others) is the notion the two-cell example of #10 turns on. This is the literature's name for two candidates and for a ruling; it is not evidence for a rule (S54).

**Framing check:** nothing adopted; no lean.

**Outcome:** claims 3 and 4 survive into bin (a) as naming, 4 with the correction above. No new question for Will; one plain-words note for him is in "Open questions" below.

**Next:** one bounded prompt on the classical definition of a cap body (Minkowski 1903; Stoll 1930), to settle whether "every segment between two added points meets K" is the definition and so whether "no bridge" has a one-line classical statement.

### Round 5 (2026-10-23, Perplexity deep research; the breakthrough prompt)

**Prompt sent:**

```
Solid cone K in three dimensions: apex A at height 1, base a unit disc on the floor z = 0, sides at 45 degrees. A "cell" is a point outside K with height strictly between 0 and 1. A drawing rule assigns to each cell p a closed set W(p) of points with height between 0 and 1, containing p, symmetric under rotations about the cone's axis, and hereditary: whenever q lies in W(p), W(q) is contained in W(p). The "fan" of q is the set of directions from A that are nonnegative combinations of directions from A into K and of the direction from A to q.
Property 1: if q lies on the straight segment from p to any point of K, then W(q) is contained in W(p). Property 2: if q is at least as far from A as p and the direction from A to p lies in the fan of q, then W(p) is contained in W(q).
Does a rule with both properties exist? If so, describe explicitly the smallest such rule, the one whose W(p) is contained in every other such rule's W(p), and prove it is the smallest; if not, prove that none exists. Do not discuss literature.
```

Why this prompt: #10's RESULTS says that if Will answers "never" to both pictures (the straight pull and the A-frame move), no candidate survives and a new rule is needed. Nobody had asked whether a rule with both properties exists. Property 1 is the straight-pull property in set form (review finding 1 of #10); Property 2 is A-dominance monotonicity in set form (`Cells.sector_gap_le`'s hypothesis).

**Paste:** `external/round-5.md`. **Checks:** `check_round_5.md` (proof read by hand; the two readings of "symmetric"), `check_round_5.py` with `check_round_5-output.txt` (heredity numerically; one-cell gaps; about 2 min at the settings used). The committed output was regenerated 2026-10-23 (review F7): the earlier file differed from a rerun in the V column at the 4th–5th digit (0.028426 / 0.006241 / 0.029959, now 0.028459 / 0.006242 / 0.029963). The script is seeded (`random.Random(5)`), and the rerun matches starscream's numbers exactly, so the old file came from an earlier state rather than run-to-run variation. The rounded table below is unaffected.

**Reading issue (prompt's fault):** "symmetric under rotations about the cone's axis" was meant as equivariance (a cell's region turns with the cell). Perplexity read it literally (each region is a full ring) and said so. Under the literal reading its sector E(p) is the full circular sector; under the repo's reading the same argument gives the teardrop sector Sec(p) of `CellRules.lean`. The bins below are for the repo's reading, V(p) = conv(K ∪ Sec(p)).

**Bins:**

| # | Claim in the paste | Bin | Note |
|---|---|---|---|
| 1 | A rule with both properties exists; the smallest is conv(K ∪ sector(p)), restricted to cells. | **(a)** | New to the record; closes the "no candidate survives" gap of #10. Existence rests on heredity (claim 3). |
| 2 | Minimality: Property 2 puts every cell of the sector into W(p); heredity and Property 1 then put every segment from those cells to K into W(p); the segments fill the hull; closedness finishes. | **(a)** | Correct under both readings (hand check, `check_round_5.md` §i); uses convexity of Sec(p) (`convex_Sec`) for "the segments fill the hull". |
| 3 | Heredity, via "the main geometric fact": turning a direction toward the cone never shortens the reach of conv(K ∪ sector), proved in a meridian plane by three cases. | (a) for the literal ring version; **(d)→numerically supported** for the repo's V | The three cases are right (the convex-quadratic derivative argument and the tangent-then-arc boundary). The meridian reduction is valid only when the region is a ring. For the teardrop V the fact is not proved by the paste; `check_round_5.py` part A finds no violation over 60 random fan-ordered direction pairs at each of three cells with s_p < √2 (worst margin 0, i.e. never decreasing), and for s_p ≥ √2 V = Sec(p), hereditary by Lean. A proof for the teardrop is the open step. |
| 4 | Properties 1 and 2 hold for the construction given heredity. | (a) | Hand-checked (`check_round_5.md` §ii); Property 2 is `Sec`'s nesting, Property 1 is tent containment plus heredity. |
| 5 | Sources [1]–[15]. | (d) | [1] for the hull of two convex sets; the rest unrelated. |

**Numbers (`check_round_5-output.txt`, one-cell gaps):**

| cell | s | shadow | sector | V = conv(K ∪ Sec) |
|---|---:|---:|---:|---:|
| p = (0.25, 0, 0.875) | 0.280 | 0.028536 | 0.001185 | 0.0284 (integral underestimates by < 0.5%; V ⊇ tent so ≥ 0.028536; ≤ 0.0297) |
| q = (0.625, 0, 0.4375) | 0.841 | 0.006243 | 0.002220 | 0.0062 (same remark) |
| (0.9, 0, 0.3) | 1.140 | 0.029971 | 0.019810 | 0.0300 (same) |
| (2, 0, 0.5) | 2.062 | 0.425811 | 0.643181 | 0.643181 (= sector exactly) |

So V is the tent to within a percent for cells nearer than the rim, and exactly the sector for cells farther than the rim. On the #10 straight pull p → q its gap shrinks (as Property 1 demands); on the two-cell A-frame example it cannot shrink (Property 2).

**Framing check:** the paste presents the construction as the answer to the question asked, not as the rule; nothing adopted. The desk's note: V is a fifth candidate only in the sense that it is what both "never" answers force; S54 applies to it as to the others.

**Outcome:** claims 1, 2, 4 in bin (a); claim 3 in (a) for the ring version and numerically supported for the repo's version. **A new construction offered for #8: the smallest rule with the set forms of both properties. It is not a candidate in the record unless the lead places it there on Will's word.**

**The question for Will, in plain words:** the two earlier pictures were posed as a choice. This round shows they need not be: there is exactly one smallest drawing rule under which pulling a cell straight toward the cone never adds volume *and* moving a cell outward while keeping its old direction in view never removes volume (in the set form: each cell's region contains the regions of the cells on its straight segments to the cone and of the cells it A-dominates; Will's questions are about volumes, and that a "never" about volumes for every configuration forces these set forms is not shown). For a cell nearer the tip than the rim of the base it draws the straight tent from the cell over the cone together with the cell's fan of directions out to the cell's distance from the tip; for a cell farther than the rim it draws just that fan out to the cell's distance. Does "never" to both match what he means? If so, this is the rule those answers pick, and the remaining open item is a proof (or Lean) of its heredity for near cells.

**Next:** (a) a bounded prompt asking for a proof of the reach-monotonicity for the teardrop sector, with the fan defined precisely (one property, one proof); or (b) hand that step to alpha-trion. The cap-body definition prompt stays deferred.

### Round 6 (2026-10-23, Perplexity deep research)

**Prompt sent:**

```
Solid cone K: apex A at height 1, base a unit disc on the floor z = 0, sides at 45 degrees. For a point p outside K above the floor, let F(p) be the set of all points A plus v, where v is any nonnegative combination of a vector from A into K and the vector from A to p, with distance from A at most |p - A| and height between 0 and 1. F(p) is a fan-shaped sector pointing toward p, not a ring. Let H(p) be the convex hull of K and F(p). For a unit direction d from A, let reach(d) be the farthest distance from A along d that stays inside H(p).
Claim: if a direction d is a nonnegative combination of a direction from A into K and a direction d2, then reach(d) is at least reach(d2). Prove the claim for every such p, or give an explicit counterexample with numbers. No literature.
```

**Paste:** `external/round-6.md`. **Check:** `check_round_6.py`, output `check_round_6-output.txt` (1 s).

**Bins:**

| # | Claim in the paste | Bin | Note |
|---|---|---|---|
| 1 | Counterexample to the claim as posed: p = (2, 0, 1/2), d2 toward p, d = (3, 0, −2)/√13 in the fan; reach(d2) = √17/2, reach(d) = √13/2 because the ray along d meets the floor there. | **(a)** | All numbers reproduce exactly (decomposition of d, the floor point b, |b − A|). The claim as the desk posed it is false. |
| 2 | "The obstruction is the floor." | (a) | Right. |
| 3 | "This also disproves the reach-monotonicity step in my preceding answer." | **(c)** | Overreach. The round-5 fact is "q ∈ H(p) ⇒ sector(q) ⊆ H(p)", and the sector of q is floor-clipped exactly as H(p) is, so a shorter reach caused by the floor cannot push sector(q) outside H(p). Concretely: the counterexample has s_p = 2.06 > √2, where V(p) = Sec(p) and heredity is Lean-proved (`Sec_hereditary`); sampled directly, 0 of 3000 (q ∈ Sec(p), y ∈ Sec(q)) pairs leave Sec(p). For s_p < √2, H(p) lies in the ball of radius √2 about A while every ray outside the cone meets the floor beyond √2, so the floor never clips H(p) and the claim is unaffected there. The desk's prompt should have said "compare reaches within the slab" or restricted to |p − A| < √2. |

**Outcome:** the round-5 result stands as recorded; the open step is unchanged (reach-monotonicity for the teardrop sector when |p − A| < √2, where the floor plays no part). The desk's prompt was wrong, not the construction.

**Next:** re-ask with the restriction |p − A| < √2 stated and the floor removed from the question.

### Round 7 (2026-10-23, Perplexity deep research)

**Prompt sent:**

```
Solid cone K: apex A at height 1, base a unit disc on the floor z = 0, sides at 45 degrees. Take a point p outside K with distance from A strictly less than the square root of 2, so p is nearer to A than the rim of the base is. Let F(p) be all points A plus v, where v is any nonnegative combination of a vector from A into K and the vector from A to p, with length at most |p - A|. Let H(p) be the convex hull of K and F(p); it lies inside the ball of radius root 2 about A, so no ray from A outside K meets the floor inside H(p), and the floor can be ignored. For a unit direction d from A, let reach(d) be the farthest distance along d that stays inside H(p).
Claim: whenever d is a nonnegative combination of a direction from A into K and a direction d2, reach(d) is at least reach(d2). Prove it for every such p, or give an explicit counterexample with numbers. No literature.
```

**Paste:** `external/round-7.md`. **Check:** `check_round_7-output.txt` (numbers by hand).

**Bins:**

| # | Claim in the paste | Bin | Note |
|---|---|---|---|
| 1 | Counterexample: p = (4/5, 0, 2/5), |p − A| = 1; d2 at tilt 48.4° toward the midpoint of p and the rim point; d the downward axis; reach(d2) ≥ √145/10 > 1 = reach(d). | **(a)** | All numbers reproduce. Correct against the claim as posed, which quantified over all directions d. |
| 2 | "It does not settle the different claim obtained by requiring both directions to lie outside K." | (a) | Right, and that is the claim heredity needs: along any direction of tilt ≤ 45° every slab point lies in K, so Sec(q)'s cone-direction part is always inside K ⊆ V(p). The desk's prompt omitted "d outside K". |

**Outcome:** round-5 result unchanged; open step unchanged (now stated precisely: |p − A| < √2, both directions outside K). Two rounds lost to the desk's quantifier discipline; lesson recorded: state the domain of every variable in the prompt.

**Next:** re-ask with both directions required to lie outside K.

### Round 8 (2026-10-23)

**Prompt sent:** the round-7 prompt with "both directions outside the cone" added (see the desk's message of 2026-10-23; text below).

```
Solid cone K: apex A at height 1, base a unit disc on the floor z = 0, sides at 45 degrees. Take a point p outside K with |p - A| strictly less than the square root of 2. Let F(p) be all points A plus v, where v is any nonnegative combination of a vector from A into K and the vector from A to p, with length at most |p - A|. Let H(p) be the convex hull of K and F(p). Call a unit direction from A "outside" if its angle with the downward axis exceeds 45 degrees. For an outside unit direction d, let reach(d) be the farthest distance along d that stays inside H(p); it is at most root 2, so the floor never interferes.
Claim: if d and d2 are both outside directions and d is a nonnegative combination of d2 and a direction from A into K, then reach(d) is at least reach(d2). Prove it for every such p, or give an explicit counterexample with numbers. No literature.
```

**Paste:** identical, word for word, to `external/round-7.md` (including its closing sentence that the both-outside case is unsettled). Not saved again; not triaged. Either a re-paste or a cached reply. Awaiting Will.

### Round 9 (2026-10-23, Perplexity deep research; reply to the round-8 prompt)

**Paste:** `external/round-9.md`. **Checks:** `check_round_9.md` (proof read line by line; transfer to the floor-clipped sector), `check_round_9.py` with `check_round_9-output.txt` (1 s).

**Bins:**

| # | Claim in the paste | Bin | Note |
|---|---|---|---|
| 1 | Reach-monotonicity holds for outside directions, for any closed convex fan containing the cone's directions, when |p − A| < √2. | **(a)** | The missing step of round 5, now proved in prose. |
| 2 | Supporting-plane inequality (2), h x − |x|² n ∈ C at every outside boundary point, via self-duality of the 45° cone, the sphere-contact argument (3), the rim-contact normalization, bound (4) and the expansion with V. | **(a)** | Every step checked by hand (`check_round_9.md`); the expansion identity verified to 1e-15 and (2) itself verified at 2,765 outside face points over four cells with no failure. |
| 3 | The turning field preserves distance, sweeps the directions d₂ + τc, is sub-tangential to H at outside boundary points by (2), and intermediate directions stay outside the cone; invariance by a Grönwall/viability argument. | (a) | Standard (Nagumo). Checked. |
| 4 | Attainment qualification for p above the apex. | (b) | Not applicable: cells lie below A (TC-020 R1 and the slab). |
| 5 | Sources [1]–[8]. | (d) | None used; padding. |

**Transfer to the repo (desk):** the paste's sector is not floor-clipped, the repo's is; for |p − A| < √2 the below-floor part of the unclipped sector lies inside the cone of directions, so the two hulls agree outside the cone and reaches in outside directions coincide (`check_round_9.md`, last section). With this, **V(p) = conv(K ∪ Sec(p)) is hereditary for every cell** (near cells by this proof, far cells by Lean's `Sec_hereditary`), and by round 5 it is the smallest hereditary union rule with both the straight-pull and the A-frame properties.

**Status of the result:** prose proof, external and desk-checked, numerically supported at every step; not in Lean; reviewed by starscream 2026-10-23 (pass with changes; see review.md beside this file). It does not select a rule (S54). It answers "if Will says never to both" with a definite rule.

**Outcome:** claims 1–3 in bin (a). The breakthrough thread (rounds 5–9) is complete as mathematics.

**Next:** nothing further for Perplexity on this thread. Hand the round-5 + round-9 proof to starscream for review and to alpha-trion for Lean, under #8; the desk's question 4 for Will stands.

### Round 10 (2026-10-23, Perplexity deep research)

**Prompt sent:**

```
Solid cone K: apex A at height 1, base a unit disc on the floor z = 0, sides at 45 degrees. Take a point p outside K, above the floor, with distance s from A strictly less than the square root of 2 and with angle theta between the downward axis and the segment from A to p, so theta exceeds 45 degrees. Let F(p) be all points A plus v, where v is any nonnegative combination of a vector from A into K and the vector from A to p, with length at most s. Let H(p) be the convex hull of K and F(p).
Find the volume of H(p) minus the volume of K, as a closed form in s and theta if one exists, or otherwise as an explicit one-dimensional integral. Give the worked value for p = (0.9, 0, 0.3), where s = 1.140 and theta = 52.1 degrees, to five significant figures, and a one-line sanity check that the result exceeds the volume of the convex hull of K and p alone, which is 0.029971. No literature.
```

**Paste:** `external/round-10.md`. **Check:** `check_round_10.py`, output `check_round_10-output.txt` (about 20 s).

**Bins:**

| # | Claim in the paste | Bin | Note |
|---|---|---|---|
| 1 | Added volume at p = (0.9, 0, 0.3) is 0.19054, of which 0.16057 lies below the floor. | **(c) for the repo** | The desk's prompt (third time) did not cut the sector at the floor. The below-floor piece lies inside the cone directions and outside the slab; the repo's rule never contains it. Its arithmetic is right (frustum plus cap recomputed: 0.160572). The repo-relevant value is the above-floor piece. |
| 2 | Above-floor piece V_point = (r sin α − h α)/3 = 0.0299712505712. | (b) | This is the shadow one-cell gap t·E(R)/3 (evidence §4.1, `shadow_gap_one_cell`), identical to 13 digits. |
| 3 | Displayed formula R = (1 − √(1 − (s² − 1)²))/2. | (c) minor | Typo: gives 0.0230; the quoted numbers (0.17303, 1.12697) solve R + T = s², R² + T² = s², i.e. R = (s² − s√(2 − s²))/2. Below-floor only; immaterial to the repo. |
| 4 | For θ ≤ β(s) = 135° − arcsin(s/√2) the sector adds nothing above the floor beyond the tent: "the added sector fits inside the hull generated by K, p, and the lower spherical cap." | **(c)** | For the floor-clipped sector the statement to test is Sec(p) ⊆ conv(K ∪ {p}). Sampled over 25 (s, tilt) cells, 1500 points each, the sample found no point outside at cells with s ≤ 0.9 and tilt ≤ 80°, at all tilts for s = 0.5, and at (1.14, ≤ 70°), (1.30, 50°). Review (starscream 2026-10-23, F2) shows this sample misses thin pieces: Sec(p) pokes out of the tent beside p whenever r² + h² > 1, which covers seven of those "0 of 1500" cells; containment is possible only for r² + h² ≤ 1 (sampled there, not proved). The sample does catch the larger failures: near grazing or for s ≳ 1.1 at high tilt, with the sector poking up to 11% beyond the tent's reach at (0.9, 88°) and 9% at (1.14, 80°), both of which β(s) would put in the "inside" regime. So β(s) is the boundary for the unclipped hull with its below-floor cap, not the repo's. |
| 5 | The general boundary integral (solid-angle term, rim-contact branches, divergence-theorem assembly). | (d) | Not checked; no number given to check it against. Would be needed only for the in-between cells. |

**What this adds to the record:** the rule of rounds 5 and 9, V(p) = conv(K ∪ Sec(p)). V(p) differs from the tent for every near cell with r² + h² > 1 (outside the unit ball about the centre of the base): there Sec(p) pokes out of the tent beside p, along the fan's side faces. For cells with r² + h² ≤ 1 sampling found no poke-out (not proved). V is exactly the sector for s ≥ √2. The one-cell gaps tabled in round 5 are within the integral's 0.5% of the tent's. Its one-cell gap is therefore the shadow closed form on the first region and the sector's on the far region; the exact boundary of the first region for the floor-clipped sector is open (Perplexity's β(s) is for the unclipped hull). A consequence for #10: wherever V = tent (only possible for r² + h² ≤ 1), the shadow rule satisfies the A-frame property as a set inclusion among such cells, so the two-cell failure in the review needs a far or grazing cell.

**Framing check:** nothing adopted. **Outcome:** claim 4 in bin (a) as a region statement with the boundary corrected; claim 2 in (b); the headline number is (c) for the repo. **Lesson (third occurrence):** every prompt must say the drawn region is cut at the floor and the cone, or Perplexity will count what the slab excludes.

**Next:** nothing further needed from Perplexity for #8. Optional: the exact boundary of the "sector inside the tent" region for the floor-clipped sector.

## Closing summary (Will: "Done", 2026-10-23)

Ten rounds (one a duplicate paste). What survived into bin (a), new to the record:

1. **Floor property** (round 2): the shadow's drawn region touches the floor only on the cone's base, for every cell above the floor (h > 0); the sweep always puts a patch on the floor beyond it; the sector does so exactly for cells beyond the rim (s > √2); the depth-capped fin never does. With #10's straight-pull property every pair among shadow, Minkowski, sector and the depth-capped fin is split by a plain picture; the ball-capped fin is not separated from the sector by these properties.
2. **Names** (rounds 3–4): the sweep is the upward closure (saturation) of the segment from the tip to the cell under the cone order (Keimel 2008 for the terminology and convexity); the shadow's per-cell region is a spike or cap and the shadow rule's drawn set a spiky body, its convex hull a cap body when the two coincide (Bezdek–Ivanov–Strachan 2022; Minkowski; Stoll 1930). Will's "no bridge" ruling is the choice of the spiky body over its convex hull (the two coincide, a cap body, exactly when the union of tents is convex).
3. **Support-function formula** for the hull of the cone and cells (round 4), verified.
4. **The smallest rule with both "never" properties** (rounds 5 and 9): V(p) = conv(K ∪ Sec(p)) is a hereditary union rule satisfying the straight-pull and A-frame properties and is contained in every such rule, in the set form: each cell's region contains the regions of the cells on its straight segments to the cone (P1) and of the cells it A-dominates (P2). Will's questions are about volumes; that a 'never' about volumes for every configuration forces these set forms is not shown. Minimality and both properties hand-checked; heredity for near cells by the reach-monotonicity proof of round 9 (every step checked, (2) verified at 2,765 boundary points), for far cells by Lean's `Sec_hereditary`. Prose proof; not Lean; not yet starscream-reviewed.
5. **Its shape** (rounds 5 and 10): equal to the shadow tent at most for cells with r² + h² ≤ 1 (sampled there, not proved), exactly the sector beyond the rim. Its one-cell gap is the shadow closed form on the first region and the sector's on the far region.

Bin (c), wrong or inapplicable: the convexity "separator" (round 1); "cap body is ball-based" (round 4); the two floor/axis counterexamples (rounds 6–7) and the 0.19054 (round 10), all caused by the desk's prompts not cutting at the floor and the cone; one formula typo (round 10). Bin (d): every reference list beyond the one or two sources actually used.

Lessons for the next desk: define the slab cut and "outside the cone" in every prompt; say "a cell's region turns with the cell" rather than "symmetric"; deep mode's reference lists are padding.

Questions left for Will are the four listed below. Recommended next steps (not the desk's to assign): starscream review of rounds 5, 9 and 10; alpha-trion to consider Lean for V's heredity; the lead to place V beside the four candidates under #8 without ranking (S54).

## Open questions for Will

1. (from #10) A cell near the tip slides straight toward the base rim and stops halfway. Did the drawn region's extra volume grow or shrink?
2. (from #10) Two cells far out on nearly the same line from the tip; the outer one steps slightly farther out and turns slightly outward. Can the extra volume shrink?
3. (round 2) A cell floats above the floor outside the cone. May the drawn region spread along the floor beyond the cone's own base?
4. (rounds 5 and 9) If the answer to both 1 and 2 is "never", there is exactly one smallest rule that obeys both, and its construction is now proved (prose, not Lean). This holds in the set form: each cell's region contains the regions of the cells on its straight segments to the cone (P1) and of the cells it A-dominates (P2). Will's questions are about volumes; that a 'never' about volumes for every configuration forces these set forms is not shown. Does that rule, described in round 5 in words, match what he means?

Note for Will (round 4, no decision needed): the drawing rule the record calls "shadow", where each cell adds the straight tent from itself down over the cone and the drawn region is the union of these tents, has a name in the literature. With a ball in place of the cone it is a "spiky ball" (Bezdek, Ivanov and Strachan, 2022), each tent a "spike" or "cap". When the union of tents happens to be convex, it is a "cap body", studied since Minkowski. Will's ruling that the space between two cells should not count ("no i don't believe so") is exactly the choice of the union of tents over its convex hull.

## Review

Reviewed by starscream 2026-10-23 (pass with changes); required errata F1–F6 applied by the lead on the owner's behalf; see review.md beside this file.

Later result (2026-10-26, `records/runs/20261026-lean-proofs/PACKET.md` T3, tracker #31): for hereditary union rules with a covering neighbour on the cell's line of sight, continuity in the cell and positive volume next to the cell (the tent, the sector, the sweep, and V = conv(K ∪ Sec(p)) (heredity by #16's prose proof) all have these), a 'never raises the gap' property about volumes, holding in every configuration, is equivalent to its set form. So V's minimality (review F1) holds in the volume form as well as the set form, among rules of this kind.
