# D08 attack (PASS 2, wave 4)

**Target:** `deep-pass-2/W3/D08.md` and `lean-test/Obelisk/Deep2/G2.lean` (plus the wave-1 file `P06L2Geometry.lean` that the dossier cites).
**Attack Lean file:** `lean-test/Obelisk/Deep2/D08Attack.lean` (0 sorry, EXIT_STATUS=0, axioms `propext, Classical.choice, Quot.sound`).
**Status:** PROPOSED critique. Nothing here is Obelisk theory.

**Verdict: REPAIRABLE. Score after attack: 3.5 / 10** (self-score 6).

---

## 0. Plain summary for Will

The Lean is clean: everything builds, there are no gaps in the proofs, and it uses only the standard axioms. The trouble is what the results actually say.

1. **"EC is forced" is circular, and it depends on an unstated restriction.** The proof defines "neutral" as "a window that runs to the void never reads a non-zero L3", and then shows that "no number" is the only constant convention that passes. Two things are hidden in that. (a) The neutrality test is itself an added rule, and it is not labelled ADDED. (b) The test accepts a measured **zero**, so a convention that remembers the previous record ("show the last gap") also passes. I prove this in `carry_forward_neutral`. EC is unique only once conventions are required to be one fixed value with no memory. The underlying point, "never let a missing-value code enter a difference", is a standard data-handling rule.
2. **The "defect" belongs to the hull and shadow candidates, not to the approved encoding.** Under the approved rules (A5–A8, drawing rule open), a moment with nothing expressed can still carry a state space with a positive gap, for example the cylinder (`void_space_positive_gap`). Core.lean's H1 can then hold at every moment while nothing is ever expressed (`H1_without_any_expression`). So the claims "H1 as encoded quietly forbids void moments" and "total cessation reads L3 > 0" hold only after a candidate drawing rule is chosen. The dossier's headline wording blurs this. For ι (the interior share) the collapse is real: under the ruled interior the void gives ι = 0.
3. **The record-sufficiency results are mostly known or already ruled.** "The outermost profile fixes ι and the gap" restates the ruled 3b result ("under A10 only each content's outermost expression matters") together with pass-1 dominance lemmas. "The gap does not fix ι" is true and exact, and the shear proof is tidy. But two different numbers computed from a configuration generally do not determine each other. The derived A's-level formula (gap = Perimeter/6 + Area/3) is the textbook mixed-area formula for the hull of two parallel convex bodies. The ι formula is the planar dual-cone angle.
4. **ExprFlag's support direction conflicts with your own explanation of L2** (G14: "L2 is essentially the degree of possible expression"). *Possible* expression with nothing actually expressed is what the support direction calls contradictory.
5. **No repair is needed for "replacing model_strict_shrink".** The ruled package never claims that model is a reading. It is a geometric non-vacuity model, and EC does not affect it.

What survives: a clean, checkable note on hygiene. The void needs a stated record convention, or every signed difference carries an artifact. Hull or shadow H1 has an expressed-moments part and a no-void part. The gap number alone cannot support ι. These are useful consistency results, but they are not a breakthrough.

---

## 1. Ruling conflicts

| # | Conflict | Severity |
|---|---|---|
| R1 | **EC-r vs G13 and CANON §0.5.** What a record shows is "each application's measurement matter" (S44/G13), and §0.5 forbids selecting a measurement method as theory. EC-r prescribes what every record shows at a void moment, and the dossier argues it is *forced*, which means theory. The approved encoding gives every state a `StateSpace` with a gap ≥ 0 (A5–A8, T9). A record that shows `none` while the state has a gap is a choice about the record, not a fact the geometry supplies. EC therefore faces a dilemma. Either it is an application declaration (then not forced, and not theory), or it is EC-s, "no state at the void" (which changes how S47 and A5–A8 read for ∅). The dossier presents EC-r as both theory-forced and S47-neutral. | Major |
| R2 | **Reading S28 item 2 as being about void configurations.** In S28 and §4, "absence" is the **Absent** verdict (no A fixed) and the line "absence has no number" is about verdicts. D08 extends it to "nothing expressed at a moment" without marking this as an extension. That reading is an ADDED interpretation. | Moderate |
| R3 | **ExprFlag (support direction) vs G14's explanation.** Will: "L2 is essentially the degree of possible expression". Known L2 > 0 with nothing expressed in W is consistent with *possible* expression. Making it contradictory data extends G02's ruled list of incompatible pairings, and it is exactly the case Will's wording allows. The dossier already notes that this extension needs Will's yes. It does not note the tension with his own words. | Moderate |
| R4 | **The bridge ("L1 = 0 ⇒ nothing expressed") vs §1 C02.** Its contrapositive, "something expressed ⇒ L1 = 1", is a geometric operativity detector. §1 says "The record does not supply an automatic identification or operativity detector". It is used only as a hypothesis, which keeps it legal, but `onset_not_reading` and the "H1 forbids inoperation" consequence inherit the tension. The consequences section presents them as findings about the theory. | Minor/moderate |
| R5 | **Restricting the domain of the ruled ι (3b).** Under EC, ι is undefined at ∅, but the ruled IRV(σ) is defined for every σ, and IRV(∅) = 0 follows vacuously from the ruled "IRV = 0 ⇔ every departure is 0". The dossier says this "restricts the domain", which is a change to a ruled object. It is flagged for Will, which is correct. | Flagged; acceptable |
| R6 | **3b "ι is never a reading".** `iotaRec` is a record field outside WindowData, so the formal side is fine. The title "what a record must show to **read** the interior" uses the reserved verb. | Language, minor |
| R7 | Driving law, normalization, drawing rule, A and L2: **no violations found.** Hull and shadow stay candidates, results hold "for every n", A is never computed, and L2 is never filled (`exprFlag_none`). | — |

## 2. Hidden laws (not labelled ADDED)

1. **The neutrality criterion in `EC_unique`**: "no window from an expressed configuration to the void may read a non-zero L3". No ruling supplies it. It is the premise that does all the work.
2. **Conventions are constant and memoryless.** `EC_unique` quantifies over a single `c : Option ℝ`, the same at every void moment and independent of the preceding record. Without this, `carry_forward_neutral` (D08Attack.lean) gives a second neutral convention, so uniqueness fails. One could argue that "a record is a point-in-time observation of state" (S25/S26) excludes memory. That is a fair argument, but it has to be stated.
3. **Neutrality accepts zero.** The criterion is `∀ y, L3 = some y → y = 0`. Under S28 and §4, "missing evidence, inoperation, and measured zero remain distinct", so a convention that produces a measured zero at total cessation is *not* neutral in the ruled sense. Strengthening the criterion to "L3 = none" makes `EC_unique` circular: "none" is then the unique convention that yields none.
4. **The void's state space is the candidate-drawn one.** `void_indistinct` and the H1 split assume the gap at ∅ is the hull or shadow gap (0). Under the approved encoding this is a choice; see §4 below.
5. **Height-1 places are typical enough to answer "what must a record show".** All exact pairs sit at A's own level (h = 1), where the pairing reduces to the horizontal inner product. That is legal (S49 review item 3), but it is a degenerate slice. Non-sufficiency at h < 1 is plausible, but it is not shown.

## 3. Language

- No "feedback"; no people or human-only words in theory statements. "Void", "cessation", "onset", "inoperation", "neutral" all extend to any system. **OK.**
- "Read the interior" (title, §1 item 3) collides with *reading* (3b). Use "support ι" or "determine ι".
- "Absence" is used for the void (plain §1 and the EC rationale). In the theory, *Absent* is a verdict. Use "void" consistently.

## 4. Triviality (pass-1's main failure mode)

| Result | Assessment |
|---|---|
| `void_indistinct` | Vacuous dual plus pass-1 lemmas. It holds by definition. |
| `EC_unique` / `void_number_not_neutral` | "A constant cannot equal every value of a non-constant function", plus "`Option ℝ` has one non-`some` element". Two cases. It is the deterministic form of the standard rule "never code a missing value as a number inside a difference" (cf. sentinel/LOCF artifacts in change scores). **Known principle, trivial proof.** |
| `iotaRec_zero_iff` | Unfolds the ruled `irv_eq_zero_iff` with an `if`. |
| `H1_split_*`, `H1_clauses_independent` | Pure logic given gap(∅) = 0 under the candidate. Trivial, and dependent on the candidate (see below). |
| `onset_not_reading`, `positive_needs_survivor`, `model_EC_shrink_reading` | Restatements, or small models. The "replacement" of `model_strict_shrink` repairs a non-defect: BREAKTHROUGH.md (line 191) presents that model only as a geometric strict-shrink, never as a State Law reading. |
| `profile_sufficient`, `records_of_sameProfile` | A restatement of the ruled 3b "only each content's outermost expression matters" (`exprInterior_eq_of_outerLE`) plus pass-1 `encloses_of_dominated`. **Relabelling.** |
| `shear_hull_eq`, `gap_not_sufficient` | The most substantive item: an exact, nicely proved counterexample. But (i) the volume equality follows from shear (Cavalieri) invariance, and also from translation invariance of the mixed area in the prismatoid formula below; (ii) that two functionals of a configuration fail to determine each other is the generic expectation. **Real but elementary.** |
| `iota_not_sufficient` | Scaling along one ray from A keeps the dual interior (ruled ray dominance) while increasing the hull. Expected. |
| `vol_hull_diff_pos` | A generalization of pass-1's `vol_shadowOf_diff_pos`. Routine. |
| Derived formula at A's level | gap = ∫₀¹ area((1−z)D + zK) dz − π/3 = V(D,K)/3 + Area(K)/3 with mixed area V(D,K) = Per(K)/2, so gap = Per/6 + Area/3. This is the **prismatoid / mixed-area formula** for the hull of two parallel convex bodies. ι = (π + α)/2π is the planar fact that the dual cone of an angle α has angle π − α. **Known results.** The split "shape versus position of A" is a correct reading of them for this cone. |
| P06 `one_bit` | By construction, WellFormed, Reading and ExprFlag mention L2 only through "= 0" and "> 0", and sign(xy) = sign(y) for x > 0 (already T4). **Tautological.** |
| P06 `triangle` | T7 plus unfolding ExprFlag. |

**The H1 headline depends on the candidate (attack theorem).** In `D08Attack.lean`:
- `void_space_positive_gap`: the cylinder is an admissible `StateSpace` (A5, A7, A8; A6 is vacuous for ∅) with residual volume 2π/3 > 0.
- `H1_without_any_expression`: with every moment void and the cylinder as the state space, Core.lean's `H1_SurfaceAsymptoticLimit` holds.

So the claim "H1's current encoding (Core.lean H1_SurfaceAsymptoticLimit over all moments) equals H1_E ∧ NoVoid" (dossier consequences, bullet 2) is **false as stated** for the Core encoding. It holds only after the hull or shadow candidate draws the void's state space. The same applies to "without EC, total cessation reads L3 > 0". With the cylinder at the void, cessation from any hull-drawn configuration with gap < 2π/3 reads L3 < 0. The sign of the artifact therefore depends on the drawing rule, and only the *existence* of an artifact under a constant convention is general.

## 5. Lean audit

- `leancheck.sh Obelisk/Deep2/G2.lean`: **EXIT_STATUS=0**, 0 `sorry` (grep), 7 warnings (deprecation and linter only). All 18 `#print axioms` lines give `[propext, Classical.choice, Quot.sound]`.
- `leancheck.sh Obelisk/Deep2/P06L2Geometry.lean`: **EXIT_STATUS=0**, 0 sorry, standard axioms for all 15 printed theorems.
- Statement fidelity:
  - `EC_unique`: matches the dossier formula, but only for `Placement Unit Unit`, `WindowData ℕ Unit` and the hull rule, with `c` a single constant. "Every window" is limited to cessation windows; onset is not covered. The memoryless restriction is not stated in the dossier.
  - `gap_not_sufficient`, `iota_not_sufficient`: stated on raw `Set Point`, not on `Placement` configurations. The dossier calls them "expressed configurations". The points pA, pB, pC for r > 0 are realizable as admissible places (height 1, not the apex), but no `Placement` witness is built. This is a minor gap.
  - `H1_split_hull`: correct as stated (hull-drawn gap, finite configurations). The dossier's prose generalizes it to "the current encoding", which is wrong (see §4).
  - `model_EC_shrink_reading`: matches the dossier, and the `ReadingDefined` conjuncts are genuinely discharged.
- Satisfiability: hypotheses are satisfiable. Models MA, MB and MAB exist, r > 0 is witnessed, and DomResp holds for the hull (pass 1). Nothing is vacuous.

## 6. Prior art (3 searches by this attack, plus the dossier's 5)

| Source | Verified | Overlap |
|---|---|---|
| Volume of the convex hull of two convex bodies; slicing gives a Minkowski combination and a mixed-volume expression (arXiv 1509.08859; arXiv 1302.6164; Schneider, *Convex Bodies*, prismatoid formula) | yes for the literature on hulls of two bodies; the n = 2 prismatoid formula is standard (from knowledge) | D08's derived gap = Per/6 + Area/3 is this formula with one body the unit disk (V(D,K) = Per/2). Its translation invariance also gives the shear pair's equal gaps. |
| Shear mappings preserve volume; Cavalieri's principle (Wikipedia "Shear mapping"; ProofWiki "Space Shear Preserves Volume"; Mathlib transvection proof) | yes | The tool behind `shear_pair_gap_eq`. |
| Missing values coded as values in change scores manufacture spurious change; LOCF criticized (e.g., EdWorkingPapers ai23-864 on illusory summer-learning gaps from missing tests; missing-data reviews) | yes for the general phenomenon | `EC_unique` is the deterministic form of this lesson. |
| Codd (1979) null as marker (dossier) | yes (dossier) | EC-r is an "inapplicable" null. |
| Planar dual cone: the dual of an angle α has angle π − α | not searched (elementary) | Gives ι = (π + α)/2π directly. |

## 7. Required repairs

1. Label the neutrality criterion of `EC_unique` as ADDED. State the memoryless/constant restriction explicitly and justify it from S25/S26 (record = point-in-time observation). Cite `carry_forward_neutral` as the counterexample without it. Separate "neutral = no number" (circular) from "neutral = no non-zero number" (accepts a measured zero, which conflicts with S28's zero ≠ absence).
2. Correct consequences bullet 2 and plain §1: H1_all = H1_E ∧ NoVoid holds **under the hull and shadow candidates**, not for Core.lean's encoding. Under the open drawing rule a void moment can have a positive gap (`void_space_positive_gap`). Likewise, "cessation reads L3 > 0" is candidate-dependent, and its sign can reverse.
3. Resolve the EC-r dilemma with G13 and A5–A8. Either present EC as an application record declaration (not "forced theory"), or present EC-s as the theory option that needs Will's yes on S47 and A5's scope at ∅.
4. Replace "absence" with "void" wherever the dossier means an empty configuration, and mark the extension of S28 item 2 from verdicts to configurations as ADDED.
5. Record the tension between ExprFlag's support direction and G14 ("degree of possible expression"). Default to the zero direction only.
6. Drop the claim that `model_strict_shrink` needed replacing. Keep `model_EC_shrink_reading` as an extra model.
7. Reclassify `profile_sufficient` as a restatement of 3b plus pass-1 lemmas. Cite the prismatoid/mixed-area formula and the planar dual-cone angle as the source of the derived formulas. Describe the novelty only as "applied to this cone and pairing".
8. Build `Placement` witnesses for pA, pB, pC, or reword the claims as "point sets". Optionally show non-sufficiency at some height h < 1.
9. Reword "read the interior" to "support ι".

## 8. Score

The Lean is sound and clean, and the hygiene points are useful: void records, the candidate-dependent H1 split, and the gap's inability to support ι. Against the bar, though, "new and non-trivial" is not met. The one non-routine proof (the shear pair) is an elementary counterexample to an expected non-identifiability. The "forced" EC rests on an unlabelled premise. The H1 headline overstates its scope. **3.5/10, repairable.**
