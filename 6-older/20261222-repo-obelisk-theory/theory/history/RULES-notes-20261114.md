# RULES.md: the dated notes and withdrawn rows, as they stood before 2026-11-14
> **History, not current.** The ruling-by-ruling notes at the top of RULES.md, the note under its "Deliberately not axioms" list, and the rows of sections A, B and D that were withdrawn, ended or reworded. Taken out of theory/formalization/RULES.md on 2026-11-14 by [TC-046](../changes/TC-046-history-out-of-the-active-pages.md) (tracker #224); the rulings that ended it are W-016 to W-029 (TC-020), W-085 to W-088 (TC-032, TC-033), W-089 (TC-034), W-090 (TC-035), W-091 (TC-036), W-092 (TC-037), W-093 (TC-038) and W-105 (TC-044, TC-045). The current statement is [theory/CURRENT-POSITION.md](../CURRENT-POSITION.md), the approved text; [theory/current.md](../current.md) says where everything else stands.

Agent-written frame (alpha-trion subagent of the head session `b7231f99`). Every passage below is copied word for word from `theory/formalization/RULES.md` at commit `5ad45be9`, inside a text block, so its links and formulas are kept as they stood and are not live here. Nothing here is theory.

## The two paragraphs at the top of the file (its lines 3 and 5)

```text
Axioms, definitions, the State Law as a type rule, and the theorems Lean is to prove. Each item cites its source. **R** means the content is fixed by a ruling: S1–S43, the approved text, or Will's answers in this session (GAPS.md, 2026-10-11). **ADDED** means no ruling supplies it. Will approved the encoding in five items (S52, 2026-10-11), not ratified; the earlier blanket PROPOSED wording does not reverse that approval ([STATUS.md](STATUS.md)). **Cell rulings applied, 2026-10-22 ([TC-020](../changes/TC-020-cells-are-the-fundamental-units.md); W-016 to W-029):** the unit is the cell; A10 is withdrawn; A6 is reopened; A13 is restated for cells (height < 1); D9 and D10 have no referent; §E rows T22–T24, T27 and T28 are marked for cells with the tilt-dominance replacement and the certificate; T13's domain is [0,1); E5 carries a locus note. Will's approved wording is kept in place with a dated note where it is superseded. No Lean theorem is falsified; the A10-based theorems are inapplicable to cells. Below, "expression" in a row that is not marked is the approved wording and reads "cell" for the unit. **2026-11-10 ([TC-032](../changes/TC-032-archive-tent-and-envelope-measure.md), [TC-033](../changes/TC-033-cylinder-is-invariant.md); W-085 to W-088):** Will: "you should encode the cylinder. the cylinder is to be considered an invariant from this point forward. this is the model." (W-088). Note by the Claude Code session `62d1a55c` (agent-written): §E3, the theorems that hold only under a drawing rule, is archived in place (note at its head); L3, V, the State Law and H1 are unchanged (W-087). No row of this file encodes the cylinder yet. The "Deliberately not axioms" item "any normalization formula, compatibility formula or drawing rule for the state space (§12)" (§A) is kept as written, because the register binds that line by its exact words (CL-108) and a note on it would make a rebuild refuse it; since TC-032 no drawing rule is a candidate, and its "(§12)" points at paragraphs of CURRENT-POSITION.md that are now in history. **2026-11-10 ([TC-036](../changes/TC-036-angle-test-from-a-out.md); W-091):** Will: "the angle test from A has no meaning. it does not belong in the theory." (W-091). Note by the Claude Code session `62d1a55c` (agent-written): §E's plain words, E1, E2, E5 and the E4 items that name the pairing, ι or the circle-segment formula state the angle test from A, or rest on it, and are archived in place (notes at the head of §E, in E4, and at the E5 and E6 headings); their counterpart in `CURRENT-POSITION.md` §2a moved to `history/CURRENT-POSITION-superseded.md`. The Lean names they cite stay as mathematics, not theory. No row of this file was reworded, because the register binds each row by its exact words. **2026-11-11 ([TC-034](../changes/TC-034-nothing-inside-the-cone-withdrawn.md), [TC-035](../changes/TC-035-a-cell-is-a-fixed-place.md), [TC-037](../changes/TC-037-no-cylinder.md), [TC-038](../changes/TC-038-a-cell-is-one-fixed-spot.md); W-089, W-090, W-092, W-093; tracker #132).** Note agent-written by a subagent of the Claude Code session `62d1a55c`: the 2026-10-22 header above ("W-016 to W-029") is kept as history; W-016 (nothing can be placed inside the cone) is withdrawn by W-089, and W-024 to W-026 (a cell's direction and height can change between moments; it stays the same cell) are withdrawn by W-090 (a cell is a fixed place). The 2026-11-10 sentence "No row of this file encodes the cylinder yet" is overtaken: Will, "No cylinder. No need for it" (W-092), replacing W-088, so no row is to encode it. W-093 (a cell is one fixed spot, the same as a pixel or voxel) is carried by the 2026-11-14 note below.
```

```text
**2026-11-14 ([TC-045](../changes/TC-045-carriers-restate-the-approved-text.md); W-090, W-093, W-105; tracker #223).** Note agent-written by an alpha-trion subagent of the head session `b7231f99`. How to read this file now: a cell is the unit of space, one fixed spot, the same point at every moment at which it is present (W-018, W-090, W-093; Will, W-101: "i want to err on the side of caution calling cells "fixed". in the physics sense yes we are doing coordinate transformation which i want to make clear."). Expression is what sits at a cell (W-093); it is not a unit and not the cell. There is no content (W-105: "there is no more "content""). So "expression" in a row reads as what sits at a cell, and `place e` is the point of the cell at which expression e sits; the instruction of 2026-10-22 above to read "expression" as "cell" is history. Every sentence of this file that lets a cell's height or direction differ between moments (A9's and A10's plain words, §E's bookkeeping for cells, E4's identity "by label ... after a turn") is history since W-090, marked where it stands. The approved text's two fields and boundary, the surface conjecture, the cast, the top point and the proved results have no row here (see [SIGNATURE.md](SIGNATURE.md) §7). The register binds each statement cell by its exact words, so those words are unchanged; only plain-words and source cells and notes were edited.
```

## The note under "Deliberately not axioms"

```text
*Note 2026-11-14 ([TC-045](../changes/TC-045-carriers-restate-the-approved-text.md); agent-written):* the list stands. With the approved text now: the drawing rule of the state space stays open ("Its drawing rule stays open", approved §2), while the drawing rules once named are archived (W-086); there is no cylinder (W-092); no law of the interior field, of the expressionspace or of the boundary is chosen (W-105); activation is given from outside with no formula (W-055). These are not axioms either.
```

## Rows of sections A, B and D as they stood

A10, D9 and D10 were withdrawn on 2026-10-22 (TC-020; their register rows were retired then). A6, A9, A13 and T10 were kept and their plain words restated, A13's statement cell without ", i.e. tilt from A in [45°, 90°)" (the measures from A are quantities only, W-091); the rows are copied here as they stood.

**A6**

```text
| A6 | `e ∈ config σ → place e ∈ stateSpace σ` | The state space contains every expression of the state. **Reopened 2026-10-22 (TC-020, W-029):** asked "must the envelope contain every cell?", Will: "Idk yet". Stays as ruled text; not settled; Lean's `StateSpace` never encoded it (`drawn` does). | G08; D2 open | R (reopened) |
```

**A9**

```text
| A9 | `e ∈ config (stateAt S s) → exprMoment e = s` | The configuration projection holds the expressions present at its moment, each at its position; each sits at a cell, the same point at every moment (W-090, W-093). *History:* TC-020's reading, "the cells present at the moment, one position per cell per moment" (`Cells.placesAt`, Obelisk/Cells.lean), let a cell's position change; it ended with W-090. | G07, G21; TC-020 | R |
```

**A10**

```text
| A10 | **WITHDRAWN 2026-10-22 (TC-020, W-017, W-025, W-024).** Formerly `expresses e = c → height (place e) = (ray c).1 ∧ direction (place e) = (ray c).2` | History. Formerly: content fixes the ray, the same ray at every moment; expressions differ only in departure. Will: "we're ditching the fixity of the height when measuring the departure ray."; "Different heights at different moments"; azimuth "Can change". The reading that a cell's height and direction may differ between moments is itself history since W-090: a cell is the same point at every moment. Departure is measured from the surface at the cell's height, d = r − (1 − h). `Placement.on_ray` (Geometry.lean) no longer encodes a current ruling and is kept as the encoding of the old unit; `Cells` has no such field. | G24 (Q20b), G33 superseded by TC-020 | withdrawn |
```

**A13**

```text
| A13 | `place e` is on or beyond the reference surface and is not the apex (by type); **for cells (TC-020, W-018, W-020): and `height (place e) < 1`**, i.e. tilt from A in [45°, 90°) | Cells lie on or outside the cone (S13; G07; W-018), and expression sits at cells (W-093); the apex is reserved for A; tilt from A is kept as a quantity only, with no meaning (W-091); a point level with A is not an occupant of A's space ("sliding straight out would constitute another A altogether", clarified "I thought you meant level with A"). This is an exclusion from the occupant domain, never a relation from an occupant to an Axiom (I02). `Cells.height_lt_one` encodes it; `Place.Outside` (the old encoding) still admits height 1 off the axis. | S13; S39; G07; review item 3 (Will 2026-10-11); TC-020 R1, R5 | R |
```

**D9**

```text
| D9 | `HasState c s := ∃ e ∈ config (stateAt S s), expresses e = c` **(no referent after TC-020, W-018, W-019: content and expression are not units; kept as the encoding of the old units; whether an activation-0 cell is present is open, D13)** | S24; G07 |
```

**D10**

```text
| D10 | `Applicable c := ∃ p ∈ exterior, height p = (ray c).1 ∧ direction p = (ray c).2`: the content can be placed on a trajectory in A's space **(no referent after TC-020, W-017, W-018; Q20c P5 survives as "a cell can be placed in A's space at all", encoded by the `outside` and `height_lt_one` fields of `Cells`)** | G24 (Q20c line 5) |
```

**T10**

```text
| T10 | `vol cone = π/3`; the cylinder room is `2π/3`; the candidate `n x = x / (2π/3)` satisfies A11 on gaps within the cylinder | History. This row read "Will's cylinder candidate works." There is no cylinder: Will, "No cylinder. No need for it" ([TC-037](../changes/TC-037-no-cylinder.md), W-092), replacing W-088 (TC-033). So the cylinder is not a rule or normalization of the model, and no normalization built on it is a candidate; no formula is selected (S45). The volumes and the Lean theorem stand as mathematics. | G10, G11 | Mathlib volume |
```

