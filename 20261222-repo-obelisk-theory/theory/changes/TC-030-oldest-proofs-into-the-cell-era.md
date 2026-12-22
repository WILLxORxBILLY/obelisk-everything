# TC-030 The oldest Lean proofs say what Will has ruled since; their originals are kept, dated

```text
id: TC-030
status: ruled
from: [TC-020, TC-026, TC-027]
touches: [theory/proofs/lean/Obelisk.lean, theory/proofs/lean/Obelisk/{Core,StateLaw,Geometry,Residual,Model,Interior}.lean, theory/proofs/lean/history/2026-10-29-canonicle-originals/ (new), theory/proofs/lean/check/CellEraUpdateAxioms.lean (new), theory/proofs/reproduce.sh, theory/proofs/claim-map.json, theory/proofs/CLAIM-MAP.md, theory/proofs/PROVENANCE.md, theory/current-source/PRESERVATION.json, theory/formalization/lean/README.md, theory/CLAIMS.jsonl (notes on CL-034 CL-035 CL-101 CL-162 CL-163 CL-168 CL-169 interior-core exterior-links), .github/scripts/check_proofs.py, .github/scripts/test_check_proofs.py]
level: core
ruling: W-071 (Will, 2026-10-29, head session obelisk-head-handover-a8d468, button "Update them"); encodes W-016, W-017, W-018, W-024, W-025, W-054 and notes W-055
```

tracker #107. Owner alpha-trion. Reviewer starscream. Run folder `records/runs/20261029-lean-cell-era/`: `brief.md` is the head's brief, `RESULTS.md` the build, checks and pins, `THEOREMS.md` the ledger of every declaration, `WILL-TABLE.md` the plain-words table for Will. Status `ruled`: Will's word is given (W-071) and the change is applied in the head's worktree, not yet reviewed and not committed by the owner. W-071 asks that every changed result be shown to Will in plain words before the merge (`WILL-TABLE.md`); it reaches `main` only on Will's word.

> **Note, 2026-11-11 (agent-written; Claude Code session `e13cf057`, tracker #148; a note only: the status above is unchanged, and moving this record to `applied` is Will's).** Since the paragraph above was written the change was reviewed (starscream, `records/runs/20261029-lean-cell-era/review.md`, pass with fixes; findings F1 and F2 applied, the others left as tracked follow-ups, per `records/runs/20261029-lean-cell-era/RESULTS.md`; tracker #107 is `done`) and committed as `01b4849`, which is on `main`.

## Context

The seven Lean modules imported from canonicle on 2026-10-20 (Core, StateLaw, Geometry, Residual, Model, Coverage, Interior) were kept byte for byte: `check_proofs.py` failed on any changed byte. So when Will ruled, on 2026-10-22, that height is not fixed, that direction may change and that cells are the units, and on 2026-10-29 that an agent is not a cluster, the Lean could not follow. TC-020 added a cell module beside the old ones and recorded that the old theorems "stand for the fixed-ray encoding"; TC-026 §F recorded that `Core.lean` could not be edited. Inventory A of the organization exercise listed the result as stale Lean (§3 P2): `Placement.on_ray` still imposed universal height fixity, `Agents` still said "an agent is a cluster of content", the headers still said "PROPOSED encoding" although S52 approved the encoding, and the build root imported only the seven old modules.

On 2026-10-29 Will clicked "Update them" (W-071). The message behind the button, drafted by the head, read: "Update the oldest proofs to say what I have said since, and keep a dated copy of the originals." W-071's binding lifts the byte preservation of the seven modules for the purpose of encoding rulings Will already gave, requires a dated copy with checksums, requires every theorem that stops holding, changes statement or is newly proved to be listed and shown to Will in plain words before the merge, and allows no new claim beyond those rulings.

### The picture, before and after

Draw the cone with A at its top point. Take one content and two of its expressions, as the old encoding counted them: one at height 0.2, a distance 1.0 from the axis, facing the global pole; the other at height 0.6, a distance 0.6 from the axis, facing the output pole a quarter-turn away. The surface is 0.8 from the axis at height 0.2 and 0.4 at height 0.6, so both sit 0.2 beyond it.

- **Before**, the Lean's placement of expressions said this drawing could not exist: every expression of one content had to sit at the content's own height and direction (`on_ray`). A theorem proved from that, for instance "two expressions of one content with the same departure sit at the same place", was proved for every placement Lean would accept.
- **After**, the drawing is an allowed placement. Height and direction may differ, as Will ruled. The same theorem is still proved, word for word in its conclusion, but it now begins "if every expression of each content sits on one fixed ray". With the drawing above that condition fails, and the theorem says nothing about it; and the conclusion is in fact false there (equal departure, different places).
- **Unchanged shape.** No cell, cone, drawn region, gap or reading moves. The interior residual of a set of places, the zero-at-the-surface results, the half-cone bound, the certificate, and the hull and shadow zero-set agreements were never proved from the fixed ray; their statements are unchanged and now cover the drawing above too.

## Routing evidence

Verified on the worktree at `37b2778` before any edit:
- The seven files and the root had the manifest's sha256 values (`theory/proofs/upstream/SOURCE-MANIFEST.json`), last changed at `02536b9` (the canonicle import).
- `on_ray` was used in exactly three places: `Placement.same_content_place_eq_iff` (Geometry), `no_migration` and the models `MA`, `MB` (Interior). Everything else that needs the fixed ray reaches it through `no_migration`; the compiler confirmed the list (seventeen Interior results). No module outside the seven uses `on_ray`, `no_migration` or any of the seventeen; `DiminishingReturns.lean` uses `Placement` only through `placesOf`.
- `Agents`, `cluster`, `cluster_nonempty`, `nestedIn` and `GoalDirected` are used by no Lean file, claim or check (as TC-026 §F found).
- The rulings read in `theory/APPROVALS.jsonl`: W-016, W-017, W-018, W-024, W-025, W-054, W-055, W-071; and CURRENT-POSITION line 35 (the agent sentence as now worded, with S54's "no universal target-adaptation law is selected, and the fixed-target case remains").
- Register rows that cite the changed declarations, found by search of `theory/CLAIMS.jsonl`: CL-034, CL-035, CL-101, CL-162, CL-163, CL-168, CL-169 and the claim-map rows interior-core and exterior-links.

## New prediction

None. W-071 changes what the Lean says about rulings already given. It does not change a quantity the theory computes.

## Options

1. **Recommended: remove the fixed ray from the structure and name it as a hypothesis; restate `Agents` to W-054; keep the old unit names.** `Placement` keeps `expresses`, `place`, `outside` and loses `ray`, `on_ray`. The old field becomes the proposition `Placement.OlderEncodingFixedRay`, stated as `(hR : P.OlderEncodingFixedRay)` by the eighteen results whose proofs needed it. Every declaration keeps its name, so the preserved axiom reports, the claim map and the register keep resolving. `Agents` loses `cluster` and gains a target per moment. Content and expression stay as unrenamed identifiers, marked as the older units, which W-018's own scope allows ("'Expression' survives only in historical quotations and unrenamed Lean identifiers").
2. **Keep `Placement` as it was, rename it `FixedRayPlacement`, and add a free-height `Placement` beside it.** Not recommended: it duplicates `Cells` (which already is the free-height, per-moment placement), renames thirty-odd declarations the claim map and register cite, and leaves the fixed ray imposed on everything stated over the renamed structure.
3. **Restate everything over `Cells` and delete `Placement`.** Not recommended: it decides how content maps to cells (W-018 retires content, it does not say what replaced each content), it would delete or rewrite the per-content bookkeeping that TC-020 found inapplicable rather than false, and it is far larger than "the smallest change".

## Recommendation

Option 1, applied in this record's run folder (see Consequences). The head commits only after starscream's review and only on its own word; the merge to `main` only on Will's.

## Will's ruling (verbatim)

W-071, 2026-10-29: "Update them" (button; message drafted by the head: "Update the oldest proofs to say what I have said since, and keep a dated copy of the originals."). The rulings encoded, in Will's words:
- W-016: "no, nothing can be placed inside the cone."
- W-017: "we're ditching the fixity of the height when measuring the departure ray."
- W-025: "Different heights at different moments"
- W-024: "Can change" (direction)
- W-018: "expression shouldn't be considered a unit we'll just ditch expression altogether. content goes too. it's "cells" and those are the fundamental units."
- W-054: "3" (an agent "is whatever moves cells toward a target pattern and back to it when disturbed, and is not itself a cell")
- W-055: "Keep it given from outside" (L2)

## Consequences

**Lean, module by module** (full ledger: `records/runs/20261029-lean-cell-era/THEOREMS.md`; 346 declarations: 3 new, 19 restated, 23 generalised, 301 unchanged, 0 removed):
- `Geometry.lean`: `Placement` without `ray`, `on_ray` (W-017, W-024, W-025); new `Placement.OlderEncodingFixedRay`; `same_content_place_eq_iff` takes it as hypothesis; `Applicable` docstring marks it as having no referent for cells; header.
- `Interior.lean`: the seventeen results that used the fixed ray take `hR` (W9's outermost-expression results, the interior's two routes W10, the outside gap's two routes W12, W13, HY-W part (a), and their support lemmas); the two models drop the removed fields and gain a lemma each that they satisfy the older assumption; header note. Twenty-two results stated over `Placement` that never used the fixed ray now hold for every placement (zero exactly at the surface, the hull and shadow zero sets, the H1 equivalences, and others).
- `Core.lean`: `Agents (M Agent Pattern)` with `target : Agent → M → Pattern`, `nestedIn`, `GoalDirected`; the cluster fields removed (W-054; no theorem used them); `Configurations`, `HasState` and `stateless_of_unexpressed` marked as the older units (W-018) with statements unchanged; header.
- `StateLaw.lean`, `Residual.lean`, `Model.lean`: header status only (approved, not ratified, S52); StateLaw's header notes W-055, which `WindowData.L2` already encodes.
- `Coverage.lean`: unchanged; still byte-identical to its pin.
- `Obelisk.lean`: imports all twenty-six modules, so `lake build` checks everything.

**Kept and checked.** The originals and the original root, byte for byte, in `theory/proofs/lean/history/2026-10-29-canonicle-originals/` with a README of checksums (equal to the manifest's pins) and source commit. The manifest and its own sha256 are unchanged; `check_proofs.py` now checks the pins of the updated files against the dated copy, and Coverage's against both copies. `check/Axioms.lean` and `check/InteriorAxioms.lean` are unchanged and still pinned.

**Registration.** `claim-map.json`: inventory counts (Geometry +1 def, Interior +2 theorems), the new report `check/CellEraUpdateAxioms.lean` (346 declarations), an `updated_files` section naming the ruling and the original's sha256 per file, TC-030 notes under the claims reference-geometry, interior-core and exterior-links; no claim's status changes, and no summary changes except header-status (a fact about file headers, with no register row), which keeps the word PROPOSED for the originals. `CLAIM-MAP.md` carries the same. `theory/CLAIMS.jsonl`: dated TC-030 note fields on nine rows (statements, statuses, approvals and keys unchanged; the builder was not run).

**Stale elsewhere, not edited here** (outside this record's file list; for the head):
- `theory/formalization/RULES.md` line 26 (A10): "`Placement.on_ray` (Geometry.lean) ... is kept as the encoding of the old unit". The line is bound to the register row CL-101; the row's TC-030 note says the field is now the named hypothesis.
- `theory/formalization/TRACE.md` lines 70, 72, 104: `Placement.on_ray` as a field; "`Agents` is kept as preserved bytes"; the Core.lean inventory names `Agents` with its old fields.
- `theory/formalization/LEAN.md` lines 30, 69 (encoding choice 2 names `Placement.on_ray` as a field), 243 and 264.
- `theory/formalization/SIGNATURE.md` line 62 (Σ-F28 `ray : Content → Height × Direction`).
- `theory/proofs/REPRODUCTION.md` line 29 and the `CLAIM-MAP.md` entries that say "The preserved `Obelisk.lean` does not import it" (CLAIM-MAP.md now carries one dated note saying those describe the root before TC-030).

## Questions for Will

Undecided here; the encoding chosen is the one that decides least, and each is reversible.

1. **What a target pattern is made of.** The agent's target is encoded as a value of an unnamed kind (`Pattern`). Will's words say "a target pattern"; whether that is a set of cell positions, positions for the very cells the agent moves, or something else is not said. (TC-026 asked a neighbouring question; still open.)
2. **Whether the target may change over time.** The encoding gives a target at each moment with no rule for how it changes, so a fixed target is one case. The approved text says no universal target-adaptation law is selected and the fixed-target case remains; it does not say a target can change. If Will means the target to be fixed, the encoding would drop the moment.
3. **What "agents may contain smaller agents" means now.** `nestedIn` is kept with Will's earlier words and no meaning; an agent is no longer a set of cells, so containment is not one set inside another.

## Verification

`records/runs/20261029-lean-cell-era/RESULTS.md`: clean `lake build` of the whole project from the one root; every axiom report, including the new one; `check_proofs.py`; the checker tests; `check --statements` and `--citations` before and after; the check-script suite before and after, with the pins candidate tested on a scratch copy.
