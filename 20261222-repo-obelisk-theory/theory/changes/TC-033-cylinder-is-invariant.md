# TC-033 The cylinder is an invariant of the model

```text
id: TC-033
status: applied
from: [TC-020, TC-032]
touches: [CURRENT-POSITION.md new line 69 (section 2, after the cone's dimensions at line 67), with old lines 68-99 moving to 70-101]
level: core
ruling: W-088 (Will, 2026-11-10, Claude Code session 62d1a55c), verbatim below
```

**Superseded 2026-11-11 by [TC-037](TC-037-no-cylinder.md) (W-092; tracker #135).** Will: "No cylinder. No need for it" (W-092), replacing W-088. W-088's sentence left the theory text at line 69 and is archived word for word in [`history/CURRENT-POSITION-superseded.md`](../history/CURRENT-POSITION-superseded.md). This record is kept as written, as history (note by the Claude Code session `62d1a55c`, agent-written).

**Applied** (status: applied; see the frontmatter above and the index row in `theory/changes/README.md`; committed in `6dc5ee2`; itself superseded by TC-037 (W-092), see the index row). Note agent-written 2026-11-11 by the Claude Code session `62d1a55c` at the seal, tracker #132: the draft paragraph below, which says "Nothing applied", is kept as written.

Draft, agent-written 2026-11-10 by the Claude Code session `62d1a55c` in `records/runs/20261110-archive-envelope/`. No tracker issue. Nothing applied, nothing committed. When applied, this file becomes `theory/changes/TC-033-cylinder-is-invariant.md` with an index row in `theory/changes/README.md`. It is applied with TC-032; the two share the line numbering set out in TC-032, "Line numbers".

## Context

Earlier on 2026-11-10 Will floated an idea, which he said he was "tossing around" and which the ledger recorded as not a ruling: that the room for cells "is actually just a straight cylinder up from the bottom edges of the cone", with the cone as the factspace (`dec-20261110-cylinder-idea-unruled`). He then named the space outside the cone expressionspace, "the space where activation is observable" (`dec-20261110-expressionspace-factspace-wording`), and agreed that expressionspace is only the name of the region where cells sit (`dec-20261110-expressionspace-is-region-name`, "yeah that's right."). Shown a picture with a cell farther from the axis than the cone's base edge, he asked "why in this are you showing a point that is outside the cylinder boundary?" (`dec-20261110-why-point-outside-cylinder`). Then he ruled:

> you should encode the cylinder. the cylinder is to be considered an invariant from this point forward. this is the model.

(`dec-20261110-cylinder-is-invariant`; agent-recorded from the live session, not machine-checked.)

### The picture, before and after

Draw the cone: A at the top, the base a circle of radius 1 at height 0, 45° sides. Now stand a straight cylinder on the base circle and let it rise to A's height: a can of radius 1 and height 1 with the cone inside it, the cone's tip touching the centre of the lid.

- **Before**, the text named the cone and its dimensions (line 67) and said nothing about a cylinder. The only cylinders in the carriers were a drawing candidate set aside (W-040's binding) and the "cylinder drawing" used as a counterexample in `formalization/RULES.md` T32.
- **After**, the text carries Will's ruling, in his words, right after the cone's dimensions: the cylinder is an invariant of the model from 2026-11-10.

No cell moves, and no reading changes, by this record.

## Routing evidence

- `theory/CURRENT-POSITION.md` at `ce12dcf` (sha256 `63f137f1…`): no line mentions a cylinder. Line 67 gives the cone ("the cone has unit height, base radius 1 and 45° sides, the same for every A. [S49]"); line 27 gives the cell domain ("The cell domain is height < 1.").
- `theory/APPROVALS.jsonl`: no row mentions this cylinder; W-040's binding lists "the cylinder" among things that are not drawing candidates.
- `theory/formalization/RULES.md` line 148, T32: "under the cylinder drawing the gap is 2π/3 while IRV = 0". That is the cylinder used as a drawing rule; this record does not make it one.
- `research/history/decisions.jsonl`, the five rows named under Context.
- The Lean build root already defines this solid: `Obelisk/Geometry.lean` line 182, `def cylinder : Set Point := {p | 0 ≤ p.2 ∧ p.2 ≤ 1 ∧ ‖p.1‖ ≤ 1}`, documented as "Will's fixed cylinder: the cone's base circle, up to the apex height (G11 candidate)". `Obelisk/Residual.lean` line 70 uses it for a candidate normalisation of L3, `cylinderNorm x = x / (2π/3)` ("Will's cylinder as a candidate normalization (G11): not theory"; "the cylinder is a chosen cutoff (Will) and a candidate"), and `Obelisk/Consequences.lean` (E7c) calls the room between it and the cone "Will's candidate cylinder minus the cone". Those docstrings call the cylinder a candidate; after W-088 they are stale as descriptions (`DOWNSTREAM.md`), and the definition itself matches the session's reading of the ruling.
- While this draft was written, the same session's prover work appeared in `records/runs/20261110-cylinder-invariant/` (alpha-trion, reviewed by starscream) with an untracked module `theory/proofs/lean/Obelisk/CylinderModel.lean` that encodes the ruling as a domain of cells inside `Obelisk.cylinder` (`InWall`, which allows the cone's surface, keeping that question open). Only its headings were read; this record neither depends on it nor adopts it, and the text sentence above says nothing that conflicts with it.
- The session's Lean module `theory/proofs/lean/Obelisk/Expressionspace.lean` (untracked, outside the build root) is named by the ledger row as the place the cylinder is being encoded. Not read for this draft and not part of this record.

## The change

One paragraph, inserted in section 2 between line 67 (the cone's dimensions) and line 69 (the residual space), as new line 69, with a blank line before it (new 68) so that line 67 stays its own block in the register:

```text
Will: "you should encode the cylinder. the cylinder is to be considered an invariant from this point forward. this is the model." [W-088]
```

The only words not his are the attribution `Will: ` and the tag, the form line 23 already uses. Lines 68 to 99 move down by two; TC-032 removes old lines 100 and 101, so nothing from line 102 on moves (TC-032, "Line numbers").

**Placement.** Section 2 is where the cone's geometry and the cell domain are; the cone's dimensions (line 67) are the nearest sentence about the same kind of object. The paragraph comes before the residual-space sentence (old 69, now 71), so that the reader meets the cylinder before the room around the cone, without the text saying how the two relate.

## Options

1. **Insert his words alone, as above** (recommended). The text does not say which cylinder; the identification is in the APPROVALS binding, marked as the session's.
2. Insert his words and, as a second quotation, his description of the cylinder from the same day: `The cylinder: "a straight cylinder up from the bottom edges of the cone" (Will, 2026-11-10).` The quoted words are his, but they come from a message he said was an idea he was "tossing around", and joining them to the ruling is the session's act; that should be his to approve.
3. Put the ruling on a line that already exists, so that no line number moves: either appended to line 67 (the register row CL-025 then loses its binding, since the line's text changes, and a rebuild refuses the line for its W- tag), or in an empty line freed by TC-032 (line 100 in section 2a or line 277 in section 12; neither is near the cone geometry or the cell domain).

## Recommendation

Option 1. It puts only his words in the theory, where the instruction places it, and costs a two-line shift of lines 68 to 99, listed in `DOWNSTREAM.md` §3.

## Will's ruling (verbatim)

- W-088 (2026-11-10, typed): "you should encode the cylinder. the cylinder is to be considered an invariant from this point forward. this is the model."

W-088 is the next free key after TC-032's W-085 to W-087. Its row, with the session's binding marked as the session's, is in `APPROVALS-DRAFT.jsonl`.

## What this record does not decide

- **Whether the cone's surface is part of expressionspace** (or of the project). Left as research by his rows `dec-20261110-factspace-version-research-it` and `dec-20261110-research-and-deliberate-not-ask`.
- **Anything about drawings.** Drawings are archived (TC-032, W-086). The cylinder is not a drawing rule, and the text does not say that the envelope, the state space or the residual space is the cylinder or lies inside it. The residual volume and L3 are unchanged (W-087).
- **Whether every cell must lie inside the cylinder.** His question about a point "outside the cylinder boundary" points that way; it is not a ruling, and containment of every cell in the state space stays as it was ("Idk yet", W-029, line 71).
- **L3's normalisation.** The cylinder was the basis of a candidate normalisation (change in gap divided by the room, 2π/3; Lean `cylinderNorm`, G11). This record does not adopt it: "No formula is selected." (lines 132 and 281) stands, and L3 is unchanged (W-087).
- **The cylinder's dimensions in the text.** The session reads it as radius 1, from the base edge up to A's height (APPROVALS binding, the session's); the text does not state them.
- Whether the volume between the cylinder and the cone (equal to a unit hemisphere's, as `Consequences.lean` already proves slice by slice) has any role. His remark about Gauss's divergence theorem is recorded as not a ruling (`dec-20261110-cylinder-sphere-gauss-remark`).
- Nothing about dynamics, activation or coordinate positioning.

## Consequences

- **Carrier.** `theory/CURRENT-POSITION.md`: two new lines (68 blank, 69 the ruling). With TC-032 the file stays at 293 lines.
- **Register.** A rebuild refuses the new line for its W- tag (as it refuses lines 25, 27 and 140), so no row is minted from it unless the head adds one by hand. The line pointers of the rows on old lines 69 to 98 move by two; they are listed in `DOWNSTREAM.md` §3.
- **History.** No sentence moves; nothing is added to `theory/history/CURRENT-POSITION-superseded.md` for this record.
- **Approvals.** One row, W-088.

## Applied 2026-11-10

Applied by the Claude Code session `62d1a55c` on 2026-11-10, uncommitted, as drafted.
