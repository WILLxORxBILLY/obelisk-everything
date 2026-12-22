# BREAKTHROUGH — Wave 5 synthesis of the deep research pass (2026-10-11)

**Status: PROPOSED — not Obelisk theory until Will says yes.** Every assumption no ruling supplies is marked **ADDED**. Rulings are cited by number. Nothing here changes the record, the formalization folder, any repository, or Hermes.

---

## Five-line summary (plain English)

1. **What wins:** a way to account for the inside of the cone, which you asked for. The expressions outside the cone fix it, and nothing new is drawn inside. A place inside the cone counts as accounted for unless some expression points more than a right angle away from it, with A as the corner of the angle. The unaccounted part, the **interior residual**, is measured as a share of the cone's total volume, from 0 to 1, with no chosen cutoff.
2. **What it says:** the interior residual is zero exactly when every expression sits on the cone's surface. It can rise only when some content appears or is expressed further out, and fall only when some content stops being expressed or is expressed closer to the surface. This needs no rule for drawing the state space.
3. **How it joins the outside gap:** under the two drawing rules proposed so far (the "hull" and the "shadow"), the outside gap obeys the same law, so the two residuals are zero together. They can move in opposite directions only in a window where at least one content appeared or moved out and at least one other content stopped or moved in. Your hypothesis H1 then has an exact inside form: the interior residual is never zero. (These two rules are proposals; neither is chosen.)
4. **What is new and what is not:** every mathematical piece is already known in mathematics (how a cone pairs with its "mirror" cone, the smallest shape wrapping a set of points, the area of a slice of a circle). What is new is the object built from them and what it tells the theory. Honest verdict: it clears the bar only narrowly and only on labelled conditions. It is the strongest result of the pass, not a new law of mathematics.
5. **What I need from you:** one yes/no. When every expression sits exactly on the surface, is the inside of the cone fully accounted for? I recommend **yes** (section 6).

---

## Plain glossary (every formal term used below)

| Term | Plain meaning |
|---|---|
| place | a point in A's space: a height, a direction around the axis, and a distance from the axis |
| pairing ⟨⟨q,p⟩⟩ | with A as the corner, a number that is positive when the directions to q and to p are less than a right angle apart, zero at exactly a right angle, and negative beyond it |
| opposes | two places oppose when that angle at A is more than a right angle (ADDED word) |
| dual interior I(σ) | the places of the cone that no expression of the state σ opposes: the "accounted" inside |
| interior residual IRV, share ι | the rest of the cone, its volume, and that volume divided by the cone's volume (π/3) |
| gap | the outside residual, as ruled (S50): volume of the state space minus the cone's volume |
| drawing rule | the open rule (§12) for drawing the state space around the expressions |
| hull rule | draw the smallest convex shape containing the cone and every expression (E3 candidate) |
| shadow rule | for each expression, draw the smallest convex shape containing the cone and that expression, then take the union (E3 candidate) |
| reach rule | hang a downward copy of the 45° cone under each expression (L07 candidate) |
| dominance-respecting rule | a rule under which an expression further out on a ray covers every place nearer in on that ray; the hull and shadow rules are, the reach rule is not |
| content events between two records | **appeared** (expressed at the end, not the start); **ceased** (expressed at the start, not the end); **moved in / moved out** (still expressed, but its outermost expression is now closer to / further from the surface) |
| growth event / shrink event | appeared or moved out / ceased or moved in |
| Lean | the proof checker; "proved" means the computer checked the proof |

---

## Verdict against the bar (CANON §1)

| Test | Winner (C01 ⊕ C06) | Plain |
|---|---|---|
| 1 Fits | **Yes, with labelled ADDED items.** Two main ADDED items (the pairing, and the choice of what "the interior" is), plus the bookkeeping and scope items listed in 1.5. It touches one approved sentence (§2/C05), which your 2026-10-11 direction reopened. It needs your confirmation that a content keeps its ray at every moment (A10; the approved encoding already reads it so). | No new primitive or region. Nothing selects A, a drawing rule, a normalization or a law. |
| 2 Moves the theory | **Yes.** It gives the open item "the interior and its residual" a complete candidate: construction, measure, zero set and what can change it. It also serves the drawing rule, H1, measurement and governing dynamics. | Its theorems are proved in Lean (`Breakthrough.lean`, 0 `sorry`; see 1.7). Only the formula f (W7) is not attempted. |
| 3 General | **Yes.** It uses only places, angles at A, volumes, contents and rays. | |
| 4 Testable | **Yes, through a declared mapping** (section 1.9). | It tests the mapping and how real systems spread their changes across heights. It does not test Obelisk directly. |
| 5 New | **Partly.** The pieces are known: dual cones, Moreau's split, closure monotonicity, circle-segment areas. Using them to account for the interior, with this sign law, was not found in the literature searched. | **If test 5 is read strictly, nothing in this pass clears the bar, and this composite is the closest.** |

Scores after attack: C01 5.5, C06 5, C02 4.5, C10 4, C07 4, C14 4, C13 3, C11 3. The composite is about 6/10. It is stronger than either part because each part repairs a weakness of the other: C06 gives C01's interior a law of change, and C01 gives C06's sign law a side that needs no drawing rule.

---

## 1. The winner: C01 ⊕ C06 — "The interior accounted from outside, and what can change it"

Sources: `W3/C01.md` + `W4/C01-attack.md`; `W3/C06.md` + `W4/C06-attack.md`; plus one lemma from C10 (P3 for the hull and shadow rules: `F3.shadow_P3_departure`, `C10Attack.hull_P3`). All attack repairs are applied below; section 1.10 shows how.

### 1.1 Plain statement

Make A the corner of every angle. Measure height and distance from the axis in one unit, as the 45° sides already assume (G10). An expression **opposes** a place when the two directions from A are more than a right angle apart. The **dual interior** of a state is the part of the cone that no expression of the state opposes. The rest is the **interior residual**. Its share ι of the cone's volume runs from 0 to 1.

Five things then hold.

1. **Zero exactly at the surface.** The interior residual is zero exactly when every expression has departure zero. *(proved)*
2. **Only the outermost expression of each content matters.** Content fixes its ray (A10). Along a fixed ray, an expression further out opposes everything a nearer one opposes, and more. So the interior residual depends only on which contents are expressed and how far out each one's outermost expression lies. *(proved: `exprInterior_rayDom`, `exprInterior_outermost`)*
3. **Two routes in each direction, with no drawing rule.** Between two records, the interior residual can **fall** only if some content ceased or moved in. It can **rise** only if some content appeared or moved out. *(proved: `interior_two_routes`, `interior_growth_routes`)*
4. **The outside gap obeys the same law under the hull and shadow rules** (C06, proved). Two consequences:
   - The two residuals can move strictly in **opposite** directions only in a **mixed** window, one with at least one growth event and at least one shrink event. *(proved: `residuals_oppose_needs_mixed`)*
   - Under these two rules, gap = 0 ⇔ interior residual = 0 ⇔ every departure is 0. So **H1 ("the gap is never zero") is equivalent to "the interior residual is never zero"**. *(proved: `zero_sets_agree_hull`, `zero_sets_agree_shadow`, `H1_iff_interior_hull`, `H1_iff_interior_shadow`)*
5. **The two residuals weight heights in opposite ways.** One expression of small departure d at height h:
   - carves an interior share of about 0.600·(d/(1−h))^{3/2}, which is largest near A;
   - adds an outside gap that is largest near the base.

   This is the source of the hypothesis (section 1.9). *(derived; Monte Carlo)*

### 1.2 Formal statement (a plain gloss on every line)

Every line below is PROPOSED. "Proved" means Lean checked it from the approved rules plus the ADDED items of 1.5; it does not make the line theory.

Coordinates: a place is p = (x_p, h_p), with x_p its horizontal position and h_p its height. Measured from A it is p̂ = (x_p, 1 − h_p), meaning horizontal position and depth below A.

| # | Formal line | Plain gloss | Basis / status |
|---|---|---|---|
| W1 | ⟨⟨q,p⟩⟩ := ⟨x_q, x_p⟩ + (1 − h_q)(1 − h_p) | The dot product of the two places measured from A. Its sign says whether the angle at A is under, at, or over a right angle. | **ADDED** pairing (Lean `pair (fromA q) (fromA p)`) |
| W2 | Opp(p,q) :⟺ ⟨⟨q,p⟩⟩ < 0 | p and q oppose: more than a right angle apart at A. | **ADDED** word and threshold (`opp_symm`, proved) |
| W3 | I(σ) := {q ∈ cone : ∀ e ∈ config σ, ⟨⟨q, place e⟩⟩ ≥ 0} | The dual interior: the cone minus everything some expression opposes. | **ADDED** choice of "the interior" (`exprInterior`) |
| W4 | IRV(σ) := vol(cone \ I(σ)); ι(σ) := IRV(σ)/(π/3) ∈ [0,1] | The interior residual and its share of the cone's volume. No cutoff is needed. | **ADDED** names (`IRV`, `iota_mem`, proved) |
| W5 | I(σ) = cone ∩ (Cdir(σ))*, where Cdir(σ) is the set of directions at A spanned by the cone and the expression places | Only the directions from A matter. Cdir is a closure (keeps what it is given, grows with it, and changes nothing when applied twice) and respects dominance along rays. | **proved** (`Cdir` is a `ClosureOperator`; `exprInterior_Cdir`, `cdir_domResp`; with `exprInterior_eq_dualIn`, `dualIn_convexHull`, `exprInterior_ray`) |
| W6 | IRV(σ) = 0 ⇔ ∀ e ∈ config σ, departure(e) = 0 | The interior residual is zero exactly when every expression sits on the surface. | **proved** (`irv_eq_zero_iff`, `irv_pos_iff`, `interior_residual_zero_iff`, on the approved `Placement`; first proved in F1) |
| W7 | one expression: ι = f(a), a = (1−h)/(1−h+d), f(a) = (arccos a − a√(1−a²))/π | One expression's carved share depends only on its departure relative to the cone's radius at its height. It is 0 on the surface and at most ½. | f derived and Monte Carlo-checked (attack re-derived it by hand); the ½ bound and height-independence **proved** (`carved_single_le_half`, `exprInterior_towardA_iff`) |
| W8 | RayDom(p, p′) ⇒ I({p′}) ⊆ I({p}) | Further out on the same horizontal ray opposes everything the nearer place opposes, and more. | **proved** (`exprInterior_rayDom`, `exprInterior_dominated`); also 20,000 random checks, 0 violations |
| W9 | finite σ, A10: I(σ) = ⋂_{c expressed in σ} I({outermost expression of c}) | Under A10 the interior depends only on each content's outermost departure. | **proved** for finite states (`exprInterior_outermost`, `exprInterior_outermost_iInter`; with `exists_outermost`, `outermost_place_unique`, `exprInterior_eq_of_outerLE`) |
| W10 | IRV(σ_t) < IRV(σ_t′) ⇒ (∃ c ceased) ∨ (∃ c persisting that moved in);  IRV(σ_t) > IRV(σ_t′) ⇒ (∃ c appeared) ∨ (∃ c persisting that moved out) | The interior's two routes. No drawing rule is used. | **proved** (`interior_two_routes`, `interior_growth_routes`). Proof: with no cessation and no inward move, each start place is ray-dominated by an end place, so W8 gives I(σ_t) ⊆ I(σ_t′). |
| W11 | places(σ_t) ⊆ Cdir(σ_t′) ⇒ IRV(σ_t) ≤ IRV(σ_t′) (and the mirror) | An ordinal certificate for the interior that needs no volumes: no new direction at A, no new carving. | **proved** as an instance of C06's closure argument (`interior_certificate`, `irv_certificate`) |
| W12 | D dominance-respecting, finite volume: gap(σ_t) < gap(σ_t′) ⇒ ceased ∨ moved in; gap rises ⇒ appeared ∨ moved out | The outside gap's two routes (C06). The hull and shadow rules qualify; the reach rule does not. | **proved** (`two_routes`, `two_routes_window`, `growth_routes`, `hull_domResp`, `shadow_domResp`, `reach_not_domResp`; first proved in F2) |
| W13 | under such D: (Δgap > 0 ∧ ΔIRV < 0) ∨ (Δgap < 0 ∧ ΔIRV > 0) ⇒ the window has a growth event and a shrink event | The two residuals move in strictly opposite directions only in mixed windows. | **proved** (`residuals_oppose_needs_mixed`) |
| W14 | D ∈ {hull, shadow}, finitely many expressions: gap(σ) = 0 ⇔ IRV(σ) = 0 ⇔ every departure is 0 | Under the two E3 candidates, the inside and outside residuals vanish together. | **proved** (`zero_sets_agree_hull`, `zero_sets_agree_shadow`; volume forms with no finiteness: `zero_sets_agree_hull_vol`, `zero_sets_agree_shadow_vol`) |
| W15 | D ∈ {hull, shadow}: vol(S Δ Ī(S)) = gap + IRV, with Ī(S) = I(σ) | Total gap = outside residual + interior residual = how far the state space is from its own dual. | **proved** (`totalGap_hull`, `totalGap_shadow`; for finitely many places with no extra hypothesis: `totalGap_hull_finite`, `totalGap_shadow_finite`); additivity of disjoint pieces |
| W16 | D ∈ {hull, shadow}: H1 ⇔ ∀ s, IRV(σ_s) > 0 ⇔ ∀ s ∃ e with departure > 0 | H1's inside form, equivalent under these two rules. H1 stays a hypothesis (T17). | **proved** for finitely many expressions at each moment (`H1_iff_interior_hull`, `H1_iff_interior_shadow`) |
| W17 | any admissible drawing S: H1 ⇒ Ī(S_s) ≠ cone; but H1 does **not** imply the expressions-only reading (cylinder drawing: gap 2π/3, IRV(σ) = 0) | Outside the hull and shadow class, the equivalence fails. | **proved** (`F1.H1_interior_of_H1`, `irv_zero_iff`; counterexample `F1Attack.H1_not_imp_exprReading`, `cyl_iota_one`) |

**Exclusions** (attack-driven; see 1.10): the opposition point Ω, "the meaning of 45° is closed", the internal-motion consequence of C06, and any use of IRV inside L3 are not part of the winner.

### 1.3 What it adds

- **An answer to your interior question with no new primitive.** The inside is not given its own contents or its own drawing. Its accounted part is fixed by the expressions through the cone's self-duality. Its residual is a share of the cone's total volume, as your 2026-10-11 words asked.
- **A law of change for the interior that needs no drawing rule.** The interior residual responds only to content events, and its direction is fixed by which events occurred (W10). No other object in the theory has this property without choosing a drawing rule.
- **A link between the inside and the outside.** Under the hull and shadow rules, the two residuals obey one sign law, vanish together, and add up to the distance from self-duality. They disagree only in mixed windows, and then by height (W13, W15, item 5 of 1.1).
- **An exact inside form of H1** under those two rules (W16), and a proof that it is weaker under other admissible drawings (W17).
- **A measurement-free certificate** (W11): if no expression adds a new direction at A, the interior residual did not grow.

### 1.4 Open items closed or served

- **The interior and its residual: closed as a PROPOSED candidate.** The candidate supplies the construction (W3), the measure (W4), the zero set (W6), the one-expression law (W7) and the law of change (W10). Not ruled.
- **Drawing rule (§12): served, not closed.**
  - The interior half needs no drawing rule, beyond the ADDED choice W3.
  - The exterior half holds for the whole dominance-respecting class.
  - The reach rule is shown to sit outside that class (C06's fork).
  - No rule is selected.
- **H1: served.** Under the hull and shadow rules it has an exact inside form, and the encoding is unchanged.
- **Measurement: served weakly.**
  - ι is computed from places alone, with no cutoff.
  - **Caveat (attack H4): ι has no continuity bound near A.** A tiny move near A can change ι by up to ½, and one expression at A's own level carves exactly ½ however close it is to the axis. ι must not be used where small errors in places near A are expected, unless the application declares a resolution.
- **Governing dynamics: served as a constraint.** Any law (S27) must route every rise of the interior residual through appearance or outward moves, and every fall through cessation or inward moves. Under the hull or shadow rule, the same holds for the gap. No law is selected.
- **Stigmergy: served as a pointer.** A history that only adds expressions or moves them outward never lowers the interior residual (any drawing), nor the gap under the hull or shadow rule.
- **Meaning of the 45° angles: NOT closed.** Under the ADDED pairing, 45° is the only slope at which the reference equals its own dual interior (`restingInterior_iff`, `mirror_iff`). But self-duality depends on the chosen pairing, so this moves the question into the ADDED pairing rather than answering it. S49's open remark stays open.

### 1.5 ADDED assumptions (complete)

1. **ADDED pairing:** the Euclidean dot product with A as the origin, measuring height and horizontal distance in one unit. The common unit is an inference from G10's 45° sides, not a ruling. The pairing also gives the poles a cosine relation: at A's own level, input opposes output and local opposes global. That is new content about the direction axes (S49 says only "a placement, not a claim of independence").
2. **ADDED threshold:** "more than a right angle" as the meaning of *opposes*. A different pairing would move the threshold.
3. **ADDED choice of the interior:** I(σ), built from expressions only, is "the" accounted interior. This equals the dual of the drawn state space for any drawing between the bare points and their hull. Other admissible drawings give a smaller dual, down to the axis alone (cylinder: ι = 1).
4. **ADDED names:** IRV, ι, TG, Cdir, and the bookkeeping names appeared / ceased / persists / moved in / moved out. "Moved in" uses C06's reading: some start expression of the content lies further out than every end expression of it, which for finite states means its outermost departure fell.
5. **ADDED, flagged: A10 across moments.** A content's ray is the same at both records. The approved encoding supplies this (`Placement.ray` has no moment argument); no ruling's wording says it.
6. **ADDED: content identity across records.** Each application declares which content each expression expresses at each record.
7. **ADDED (exterior half and W13–W16 only):**
   - a dominance-respecting drawing rule (hull or shadow);
   - the same rule at both records of a window;
   - drawn sets admissible: inside the slab, measurable, finite volume (A5–A8).
8. **ADDED (W9 and W14 only):** finitely many expressions per state.
9. **Not proposed:** IRV or TG inside L3 or V. L3 stays S45's; ι is a companion quantity only and never a reading.

### 1.6 Rulings touched, and what would have to change

| Ruling | Effect | What would have to change if adopted |
|---|---|---|
| §2/C05: "No additional modeled interior is required merely because the reference cone has an interior." | Reopened by your 2026-10-11 direction (a direction, not yet a ruling; how to add the interior is not ruled). The candidate adds no interior primitive. | The sentence would need replacing. Drafting suggestion only: "The interior is not modelled independently; its accounted part is fixed by the expressions through the self-duality of the reference cone." |
| M21 history ("no need to model the interior") | Kept as history. | Nothing. |
| A10 / S51 / G24 | Used across moments. | Your confirmation that "content fixes the ray" means the same ray at every moment. The encoding already reads it so. |
| §12, G08/S50 (drawing rule open) | Untouched; no rule selected. | Nothing. The exterior half is stated for a class. |
| G25/S50, T17 (H1) | Encoding unchanged. Gains an equivalent inside form under hull/shadow. | Nothing. H1 stays a hypothesis. |
| G10/S49 (45°, common unit) | Used. The meaning of the angles stays open. | Nothing. |
| A12/T12/S51 (compatibility) | ι and f rank departures relative to the cone's radius at each height, so they can reverse the departure order across heights. **ι must never be called compatibility.** | Nothing. |
| S41 | A is only the origin of the pairing. Nothing computes, selects or sets A. No expression at the apex (A13). | Nothing. |
| S45, §4, State Law, T9, A5–A8, A13 | Untouched. | Nothing. |
| S25/S26, S28 item 5 | The word "observation" is kept out of every theory statement (it names records); it appears only inside one quotation of your 2026-10-11 words (section 2). Only geometric terms are used. No "feedback". | Nothing. |

### 1.7 Lean status

**File:** `~/exports/obelisk-research-20261011/lean-test/Obelisk/Deep/Breakthrough.lean` (namespace `Obelisk.Deep.Breakthrough`, `import Obelisk.Research`).

**Check:** `deep-pass/tools/leancheck.sh Obelisk/Deep/Breakthrough.lean` gives EXIT_STATUS=0, 0 errors and 0 `sorry` (re-run by the final compliance check, 2026-10-11; only linter and deprecation warnings). All 69 `#print axioms` lines report only `propext`, `Classical.choice`, `Quot.sound`. The file has 2,012 lines, 175 theorems and lemmas, and 52 definitions.

**What "proved" means here.** The checker accepted the proof. It does not make anything theory. Every result keeps the ADDED conditions in 1.5.

**How the file was built.** F1, F2, F3, C10Attack and F1Attack have no built `.olean`, and `lake build` is not allowed. So the definitions and proofs the winner needs were copied verbatim and re-checked here. The earlier files are unchanged.

| Line | Theorems in `Breakthrough.lean` | Status |
|---|---|---|
| W1, W2 | `fromA`, `Opp` (definitions); `opp_symm` | proved |
| W3 | `exprInterior` (definition); `exprInterior_eq_dualIn`, `exprInterior_eq_iInter`, `exprInterior_union_cone`, `exprInterior_eq_cone_of_subset` | proved |
| W4 | `irv`, `iotaE` (definitions); `iotaE_mem`, `irv_le_of_subset`, `irv_eq_IRV` | proved |
| W5 | `Cdir` (a `ClosureOperator`), `Cdir_union_cone`, `exprInterior_Cdir`, `cdir_domResp`; `dualIn_convexHull`, `dualIn_of_between`, `exprInterior_ray` | proved |
| W6 | `irvVol_zero_iff`, `interior_residual_zero_iff`, `irv_eq_zero_iff`, `irv_pos_iff` | proved |
| W7 | `exprInterior_towardA_iff`, `exprInterior_ray`, `carved_eq_iUnion`, `irv_single_le`, `irv_le_sum`, `carved_single_le_half` | proved |
| W7, the formula f | none | **not attempted** |
| W8 | `exprInterior_rayDom`, `exprInterior_dominated` (core inequality `pair_rayDom`) | proved |
| W9 | `exprInterior_outermost`, `exprInterior_outermost_iInter`, `exists_outermost`, `outermost_place_unique`, `exprInterior_eq_of_outerLE` | proved (finite states) |
| W10 | `interior_two_routes`, `interior_growth_routes` (through `outerLE_of_no_shrink`, `dominated_of_outerLE`, `irv_le_of_outerLE`) | proved, no drawing rule |
| W11 | `interior_certificate`, `irv_certificate` | proved |
| W12 | `two_routes`, `growth_routes`, `two_routes_window`, `erased_place_route`, `hull_domResp`, `shadow_domResp`, `reach_not_domResp` | proved (re-checked F2 copies) |
| W13 | `residuals_oppose_needs_mixed`; HY-W part (a): `growth_only_no_fall`, `shrink_only_no_rise` | proved, for any dominance-respecting rule with finite drawn volumes |
| W14 | `zero_sets_agree_hull`, `zero_sets_agree_shadow` (finite states); `zero_sets_agree_hull_vol`, `zero_sets_agree_shadow_vol` (any set of places); from `hull_P3`, `shadow_P3` (restated on `drawn`), `gap_eq_zero_iff_hull`, `gap_eq_zero_iff_shadow`, `gap_pos_iff_hull`, `gap_pos_iff_shadow` | proved |
| W15 | `totalGap_eq`, `totalGap_hull`, `totalGap_shadow`, `totalGap_hull_finite`, `totalGap_shadow_finite`; `hull_isCompact`, `shadow_isCompact`, `hullSpace`, `shadowSpace` (the hull and shadow drawings of finitely many places are admissible state spaces) | proved |
| W16 | `H1_iff_interior_hull`, `H1_iff_interior_shadow` | proved (finitely many expressions at each moment) |
| W17 | `H1_interior_of_H1`, `H1_not_imp_exprReading`, `cyl_iota_one` | proved |
| 45° remark (1.4) | `restingInterior_iff`, `mirror_iff` | proved, conditional on the ADDED pairing; the question stays open |

**Satisfiability models** (section 18 of the file). Every placement is the approved `Placement`, so A10 and A13 hold by construction.

| Model | What it shows |
|---|---|
| `model_strict_shrink` | One content with one expression at height 0, distance 2 from the axis (departure 1) ceases. The window has a shrink event and no growth event. The interior residual strictly falls with no drawing rule. The gap strictly falls under the hull rule and under the shadow rule. This is C06's missing non-vacuity model. |
| `model_strict_growth` | The same expression appears: a growth event, no shrink event, and both residuals strictly rise. |
| `model_totalGap_hull` | For that state under the hull rule, total gap = gap + interior residual, and both parts are positive. |
| `model_surface` | One expression exactly on the surface: the interior residual is 0, and the gap is 0 under the hull and shadow rules. |
| `model_H1_hull` | A constant history at the departing place satisfies both H1 readings under the hull rule. |

**Not proved (no `sorry` was written for these):**

1. **The circle-segment law f (W7): not attempted.** Only its ½ bound and its height-independence are proved. The formula rests on the hand derivation and the Monte Carlo check.
2. **A Lean model of a mixed window in which the two residuals move strictly in opposite directions: not attempted.** W13 is proved as an implication. Lean has not yet shown that its hypothesis can hold. HY-W part (b) needs such windows. For now their existence rests only on the Monte Carlo figures in 1.9. A hand check shows why it is not quick. With single expressions in one direction, if one hull contains the other, the carved regions are nested the same way. So such a model needs actual volume comparisons.

**Names that changed from the earlier files:**
- F2's closure `shadow` is `shadowCl`.
- F3's single-place `shadow` is `shadowOf`.
- `hull_P3` and `shadow_P3` are restated on `drawn`, for any set of places.
- `interior_residual_zero_iff` is restated on F2's `toPoint` places; F1 used `Represents`.
- F1's `model_surface` is `q1_surface` here. `model_surface` here is a different model.

### 1.8 Nearest prior work, and where it differs

Prior work is never theory (§7, S31). Verification status is taken from the wave files named in the last column of each row.

| Source | Kind | Verified? | Where the winner differs |
|---|---|---|---|
| Dual cones, the bipolar theorem, Farkas (Rockafellar 1970, §14); the Lorentz (second-order) cone is self-dual | theorem | Lorentz self-duality **verified** (arXiv 1210.2324; W3/C01). Rockafellar, bipolar, Farkas **not verified** in this pass (standard reference, not re-searched; W3/C01) | Known. New: using the dual of the expressions as the accounted interior of a fixed self-dual reference, and reading its complement as a residual share. |
| Moreau (1962) decomposition; second-order-cone spectral split | theorem | Moreau **verified via secondary sources** (original not retrieved); spectral split **verified** that it is stated (exact formula from standard knowledge) (W3/C01, W4/C01-attack) | Known; used only for the side result on interior coordinates, which is not part of the winner. |
| Conic intrinsic volumes and solid angles (Amelunxen & Lotz 2017; McCoy & Tropp) | theory | **verified** (papers exist; W4/C01-attack) | ι is a solid-angle share, because the carved region is a cone through A. The share of K outside (K + C)* as a residual was not found. |
| Closure operators and convex geometries (Edelman & Jamison 1985); removing a non-extreme point leaves the hull unchanged | theory | Edelman & Jamison **verified secondhand** (through later papers); the hull fact **verified** by search (W3/C06, W4/C06-attack) | The exterior erasure law is this, in full. New: the A10 sign law tying the residuals' direction of change to content events, and its interior twin with no drawing rule. |
| Causal past in Minkowski space (Zeeman 1964; Kronheimer–Penrose 1967) | theory | Zeeman **verified** (PRIOR-WORK PW4). Kronheimer–Penrose **partly verified** (abstract seen; the closure-operator wording not verified; W4/C06-attack) | The reach rule is this causal past. The winner's only use of it is the fork: the reach rule is outside the dominance-respecting class. |
| Indices of non-self-duality for cones (Iusem & Seeger; Seeger & Torki 2019) | genre | **verified** by search (W4/C01-attack) | Close in spirit to TG = vol(S Δ Ī(S)). No symmetric-difference index with the dual was found. Not finding it does not prove it is new. |

### 1.9 Hypothesis and falsifier

**HY-W (HYPOTHESIS, PROPOSED): the two residuals split by height.**

*Setting.* A system with a declared mapping. Each component is one content, with a fixed height and direction (A10) and tracked identity across records. Each record gives every expressed component's departure. The drawing rule is declared as hull or shadow and fixed for the test, as a labelled candidate.

*Part (a), a theorem, used as a consistency check of the mapping.* In any window with only growth events, neither residual falls. In any window with only shrink events, neither rises.

*Part (b), the empirical claim.* The interior residual adds information the gap does not have. Consider mixed windows whose growth events and shrink events sit at different heights. There, the interior share ι follows the events nearer A, and the gap follows the events nearer the base.

The geometry behind (b): one expression of departure 0.1 has these shares.

| height h | interior share (from f; derived by hand, not Lean-checked) | outside gap share (Monte Carlo, about ±15%) |
|---|---|---|
| 0.1 | 0.019 | 0.009 |
| 0.5 | 0.040 | 0.004 |
| 0.8 | 0.110 | 0.0015 |

*Falsifier.* Any one of these counts against HY-W.

1. **Mapping check.** A window with only growth events in which the computed interior residual falls, or the gap falls, refutes the declared mapping. Either the content identities are wrong, a content's ray moved (A10 fails for this mapping), or the records are inaccurate. Parts (a) and W10/W12 are theorems, so nothing else can explain it.
2. **No added information.** In at least 1,000 mixed windows with nonzero change, sign(Δι) = sign(Δgap) in more than 95% of them. The interior then adds nothing to the gap's direction for this system.
3. **No height signature.** Among mixed windows where the residuals disagree, windows whose growth and shrink events are separated in height are no more frequent than among windows where they agree.

*Kind of system.* Multi-component systems relaxing toward a reference profile, with fixed sensor positions as contents. Examples:
- a stratified fluid column with probes at fixed heights and bearings, each reading deviation from the reference profile;
- tracked facets of a growing crystal measured against a fixed reference form;
- tracked particle or oscillator ensembles relaxing toward a reference configuration.

Each test checks a declared mapping, not Obelisk itself (§8). Polarimetry may serve as a check of the pairing only. That use needs the convention stated: the Euclidean analyzer pairing differs from the Minkowski pairing also used on Stokes space. (Source status: the Stokes cone and its Minkowski product are **verified**; the Euclidean analyzer formula ½⟨q,p⟩ is **not verified**; W4/C01-attack.) It also needs a chosen intensity scale.

### 1.10 Attack findings and how they were answered

| Attack finding | Answer in the winner |
|---|---|
| C01-F1: "H1 implies the drawing-free interior reading under every drawing" is false (cylinder counterexample) | Split into W16 (equivalence under hull and shadow only) and W17 (any drawing: H1 ⇒ the drawn interior is not the whole cone; the counterexample is cited). |
| C01-F2: "no drawing rule needed" holds only by definition | Labelled ADDED item 3. Other drawings can shrink the drawn dual to the axis (ι = 1). |
| C01-F3: the opposition point can fall below the base; its scale grows with the number of expressions | Ω is removed from the winner. Interior coordinates are dropped too: they are a known split (Moreau / second-order cone). |
| C01: the 45° meaning is circular in the ADDED pairing | Withdrawn as a closure. It is stated as conditional, and S49's remark stays open (1.4). |
| C01 hidden laws: cosine opposition between poles, right-angle threshold, I(P) choice, ι instability | ADDED items 1–3. Instability caveat in 1.4 (measurement). |
| C01: the hypothesis is ill-posed without a fixed drawing | HY-W fixes one declared hull or shadow rule per test. |
| C01 language: "seen from A", "sees", "registers", "detects", "blind" | Replaced by "with A as the corner/origin", "opposes", "is zero / positive". |
| C01 triviality: the zero and positive theorems restate "some expression departs"; TG is additivity | Conceded and stated in the verdict. The new content is the law of change (W10, W13) and the join (W14–W16). |
| C06: the erasure law and certificate are closure monotonicity; the hull case is the extreme-point fact | Conceded (1.8). The winner keeps only the A10 sign law and the fork. |
| C06 unlabelled: same rule at both records; content identity; independent envelope | ADDED items 6 and 7. HY-W needs no independent envelope: both residuals are computed from declared places, and its empirical content is where real systems put their changes. |
| C06: the internal-motion consequence is a conflict risk with S34 | Removed from the winner. It stays a flag in C06 only. |
| C06: "same two records" should be "same two states" | Adopted (the fork is about states). |
| C06: no Lean model of a strict shrink under hull or shadow | Done: `model_strict_shrink` (1.7). |
| C06: admissibility of drawn sets; moments only indexed by ℕ | ADDED item 7 requires admissible drawn sets. The winner's window statements need only two records, so any ordered moments serve (S46). |

---

## 2. Runner-up 1: C02 (repaired) — "the interior the expressions generate by reach"

**Plain.** C02 is the rival way to account for the interior. Each expression covers the part of the cone lying inside a downward 45° copy of the cone hung under it.

Under this rule:
- a finite state always leaves some interior uncovered;
- the uncovered part is zero only if expressions crowd arbitrarily close to A (`F7.inner_null_iff`, proved);
- it is at least a top cap of depth m, where m measures how close the nearest expression comes to A (`inner_ge_cap`, proved).

It also proves the earlier span `sorry` in a stronger form: no finite set of places spans the round cone (`span_twoSided_pos`).

**After repair.**
- The 45° "meaning" is withdrawn: the reach facts hold at every slope.
- The span's support from G18/G29 is withdrawn: the Cartesian embedding is ADDED.
- The downward direction of covering, and the use of one rule for both boundaries, are labelled ADDED.
- "Measurement" is removed from the items served.
- The hypothesis needs a directly measured interior. Your 2026-10-11 explanation ("actual reality cannot be observed directly") would rule that out; that explanation is not yet a ruling.
- The exact law `inner_null_iff` is essentially inner continuity of the causal past (Hawking–Sachs; verified via secondary sources, original not retrieved; W4/C02-attack).
- Score 4.5.

**Why it matters for the decision.** C01 and C02 disagree on one plain case: every expression on the surface. C01 says the interior is fully accounted for. C02 says some always remains (ι ≥ (1 − h_top)³). Section 6 asks you that question.

Lean: `lean-test/Obelisk/Deep/F7.lean` (21 key theorems, 0 `sorry`).

## 3. Runner-up 2: C10 (repaired) — "the reference gap, and how to read H1"

**Plain.** If every agent's region settles toward its reference region, the gap settles on the reference gap (`F3.gap_sub_Gref_tendsto`, proved). Under the shadow and hull rules, the reference gap is zero exactly when every reference expression sits on the surface (`shadow_P3_departure`, `hull_P3`). This P3 lemma is what the winner uses in W14.

**After repair.**
- "Excludes the hull rule" is dropped: the union form is not encoded, and the results hold for any rule once the whole state space settles.
- "Lyapunov-type" becomes "zero exactly at the reference".
- An unbounded run (no last moment) and finitely many agents are labelled ADDED.
- The main survivor is a decision question about H1's encoding (kept for later; not asked now), with three readings:
  - (a) never zero (current);
  - (b) never zero, and dips below every bound again and again (`C10Attack.oscRun` shows this allows a gap that keeps returning to π);
  - (c) never zero, and tends to zero.
- (b) and (c) can never be confirmed by finite records, which have a last moment (`not_H1Full_of_top`).
- Side finding kept: A11 admits a normalization that jumps at 0 (`jumpNorm`), so "small change, small reading" needs continuity at 0.
- Score 4.

Lean: `F3.lean` (25 key theorems), `C10Attack.lean`; 0 `sorry`.

## 4. The other finalists after repair (one line each)

- **C06** (5): merged into the winner (sign law, fork). Its internal-motion consequence stays a flag for S34.
- **C07** (4): a correct conditional note. Its ratchet needs total screening with erasure (`W4C07Attack.own_screened_breaks_ratchet`), and its hypothesis is automatic in no-decay systems (`accum_gap_mono`). Not a new law.
- **C14** (4): what A10 implies for circulation: the content rays must positively span the plane, so at least three contents are needed. Its symmetry half has content only if your Q1 admits repeating cycles. Its headline hypothesis is already in the literature (Wioland 2013; Beppu 2020; both verified from abstracts, W4/C14-attack).
- **C13** (3): a declared directional instrument. "Circulation is forced" and "needs two records" do not survive (single-record pseudoscalar Im(z₁² z̄₂)). Its hypothesis's "equivalently" is false.
- **C11** (3): a clarifying note. Composition of readings forces a straight-line normalization on a bounded range. It turns into a real encoding question for later (not asked now): should A11 hold on all changes or on the changes that can occur (T10's wording)?

## 5. Composition tests performed

| Pair | Result |
|---|---|
| **C01 + C06** | **Composes.** The interior is the dual reading of a dominance-respecting closure (directions at A) that needs no choice. So C06's sign law transfers to the interior with no drawing rule (W8–W11). Under the hull and shadow rules the two halves join (W13–W16). This is the winner. |
| C01 + C10 | C10's P3 lemma is absorbed into W14. C10's H1-encoding question stays separate (runner-up). |
| C01 + C02 | **Does not compose.** They are rival definitions that disagree on surface-only states. They share one point per expression (C02's reach ceiling is C01's reference part p⁺), but they aggregate differently. Section 6 decides between them. |
| C06 + C07 | C07's ratchet is C06's certificate iterated under total screening. Nothing stronger results. |
| C13 + C14 | C14's necessary conditions use C13's instrument. Both remain known mathematics, and the hypotheses are already reported. Nothing stronger results. |
| C10 + C11 | No shared object beyond the State Law. No composite. |

---

## 6. One question for Will

**When every expression sits exactly on the cone's surface (zero departure, full compatibility), is the inside of the cone fully accounted for, so that there is no interior residual?**

- **Yes** picks the winner's family (C01). The interior residual is zero exactly when every expression is on the surface. Under the hull and shadow rules, the inside and outside residuals are then zero together, and H1 has an exact inside form.
- **No** picks the rival family (C02). Some of the inside always remains unaccounted for when there are finitely many expressions, wherever they sit.

**Recommendation: yes.** Three reasons.
1. Your S51 words make the surface "the most pure and true-to-A mapping of an expression", and A12 gives zero departure full compatibility. An expression that is fully compatible should leave nothing unaccounted.
2. Under "no", the interior residual is positive for every finite state just because there are finitely many expressions (A13 keeps them off the apex). The inside half of H1 would then be a fact about counting, not a hypothesis about the system.
3. "Yes" keeps the inside and the outside on one law of change (W10, W12) under the drawing rules proposed so far.

Answering yes does **not** make the construction theory. It chooses which family the next ruling question would be about.

*(One flag remains for a later ruling and is not asked here: the winner reads A10 as "a content keeps the same ray at every moment". The approved encoding already reads it that way.)*
