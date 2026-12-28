# W4 attack on C02 (F7): "One closure, two boundaries"

**Wave 4 attack. PROPOSED research only; nothing here is Obelisk theory.** Attacker did not build C02. Inputs: CANON.md (read in full), `W3/C02.md`, `lean-test/Obelisk/Deep/F7.lean`, plus `L06Interior.lean` and `L07Order.lean` for comparison. No finalist file was edited.

**Verdict: REPAIRABLE. Score after attack: 4.5 / 10.**

The Lean holds up: it rebuilds clean, has no `sorry`, uses standard axioms only, and has models. The mathematics is correct. The problems are in the framing:
- several headline results are trivial or known results under new names;
- the "meaning of 45°" claim is circular;
- the span's "support" from the true-scale rulings is an overclaim;
- the count-versus-proximity contrast is overstated;
- HY-F7's falsifier relies on measuring the interior directly, which Will's own §3 explanation says cannot be done.

---

## 1. Lean audit

| Check | Result |
|---|---|
| Re-run `leancheck.sh Obelisk/Deep/F7.lean` (2026-10-11, this attack) | **EXIT_STATUS=0**, 0 errors. Only deprecation and unused-simp-argument warnings (`Set.mem_diff`, `measure_diff`, `EuclideanSpace.norm_single`, ...). |
| `sorry` | **0.** The word appears only in two doc comments (lines 24, 573) that refer to L06Interior.lean. No `admit`, `axiom`, `opaque`, `native_decide` or `unsafe`. |
| `#print axioms` (21 declarations) | All `[propext, Classical.choice, Quot.sound]`. |
| Imported objects | `cone`, `apexPt`, `apex_mem_cone`, `volume_cone` and `cone_isClosed` are used unchanged from Geometry.lean (`cone = {0 ≤ h ≤ 1, ‖x‖ ≤ 1 − h}` with a Euclidean horizontal norm). The local instance `isAddHaar_point` is derived from Mathlib's product instance, not assumed. |
| Hypotheses satisfiable | Yes. `reachClosure` and `spanClosure` inhabit `ClosureRule`. `p₀` = (½, ½) on the surface meets the hypotheses of `ceiling_attained` (r = ½ ≥ 1 − h, r ≤ 1 + h) and of `inner_ge_cap` (δ = ½). `pts` gives an infinite surface state accumulating at A, none at A. Finite sets exist for the span theorems. Nothing is vacuous. |

**Do the Lean statements say what the dossier says?** Mostly. These mismatches need fixing in the dossier text (none is a soundness problem):

1. **`reach_never_both_empty` and `inner_pos_of_finite`.** Both also need `hE : ∀ p ∈ E, p.2 ≤ 1`, which the JSON `formal` lines leave out. This is harmless under A7, but it should be shown.
2. **`span_A5kept_pos`.** It uses `conv(E ∪ cone) \ cone`, **without** the `∩ upper` cut that `ClosureRule.outer` applies. The two agree only when E lies in the slab (A7). The Lean result is not literally `spanClosure.outer E \ cone`. The dossier should either add the slab hypothesis or note the difference.
3. **`ceiling_attained`.** It proves that `refPart p` is the *highest reached cone point*. It does **not** prove that `refPart p` is the *nearest cone point* (the metric projection). Plain item (4) and consequence 4 present "nearest" as if it were proved. It holds only by formula identity with C01's `p⁺` and a hand calculation. I re-derived it: projecting onto the line r + h = 1 gives ((r+s)/2, h − d/2), valid when d ≤ 2h. So the claim is true, but it is **not in Lean**.
4. **`span_twoSided_pos` "closes the sorry".** The L06 statement (`L06Interior.lean:107–111`) is still `sorry` in its own file. F7 proves a strictly stronger statement in a different namespace, without L06's placement hypotheses. "Closes mathematically, not in the file" is the honest wording.
5. **Bridge to the approved structures.** F7 never builds an approved `StateSpace` from `outer_D`. Only L07 did that, and only for the reach. For the span and for the general class, A6–A8 and measurability are not shown (see §3, H2).

---

## 2. Ruling conflicts

| # | Conflict | Severity |
|---|---|---|
| R1 | **"The meaning of 45°" (consequence 6) is circular.** For any slope k, the order ‖Δx‖ ≤ k·Δh makes the slope-k cone equal to A's reach, so "the cone is one of its own reaches" does not single out 45°. The "exactly half the departure" ceiling is not special to 45° either. With departure measured in height units (d/k), the ceiling is h − (d/k)/2 at every slope (checked numerically: k = 2, h = ½, r = 1.5 gives 0.375 both ways). The dossier lists this as partial progress on an open item (CANON §2 "meaning of the 45° angles"; S49's open remark). It is not progress. What remains is only that 45° ⇔ unit speed in a causal order, which restates the slope. | medium (overclaim on an open item Will cares about) |
| R2 | **The span is presented as "supported" by G18/G29.** G18/G29 make height, direction (an *angle*) and departure true scales. Mixing those true scales coordinate by coordinate is not the Cartesian convex hull in (x, y, h), because a Cartesian mixture of two directions changes axis distance and angle non-linearly. So the rulings do not support the span. The Cartesian embedding *is* the added content. | medium; wording fix |
| R3 | **"Measurement" listed as an open item served** (§4: "ι is computable from expression places alone"). §8, S28 item 3 and S44 make measurement each application's declared matter, and §12 says "Open research does not authorize an invented measurement method". ι is computed under an unselected candidate rule; it serves no measurement item. | low–medium |
| R4 | **HY-F7 requires "an independent measure of how much of the reference region the parts generate".** Will's §3 explanation (not ruled, but directive) says the inside of the cone "cannot be observed directly, only approximated or constructed". The falsifier therefore needs a measurement that Will's own ontology says does not exist. §8 also forbids inventing a measurement method to finish a result. | medium (test 4) |
| R5 | **The `ClosureRule` class is offered as a "candidate drawing rule".** The class does not guarantee A7 or A8, and does not even guarantee measurability. Example: `D E = univ` is extensive, monotone and idempotent, and gives `outer = {h ≥ 0}`, which has infinite volume and exceeds h ≤ 1. Only the two instances respect A5–A8, and only for states in the slab with bounded extent. Calling the class a drawing rule implicitly widens §12/G08/S50's state space past its ruled constraints. | medium; repair by adding conditions |
| R6 | Does it secretly select a driving law, normalization, drawing rule or measurement, or let the model select A? **No driving law or normalization.** The drawing rule stays a candidate, with the R5 caveat. **A is never computed (S41):** "A ∈ closure P" tests accumulation at a fixed apex and does not set A. A13 is respected (`apexPt ∉ E`). | none |
| R7 | **§2/C05** ("No additional modeled interior is required...") and **M21**: the dossier flags these correctly as touched and not superseded. The interior residual is consistent with Will's §3 direction ("approximated or constructed"). | none (flagged correctly) |
| R8 | **H1 / G25 / T17.** H1 stays a hypothesis. The dossier correctly says the reach rule would make the *ruled* gap 0 for surface-only finite states. If the reach were ever adopted as the drawing rule, that is a direct tension with Will's H1, and it should be stated more prominently, not as consequence 7 of 7. | low (disclosure) |

## 3. Hidden laws or assumptions not labelled ADDED

- **H1. A direction of generation.** The reach hangs *downward*: an expression generates what lies below it, toward the material end. The relation is labelled ADDED, but the implied law is not flagged: generation flows from constitutive toward material. No ruling supplies that; S40 is silent and S15/G18 only fix the scale. This is a substantive directional law about height.
- **H2. Admissibility conditions for the class.** A drawing rule must be bounded, measurable and kept within the slab. This is needed for A7/A8 and is missing (see R5).
- **H3. The same rule must draw both boundaries.** "One closure, two boundaries" couples inner and outer. Defining `inner_D` is labelled ADDED, but the *coupling* (the interior is drawn by the same D as the state space) is an extra modelling choice, and it is what drives every "never both zero" theorem.
- **H4. Set emptiness used as a proxy for volume.** `both_empty_iff` and `reach_never_both_empty` speak of *empty sets*. For the reach, the apex point alone witnesses non-emptiness (A13 ⇒ A ∉ ↓E), so the theorem is A13 restated, with volume zero. The volume statement needs finiteness (`inner_pos_of_finite`). The plain summary blurs the two.
- **H5. Horizontal and vertical lengths are commensurate** (they share a unit). The dossier argues that G10's 45° sides already presume this. That is acceptable, but it should be labelled as an inference.

## 4. Language (S28 item 5, CANON rule 3)

- "feedback": **absent.** "observation": avoided in theory lines (S25/S26 collision noted). No "who" or "someone", and no human-only verbs in theory statements.
- "budget" (reach budget) is an economic metaphor. Suggest "fixed reach volume".
- "generator", "span", "reach" and "cap" are geometric and acceptable.
- System examples (sand piles, feedstock blending, colours from primaries) appear only in the hypothesis's system kinds, as applications. Acceptable under §8.

## 5. Triviality

| Result | Assessment |
|---|---|
| `both_empty_iff`, `outer_eq_of_cone_subset`, `inner_subset_outer` | Closure-operator algebra; `inner ⊆ cone` holds by definition (`∩ cone`). **Tautological.** |
| `apex_sole_generator`, `reach_never_both_empty` | The cone is the principal down-set of its top element A, and a down-set covers it iff it contains A. With A13 this restates A13. **Trivial.** |
| `volume_reachSet`, `reach_conservation`, `volume_cap` | A translated, scaled copy of the cone has volume πh³/3; "conservation" is additivity of measure (`measure_inter_add_sdiff`). **Relabelling.** |
| `convexHull_ne_cone`, `span_twoSided_pos`, `span_A5kept_pos` | "The round cone is not a polytope", plus the fact that a closed convex body is determined up to a null set. **Known, and shape-trivial** (the dossier admits this). A genuine closure of a research `sorry`, but not new mathematics. |
| `inner_null_iff`, `inner_ge_cap` | The most substantive result: the interior residual is null iff A ∈ closure(P). It is essentially **inner continuity of the chronological past I⁻ in Minkowski space** (I⁻(A) = ⋃ I⁻(pₙ) as pₙ → A), plus the null frontier of a convex body. Known in substance; the cone-relative reading is the only new part. The floor m³ is elementary and loose (3–8×, per the dossier). |
| Count versus proximity (the claimed "main new structural fact") | **Overstated.** Under the reach, count matters too: every added expression adds up to πh³/3 of reach, and ι falls substantially as expressions are added at fixed m. Proximity only sets a *floor*, and that floor is not approached. A ring of surface expressions at height 1 − m leaves the axis band between 1 − 2m and 1 − m uncovered, so ι stays well above m³. Under the span, proximity also matters: D2/D3 require A ∈ closure P for both residuals to vanish. The real contrast is narrower: under the span, far points can cover the interior if exterior residual is paid (several height-1 points at r = 1 put A in the hull), and under the reach they cannot. |
| D4 (rate n⁻²) | Correct and plausible. The upper-bound construction checks: n²·int → 2π³/9 + π/3 ≈ 7.94. The lower bound is a sketch, and the slice-vertex count O(n) is valid (≤ 3n − 6 edges). Not found stated for cones; it is the expected behaviour for bodies with ruled (zero Gauss curvature) lateral surface, so likely folklore. It *corrects* an earlier wrong claim and adds nothing to theory. |

**Overall:** not a tautology, but **no new mathematics**. The novelty is a cone-relative packaging of causal past, Minkowski dilation and the non-polytope fact.

## 6. Prior art (5 web searches used)

| Source | Verified? | Overlap |
|---|---|---|
| Hawking & Sachs, "Causally continuous space-time", Comm. Math. Phys. 35 (1974); restated in arXiv gr-qc/0411143 and Dowker–García–Surya gr-qc/9912090 | **Verified via secondary sources** (the original was not retrieved). The sources state that I± are always inner continuous. | `inner_null_iff` ("⇐": accumulation at A fills the interior of A's past) is inner continuity of I⁻ in Minkowski space, read against the cone. **Not cited by C02.** |
| Prigozhin's variational sandpile model; Aronsson's point-source cones (e.g. Cannarsa–Cardaliaguet–Sinestrari, Finzi Vita) | **Verified via search summary**: "the equilibrium is characterized in terms of the maximum of all the critical cones centered at points of the support of the source". | This *upgrades* C02's "partly verified" envelope claim. The reach-rule roof is exactly the sandpile equilibrium. The test-bed suggestion in HY-F7 is therefore a known exact model, so the law is built in. |
| Pawlak rough sets; Yao's generalized approximation operators (upper = closure operator, lower = interior operator; arXiv 1210.0074 and others) | Verified via search summary. | "One closure operator gives a lower and an upper approximation sandwiching a set" is the rough-set / approximation-space pattern. C02's construction (D(E) ∩ X and D(E ∪ X)) differs in detail but is the same framing. **Not cited.** |
| Mathematical morphology: dilation by a structuring function, `sup f(x−y)+g(y)` (Kimmel 1993; van den Boomgaard et al.) | Partly verified (sup-dilation formula yes; the cone case not stated explicitly). | ↓E = E ⊕ (−K) is a Minkowski-sum dilation by the cone, and the roof is the cone-structuring-function dilation (equivalently McShane). |
| Polytope approximation (Gruber; Ludwig–Schütt–Werner; Hoehner survey) | Verified: the generic N^(−2/(d−1)) rate is stated for smooth, positively curved bodies. **No cone-specific rate found.** | D4's n⁻² remains derived, not sourced. |
| Zeeman (1964); McShane (1934) | Not re-searched (C02 marked them verified). | Accepted as stated. |

## 7. Required repairs

1. **Withdraw the 45° "meaning" claim (consequence 6).** Self-reach and the half-departure ceiling hold at every slope once departure is measured in height units. At most say: "45° is the unit-speed case of a causal order; this restates the slope."
2. **Remove "true scales G18/G29 support it" for the span.** State that the Cartesian embedding is wholly ADDED, and that coordinate-wise mixing of the true scales is a different rule.
3. **Restrict the `ClosureRule` class** before calling it a candidate drawing rule. Require `D E ⊆ slab`, bounded and measurable for finite bounded E (or cut `outer_D` to 0 ≤ h ≤ 1), so that A7/A8 hold. Otherwise say plainly that only the two instances are candidates.
4. **Label the downward direction of generation** (H1) and the **same-rule coupling** of inner and outer (H3) as ADDED laws.
5. **Separate set-emptiness from volume.** State that `reach_never_both_empty` is A13 restated (witnessed by the apex point), and that the substantive result is `inner_pos_of_finite` / `inner_null_iff`.
6. **Fix the Lean–dossier mismatches:** add `hE` to the formal lines; note that `span_A5kept_pos` lacks `∩ upper` (add an A7 hypothesis or a variant); mark "nearest cone point" as not proved in Lean; reword "closes the sorry" as "proves a stronger statement; L06's file is unchanged".
7. **Rewrite count versus proximity** as: "under the reach, proximity sets a floor and count still lowers ι above it; under the span, far expressions can buy interior coverage only by paying exterior residual."
8. **Remove "measurement" from the open items served,** and restate HY-F7's testability honestly: it needs a directly measured interior, which Will's §3 explanation says is not observable. It is therefore currently a test of the mapping procedure only, in systems (sand piles, blending) where the law is built in.
9. **Cite Hawking–Sachs inner continuity** (for `inner_null_iff`), the **rough-set / approximation-space** framing (for "one closure, two boundaries"), and **Prigozhin's max-of-cones equilibrium** (upgrading the sandpile row to verified).

## 8. Bottom line

The Lean is sound and the theorems are true. The most valuable output is housekeeping: a stronger proof of the W1/L06 span `sorry`, the exact reach law `inner_null_iff`, and the correction of HY-b1 to n⁻². The breakthrough test fails on **New**, since the results are causal past, dilation, rough-set framing and non-polytope facts. Test 4 is weak because the falsifier needs a directly measured interior. Test 2 is met only for research Lean items; no theory open item is closed, and the 45° claim does not survive. Repairs 1–9 keep it as a clean candidate catalogue for the interior, not as a breakthrough.
