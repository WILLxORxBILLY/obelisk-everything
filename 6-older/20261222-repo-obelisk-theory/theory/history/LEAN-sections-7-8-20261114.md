# LEAN.md sections 7 and 8 as they stood until 2026-11-14 (history)

> **History, not current.** As it stood at `main` `6cc2c06c`; the interior module and the cell module's witnesses recount October, overtaken by W-091 (TC-036), W-085 to W-087 (TC-032) and W-090 (TC-035). The current statement is [theory/formalization/LEAN.md](../formalization/LEAN.md) sections 7 and 8, and the approved text, [theory/CURRENT-POSITION.md](../CURRENT-POSITION.md).

Agent-written (alpha-trion, for the head session `b7231f99`; tracker #222, TC-048). Moved word for word from `theory/formalization/LEAN.md`, its sections 7 and 8, on 2026-11-14. The text is in a code block, so its links are not followed.

```text
## 7. The interior module (G32, G33; 2026-10-12)
**Archived 2026-11-10 ([TC-036](../changes/TC-036-angle-test-from-a-out.md); W-091).** Will: "the angle test from A has no meaning. it does not belong in the theory." (W-091). Note by the Claude Code session `62d1a55c` (agent-written): the interior module encodes the angle test from A; its core (T18–T26), the self-duality results under the pairing, and the later extensions on the interior share listed below (CircleSegment, Lipschitz, RelDeparture, Aperture, Arrangement, DiminishingReturns, RelDepartureRecovery, Boundary, FiniteSandwich) are no longer part of the theory and stay in place as mathematics and history; their counterpart in `CURRENT-POSITION.md` §2a moved to [`history/CURRENT-POSITION-superseded.md`](../history/CURRENT-POSITION-superseded.md). Quantities taken along lines from A in these modules (coordinates and depth below A, tilt from A, relative departure, the half-width) stay as quantities only: on the measures along lines from A he said: "what are the measures? are they just measures? nothing binding? idk, leave them in the repo? just don't say that they mean anything or that they impose any constraints?" (ledger `dec-20261110-measures-from-a-kept-no-meaning`). "Ruled" and "adoption" below are records of their time.
- **Build:** `lake build` completes. There are no `sorry` and no `axiom` declarations.
- **Axioms:** all 69 `#print axioms` checks in `check/InteriorAxioms.lean` report only `propext`, `Classical.choice` and `Quot.sound`.
- **Warnings:** the module carries 33 linter and deprecation warnings from the verbatim port. They are style notices, not errors. The earlier modules still build without warnings.
- **Status by part:**
  - The core (T18–T26) is ruled.
  - T27–T32 are conditional on a dominance-respecting drawing rule; hull, shadow and reach are candidates, not selected. (Hull no longer a candidate for the rule L3 is built on: TC-020, W-028, 2026-10-22; it stays as the T29–T31 witness. Applied to this line by TC-021, tracker #38.) **TC-025 (2026-10-27, tracker #80):** of "hull, shadow and reach are candidates", the reach is no longer a candidate (Will, 2026-10-27, to which drawings stay in play: "The four", W-040); the candidates are shadow, sector, Minkowski and fin. The reach stays as a witness (`reach_not_domResp`), and for places in the slab its drawing lies inside the sweep drawing (`drawn_reach_subset_sweep`, Obelisk/ReachInSweep.lean). No rule is selected (W-031). **Archived 2026-11-10 (TC-032; W-085, W-086, W-087):** Will: "no i mean kill it entirely. archive it. no longer part of the theory. a historical artifact" (W-086). The drawing rules named in this item, the tent (shadow) among them, are no longer candidates or part of the theory; T27–T32 are archived in place in RULES §E3, and the Lean theorems, with the drawing modules (CellRules, WeekFacts, NeverRaisesInstances, Heredity, CellAdmissibility, Wedges, Attraction, ReachInSweep, ConeDynamics), stay in place as mathematics and history (note by the Claude Code session `62d1a55c`, agent-written).
  - `restingInterior_iff` and `mirror_iff` show the 45° cone's self-duality under the ruled pairing. They do not settle the open remark.
- **Later extensions:** CircleSegment, Lipschitz, RelDeparture, Aperture, Arrangement,
  DiminishingReturns, RelDepartureRecovery and Boundary are listed in the current
  [claim map](../proofs/CLAIM-MAP.md), with explicit reproduction commands and axiom reports.
  Boundary separates the top-height half-share from the limit of F at infinity; it does not
  claim continuity through A. Aperture's rescaling results are an image equality and formula
  identity, not a rescaled-pairing or new-cone measure theorem. Proof and adoption remain separate.
- **Still not supplied by these extensions:** a standalone finite-sandwich declaration,
  configuration-wide relative-departure stability, the archived top-pair integration, or a model
  of a mixed window in which the two residuals move strictly opposite (T28 remains an implication).

## 8. The cell module (TC-020; 2026-10-22)
*Note 2026-11-10 ([TC-036](../changes/TC-036-angle-test-from-a-out.md), W-091; note by the Claude Code session `62d1a55c` (agent-written)):* in this module, tilt dominance as an interior ordering, the interior-share restatements (zero exactly at the surface, the half bound, the circle-segment share, the certificate and the tilt certificate) and the witnesses stated on the interior share rest on the archived pairing and are mathematics, not theory; the hull and shadow results were archived by TC-032. The `Cells` placement and the departure facts are not the angle test.
- **What it adds.** `Obelisk/Cells.lean`, beside the existing files, nothing deleted. Tilt dominance
  `TiltDom p q := ∃ c > 0, q.1 = c • p.1 ∧ 1 − q.2 ≤ c (1 − p.2)` with `pair_tiltDom`,
  `exprInterior_tiltDom`, `exprInterior_tiltDominated` and `tiltDom_of_rayDom`; the cell placement
  `Cells Label M` (a `Place` per label and moment, a `present` set per moment, `outside`,
  `height_lt_one`, no `on_ray`); restatements of the positional results on it (zero exactly at
  the surface, the half bound and the circle-segment share, the certificate, the tilt certificate,
  the hull and shadow zero-set agreements, monotonicity and submodularity); a cell model for
  non-vacuity; and the witnesses that the A10-based claims fail for cells.
- **What the witnesses state.** One cell moving from (3,0,0) to (0.05,0,0.99): the interior share
  rises (F 2 < F 4 by the circle-segment formula and strict monotonicity) while the hull gap
  falls (at the start it is at least 4π/75, from an oblique cone inscribed in the hull; at the
  end it is at most 26π/625, from a convex tube around the cone that contains the hull). This
  refutes, for cells, the mixed-window claim (T28) and the two-routes claim under tilt
  bookkeeping (T27), and, since departure falls 2 → 0.04 while the share rises, the interior
  routes under departure bookkeeping (T24). Two cells at one tilt, same then opposite azimuth
  (Arrangement.lean's witnesses), raise the share from F 1 to 2·F 1 with no appearance,
  cessation or tilt change: the interior routes fail once azimuth is free (D1). *Note 2026-11-13 (agent-written; tracker #137, #212):* Will: "cell is "a fixed place"." (W-090) *Note 2026-11-14 (TC-045; agent-written):* the witnesses of this bullet move a cell from one point to another or turn it; since W-090 a cell is the same point at every moment, so they are mathematics about the older picture, not about cells as the approved text has them. That `Cells` still gives a `Place` per label and moment is gap (1) of the reading note at the top.
- **Status.** Builds; `check/CellsAxioms.lean` reports only `propext`, `Classical.choice`,
  `Quot.sound`. No Lean theorem is falsified: the `Placement` theorems stand for the fixed-ray
  encoding and are inapplicable to cells. The build adopts none of its definitions: `TiltDom`,
  `Cells`, the bookkeeping names and the witness points are encoding choices; the ruling is
  TC-020. `Placement`, `Configurations.HasState` and `Applicable` are left in place as the
  encoding of the old units.
- **Not in this module.** A two-routes law for cells under any drawing rule (none is selected;
  D6 open); the sector rule; any `azimuth_const` field (it can only be a hypothesis of a
  conditional theorem after D1); an `Agents` replacement (D4 open) [D4 answered 2026-10-29, TC-026, W-054; no cell-form agent is encoded, see TC-026]; any aggregation of
*TC-030 (2026-10-29, W-071, tracker #107): the Lean described on this line has changed. `Placement` no longer has the `ray`/`on_ray` fields (results that need fixed height take `OlderEncodingFixedRay` as an explicit hypothesis), and `Agents` encodes W-054 as it was put to him ("moves cells"; the `cluster` field is gone). See `theory/changes/TC-030-oldest-proofs-into-the-cell-era.md`. The carrier refresh is TC-045; `azimuth_const` and the turning of cells named in this bullet belong to the picture W-090 ended.*
  activation (D5 open) [D5 answered 2026-10-29, TC-027, W-055: no aggregation of activation is to be encoded; L2 stays received].

```
