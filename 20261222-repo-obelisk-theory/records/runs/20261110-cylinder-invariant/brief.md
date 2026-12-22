# Brief: the cylinder as an invariant of the model

Session 62d1a55c, 2026-11-10. No tracker issue (Will's rules for this work do not use the tracker). Owner: alpha-trion (Opus 5.5), as prover. Agent-written summary of the head's brief; Will's words are quoted verbatim.

## The ruling

Ledger row `dec-20261110-cylinder-is-invariant`, Will verbatim: "you should encode the cylinder. the cylinder is to be considered an invariant from this point forward. this is the model."

The cylinder is `Obelisk.cylinder` (Geometry.lean): the straight cylinder of radius 1 rising from the cone's bottom edge up to A's height. Expressionspace, where cells sit, is inside it.

Not decided by the ruling, to be kept open: whether the cone's surface belongs to expressionspace (`InWall`) or to the project (`InWallStrict`); whether drawn regions and the gap are confined to the cylinder.

## Scope change mid-task

Relayed by the head, Will verbatim: "the tent is dead. kill the tent. kill the measurement of the envelope its all entirely premature. if we can't figure out dynamics activation coordinate positioning etc then none of it matters anyway."

The head's instruction that followed: drop the drawings-and-cylinder deliverable; from the headline restatements drop H1 read as a gap and L3 ≥ 0; prove or restate nothing about the tent, sector, sweep, drawn volumes, gaps or L3; audit witness cells only for position, listing those that exist only for a drawn-volume result as belonging to the killed envelope work.

**Correction (after review).** That instruction treated L3 and H1 as part of the killed work. Will corrected the session, verbatim: "no fuckface i said nothing about L3. i said the tent and the envelope measurement basis we had landed on have to go. L3 is L3 nothing has changed." What is killed and archived is the tent and the envelope measurement basis: the drawing rules and the drawn-volume results built on them. L3, V, the State Law and H1 are unchanged. This module still proves nothing about them, as a matter of scope.

## Deliverables kept

1. The model's cell domain: cells inside the cylinder at every moment, with every present cell's point in `cylinder`.
2. Each law (SlideLaw, GatedSlide, VersionCandidates, VersionReadings2) keeps the cylinder from an inside start, or a counterexample; runs exist as model cells where the old module had existence.
3. Witness audit, positions only.
4. For model cells: departure at most height; the two departure measures in range; per-cell departure never reaching zero and approaching zero under the slide.

## Rules

Write only `theory/proofs/lean/Obelisk/CylinderModel.lean`, `theory/proofs/lean/check/CylinderModelAxioms.lean`, and this run folder. Import, never edit, existing modules. No git writes, no downloads. `lake build Obelisk.CylinderModel`; axiom report for every declaration; no `sorry`, `axiom`, `native_decide`.

Tracker: #118 (filed retroactively 2026-11-11; note agent-written, seal)
