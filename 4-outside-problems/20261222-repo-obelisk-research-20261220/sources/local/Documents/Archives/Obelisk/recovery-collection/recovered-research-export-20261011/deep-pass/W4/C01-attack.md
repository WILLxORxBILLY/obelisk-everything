# W4 attack on finalist C01: the interior fixed from A by the self-dual pairing

**Status: PROPOSED research review. Nothing here is Obelisk theory.** This file attacks the W3 dossier `W3/C01.md` and `lean-test/Obelisk/Deep/F1.lean`. It does not edit either one. The counterexamples are in a new file, `lean-test/Obelisk/Deep/F1Attack.lean`.

**Verdict: repairable. Score after attack: 5.5 / 10** (the dossier gave itself 8).

The Lean is sound. Every theorem in it is proved, and every one says what its own docstring says. The trouble is the dossier's prose. In three places it claims more than the Lean proves, and one of those claims is false (§2, findings F1–F3). Most of the "proved" content is either known mathematics or a relabelling: "interior residual > 0" turns out to mean "some expression departs" or "S ≠ cone" (§4). The construction is still a coherent, labelled candidate answer to Will's interior question. It survives once the overclaims are cut.

---

## 1. Lean audit

| Check | Result |
|---|---|
| Re-run `leancheck.sh Obelisk/Deep/F1.lean` | **EXIT_STATUS=0.** Only deprecation and lint warnings; no errors. |
| `sorry` | **0** in the source and 0 in the output. |
| `#print axioms` | **35 lines**, every one `[propext, Classical.choice, Quot.sound]`. |
| Hypotheses satisfiable | **Yes.** `S0` is a real `StateSpace` meeting A5–A8. `Pl0` is an approved `Placement` with `Outside`. `q1` is a surface model. My `SCyl` (the cylinder drawing) is a second admissible `StateSpace`. None of the key theorems is vacuous. |
| Statements match the dossier | **Mostly.** Three mismatches (F1–F3 below); smaller ones in §2b. |

Attack file `Obelisk/Deep/F1Attack.lean` checks with EXIT_STATUS=0, no sorry, standard axioms only. F1 has no built `.olean` and `lake build` is not allowed, so the attack file imports `Obelisk.Research` and copies F1's definitions verbatim. It proves:
- `H1_not_imp_exprReading`: there is a `StateSpace S` and an expression set P with cone ∪ P ⊆ S, gap(S) > 0, and an expressions-only interior residual of 0.
- `dualIn_cylinder_axis`, `cyl_irv_full`, `cyl_iota_one`: the cylinder drawing's dual interior is the axis only. Its drawn interior residual is the whole cone (ι = 1), although no expression departs.
- `pminus_below_base`: one admissible expression (height 0, distance 4 from the axis, departure 3) has an opposing part 3/2 below A. That is below the material end.

## 2. Mismatches between the dossier and the Lean

### F1. The claim "H1 implies its drawing-rule-free interior reading" is false as stated (C3, plain summary item 3)

The dossier uses two different objects under one name:
- **IRV_expr(P)** = vol(cone \ I(P)), built from the expressions only. This is the drawing-rule-free object; `interior_residual_pos_iff` is about it.
- **IRV(S)** = vol(cone \ Ī(S)), built from the drawn state space. This one depends on the drawing; `H1_interior_of_H1`, `irv_pos_of_gap_pos` and `totalGap_eq` are about it.

C3 says: "the interior residual is never zero ⇔ at every moment some expression departs. H1 implies this reading." That joins a theorem about IRV_expr to a theorem about IRV(S).

The joined claim is false. Take a state whose expressions all sit on the surface and draw it as the cylinder, an admissible drawing. The gap is 2π/3 > 0, so H1 holds, yet IRV_expr = 0 (`H1_not_imp_exprReading`).

What is actually true: H1 ⇒ IRV(S) > 0, and IRV(S) > 0 ⇔ S ≠ cone. H1 ⇒ "some expression departs" holds only for drawings between cone ∪ P and its hull, which is E3's P3 reading. **So the claim quietly selects the hull/shadow class of drawing rules, against rule 5 and §12.**

### F2. "No drawing rule is needed" holds only by definition (C1, plain item 1)

I(P) is drawing-free because it is *defined* from the expressions alone. The drawn interior Ī(S) depends heavily on the drawing:
- for drawings between cone ∪ P and the hull, Ī(S) = I(P);
- for the cylinder drawing, Ī(S) is the axis only and ι = 1, even with no departing expression (`cyl_iota_one`).

"Every admissible drawing gives a subset" is correct. But a subset can be as small as the axis, so "the interior side of the drawing rule is closed" overclaims. **Choosing I(P) as "the" interior is itself an ADDED choice.** It is equivalent to reading the interior off any drawing inside the hull, and it should be labelled that way.

### F3. The opposition point is not always in the cone (C10, `oppositionPoint`, `pminus_mem`)

The Lean proves membership in `roundCone 1`: the cone *continued below the base* in A's coordinates. It does not prove membership in the D1 cone (0 ≤ h ≤ 1).
- Ω's depth is Σ departures / 2, which exceeds 1 as soon as the total departure exceeds 2.
- One expression with departure 3 already puts p⁻ below the material end (`pminus_below_base`), which violates A7.

"Ω is an interior place", "the opposing part is an interior place", "Ω lies in the cone" and C9/C10 are false in general. The linear sum Ω is also extensive: it grows with the number of expressions and has no fixed scale.

### 2b. Smaller mismatches

- **`Represents` ignores direction.** It fixes only height and distance from the axis, so the "approved types" theorems never tie a point's horizontal angle to `Place.direction`. That is harmless for the zero/positive results, which are rotation-invariant. But the dossier's gloss "the direction is carried by the horizontal angle" is not enforced, and Ω and the coordinates are never stated on `Place`s.
- **"The opposing part is inside the cone".** p⁻ lies on the surface line (‖x‖ = depth), not strictly inside.
- **f(a) and the converse of `oppositionPoint_surface` are not in Lean.** The dossier says so. I re-derived f by hand: the circular-segment fraction and the 0.600 = 4√2/(3π) coefficient are both correct. The quoted values are right (f(0.5) = 0.1955; f(1/1.2) = 0.0398).

## 3. Ruling conflicts

1. **Rule 5 / §12 (drawing rule).** F1: C3's H1 clause holds only under hull-class drawings, so the prose secretly selects one. The Lean does not; the prose does.
2. **A7 / D1.** F3: objects called "interior places" can lie below the material end.
3. **§2/C05 ("No additional modeled interior is required…").** Will's 2026-10-11 direction reopens it. The dossier flags this honestly. No conflict, provided it stays PROPOSED.
4. **S27 / rule 5 (measurement).** ι is offered as a measurement "with no cutoff", and it is labelled a candidate. But ι is not stable (§5 H4), which weakens the "measurement: served" claim.
5. **S41 / rule 6.** No conflict: A is only the origin and nothing computes A. The construction is the same for every A (S49).
6. **G29/S49 ("a placement, not a claim of independence").** The pairing gives the direction poles a quantitative relation: at A's level, input and output places oppose, and so do global and local. The rulings supply poles a quarter-turn apart, not a cosine law of opposition between them. This is not a contradiction, but it is new content about the axes; see H1 in §5.
7. **A12/T12, S51.** Handled correctly: f is barred from being called compatibility.

## 4. Triviality

- **Zero and positive results are restatements.**
  - `interior_residual_pos_iff`: IRV_expr > 0 ⇔ ∃ e with departure > 0. The right side is already statable in the approved types, and E3 P3 already gave it as H1's reading under hull/shadow.
  - `irv_zero_iff`: IRV(S) = 0 ⇔ S = cone. So the "interior reading of H1" is "S ≠ cone at every moment", a set-level version of H1.
  - "Strictly weaker" (`interior_reading_strictly_weaker`) is the gap between S ≠ cone and vol(S \ cone) > 0, that is, sets of measure zero. The S0 model is a cone plus one point. **C4's "blind spot repaired" is: duality is not a measure-theoretic notion, so it sees null sets.** That is true but slight.
- **`totalGap_eq` is additivity.** Since Ī(S) ⊆ cone ⊆ S, S Δ Ī(S) splits into two disjoint pieces, (S \ cone) ∪ (cone \ Ī(S)), and the volume adds. "Distance from self-duality" is a name for it.
- **The 45° results are `selfDual_iff` restated.** `mirror_iff` is proved by rewriting with Research's `selfDual_iff`, and `restingInterior_iff` is the truncated form. The circular-cone fact is known (Zhou & Chen).
  - Self-duality is also relative to the inner product (arXiv 1808.01578). Under a pairing that weights depth by c², the self-dual round cone has a different slope.
  - So "45° is the unique fixed point of the duality" means "45° is self-dual under the Euclidean pairing in which it is 45°".
  - **The meaning of 45° is not closed.** It moves into the ADDED choice of the Euclidean pairing with a common unit.
- **Known mathematics.**
  - `dualIn_convexHull` and `dualIn_of_between` are the standard fact that a dual cone ignores conic and convex hulls.
  - `exprInterior_eq_dualIn` is I(P) = K ∩ C* = (K + C)* for the self-dual K.
  - `split` is Moreau's decomposition. On the Lorentz cone it is the spectral projection P(x) = max(λ₁,0)u₁ + max(λ₂,0)u₂.
  - `balance` and `balance_unique` are the second-order-cone spectral decomposition, with λ = x₁ ± ‖x₂‖.
  - `exprInterior_towardA_iff`, `exprInterior_ray` and `carved_single_le_half` follow from homogeneity and central symmetry.
- **What is not trivial.** Using the dual of the expressions as a residual *inside* a fixed self-dual reference, with share ι, and the f(φ) law for one expression's share. f itself is a circular-segment area. Its use as a residual share is the one new reading; it is modest.

## 5. Hidden laws and assumptions not labelled ADDED (or under-labelled)

- **H1.** The pairing turns direction around the axis into a quantitative opposition (a cosine law). Opposite poles (input/output, local/global) become "opposed" at A's level. This is new content about the primitive axes, not just "a Euclidean pairing", and it should be its own ADDED line.
- **H2.** The right-angle threshold (Opp ⇔ pairing < 0) is a cutoff. It is fixed by the sign of the chosen pairing; with a weighted pairing the threshold angle moves. Labelled as a word choice, but it is substantive.
- **H3.** Choosing I(P) (expressions-only) rather than Ī(S) as "the interior" is equivalent to a hull-class drawing on the interior side (F2). It is unlabelled.
- **H4. ι is unstable, which is unstated.** The carving depends only on the ray from A, so an arbitrarily small displacement near A can change ι by up to ½. Example: a surface expression at height 1 − ε moved outward by ε changes ι from 0 to f(½) ≈ 0.196. Any off-axis expression at A's own level carves exactly ½, however small its distance from the axis. So ι has no Lipschitz bound like Research's `gap_change_le`. **This matters for every "measurement" use.** C7's "most sensitive near A" admits part of it, but not the loss of continuity bounds.
- **H5.** Ω uses a linear, unnormalized sum (labelled). Its scale grows with the number of expressions, which is unlabelled; it leaves the cone (F3).
- **H6.** The hypothesis takes the gap "under any admissible drawing rule". The sign of Δgap depends on the drawing, and a point drawing (S0) gives Δgap = 0 always. As written, the test is not well-posed until one drawing is fixed per test, as a labelled candidate.
- **H7.** The polarimetry mapping assumes the Euclidean analyzer pairing. Polarization literature also uses the Minkowski pairing I I′ − Q Q′ − U U′ − V V′ on Stokes space (Stenflo, arXiv 1912.08614; Minkowskian polarizer paper). Under that pairing the "native test" of opposition differs, so the mapping check needs an explicit convention. Mapping depth to S0 also needs a chosen maximum intensity: another cutoff.

## 6. Language (S28 item 5, rule 3)

- "**Seen from A**" appears in definition glosses (D2, D10, plain item 5). It casts A as a viewer. Replace it with "measured at A" or "with A as origin".
- "**sees** what the gap can miss", "**registers**", "**detects**" (`dualIn_detects`), "**blind** spot", "**misses**", "**hypersensitive**" are perceptual or human verbs in claim statements. Replace them with geometric verbs: "contains", "is nonzero for", "is zero on", "has larger share near A".
- "Oppose" and "opposition" are acceptable as geometric terms (opposite directions), with a gloss.
- "Feedback": not used in any theory statement (only in the line saying it is not used). No "who", "someone", "participants" or "observation" in theory statements.

## 7. Prior art (5 web searches; public literature only)

| Source | Verified | Overlap |
|---|---|---|
| Amelunxen & Lotz, "Intrinsic volumes of polyhedral cones" (DCG 2017, arXiv 1512.06033); McCoy & Tropp, Steiner formulas for cones (arXiv 1308.5265) | yes (papers exist; conic intrinsic volumes are solid, internal and external angles) | ι is a solid-angle share: the carved region is a cone through A, so its volume share equals its solid-angle share. Measuring a cone against its polar by solid angles is standard (conic Gauss–Bonnet). The specific quantity, the share of K outside (K + C)*, was not found. |
| Lorentz / second-order cone spectral decomposition, λ = x₁ ± ‖x₂‖, Jordan frame (arXiv 2311.04637; Chen group papers) | yes (the decomposition is stated; the exact formula is from standard knowledge) | `balance` and `balance_unique` are exactly this. Known. |
| Projection onto the second-order cone and Moreau w = Π_K(w) − Π_K(−w), orthogonal (arXiv 1610.08887) | yes | `split`, `pplus` and `pminus` are this. Known. |
| "The automorphism group and the non-self-duality of p-cones" (arXiv 1808.01578); Iusem & Seeger, indices of pointedness; Seeger & Torki, axial symmetry indices (J. Convex Anal. 2019) | yes | Self-duality depends on the inner product, which supports the circularity point on 45°. Axiomatic indices for cones are an established genre; a measure of non-self-duality is close in spirit to TG. No symmetric-difference index with the dual was found. |
| Blaschke–Santaló / Mahler volume-product literature (arXiv 2503.06191, 2511.14991) | yes (search) | No source uses vol(K Δ K°) as a distance from self-polarity; that was not found, which does not make it new. |
| Stokes cone is a Lorentz (Minkowski) cone; Minkowski scalar product on Stokes space (Stenflo, arXiv 1912.08614; Minkowskian polarizer paper, PRE 2003) | partly (cone and Minkowski metric verified; the Euclidean analyzer formula ½⟨q,p⟩ **not** verified) | The mapping source exists, but its native pairing convention differs from the dossier's (H7). |

## 8. Required repairs

1. **Split C3.** State two separate results:
   - (a) H1 ⇒ IRV(S) > 0 for every drawing, where IRV(S) > 0 ⇔ S ≠ cone;
   - (b) IRV_expr > 0 ⇔ some expression departs.
   Say plainly that H1 ⇒ (b) needs a drawing inside hull(cone ∪ P), as in E3 P3, and add the cylinder counterexample. Remove "H1 implies its drawing-rule-free interior reading under every drawing rule".
2. **Restate C1.** I(P) is drawing-free by construction and equals the drawn interior only for drawings inside the hull. Other drawings can shrink it to the axis (ι = 1). Label "I(P) is the interior" as ADDED (H3).
3. **Fix C9/C10, `oppositionPoint` and `pminus_mem` wording.** Say "in the cone continued below the base (`roundCone 1`)", not "in the cone" or "interior place". Either prove truncated membership under total departure ≤ 2, or normalize Ω (a further ADDED choice) and re-prove.
4. **Withdraw "the meaning of 45° is closed".** Restate: "conditional on the ADDED Euclidean pairing with a common unit, 45° is the self-dual slope". Note that the inner product carries the content.
5. **Add ADDED lines** for H1 (cosine opposition between direction poles), H2 (the right-angle threshold) and H5 (Ω's unbounded scale). Add a stated instability caveat for ι (H4) to the measurement claim.
6. **Fix the hypothesis.** Fix one labelled candidate drawing per test for Δgap. State the pairing convention for polarimetry (Euclidean analyzer vs Minkowski), and the intensity cutoff.
7. **Language.** Replace "seen from A", "sees", "registers", "detects", "blind", "misses" and "hypersensitive" with geometric verbs.
8. **Honest novelty.** Mark C3, C4 and C5 as reformulations ("S ≠ cone", "∃ departing expression", disjoint additivity). Keep the f(φ) share law and ι as the actual new reading.
9. Optional: strengthen `Represents` to carry direction, and state Ω on `Place`s.

## 9. Bottom line

C01 is a clean, labelled and fully Lean-checked construction. It gives Will one coherent way to account for the interior against the cone's volume without adding an interior primitive. But its headline claims overreach:
- the drawing-rule-free reading of H1 is not implied by H1 under every drawing;
- "no drawing rule is needed" holds only by definition;
- the opposition point can leave the cone;
- the 45° "meaning" is circular in the ADDED pairing.

Its zero/positive theorems are restatements of "some expression departs" or "S ≠ cone", and its algebra is Moreau and the second-order-cone spectral split. What remains new is modest: ι as a solid-angle share and the f(φ) law. **Repairable; 5.5/10.**
