# Formal mathematics

Original public explanation, CC BY 4.0; Lean source comments and preserved mathematical code retain their supplied notices under [license scope](../../LICENSE.md).

The actual development is in [lean/](lean/), pinned to Lean **4.34.0** and the Mathlib revision in `lake-manifest.json`. [Reproduction](REPRODUCTION.md) gives the executable command. A successful Lean build verifies the encoded statements under their hypotheses; it neither adopts a definition nor validates a measurement mapping.

## Start with the right domain

The project deliberately retains historical modules alongside newer cell-based ones. `Core.lean`, `Geometry.lean` and `Interior.lean` contain the earlier content/expression and placement encodings. Their theorem names and source comments were not globally renamed. Height/azimuth freedom in the current cell model is encoded separately. A proof about fixed rays is not automatically a proof about free cells.

- [Cells.lean](lean/Obelisk/Cells.lean): cell domain, tilt dominance and counterexamples to transporting old fixed-ray route claims.
- [CellRules.lean](lean/Obelisk/CellRules.lean): drawing-rule work on the cell domain.
- [CellAdmissibility.lean](lean/Obelisk/CellAdmissibility.lean): admissibility statements and assumptions.
- [StateLaw.lean](lean/Obelisk/StateLaw.lean): conditions, outcomes and bounds of well-formed-window readings.
- [Model.lean](lean/Obelisk/Model.lean): richer state/configuration/trace distinctions and conditional transition statements.

## Interior geometry

- [Interior.lean](lean/Obelisk/Interior.lean): apex-based pairing, opposed regions and conditional links with drawing rules.
- [CircleSegment.lean](lean/Obelisk/CircleSegment.lean): singleton formula under its height and departure domain.
- [Lipschitz.lean](lean/Obelisk/Lipschitz.lean) and [RelDeparture.lean](lean/Obelisk/RelDeparture.lean): bounds and relative-departure reductions.
- [Arrangement.lean](lean/Obelisk/Arrangement.lean), [DiminishingReturns.lean](lean/Obelisk/DiminishingReturns.lean) and [FiniteSandwich.lean](lean/Obelisk/FiniteSandwich.lean): arrangement, marginal and finite-comparison statements.
- [Aperture.lean](lean/Obelisk/Aperture.lean), [Boundary.lean](lean/Obelisk/Boundary.lean) and [RelDepartureRecovery.lean](lean/Obelisk/RelDepartureRecovery.lean): scoped transformations, boundary cases and recovery. Height-1 off-axis points are not current cell occupants; results about them remain boundary mathematics.

These proved diagnostics are not automatic additions to the general theory's State Law. Interior share is never an L3 or V reading.

## Drawing-specific extensions

[WeekFacts.lean](lean/Obelisk/WeekFacts.lean), [NeverRaisesInstances.lean](lean/Obelisk/NeverRaisesInstances.lean), [Heredity.lean](lean/Obelisk/Heredity.lean), [Wedges.lean](lean/Obelisk/Wedges.lean) and [Attraction.lean](lean/Obelisk/Attraction.lean) develop conditional results about the encoded drawings and constructions. [ReachInSweep.lean](lean/Obelisk/ReachInSweep.lean) proves the reach drawing's containment in the sweep under its slab assumptions; reach is a witness, not a currently selected candidate. The fin family is not encoded as an implemented fourth rule.

Read the theorem signatures and structure fields. In particular, names such as attraction, never-raises or heredity are not free-standing empirical laws about every system.

## Verification limits

The scripts under [lean/check/](lean/check/) print kernel axiom dependencies for named declarations. They do not remove the assumptions visible in theorem parameters and structures. The [reproduction script](reproduce.sh) explicitly compiles added modules not reached by the preserved root import, then runs their axiom reports.

A build that reuses pinned Mathlib oleans is a project rebuild using dependency cache, **not a cold Mathlib compile**. See the exact execution status for this publication in [verification](../../docs/VERIFICATION.md).
