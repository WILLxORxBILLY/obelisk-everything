# Proof verification

Original explanatory prose in this file is licensed under [CC BY 4.0](../LICENSES/CC-BY-4.0.txt).

The [proof entrypoint](proofs/README.md) is the map from the current theory to the preserved Lean development, the pinned toolchain, and the local check. Proof tools are not application dependencies. A passing check shows that the stated Lean theorems follow from their encoded assumptions. It does not show that an empirical application meets those assumptions, and it does not ratify the whole theory.

## Status after the 2026-10-14 local run

`sh proofs/reproduce.sh` built the development with the pinned toolchain ([build receipt](proofs/BUILD-RECEIPT.md)). Every declaration that [`claim-map.json`](proofs/claim-map.json) marks `proved` compiled, and no declaration uses `sorry` or a project `axiom`. The kernel axioms are only `propext`, `Classical.choice` and `Quot.sound`.

## Consequences file

`proofs/lean/Obelisk/Consequences.lean` holds E7a, E7c and E7d as theorems (Will's ruling W-012 on C-008). Claim ids: `e7a-gap-distance`, `e7c-room-hemisphere-slices`, `e7d-cone-dual-slope`. Each claim-map entry lists its assumptions. E7b and E7e stay open until Lean proves them. *Note 2026-11-10 ([TC-036](changes/TC-036-angle-test-from-a-out.md), W-091; note by the Claude Code session `62d1a55c` (agent-written)):* `e7d-cone-dual-slope` states the cone's self-duality under the pairing measured from A, which TC-036 archived; it stays proved as mathematics, not theory.

## Single-expression circle-segment formula

`proofs/lean/Obelisk/CircleSegment.lean` proves `Obelisk.Interior.interior_share_single`:
for a placement outside the cone, with height `h < 1` and departure `d > 0`, set
`a = (1 - h) / ((1 - h) + d)`. Then

```text
iotaE {toPoint p} = (arccos a - a * sqrt(1 - a^2)) / pi.
```

This uses the existing geometry and interior definitions without changing them.
It is a mathematical consequence, not a reading, an empirical result, or a choice
of exterior drawing rule. `check/CircleSegmentAxioms.lean` imports the new module
and reports its kernel axioms. The reproduction script builds it explicitly;
the original root import and historical manifest remain preserved byte-for-byte.
See [the current claim map](proofs/CLAIM-MAP.md#circle-segment). *Archived 2026-11-10 ([TC-036](changes/TC-036-angle-test-from-a-out.md); W-091):* Will: "the angle test from A has no meaning. it does not belong in the theory." (W-091). The interior share `iotaE` is defined through the angle test from A, so this formula is no longer a statement of the theory; the proof stands as mathematics, and the approved text's sentences about the formula moved to [`history/CURRENT-POSITION-superseded.md`](history/CURRENT-POSITION-superseded.md) (note by the Claude Code session `62d1a55c` (agent-written)).

## Subsequent extensions and draft boundary

The current [claim map](proofs/CLAIM-MAP.md) also records Lipschitz, relative departure,
aperture, arrangement, diminishing returns, singleton recovery and boundary results.
Their explicit module builds and axiom reports are in `proofs/reproduce.sh`; the dated
2026-10-14 receipt above does not verify these later additions. Boundary proves a top-height
half-share and a separate limit at infinite relative departure, not continuity through A. Since
2026-10-22 a point at height 1 off the axis is not an occupant of A's space (TC-020, W-020), so
the top-height result is mathematics about a non-occupant point.
Aperture's rescaling statements are an image equality and an algebraic formula identity. *Note 2026-11-10 ([TC-036](changes/TC-036-angle-test-from-a-out.md), W-091; note by the Claude Code session `62d1a55c` (agent-written)):* the results named in this paragraph are stated on the interior share or the pairing measured from A, which TC-036 archived; they stay proved as mathematics, not theory. Relative departure and the other quantities they use stay as quantities only, with no meaning or constraint attached.

The [state/control drafts](formalization/LEAN.md) elaborate outside the preserved project.
They do not constitute a complete composed dynamics or an empirical measurement system.
The [reconciliation](RECONCILIATION-20261020.md) states the missing interfaces and keeps
proof verification, integration and adoption separate.

## Open items (not proved, kept as declared)

These are not compile failures. They are the claim map's own limits, unchanged:

| Claim | Status | What stays open |
|---|---|---|
| `state-law-domain` | encoding limit | `verdict` is defined only for well-formed windows; an incompatible window has no State Law verdict. |
| `state-space-expressions` | encoding limit | `StateSpace` does not require its carrier to contain the state's expression points. (The theory's containment condition is reopened by TC-020, W-029.) |
| `exterior-links` | conditional | The zero-gap / zero-residual / zero-departure agreement holds under the hull or shadow candidate and a finite state. Neither is a selected drawing rule; the hull is no longer an L3 candidate (TC-020, W-028). The two-routes and mixed-window theorems are inapplicable to cells (TC-020; see `cells`). Archived 2026-11-10 (TC-032, W-086; note agent-written, session `62d1a55c`): the hull and shadow are no longer candidates or part of the theory; the results stay as mathematics and history. |
| `h1` | hypothesis, not asserted | `H1_SurfaceAsymptoticLimit` is a hypothesis property. No theorem asserts it. |
| `cylinder-candidate` | candidate, not selected | The cylinder and `cylinderNorm` are a bounded candidate, not a selected rule or normalization. Note 2026-11-10 (TC-033, W-088): Will: "you should encode the cylinder. the cylinder is to be considered an invariant from this point forward. this is the model." The session's note (agent-written, session `62d1a55c`): `cylinderNorm` stays a candidate normalization. *Note 2026-11-11 (TC-037, W-092; tracker #135):* Will: "No cylinder. No need for it" (W-092), replacing W-088: the cylinder is not part of the model; the declarations stand as mathematics. Whether the candidate normalization built on the cylinder (`cylinderNorm`, G11) stays a candidate is not decided by W-092's words; it was never adopted ("No formula is selected."). (note by the Claude Code session `62d1a55c`, agent-written.) |
| `header-status` | encoding limit | Preserved file headers still say PROPOSED. They are historical labels and were not rewritten. |

## Whitespace check on preserved copies

`proofs/upstream/ONTOLOGY.md`, `RULES.md` and `SIGNATURE.md` end with a blank line. Their bytes are pinned by SHA-256 in `SOURCE-MANIFEST.json`, so they are not rewritten. [`.gitattributes`](../.gitattributes) turns off whitespace reporting for those three paths only. The `git diff --check` step in the architecture workflow still runs on every other path.
