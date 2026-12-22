# theory/formalization/LEAN.md: statements changed or marked (tracker #223, TC-045)

Agent-written (alpha-trion, for the head session `b7231f99`), 2026-11-14. Applied by `tools/apply.py` with `tools/edits_lean.py`. LEAN.md is a pointer file to Lean: no Lean source, statement, definition, import or proof is changed, and nothing was built (no Lean source change, so no build or axiom report is owed). Its many dated notes (the "twenty-ninth" to "thirty-fourth" series and the earlier ones) are kept as written: they are history of what was built when, and the new reading note at the top tells how to read them.

| # | Where | Old words | New words, or "marked history" | Now follows |
|---|---|---|---|---|
| L1 | top, after the 2026-10-21 status note | (none) | reading note: what the approved text now says; rows naming content, rays, `Placement`, the cylinder or moving cells describe mathematics or an older picture; four gaps listed: (1) `Cells` has a `Place` per label and moment, only `FixedCells` (candidate) reads "a fixed place" literally, nothing encodes W-101; (2) no Lean for the two fields and boundary; (3) W-103's results are theorems under stated encodings in candidate modules, items 1 to 3 about one instrument; (4) `StateLaw.lean` encodes the approved L1, L2, L3, V, what L3 reads is open | W-018, W-090, W-093, W-101, W-105, W-092, W-091, W-103; INCONSISTENCIES E7 |
| L2 | §1, `Geometry.lean` row | "content rays; ... cone, cylinder, apex" | content rays marked history (W-105; TC-030's hypothesis); cylinder "mathematics only" | W-105, W-092 |
| L3 | §1, `Residual.lean` row | "Will's cylinder candidate." with notes ending "is not decided by W-092's words" | "(history: no cylinder ... no candidate normalization is built on it ...)" before the kept notes | W-092 |
| L4 | §2, G11 theorem row | "Will's cylinder candidate meets the normalization rules ..." | marked history; `cylinderNorm` not a candidate; no formula selected | W-092, S45 |
| L5 | §3 item 2, the TC-030 line | "`Agents` now encodes W-054 (an agent moves cells ...) ... left as written until the carrier refresh" | "encodes W-054 as it was put to him ("moves cells" ...; TC-044 rewords ...). The carrier refresh is TC-045." | W-054, W-105 |
| L6 | §3 item 5 | (as was) | adds: an expression sits at a cell (W-093), so this is where cells are; approved §2 sentence quoted | W-093; approved §2 |
| L7 | §8, the witnesses bullet | bare W-090 quote | note: the witnesses move or turn a cell, mathematics about the older picture; `Cells` gap pointed to L1 | W-090 |
| L8 | §8 "Not in this module", the TC-030 line | "... left as written until the carrier refresh." | as L5; `azimuth_const` and turning cells belong to the picture W-090 ended | W-054, W-090 |

Left as they were: the build and status receipts of 2026-10-11 (historical receipts, so marked by the 2026-10-21 note); every dated note of the module series (history of what was built); the theorem table rows other than G11 (Lean pointers, still current as mathematics; S24, G24 rows already say inapplicable to cells); §§4 to 7 (the archived interior module already marked).

Counts: restated 2 (L1, L6), marked history 6 (L2, L3, L4, L5, L7, L8). Lean pointers left 130 lines or so as they were.

Checks: guard exit 0; `check_proofs.py` PASS; `check_docs.py` below.

**After review-223 (2026-11-14).** The old words above are abridged; every replaced passage, exactly as it stood at `main` `5cbe6e17`, is in [`theory/history/CARRIERS-superseded-20261114.md`](../../../theory/history/CARRIERS-superseded-20261114.md), under this table's numbers. The review's fixes to this document are listed in [ROUND2.md](ROUND2.md).
