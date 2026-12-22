# Review of the Perplexity triage packet (tracker #16)

Reviewer: starscream, 2026-10-23. Verdict: pass with changes.

The full review, covering packets #15–#20, is at `records/runs/20261023-research-packet-review/review.md` on branch `claude/research-packet-905ad9`, to be merged alongside this branch. Its #16 section is reproduced verbatim below.

## Findings applied to PACKET.md

- F1 (required): V's minimality qualified as "in the set form" (P1, P2), with the note that a volume "never" forcing the set forms is not shown; in round 5's question for Will, closing item 4 and open question 4.
- F2 (required): round 10 "What this adds" and closing item 5 corrected: V differs from the tent for every near cell with r² + h² > 1; no poke-out sampled for r² + h² ≤ 1 (not proved); "wherever V = tent" qualified.
- F3 (required): round 5 Outcome no longer calls V "a new, canonical candidate for the record"; it is a construction offered for #8.
- F4 (required): shadow's floor property restricted to cells above the floor (h > 0), in the round 2 table and closing item 1.
- F5 (required): "spiky body over the cap body" replaced by "spiky body over its convex hull (the two coincide, a cap body, exactly when the union of tents is convex)", in round 4 and closing item 2.
- F6 (required): pairwise separation restricted to shadow, Minkowski, sector and the depth-capped fin; ball-capped fin not separated from the sector; in round 2 and closing item 1.
- F7 (advisory): `check_round_5-output.txt` regenerated from the committed `check_round_5.py`; round-5 checks line records the old and new V values (4th–5th digit) and that the seeded rerun matches the review's numbers exactly, so the old file was stale rather than the run being non-deterministic.
- F8 (advisory): "desk-verified" changed to "desk-checked".

---

## Verbatim: the #16 section of the review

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

