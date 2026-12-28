# Review: research packets #15, #17–#20 (branch claude/research-packet-905ad9 at b621caa) and the triage packet #16 (branch claude/pplx-triage-bd9b2f at 75541a9)

Reviewer: starscream. Date: 2026-10-23. Brief: the lead, session "Obelisk main takeover". I read both worktrees in place. Both were clean at the stated tips, and both diffs against main touch only `records/runs/`. I did not edit any packet and did not commit. My scripts are in the session scratchpad, not in the repo.

Where this file lives: the brief asked for it at `cranky-ritchie-6f2cda/records/runs/20261023-research-packet-review/review.md`. The session's worktree hook blocks writes into another worktree, so it sits at the same relative path in worktree `status-check-406531`. The lead should copy it into the branch.

Labels: **required** means the erratum must be applied before merge. **Advisory** means no change is required.

Framing check, across all six packets. None of them states as adopted, selected or ratified anything that is only Will's preference. The tent preference appears only in `20261022-schreiber-reading/dialogue.md`. It is recorded there verbatim as a preference, followed by Will's "Idk", with the proposed W- entry explicitly withdrawn. That record is correct. The law of motion in #20 is labelled throughout as a proposal and not as adopted. The overclaims I did find are of four kinds: computed results stated as structure, the researcher's readings stated as facts about Will's words, two mathematical errors, and one false region claim in #16.

---

## #15 Schreiber reading (`records/runs/20261022-schreiber-reading/`): pass with changes

F1 (**required**). PACKET.md F2 (line 34 heading, line 38): "A drawing rule is a functor, and the hull failed to be one" and "So D16 … is … the ruling that the drawing rule must be a functor from the preorder of configurations to regions under inclusion." This is false as worded. The hull is a closure operator (evidence §4.1), so it is monotone, and a monotone map between preorders is a functor. What the hull fails is join preservation: hull(σ ∪ σ′) ⊋ hull(σ) ∪ hull(σ′), which is the bridge. Union rules are the join-preserving (Alexandroff, "additive") closures of evidence Theorem 2.2. Erratum: change the heading to "A union rule is a join-preserving functor; the hull is a functor that does not preserve joins". Change the sentence to "So D16 is, in this vocabulary, the ruling that the drawing rule must preserve joins: the region of a union of configurations is the union of their regions. The hull is monotone, so it is a functor between the preorders; it fails only join preservation (the bridge, evidence Theorem 2.2)." In the Picture paragraph (line 36), replace "A rule that 'comes with its induced mapping' must then draw a region that contains the old region. The union rules do this cell by cell." with "Every candidate, the hull included, then draws a region containing the old one; the union rules in addition draw each cell's region independently of the others."

F2 (**required**). §6 bullet 1 (line 122): "No transcript was available without installing software." This contradicts §4 row 12 (line 104), which says the caption transcript Will supplied was read at five passages and is committed as `external/schreiber-toe-transcript.md`. Erratum: "Did not watch either Theories of Everything video or Schreiber's talk. For the Schreiber episode, the caption transcript Will supplied (external/schreiber-toe-transcript.md) was read at the passages listed in §4 row 12. The other videos were read from titles, descriptions and chapter lists only."

F3 (advisory). F6 (line 62): "the only additive reading is the raw change". Precisely: an additive, strictly increasing n is a positive multiple of the raw change, and every such multiple is unbounded. The proof is correct, and it needs repeated windows with equal raw change to be realisable, which they are because cells can lie arbitrarily far out.

F4 (advisory). F1 (line 32), "every surviving candidate factors as 'fan plus a cap'". The proof covers shadow, sector and Minkowski (it is #18 T1). The fin is not checked. Say "shadow, sector and Minkowski".

---

## #16 Perplexity triage (`records/runs/20261022-pplx-triage/PACKET.md`): pass with changes

Headline check. The minimality argument of round 5 (`check_round_5.md` §i) is correct. For a cell x ∈ Sec(p), P2 gives x ∈ W(x) ⊆ W(p). P1 at x covers every cell on a segment from x to K. The segments between the two convex sets K and Sec(p) fill their hull, and closedness adds the floor points. Heredity of W is not even needed for minimality. Existence (§ii) is correct and rests on heredity of V.

I read the round-9 heredity proof line by line and it holds. Every step checks:
- the E-contact is a single point on the sphere of radius R;
- the derivative inequality gives W_f ∈ C by self-duality;
- the K-contact is the unique rim point when h > 0 and n is not vertical;
- −1 < m < 1;
- f·b ≥ R² and L ≤ 2 − R²;
- the expansion identity (I recomputed |x|² = 2(1−λ) + λR² − λ(1−λ)L and V by hand);
- V ∈ C;
- the turning field preserves |x| and is sub-tangential;
- Nagumo invariance, with the trajectory staying outside C;
- the transfer to the floor-clipped sector for R < √2, since below-floor points of E have horizontal radius < 1 < depth.

For s ≥ √2, V = Sec and `Sec_hereditary` (CellRules.lean:345) applies. I also tested reach-monotonicity adversarially with an independent support-function method (no `obelisk` import). Over 203 turned direction pairs at 8 near cells, including s = 1.41 at tilt 89.5° and s = 0.30 at tilt 89.5°, the worst margin was −2e-16 (that is, equality), and 143 pairs were strictly increasing. So the headline stands, narrowed as F1 and F2 below.

F1 (**required**). Closing summary item 4 (line 299), round 5's question for Will (line 183) and Open question 4 (line 313) say V is the smallest rule "honouring both of Will's possible 'never' answers". What is proved is minimality among rules with the set forms P1 and P2. Will's questions (Open questions 1–2) are about volumes. That a volume "never" for every configuration forces the set forms is not shown; #17 F4 meets the same gap for straight-down moves and leaves it conjectured. Erratum: add to item 4 and to question 4: "in the set form: each cell's region contains the regions of the cells on its straight segments to the cone (P1) and of the cells it A-dominates (P2). Will's questions are about volumes; that a 'never' about volumes for every configuration forces these set forms is not shown."

F2 (**required**). Round 10, "What this adds" (line 286), says V "coincides with the shadow rule's per-cell tent on a large region of near cells (at least all tested cells with s ≤ 0.9 and tilt ≤ 80°, and s = 0.5 at all tilts) … strictly larger than both only for cells with s ≳ 1 at high tilt". Closing item 5 (line 300) repeats it. This is false.

Sec(p) pokes out of the tent next to p whenever r² + h² > 1 (cell coordinates r = distance out, h = height). The reason: in each side face of the fan (the plane through A, p and the tangent generator), the tent is the triangle A, p, g₁, with g₁ the rim end of that generator. The sector is the circular sector of radius s. The arc leaves the triangle at p exactly when the angle at p is acute. With |pg₁|² = s² + 2 − 4t and |Ag₁|² = 2, that happens iff s² > 2t, iff r² + h² > 1.

Confirmed with the repo's own `in_sector_of` / `in_shadow_of`, at points 0.001–0.01 from p along that face, which are in Sec, not in the tent and not in K:
- (r, h) = (0.6, 0.81), r² + h² = 1.016: pokes;
- (0.6, 0.79), 0.984: does not;
- (0.8457, 0.6922), i.e. s = 0.9 at tilt 70°: pokes;
- (0.4997, 0.98255), i.e. s = 0.5 at tilt 88°: pokes.

The 1500-point volume sample in `check_round_10.py` (3) reports 0.000 at (s, tilt) = (0.5, 80), (0.5, 88), (0.9, 70), (0.9, 80), (1.14, 60), (1.14, 70) and (1.30, 50). All of these have r² + h² > 1. The pieces are thin and the sample misses them.

Erratum for line 286: "V(p) differs from the tent for every near cell with r² + h² > 1 (outside the unit ball about the centre of the base): there Sec(p) pokes out of the tent beside p, along the fan's side faces. For cells with r² + h² ≤ 1 sampling found no poke-out (not proved). V is exactly the sector for s ≥ √2. The one-cell gaps tabled in round 5 are within the integral's 0.5% of the tent's." Closing item 5: replace "equal to the shadow tent on a large region of near cells" with "equal to the shadow tent at most for cells with r² + h² ≤ 1 (sampled there, not proved)". Delete "strictly larger than both only for far-ish grazing cells". In the "consequence for #10" sentence, keep "wherever V = tent" and add "(only possible for r² + h² ≤ 1)".

F3 (**required**). Round 5 Outcome (line 181): "**A new, canonical candidate for the record**". The record's field is shadow, sector, Minkowski and fin (TC-020 D6). Erratum: "A new construction offered for #8: the smallest rule with the set forms of both properties. It is not a candidate in the record unless the lead places it there on Will's word."

F4 (**required**). Round 2 extension table (line 73) "shadow | holds always" and closing item 1 (line 296) "the shadow's drawn region touches the floor only on the cone's base". This holds only for cells above the floor. The cell domain is 0 ≤ h < 1, and a cell at h = 0 adds the patch conv(disc, p_xy) minus the disc (#18 T4). Erratum: "holds for every cell above the floor (h > 0)" in both places.

F5 (**required**). Round 4 "What the sources give" (line 134), "the spiky body over the cap body", and closing item 2 (line 297), "Will's 'no bridge' ruling is the choice of the spiky body over the cap body". A cap body is the case where the union of spikes is already convex. In that case there is nothing to choose. `check_round_4.md` §iii itself says "over its convex hull". Erratum, in both places: "the spiky body over its convex hull (the two coincide, a cap body, exactly when the union of tents is convex)". The closing "Note for Will" (line 315) is already correct.

F6 (**required**). Round 2 (line 79), "this gives a pairwise-separated field", and closing item 1, "every pair of surviving candidates is split by a plain picture". The ball-capped fin is in the field but is missing from line 79's list. By the table at line 77 it matches the sector on footprint (fails iff s > √2), and both fail straight pull. The A-frame property for the ball fin is not given. Erratum: "every pair among shadow, Minkowski, sector and the depth-capped fin; the ball-capped fin is not separated from the sector by these properties."

F7 (advisory). Running the committed `check_round_5.py` does not reproduce `check_round_5-output.txt` in the V column at the 4th–5th digit: 0.028459 / 0.006242 / 0.029963 against the committed 0.028426 / 0.006241 / 0.029959. The packet's rounded table is unaffected. Regenerate the output.

F8 (advisory). Line 259, "external and desk-verified": "desk-checked" is the accurate word, since verification is reserved for builds and review.

Names. Keimel's terminology and the convexity fact, with the caveat that the identity ↑S = S + C is not in the paper, are recorded honestly. I did not re-read the sources (see "Not checked").

---

## #17 Shadow vs Minkowski (`records/runs/20261022-shadow-vs-minkowski/PACKET.md`): pass with changes

F1 is correct. In depth coordinates (0,0,δ) ∈ C, so p′ ∈ p + C ⊆ [A,p] + C, inside the slab. The sweep is hereditary because λ(a + c) = λa + λc, with λa ∈ [A,p] and λc ∈ C, and C + C ⊆ C. Union monotonicity does the rest. I tried edge cases (a floor-level end point, several cells, the mirror move) and found no counterexample. The shadow one-cell derivative E − RE′ = −arccos(1/R) is correct (E′ = √(R²−1)/R).

F1 (**required**). §1 (line 18): "the straight-down property is, for hereditary union rules, equivalent to a containment statement". F4 proves only ⇐; ⇒ is conjectured there. Erratum: "is implied by a containment statement ('the vertical segment below each cell lies in its own region'); the converse is conjectured (F4)".

F2 (**required**). F4 heading (line 58) "[proved, trivial]" is placed over a half that is conjectured, and the parenthesis "(⇐: … ⇒: … the gap of {p′}... this direction needs…)" is broken off mid-sentence. Erratum: change the heading to "[⇐ proved; ⇒ conjectured]" and replace the parenthesis with "(⇐: p′ ∈ W(p) and heredity give W(p′) ⊆ W(p). ⇒ would need, for every p′ below p outside W(p), a neighbour o with W(o) ⊇ W(p) and p′ ∉ W(o); whether one always exists is conjectured.)"

F3 (**required**). §1 (line 18), F5 (lines 64, 66, 72), Case C and question 2 (line 101) all say the sector grows eightfold. The factor 8 = 2³ holds only while the doubled distance is still ≤ √2, that is, for a start within √2/2 ≈ 0.71 of A. Beyond that the floor cut lowers it (7.15 in the example). Erratum: in §1 and F5, replace "(for distances up to √2 from A …)" with "(when the doubled distance is at most √2, i.e. starting within 0.71 of A; less beyond, 7.15 in the example)". In question 2, replace "Under the sector it grows eightfold" with "Under the sector it grows eightfold while the cell stays nearer the apex than the rim is, somewhat less beyond".

F4 (**required**). F5 (line 66), "which runs from 2 (t → 0) down to 1 (t → 1)". Doubling the depth stays inside the slab only for t ≤ 1/2, where the factor is 8/7 ≈ 1.14. Question 2's "1.1 times near the floor" describes a cell that starts halfway down and ends on the floor. Erratum: in F5, "from 2 (t → 0) down to 8/7 ≈ 1.14 at t = 1/2, the deepest start whose double stays in the slab". In question 2, "1.1 times for a cell starting halfway down, which ends on the floor".

F5 (advisory). F2 and F3 label the two-cell rises "computed", but both are provable by the containment argument the packet gives. If p′ ∉ W(o) ∪ K, then W(p′) contains a positive-volume piece near p′ that misses the closed set W(o) ∪ K. The sector's shell between radii 2.080 and 2.119 lies above the floor (floor distance 3.03 along p′'s direction). Relabel both "proved (containment); sizes computed".

F6 (advisory). One-cell sector straight-down (F3 line 56, §6). For s ≤ √2 the claim reduces to a one-variable inequality: d ln(s³Ω)/dt < 0 ⟺ R(1+R²)Ω′(R)/Ω(R) > 3. I evaluated it over R ∈ (1, 2000) with the closed-form Ω: the minimum is 9.13, at R ≈ 2.20, so a proof by interval bounds or end asymptotics plus monotonicity is easy. For s > √2 (floor-clipped) I found no easy argument. My independent grid of 6,772 straight-down moves, which also covers r < 1.1 (the packet's grid starts at 1.1), found no rise.

F7 (advisory). F1's "Mirror" sentence ("p ∈ W_M(p′) is false, but …") is garbled. Write it as "Raising p′ to p replaces W_M(p′) by W_M(p) ⊇ W_M(p′), so the gap cannot fall."

F8 (advisory). §Reproduce: the 4 single-point rises in `search-output.txt` are real symmetric-difference points under common random numbers, not noise. They are consistent with F2.

---

## #18 Members or rules (`records/runs/20261023-members-or-rules/PACKET.md`): pass with changes

T1 is correct: carved(q) ⊆ carved(p) ⟺ q ∈ Cdir{p}, by bipolarity with C* = C, the strict and non-strict forms matching by complement. T2(a) and (c) are correct. T3 is correct except for the edge case in F3. For T4 I recomputed the sweep's floor patch independently as the two-disc hull area minus π, which equals tE(2−t) to 4 decimals at four cells. The tent and sector arguments are correct.

Lean citation. I read `Obelisk.Interior.shadowOf_subset_Sec` at CellRules.lean:722. Its hypotheses are `p ∈ slab` and `2 ≤ ‖p.1‖² + (1 − p.2)²`; its conclusion is `shadowOf p ⊆ Sec p`. Here `Sec p = {q | q ∈ slab ∧ q ∈ Cdir {p} ∧ distA q ≤ distA p}` and `shadowOf p = convexHull ℝ ({p} ∪ cone)`. That is exactly the "if" half T3 uses ("for s_p ≥ √2 the tent lies in the sector"). The theorem does not cover the "only if" half, or the non-convexity of K ∪ Sec(p) for s < √2; those are this packet's prose and are correct. The recorded build's axiom report (`20261022-lean-cell-rules/cell-rules-axioms-report.txt` line 87) lists only propext, Classical.choice and Quot.sound. I did not rebuild it (see "Not checked").

F1 (**required**). §1 (line 17): "the sector is the *largest* region that never reaches beyond the cell's own distance from the apex". As worded this is false: Ball(A, s_p) ∩ Σ is larger and also never reaches beyond s_p. T2(c) correctly includes the fan condition. Erratum: "the sector is the *largest* region that stays within the cell's fan of directions (so it never carves more of the inside than the cell, T1) and never reaches beyond the cell's own distance from the apex".

F2 (**required**). §1 (line 17) "the three surviving drawings", and §1 line 19. The fin remains in the record's field (TC-020 D6; CURRENT-POSITION §12: "shadow, sector, Minkowski and fin remain"). #10's review showed that fins fail a property, but no ruling removed them. Erratum: "the three drawings examined here (the fin, still in the record's field, is not evaluated)". The same applies at #19 F1.

F3 (**required**). T3 (line 46), "The sweep reaches beyond s_p for every cell", and §1, "the sweep … always reaches beyond the cell". This fails for a cell on the floor (h = 0, inside the cell domain). There the floor point straight below p is p itself. I computed the sweep's farthest point for (1.5, h 0) as 1.8028 = s. Erratum: "for every cell above the floor (h_p > 0); for a cell on the floor the sweep's farthest point is the cell itself".

F4 (**required**). T2(b) proof (line 40), "cut both sides to Σ". Intersecting conv(C ∪ (p + C)) with Σ is not the same as taking conv(K ∪ ((p + C) ∩ Σ)), so this step needs one more line. Erratum: replace "cut both sides to Σ" with "and conv(K ∪ ((p + C) ∩ Σ)) = ([A, p] + C) ∩ Σ: a point (1−λ)p + c of depth ≤ 1 splits as λc₁ + (1−λ)(p + c₂) with c₁ ∈ K and depth(c₂) ≤ 1 − t, because λK + (1−λ)(1−t)K = (1 − (1−λ)t)K."

F5 (**required**). §1 (line 17) "proved here for the first time as a statement". The tent half, W(p) ⊆ Cdir{p}, is already in Lean (`shadowOf_subset_Cdir`, CellRules.lean:1581, clean in the recorded axiom report). For Sec it holds by definition. Erratum: delete "for the first time", and in T1's proof cite `shadowOf_subset_Cdir` for the tent.

F6 (advisory). T2(a) and (b) restate the tent and sweep constructions: "carries the cone beneath the cell" is the sweep's definition. This is the pattern #10's review finding 1 named. §1's "Each drawing is the extreme answer to one demand" should say so plainly, so that Will is not shown a definition as a discovery.

F7 (advisory). `three-drawings.html` was not opened (see "Not checked").

---

## #19 Measurement from A (`records/runs/20261023-measurement-from-a/PACKET.md`): pass with changes

T1 is correct. Each per-cell region is convex and contains A, K is star-shaped about A, and gap = vol(S) − vol(K) in polar form. T3 is correct: η(c, p) = ⟨⟨c̄, p⟩⟩, reflection preserves K and volume, and the share seg(1/R)/π gives 0.1955 at R = 2 and 0.2918 at R = 3, as stated. T2 holds as an identification of objects (PSD ⟺ t ≥ |x|), and its caution paragraph is adequate.

F1 (**required**). §1 (line 21), "Under every surviving drawing (tent, sweep, sector)", and §3. Same as #18 F2: the fin is not covered. Erratum: "Under each of the three drawings examined (tent, sweep, sector; the fin is not covered)".

F2 (**required**). §1 (line 23), "Nothing in the record decides between the two sides", and §3 bullet 3 (line 63), "the record holds no ruling that distinguishes them". The adopted interior result (CURRENT-POSITION §2a) fixes the Euclidean pairing ("opposes … more than a right angle apart"), and that is a ruling for the far side. Erratum, in both places: "The adopted interior result uses the Euclidean pairing and so carves the far side. What is true is that no number read from the interior so far (IRV, ι) differs between the two pairings."

F3 (**required**). §1 (line 21): "Will's three remarks … are one fact about the geometry, and it is proved here." Linking Will's remarks to the reach formula is the researcher's reading. Erratum: "Will's three remarks … can be read as pointing at one fact about the geometry, which is proved here:". Make the same change in T1's Corollary: "This is the form Will's R7 and his Stokes remark point at" → "This is the form the researcher reads Will's R7 and Stokes remark as pointing at".

F4 (**required**). §1 (line 21): "under the sector some directions gain 0.0023 and others lose 0.0011, so the net rise of 0.0013 hides a cancellation twice its size". Those are 90×90 grid values, 9% high on the gain and 23% high on the net. The split has a closed form: gain (s_q³ − s_p³)Ω(R_q)/3 = 0.00214, loss s_p³(Ω(R_p) − Ω(R_q))/3 = 0.00110, net +0.00103. Erratum: "under the sector some directions gain 0.0021 and others lose 0.0011 (closed form), so the net rise of 0.0010 is the difference of a gain twice its size and a loss about its size". Change R2 in §2 the same way, keeping the grid values as the check.

---

## #20 Where cells go (`records/runs/20261023-where-cells-go/PACKET.md`): pass with changes

Standing check: I read the update equation first. It is an Euler step of fixed length 0.02 along −∇gap/|∇gap|, with h clamped to [0, 0.999] and a snap back to the surface if the step enters the cone; the gradient is a central difference. Several "findings" follow from the equations alone. The frozen cell (W4) follows because p is interior to W(o), so the union does not depend on p nearby. A lone cell's conserved azimuth follows from rotational symmetry. Landing on the floor's rim follows from the floor clamp plus sliding. The W2 square-root law and the tent's W1 direction come from the closed form. These are fine as consequences, but they should be labelled as such (F7).

Numerical adequacy, which the plan asked for. The sign conclusions survive a finer setting and an independent method:
- Tent dV/d(arc) at 60°: +0.0728 at the packet's 48-gon / 80 slices and +0.0732 at 240-gon / 400 slices.
- Tent, common-random-numbers Monte Carlo from raw `in_shadow_of` membership, secant 57°→63°: +0.097 ± 0.014.
- Sector quadrature: +0.1063 at both the default and n_sub = 64. Sector Monte Carlo secant: +0.119 ± 0.018.
- Frozen cell: 2,000 of 2,000 points within 0.03 of p lie in o's tent and in o's sector, so ∇ = 0 exactly.

The 48-gon setting does carry a 0.3–0.8% bias. The one-cell tent at (2, 0.6) comes out 0.4669 against the closed form 0.4706, and the union at 180° comes out 0.9368, which exceeds the packet's own "sum of the two alone" of 0.9339; at 240 gons they are 0.94109 against a closed-form sum of 0.94121 (F10).

The W2 asymptotics are correct: the gradient components are √(2ε)/3 each, |∇| ≈ (2/3)√(d/t), and d′ ≈ −(2√2/3)√(d/t) gives finite-time landing, uniformly near the surface, with t ≥ t₀ along a descending path.

F1 (**required**). W1 (line 29): "it is parallel to the surface's inward normal (−1, −1) only when √(R² − 1)/R = arccos(1/R), and it is steeper than the normal (more downward) for R above about 1.2". This is wrong. With x = arccos(1/R) ∈ (0, π/2), √(R²−1)/R = sin x < x. So the velocity is never parallel to the normal and is more downward for every R > 1. I checked R = 1.001 to 10. Erratum: "Writing x = arccos(1/R), the downward component exceeds the inward one by the factor x / sin x > 1 for every R > 1: the velocity is never parallel to the inward normal and always leans downward from it, by an angle that vanishes as the cell nears the surface."

F2 (**required**). §1 (line 19): "a cell that starts more than about one unit outside the surface slides all the way down and lands on the rim of the floor". The packet's own tent map contradicts this. From (h 0.9, r 1.5), departure 1.4, a cell lands at height 0.12. From (h 0.1, r 1.5), departure 0.6, it lands on the rim. Rim landing is also produced by the floor clamp: the cell reaches h = 0 and then slides. Erratum: "cells that start far out or low reach the floor first and slide along it to the rim (tent map: from r ≥ 1.5 at start heights ≤ 0.5, from r ≥ 2 at height 0.9); the floor is enforced as a boundary of the motion".

F3 (**required**). §3 (line 67): "It is the one parameter-free law the geometry offers." Several choices are built into it: the metric for "steepest" (Euclidean in x, y, h), the speed law (unit path speed for trajectories, gradient size for W2), the drawing, and the treatment of the floor and cone as boundaries. Erratum: "It is one simple candidate law; the metric that defines 'steepest', the speed law, the drawing and the handling of the floor and the cone are all choices."

F4 (**required**). §1 (line 19), "The standing hypothesis that the surface 'is an asymptotic limit' is therefore false under this law as written", and W2 (line 45), "H1 … does not hold for this law". A property of an unadopted law should not read as a verdict on H1. Erratum: "H1 ('the surface is an asymptotic limit') is incompatible with this candidate law under gradient speed; this is a property of the candidate, and H1 itself is unchanged."

F5 (**required**). The header (line 12), "Activation is not included (it would scale speed)", and §3 (line 68), "with activation as a speed factor, shapes of paths and landing points are unchanged and only timing changes". The first sentence assumes an activation–motion relation, which the standing fact forbids (activation's relation to shape is unspecified). The second is true only for one cell, or for cells that share one activation. Erratum for the header: "Activation is not included; how activation would enter a law of motion is unspecified (standing fact: neither an effect nor independence is assumed)." Erratum for §3: "if activation entered as a speed factor common to all cells, paths would be unchanged and only timing would change; with cells of different activation the paths would change too."

F6 (**required**). §1 (line 21), "So clusters do not form from this motion alone: cells land first", and W3's heading. This rests on one two-cell start (same height 0.6, distance 2, 60° apart) under two drawings. Erratum: "In the one two-cell start tested (height 0.6, distance 2, 60° apart, tent and sector) the cells landed before meeting; whether clusters can form under this law was not tested beyond that." PLAN.md §2 item 6, "the dynamics says none form by motion alone", needs the same change (the lead's file).

F7 (**required**). W4's label "[computed, exact]". Erratum: "[follows from the law: p lies in the interior of W(o) under both drawings, so the drawn region does not depend on p's position nearby; computed check]". In W5, "a lone cell keeps its mix exactly" should add "(by rotational symmetry of the one-cell gap)".

F8 (**required**). `flow2-output.txt` does not come from one run of the committed scripts. It contains a traceback from an earlier, unguarded `flow.py` followed by a hand-appended "G (sector, rerun …)" block. When I ran the committed scripts, the run went through cleanly with the same numbers (separation 55.2°, landing 1.000/0.000), the only difference being "−0.000" printed as "0.000". Erratum: regenerate `flow2-output.txt` from the committed scripts.

F9 (advisory). W1 (line 29), "Sector and sweep: the same signs by the #17 grid … and by finite differences". Two of these signs have easy proofs. For the sweep, d/dt[tE(r/t)(3−3t+t²)] = −arccos(1/R)(3−3t+t²) − tE(R)(3−2t) < 0, and #17 F1 gives the weak form. For the sector, ∂/∂r > 0 is immediate because the fan and the radius both grow. The sector's downward lean for s ≤ √2 reduces to #17 F6's inequality (minimum 9.13 against the required 3). W5's "the motion always lowers a cell" should read "lowers every lone cell (proved for tent and sweep; sector for s ≤ √2 up to a one-variable inequality; computed beyond; untested for interacting cells)".

F10 (advisory). W3 (line 53): "150° and 180° 0.937 / 1.503, which is the sum of the two alone". At the packet's setting the tent sum is 0.934 and the union exceeds it, which is the 48-gon bias described above. Quote the closed-form sum, 0.941.

F11 (advisory, for the lead). PLAN.md §4 and §6 ("activation as a speed factor", "L2 as speed") build in the activation–motion relation that F5 removes. Scope them as a declared assumption to put to Will, not as a default.

---

## What I reproduced

All runs used `PYTHONDONTWRITEBYTECODE=1 /opt/homebrew/bin/python3 <absolute path to script>` with no arguments (the defaults equal the packets' stated arguments) and the scratchpad as working directory. Nothing was written into either reviewed worktree. One empty folder I created there by mistake was removed; `git status` there is clean.

| script | wall time | result against the committed output |
|---|---:|---|
| #15 `check.py` | 11 s | byte-identical |
| #17 `verify.py` (100,000) | 63 s | byte-identical (shadow sections 0.9481 → 0.9744; MC 1786 → 1834; Minkowski 4875 hits in all three) |
| #17 `verify2.py` | 81 s | byte-identical (0.4799 → 0.5253; sector 0.7694 → 0.7745) |
| #17 `search.py` (400) | 151 s | byte-identical (4 one-point rises) |
| #18 `check.py` | 21 s | byte-identical (N3 ratio 24.1; N4 364/364, 719/719, 551/551) |
| #19 `check.py` | 36 s | byte-identical |
| #20 `flow.py` | 76 s | byte-identical |
| #20 `flow2.py` | 79 s | numbers identical; committed file is spliced (F8) |
| #16 rounds 1, 2, 4, 6, 9, 10 | 0.6–24 s | byte-identical |
| #16 round 5 | 85 s | V column differs in 4th–5th digit (F7) |

Independent checks (my scripts in the scratchpad `mine/`; none imports the packets' formulas except where stated):

- `sector1.py`, closed-form Ω against my Φ(θ)-integral for the fan: they agree to 1e-6 at R = 1.1, 2, 5 and 30. Sector gaps:

  | cell | mine | packet |
  |---|---:|---:|
  | (0.25, 0.875) | 0.001185 | 0.00119 |
  | (2, 0.5) | 0.643186 | 0.643181 |
  | o₂ | 0.7694 | 0.7694 |

  min R(1+R²)Ω′/Ω = 9.13 at R = 2.20. 6,772 straight-down moves, no rise.
- `misc.py`:
  - sweep floor patch, two-disc hull: 0.1605, 3.3845 (#18: 0.1605, 3.3845);
  - floor-cell sweep reach: 1.8028 = s;
  - #19 R2 closed split: +0.00214 / −0.00110 / +0.00103;
  - #18 N3 ratios: 9.4 / 37.6 / 150.5 / 940.4 (packet 9 / 38 / 150 / 940);
  - #19 T3 shares: 0.1955 / 0.2918;
  - #17 F5 Minkowski doubling factors: 1.900 / 1.607 / 1.143;
  - #20 W1: x > sin x at every R tested.
- `attract.py` (imports `verify.section_gap` and the package membership tests): the #20 numbers given in the #20 section above.
- `vreach.py` (support-function reach, no repo import): reach-monotonicity on 203 pairs, worst −2e-16. One earlier batch of my own was invalid because τ was drawn per coordinate; I fixed it and reran. Tent against sector, min reach_tent/s over the fan: 1.012 at #10's p, 0.974 at (0.5, 89°), 0.963 at (0.9, 80°).
- `poke2.py` (repo membership tests): the r² + h² = 1 threshold of #16 F2, at 12 cells.

## What I did not check

- **Lean build.** No `.lake` cache exists in any worktree or the main checkout. Building would need a Mathlib fetch, which counts as an install, and no Lean file changed in either diff. I read the cited theorem and the recorded axiom report only.
- **`pytest`.** Not run (pytest is not installed).
- **External sources.** I did not re-read any of them: the papers, the transcript's fidelity, Keimel, Bezdek et al., Stoll, or the Perplexity pastes beyond rounds 5, 9 and 10. Quotations in #15, #16 and #19 are taken on the packets' word.
- **`three-drawings.html` and the published artifact.**
- **Checks C1–C5 of #15.** Reproduced as output identity only; I did not recompute them independently.
- **Untested cases.** Two-cell sweep flows, three or more cells, and the fin family under any property.
- **Sec(p) inside the tent for r² + h² ≤ 1.** My tests found no poke-out there, but I did not prove it.
- **The tracker.** I did not read or update it.
