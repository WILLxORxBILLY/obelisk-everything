# Lean 4 project: report (draft 1)

**Location:** `lean/`. Lean 4 v4.34.0 with Mathlib v4.34.0, installed under `~/.elan` on Will's approval (G26, 2026-10-11).

**Build:**

```bash
cd ~/exports/obelisk-formalization-20261011/lean && PATH="$HOME/.elan/bin:$PATH" lake build
```

**Status (2026-10-11):**
- **Build completed successfully.** No errors, no warnings.
- **No `sorry`.**
- **No `axiom` declarations.** Every checked theorem depends only on Lean's three standard axioms (`propext`, `Classical.choice`, `Quot.sound`). Two depend on none at all. See `check/Axioms.lean`.
- **The encoding is APPROVED by Will** in five items (REVIEW.md, 2026-10-11), not ratified.

## 1. Files

| File | Contents |
|---|---|
| `Obelisk/Core.lean` | A and its space; invocations; content, agents, expressions, configurations; dynamics; the section 5 types; H1 |
| `Obelisk/StateLaw.lean` | Normalization; windows; the State Law as a definition; T1–T7, T11 |
| `Obelisk/Geometry.lean` | Places; departure; poles; content rays; compatibility; cone, cylinder, apex; the volumes |
| `Obelisk/Residual.lean` | State space; residual space and volume; Will's cylinder candidate |
| `Obelisk/Model.lean` | A worked model with every verdict, an incompatible window, and the 45° facts |
| `Obelisk/Coverage.lean` | T16: cut windows cover every moment that has an earlier moment |
| `Obelisk/Interior.lean` | **G32, G33 (2026-10-12):** the interior accounted from outside. 2,030 lines, 179 theorems and lemmas, 56 definitions. Ported verbatim from the research file `Deep/Breakthrough.lean`, with the support lemmas it needs copied from research E7d (support only; E4 and E7 stay unruled). |

## 2. Theorems proved

| ID | Lean name | Plain |
|---|---|---|
| T1 | `WindowData.exactly_one` | Every well-formed window satisfies exactly one of S42's four clauses. |
| — | `outcome_absent_iff`, `outcome_inoperative_iff`, `outcome_unsigned_iff`, `outcome_reading_iff` | The State Law's output matches S42's wording clause by clause. |
| T2 | `number_isSome_iff` | Only a reading has a number. |
| T3, T4 | `reading_props_wf` | V = L2·L3 ∈ [−1,1]; L2 > 0; V = 0 ⇔ L3 = 0; V has L3's sign. |
| T5 | `L3_eq_zero_iff` | L3 = 0 exactly at zero net change. |
| T6 | `L3_pos_iff` | L3 > 0 exactly when the gap shrank. |
| T7 | `wellFormed_iff_agree` | With A fixed and L2 known: consistent ⇔ (L1 = 1 ⇔ L2 > 0). |
| — | `off_iff_all_off` | With windows cut at L1 changes, "L1 = 0 somewhere" = "L1 = 0 throughout". |
| T11 | `L3_of_accurate` | Accurate records give the normalized true change. |
| A1 | `Spaces.space_injective` | If A changes, the space changes. Proved, not assumed. |
| S24 | `Configurations.stateless_of_unexpressed` | Unexpressed content has no state. |
| G24 | `Placement.same_content_place_eq_iff` | Expressions of the same content differ only in departure. |
| T12 | `CompatFn.more_compatible` | Less departure means more compatibility. |
| G24 | `applicable_of_height` | Every ray in A's space is placeable, so compatibility inside it is a matter of degree. |
| T13 | `input_at_every_height` | The input direction occurs at every height (S40). |
| item 3 | `Place.not_apex` | No expression sits at A, the apex. |
| T10 | `volume_cone`, `volume_cylinder`, `volume_room` | The cone is π/3, the cylinder π, and the room for gap 2π/3. |
| T9 | `StateSpace.residualVolume_eq` | Residual volume = vol(state space) − vol(cone) = vol(residual space) ≥ 0. |
| G11 | `residualVolume_le_room`, `cylinderNorm_props`, `change_within_room` | Will's cylinder candidate meets the normalization rules on every change inside the cylinder, and only there. |
| T14 | `model_reading`, `model_absent`, `model_inoperative`, `model_unsigned`, `model_incompatible` | The theory has a model, with every verdict and a flagged incompatible window. |
| T15 | `apex_right_angle`, `slant_sqrt_two` | The apex angle is 90°; the slant is √2. |
| T16 | `window_cover` | Every moment with an earlier moment ends a window on which L1 is constant, given finitely many differing moments in between (G28's stated condition). |

## 3. Encoding choices (ADDED; they add no theory)

1. "Missing" is `Option.none`, never 0. This encodes §3 and S28.
2. The rules are carried as **fields of structures**, e.g. `WindowData.cut`, `StateSpace.cone_subset`, `Placement.on_ray`, rather than as global axioms. Any use of the theory must supply them.
3. The ambient space is `EuclideanSpace ℝ (Fin 2) × ℝ`: the horizontal plane times height.
4. Places are in cylindrical coordinates: height, direction (an angle) and distance from the axis.
5. Expressions sit on or beyond the reference surface, never at the apex (`Place.Outside`). Will approved this in review item 3.
6. `H1` is encoded as "the gap is never zero". This reads "asymptotic limit" as never reached; the approach itself is not a constraint.
7. `Applicable` is read as "placeable at some point on the ray in A's space".
8. Lean's standard classical logic.

## 4. Not yet in Lean

| Item | Why | Next step |
|---|---|---|
| "The apex is A" as a proposition | The geometry has no value of the axiom type in it. The identification is documented, with the ontology edge `denotes`. | Optional: a map from each space's apex to its A. |
| Stigmergy; internal motion | They cannot be stated until work and motion have a form (S34, S41). | Wait for Will. |
| Section 5 laws | None are given (S30). | — |

## 5. Older Lean files

Nothing was imported, and the older files were not modified. The cone geometry was rebuilt rather than copied. It uses `volume_closedBall_fin_two` from Mathlib, where the older proofs used homothety. The audit is in INVENTORY.md §4.

## 6. A note on the first moment

In any history with a first moment, that moment lies in no window, because W = (t′, t] excludes its start. This is consistent with "a reading requires time" (S28 item 2).

## 7. The interior module (G32, G33; 2026-10-12)

- **Build:** `lake build` completes. There are no `sorry` and no `axiom` declarations.
- **Axioms:** all 69 `#print axioms` checks in `check/InteriorAxioms.lean` report only `propext`, `Classical.choice` and `Quot.sound`.
- **Warnings:** the module carries 33 linter and deprecation warnings from the verbatim port. They are style notices, not errors. The earlier modules still build without warnings.
- **Status by part:**
  - The core (T18–T26) is ruled.
  - T27–T32 are conditional on a dominance-respecting drawing rule; hull, shadow and reach are candidates, not selected.
  - `restingInterior_iff` and `mirror_iff` show the 45° cone's self-duality under the ruled pairing. They do not settle the open remark.
- **Not in Lean:**
  - the circle-segment formula f;
  - a model of a mixed window in which the two residuals move strictly opposite (T28 is proved as an implication only).
