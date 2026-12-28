# W4 · Attack on D04: "Relative departure is the interior's unit of closeness" (proposed rule R-a)

**Status: PROPOSED research review. Nothing here is Obelisk theory.** Attacker: Wave 4. Inputs read in full: CANON.md, W3/D04.md and Lean/Obelisk/Deep2/G4.lean (1005 lines). Cross-checked against: pass-1 BREAKTHROUGH.md and W4/C01-attack.md; pass-2 W2/CLUSTERS.md, W3/D03.md (G8.lean), W3/D05.md, and Deep2/P02DynamicsClass.lean. Scratch Lean file: `lean-test/Obelisk/Deep2/D04Attack.lean`. Web searches used: 5 of 10.

**Verdict: REPAIRABLE. Score after attack: 4.5 / 10** (the dossier rates itself 6).

---

## 1. Lean audit

| Check | Result |
|---|---|
| Re-run `leancheck.sh Obelisk/Deep2/G4.lean` | **EXIT_STATUS=0.** No errors. Only linter warnings (unused section variable, deprecated `push_neg`). |
| `sorry` | **0** (grep of the source and of the check output). |
| `#print axioms` (22 lines) | Every line is `[propext, Classical.choice, Quot.sound]`. |
| Imports / edits | Starts `import Obelisk.Deep.Breakthrough`. Edits no existing file. D03's `innerCone` lemmas are copied with credit. |
| Statements match the dossier | Yes for every row marked "proved". `Ctrl`, `LimZero`, `LiminfZero`, `Rays.ctrl_iff`, `Rays.limit_forms_agree_iff`, `Rays.liminf_forms_agree_iff`, `iotaE_le_rate`, `gap_hull_le`, `irv_rise_le_sum`, `iotaE_top_half` and `iotaE_top_pair` say what §2 says. The three "not_attempted" rows (segment law F, constant-2 law, height-error law) are correctly marked as not in Lean. |
| Non-vacuity | Satisfiable on both sides. `modelRa` has one content at height ½, so R-a holds and the forms agree. `modelRays` has one content at height 1, so R-a fails and there is a split. `Rays` permits `ht c = 1` with positive departure, which is an admissible A13 place: at height 1 the place's axis distance is d > 0, so it is not the apex. |
| Hidden encodings in Lean | (a) The run is a sequence indexed by ℕ. S46 gives only "moments in order". Reading H1's limit forms along an ω-sequence of records is an extra choice, and it is **not labelled ADDED**. (b) An absent content and a content exactly on the surface share one encoding, departure 0. For an A-level ray, that point is A's point. It carves nothing (pairing with `fromA` = 0), so the bookkeeping is harmless in Lean, but see §3. |

My scratch file `D04Attack.lean` also checks with EXIT_STATUS=0, 0 sorry and standard axioms. It proves:
- `top_departure_pos`, `top_never_full`: under the **approved** encoding (A12 with A13, `Place.Outside`, `CompatFn`), every expression at A's level has departure > 0. So no compatibility measure ever equals 1 there.
- `top_departure_inf`: at A's level, admissible departures still come arbitrarily close to 0.
- `top_ray_applicable`: the approved `applicable_of_height` makes every ray at height 1 *applicable*, that is, compatible with A in S51's sense.

## 2. Ruling conflicts

No hard conflict. Nothing selects a driving law, normalization, drawing rule or measurement. Nothing computes L2 or sets A: A appears only as the origin of `fromA` and the centre of `towardA`, as S41 allows. ι is never used as a reading, and ρ is never called compatibility, as 3b requires. H1 is not encoded for Will, since all three forms stay open, as 3c requires.

R-a is presented correctly as a proposed rule change, but **its costs are understated**. D04 names only A13 / review item 3, D03's exhaustion case and the 3b A-level remark. It also touches:
1. **G18/S49**: "Where expressions land on [height] is the application's mapping." R-a forbids every application from mapping content to height 1. That is a constraint on the mapping itself, not only on expressions.
2. **S51 / D10 (G24 Q20c line 5) and the approved theorem `applicable_of_height`**: rays at height 1 are applicable now. Under R-a, content on such a ray could not exist, so the rule changes *which contents can be compatible with A at all*. It is not just a widening of the apex reservation.
3. The approved encoding already contains the exterior face of the same singularity, and the dossier misses it. By A12 with A13, A-level content is **never fully compatible**, yet its departure has infimum 0 (see the scratch Lean). This supports a fourth option that changes no rule: record the A-level split as a consequence of A12 + A13 + the ruled interior, and leave R-a unproposed.

## 3. Hidden assumptions not labelled ADDED

- **The ω-indexed run.** LimZero and LiminfZero read along `ℕ → profile`. With continuous moments (S46 allows them), a limit along one record sequence is not the limit over the order of moments. This should be labelled ADDED, or the theorems restated for every cofinal sequence. The proofs carry over.
- **Appearance is identified with an outward move from the surface.** `irv_rise_le_sum` counts an appearance "from departure 0". The ruled two-routes law (3b) keeps *appeared* and *moved out* as different routes. The ℓ¹ form merges them. That is fine as arithmetic, but the dossier calls it "the ruled sign law" when the single rises vanish. It should say that the route distinction is lost in this form.
- **"The shadow gives the same lines."** This is asserted for every gap line, but only the hull is in Lean. It should be marked [hand].
- The fixed finite content set, the hull candidate, differentiable departures and the declared precisions are all labelled. Good.

## 4. Language

The dossier never uses "feedback". Theory statements use no human-only vocabulary: "Will" appears only in the plain-words section and in rule-change notes. "Leverage", "speed limit" and "minimum motion" are classical-physics or geometric terms, so they are acceptable. One caution: the title phrase "unit of closeness" and "approach the surface uniformly in relative departure" sit next to S51's compatibility wording. D11 elsewhere applies ρ to compatibility. D04 itself never calls ρ compatibility, so it stays inside the 3b limit.

## 5. Triviality and novelty (pass-1's failure mode)

| D04 claim of novelty | Attack finding |
|---|---|
| "Exact A-level values: ½ … Pass 1 had only ≤ ½" | **Incorrect claim.** Pass-1 BREAKTHROUGH.md (H4 caveat) already states that "one expression at A's own level carves exactly ½ however close it is to the axis". It also follows from pass-1 W7's formula f(0) = ½. D04 *formalizes* this fact; it does not discover it. |
| "Two opposite ones carve all of it" (`iotaE_top_pair`) | **Duplicate within pass 2.** This is D03's `iotaE_eq_one_of_opposed` (G8.lean), and W2/CLUSTERS.md assigns exhaustion at A's level to D03. |
| Contraction invariance | Pass-1 W5 `exprInterior_ray` in image form, as D04 admits. |
| Rate ι ≤ 2δ_max/(1 − h_top) | D03's protected core (copied) plus one line of algebra. |
| `turnover_le_sum`, `irv_change_le_sum`, `irv_rise_le_sum` | Standard measure subadditivity, |μ(⋃A_i) − μ(⋃B_i)| ≤ Σ μ(A_i Δ B_i), with nesting along rays. The turnover side is pass-1 C12 in interior form, as D05 already flags. |
| K = 4/(3√3π) | One-variable calculus on pass-1 W7's *unformalized* segment law. The arithmetic checks: f′(a) = −2√(1−a²)/π, da/dρ = −a², maximum at a² = 2/3, so ρ* = √(3/2) − 1 ≈ 0.2247 and the angle at A ≈ 50.77°. |
| Minimum motion Σ\|Δρ\| ≥ τ/K | C12's `no_shortcut` / D05's turnover floor multiplied by K. Not new. |
| **A-level dichotomy `ctrl_iff`** | Its mathematical core is textbook: a function homogeneous of degree 0 about a vertex cannot be bounded by a degree-1 quantity (distance) near that vertex, and can be bounded on any set that stays a fixed distance below it. Pass-1 H4 and W2 ("A's level … the only discontinuity of ι") had already located it. What is new is the **exact iff for a fixed finite content set**, proved in Lean with no unformalized input. |
| **H1 encoding table (inside ⇒ outside always; converse iff R-a)** | **The one genuinely new item for the theory.** Pass 1 compared only the "never zero" forms (zero sets agree). Comparing the limit and liminf forms, with an exact condition, is new. It is shallow but exact. Closest classical analogue: nontangential (Stolz-region) versus unrestricted approach. A Stolz region compares the distance to a boundary point with the distance to the boundary, much as ρ = δ/s compares departure with depth below A. |

**Triviality verdict:** not a tautology and not a pure relabelling. But apart from the H1-encoding comparison, the headline items are either earlier results now formalized (½ at A's level, the A-level singularity) or duplicates of D03 and C12. The real yield is one exact, elementary corollary that is well formalized.

## 6. Testability

- **"Theorem-backed consistency test", first inequality, ι ≤ 2δ_max/(1 − h_top).** ι and δ are both computed from the same declared places. The inequality is therefore a geometric identity of those places and **cannot fail** except through arithmetic error. It is not a test and should be removed or renamed "a computation check". The second inequality (record pairs) does test content identity and A10, but only that.
- **HY-D04** ("mapped systems approach uniformly in relative departure"). For a fixed finite content set below A's level, this is a *theorem*. It can fail only through content mapped at, or ever nearer to, A's level, and G18 makes that the application's mapping choice. The falsifier therefore tests the mapping, not the system, as the dossier half-admits. It is weak as an empirical hypothesis. The height-jitter prediction ((2/π)ε/r) is the better test, because it is quantitative and system-side, but it rests on the by-hand height-error law.

## 7. Prior art (5 searches; public literature only)

| Source | Verified | Overlap |
|---|---|---|
| Degree-0 homogeneous functions are constant on rays and typically discontinuous at the vertex (standard definition, e.g. ProofWiki "Homogeneous Function/Zero Degree") | yes (definition) | This is the mathematical core of the A-level dichotomy. The application to the ruled interior is new. |
| Stolz regions / nontangential versus unrestricted approach (e.g. Abate, "The Lindelöf principle and angular derivatives"; Plessner-type results, arXiv:2011.05874) | yes (definitions) | Closest analogue of "inside approach forms are stronger, and agree only when approach stays within a ratio region". The mapping is the attacker's, not the sources'. |
| Cheng & Edelsbrunner, "Area and perimeter derivatives of a union of disks", LNCS 2598 (2003) 88–97, doi:10.1007/3-540-36477-3_7 | yes (record and abstract) | Confirms D04's citation: moving-boundary derivatives of union areas. Disks there, segments here. |
| Larson, "A bound for the perimeter of inner parallel bodies", J. Funct. Anal. 271 (2016) 610–619, arXiv:1508.06414 (with corrigendum; see Hernández Cifre & Saorín Gómez, arXiv:1910.05367) | yes | **Citation misattributed.** Larson proves a *lower* bound on per(K ⊖ tB) via the inradius, and that paper has a corrigendum. The step D04 actually needs, per(K ⊖ tB) ≤ per(K) for nested convex sets, is classical monotonicity of perimeter (Cauchy's formula), not Larson's result. |
| Polar-cone continuity in bounded-Hausdorff / truncated topologies (Rockafellar–Wets, Thm 11.35, as cited in arXiv:1810.04697; Walkup–Wets 1967) | partly (cited in secondary source) | The classical stability of polarity holds in truncated metrics. Its degeneration near the vertex is the known mechanism behind D04's split. |

## 8. Required repairs

1. Delete "Pass 1 had only ≤ ½". Credit pass-1 BREAKTHROUGH (H4 caveat) and W7 for the exact ½, and present `iotaE_top_half` as a Lean formalization of a known pass-1 fact.
2. Remove `iotaE_top_pair` from the "new" list and cite D03's `iotaE_eq_one_of_opposed` (G8.lean).
3. Reclassify `ctrl_iff`: its core is degree-0 versus degree-1 homogeneity (textbook), already located by pass-1 H4 and W2. Claim novelty only for the exact H1 limit/liminf table.
4. Complete R-a's costs: it constrains G18/S49 (the application's height mapping) and S51/D10 (the approved `applicable_of_height`: A-level rays are applicable). Add the no-rule-change option, which states the split as a consequence of A12 + A13 (A-level content never fully compatible, with departure infimum 0; scratch Lean `top_never_full`, `top_departure_inf`).
5. Label ADDED: H1 limit forms read along an ℕ-indexed sequence of records (S46 gives only an order). Either restate the results for every cofinal sequence or keep the ADDED label.
6. State that the ℓ¹ two-routes law merges *appeared* with *moved out from the surface*. It reduces to the ruled sign law only in sign, not in route.
7. Mark "the shadow gives the same lines" as [hand].
8. Drop the first "consistency test" inequality (it cannot fail on declared places), or rename it a computation check. Restate HY-D04 as a hypothesis about mappings (G18), or replace it with the height-jitter prediction as the primary test.
9. Fix the Larson citation: the needed step is classical perimeter monotonicity.
10. Keep K, the constant-2 law, the height-error law and minimum motion visibly [hand], since they depend on the unformalized pass-1 W7 segment law. Credit minimum motion to C12/D05.

## 9. Summary

The Lean is clean (0 sorry, standard axioms, satisfiable models on both sides), and the statements say what the dossier claims. The one new and exact result is the H1 limit/liminf table: inside approach forms always imply outside ones, and the converse holds for every run iff no content ray sits at A's level. Everything else is formalization of pass-1 facts (exact ½ at A's level, the A-level singularity), a duplicate of D03 (the opposite pair), C12/D05 material (turnover, minimum motion), or calculus on an unformalized segment law. R-a is honestly proposed but under-costed: it also changes G18's mapping freedom and S51/D10's applicability. A no-rule-change reading already follows from A12 + A13. Repairable; 4.5/10.
