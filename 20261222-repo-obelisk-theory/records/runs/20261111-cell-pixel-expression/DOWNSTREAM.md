# Downstream: what else says a cell is what sits, or that expression is not

Agent-written 2026-11-11 by an Opus 5.5 drafter for the Claude Code session `62d1a55c` (lead), tracker #136, for TC-038. Nothing here was edited. Locators are line numbers in the working tree of 2026-11-11 (`6dc5ee2` plus uncommitted changes). A carrier is listed where it states, as current, that the cell is the occupant (what is placed, what sits, what is present at a moment, the fundamental unit "placed in the geometry"), or that expression is not in the theory (dropped, superseded, surviving only in quotations or Lean names). Dated history, sources and change records are left out (they are records of their time).

"Later step": **update** (a later change record moves the words to a dated history or adds a dated note, as TC-038 does for the approved text), **his call** (follows whichever reading he gives for the matching item of `LINE-TABLE.md`), **bookkeeping** (index, binding or pin; the head's, in the same step as TC-038), **none**. Nothing is to be deleted.

## 1. Carriers under theory/

| carrier | locator | what it states | later step |
|---|---|---|---|
| `theory/THEORY.md` | line 20 | "On 2026-10-22 Will ruled that cells are the fundamental units, that expression and content are no longer units, ..." | **update** (W-093: expression is the word for what sits; dated note), as CP 23 |
| `theory/THEORY.md` | line 47 | "A **cell** is the fundamental unit placed in the geometry ... A cell carries a label, and at each moment at which it is present it has one position ... It cannot occupy the apex ... A cell's position may differ between moments ... A turned cell is the same cell: identity is by label" | **update**: "placed in the geometry", "cannot occupy" (CP 25, 27); the drift and label sentences were already withdrawn by W-090 (TC-035) and were never caught up here |
| `theory/THEORY.md` | line 49 | "*Superseded 2026-10-22:* ... content and expression as units. Neither is a unit of the theory now." | **his call** (as CP 23 (a)/(b)): true if W-018 stands except "ditch expression altogether" |
| `theory/THEORY.md` | line 53 | "**Configuration** is its present-cell projection (the cells present at the moment, each at its position)" | **update** with CP 31 |
| `theory/THEORY.md` | line 61; line 301 | "at the level of the theory, identity is by label (TC-020, W-026)" | already stale since W-090 (TC-035); **his call** with CP 102 for what replaces it |
| `theory/THEORY.md` | line 106 | "A point at height 1 off the axis is level with $A$ and is not an occupant of $A$'s space" | **his call** with CP 27 |
| `theory/THEORY.md` | line 367 | "since TC-020 item 2 reads "what counts as a cell, and how cell identi..." | **his call** with CP 102 |
| `theory/formalization/ONTOLOGY.json` | node `Cell` (155–168): plain "The fundamental unit placed in the geometry. A cell has a label; at each moment at which it is present it has one point ...; its height, direction and departure may differ between moments; a turned cell is the same cell." | the ontology's cell | **update** (W-093 and the still-uncaught W-090) |
| `theory/formalization/ONTOLOGY.json` | node `Expression` (142–153): status_note "Superseded as a unit by TC-020 (W-018 ...): "expression shouldn't be considered a unit". Kept as history; Lean identifiers are not renamed." | expression as history only | **update**: under W-093 expression is current again, as what sits (not as a unit); its `plain` ("How content manifests ...; the unit the model maps") stays superseded |
| `theory/formalization/ONTOLOGY.json` | line 55 (status_note, W-020 "not an occupant"), line 1602 (invariant: "a point level with A is not an occupant of A's space") | occupant wording | **his call** with CP 27 |
| `theory/formalization/ONTOLOGY.md` | line 5 ("`Content` and `Expression` stay as superseded units"); line 39 (diagram `Cell` "the fundamental unit ... one point per moment"); line 41 (`Expression` "superseded as a unit"); line 134 ("**Filling layer.** The unit is the cell ... at each moment at which it is present, one point ...; its height and direction may differ between moments, and a turned cell is the same ...") | the ontology prose | **update** 5, 41 and 134 (W-093); 39 **his call** with CP 25 |
| `theory/formalization/SIGNATURE.md` | Σ-S9 line 36 ("**Superseded as a unit ... The unit is `Cell`: a label with, at each moment present, one point ..."); Σ-F8 line 77 ("No referent after TC-020 (W-018); for cells the moment function is `Cells.present`") | signature | **update** 36 (expression back as what sits; cell as the spot); 77 **his call** (whether `present` is about what sits) |
| `theory/formalization/SYNTAX.md` | line 14 ("`Content` and `Expression` are superseded as units and kept as history"); line 51 (T-Pl: "For cells: `place c` ...") | typing | **update** 14; 51 **his call** (a cell is a place; "place c" of a spot) |
| `theory/formalization/RULES.md` | A13 line 29 ("`place e` is on or beyond the reference surface ...; for cells ... `height (place e) < 1` ... Cells lie on or outside the cone"); line 162 ("A's own level holds no occupant (a point level with A is not a cell of A's space)") | the rules | **his call** with CP 25 and 27 (both agree with fixed spots in substance) |
| `theory/formalization/RULES.md` | line 122, line 158 ("identity is by label at the level of the theory") | identity by label | already stale since W-090; **his call** with CP 102 |
| `theory/formalization/TRACE.md` | line 31 ("Expression is the fundamental unit ... **Superseded 2026-10-22 (TC-020, W-018): the cell is the unit**") | trace | **update** by dated note (the unit stays the cell; expression comes back as what sits) |
| `theory/formalization/GAPS.md` | line 370 (note: "reversed: ... it's "cells" and those are the fundamental units."); line 390 (W-024, W-025 reading) | gap notes | 370 **none** (agrees); 390 already stale since W-090 |
| `theory/CONNECTED-RESEARCH.md` | line 21 ("The unit is the cell, and a cell's height and direction may differ between moments"); line 114 ("because content and expression are no longer units"); line 154 ("a cell's direction and height may change between moments") | research notes | **update** 114 (W-093); 21 and 154 already stale since W-090 |
| `theory/proofs/CLAIM-MAP.md`, `theory/proofs/claim-map.json` | CLAIM-MAP 45 ("encode the content/expression units ... no longer the theory's"); 385, 408 (`Cells`: label, `present`, identity "the Cells label"); claim-map.json 125, 127 (rulings strings "cells are the fundamental units, height and azimuth fixity withdrawn") | proof claims | 45 **his call** (CP 23); 385/408 **his call** (whether a label is a cell or what sits, see §2) |
| `theory/PROOFS.md` | lines 39–40 ("a point at height 1 off the axis is not an occupant of A's space ... a non-occupant point") | proof note | **his call** with CP 27 |
| `theory/decisions.md` | no W-018 or W-093 entry; W-090 at line 18 | decision index | **bookkeeping**: a W-093 entry by its own rule when applied |
| `theory/changes/README.md` | index | — | **bookkeeping, same step**: a TC-038 row (a TC file missing from the index fails `claims_register.py check`) |
| `theory/conjectures/C-037-cells-as-loops-factions-as-locked-clusters.md` | line 14 ("Since 2026-10-22 "cell" is the theory's fundamental unit") | conjecture | **none** (agrees); its "cells as loops" premise is about what sits and is the conjecture's own matter |
| `theory/APPROVALS.jsonl` | W-018's `scope`: "One unit, the cell. Supersedes S13 ..., S14 ..., S47/C03 (content occupies through expressions) ... 'Expression' survives only in historical quotations and unrenamed Lean identifiers." | approval row | **none** (rows are append-only); W-093's row says which part it supersedes |

## 2. Lean (theory/proofs/lean/Obelisk/), module docstrings

In the build root (imported by `Obelisk.lean`):

| module | locator | what it states | later step |
|---|---|---|---|
| `Core.lean` | header 19–22 ("content and expression are no longer units, cells are (W-018 ...)"); docstring of `Configurations` 75–78 ("content and expression are no longer units (W-018); in the cell era the configuration is the cells present at the moment, each at its position") | expression gone; configuration as cells present | **update** by a dated docstring note (no statement, definition or proof changes); 77 follows CP 31 |
| `Geometry.lean` | header 24–27 ("Cells are the units ... `Place.Outside` keeps every place ..., the place expressions had (S13; carried to cells by W-018)"); docstring of `Placement` 82–84 ("Content and expression are no longer units (W-018); the names stay as unrenamed Lean identifiers") | expression gone | **update** by dated note |
| `Interior.lean` | header 84–85 ("The names "content" and "expression" survive as unrenamed Lean identifiers (W-018's scope); cells are the units.") | expression only a Lean name | **update** by dated note (the module is already history since W-091) |
| `Cells.lean` | header 6, 44–49 ("Cells: the unit after TC-020"; the rulings quoted, "a cell level with A is not an occupant"; drift and "same cell"); the structure `Cells Label M` (146–148: `place : Label → M → Place`, `present : M → Set Label`) | the cell placement: a label placed at a point per moment and present or not | **his call**: under W-093 the label that is placed and present is closer to what sits (an expression) than to a cell; `Cells` would then encode expressions at spots, not cells. The note `FixedCells.lean` 573–575 already says so for its own labels. No Lean change is drafted. |
| `CellRules.lean` | header 44–45 ("cells are the units; a cell's azimuth "Can change" and a turned cell is the "same cell" (identity by label)") | | already stale since W-090; nothing new from W-093 beyond `Cells` above |
| `CellAdmissibility.lean` | header 42–43 ("the one TC-020 R1 binds ("occupants lie on or outside the lateral surface")") | | **none** (it quotes R1; "occupants" is what sits, which agrees) |

Outside the build root (proved, not adopted): `FixedCells.lean` 573–575 and `TwoPartState.lean` 14–15 already carry his correction (`dec-20261110-expression-sits-cell-is-unit`): "the cell is the unit of space and expression is what sits in it". `ConeField.lean` 859–869 speaks of "the occupants of `x`" (labels at a place): agrees. `PixelNodes.lean` (`records/runs/20261111-pixel-nodes/`) reads "pixel" as "one label of a fixed lattice, a fixed place (W-090)", from his statement "i wanna consider instead of "cells", "pixels"" (`dec-20261111-pixels-and-lattice-nodes`); under W-093 "cell" is not replaced but kept beside "pixel" ("We don’t have to strike cell altogether"), so that module's opening sentence "the word he is considering for cell" is superseded in its framing, not in its mathematics: **update** by note.

## 3. Claims register (`theory/CLAIMS.jsonl`) and the statement check

**Rows on the changed lines.**

| line | row | status, approval | stored statement | effect of TC-038 |
|---|---|---|---|---|
| 23 | CL-005 | approved, W-018; `key` `6db2e02104ce6731` pinned to the whole line | `it's "cells" and those are the fundamental units.` | the statement is still on line 23; the pinned key no longer matches the line, so **re-pin `key` to `448ef96f3a4524cb`** (bookkeeping, same step) |
| 25 | CL-006 | retired (S47) | "Content occupies the space through its expressions. ..." | none |
| 27 | CL-007 | approved, S49 | `expressions may sit exactly on the surface, except at the apex, which is A itself and reserved for A.` | the line now says what the row says |
| 31 | CL-193 | approved, S54 | "... Configuration (the expressions present at the moment, each at its position) ..." | the line now says what the row says (today a rebuild retires CL-193 and mints a new row with "cells"; after TC-038 it does not) |
| 31 | CL-009, CL-190 | retired | | none |
| 61 | CL-022 | approved, W-017; `key` `10706e49759d33e8` pinned to the whole line (TC-035) | `we're ditching the fixity of the height when measuring the departure ray.` | **re-pin `key` to `df51c3cb69f888fa`** (bookkeeping, same step) |

Rows on lines his-call items touch but TC-038 does not change: CL-016 (line 49, stores "the expression's departure"; a rebuild already mints a row with "the cell's departure"), CL-208 (line 102, stores "content identity"), CL-012 (37), CL-194 (35, stores the 2026-10 agent text), CL-087 (273). No change.

**`claims_register.py check --statements`, run on scratch copies** (the repository was not touched; copies under the session scratchpad, without `.git`, the Lean build cache and `package/`):

| run | what it holds | exit | result |
|---|---|---|---|
| base | working tree as it is | 1 | `FAIL: 64 differences (0 statement, 0 status, 0 approval, 22 gone, 0 returned, 14 added, 0 duplicate, 0 pointer_missing, 28 refused)`; differences sha256 `332d01e1c9a3…` |
| TC-038 text only | `CURRENT-POSITION.PROPOSED.md` in place | **2** | `INCOMPLETE: the rebuild reported errors`: `W-017 rules on unknown or retired id 'CL-022'` and `W-018 rules on unknown or retired id 'CL-005'` (both rows' pinned keys no longer match their lines); 23 gone, 13 added, 29 refused (lines 23 and 61 join the refused list) |
| TC-038 text, CL-005 and CL-022 re-pinned | as above, the two `key` values replaced | 1 | `FAIL: 62 differences (0 statement, 0 status, 0 approval, 21 gone, 0 returned, 13 added, 0 duplicate, 0 pointer_missing, 28 refused)`; differences sha256 `17523c7ce317…`; register sha256 `586162623946…` |
| as above, plus the W-093 row appended to `APPROVALS.jsonl` | | 1 | the same 62 differences and differences hash (only the rebuild's own sha256 changes) |
| `check --citations`, last copy | | 0 | PASS |

So, with the two re-pins, TC-038 removes two differences and adds none: CL-193 is no longer "gone" and its replacement row no longer "added", because line 31 says S54's approved words again. Line 25 and 27 refusal fingerprints change (both lines carry W- tags, as before); no row is minted for any changed line.

**Pins.** `REGISTER_SNAPSHOT` in `.github/scripts/check_all.py` (and the matching pins in `test_claims_register.py`) still hold register `1a0eda34…`, 56 differences, differences `e5f6979f…`; the working tree is already off those pins before TC-038 (64 differences, register `ddbe48c0…`). Re-pinning after TC-038 would take register `586162623946d07c6baee8f614046d2c551f2efc654cebdf42e17b77396dc513`, 62 differences, differences `17523c7ce317380b1699702a41e784a7059649cd2d473d9970f20aa0598889cb`, committed map `7cc586bb6ce55b05b46a9fca7cbcfb82744dd5440840b56cc7e9914efa95eef1`, rebuild map `620b9820bc42d807e63f6eeec37e3063b36576b125e1387e6084956dadfc817b` (the last two from the re-pinned run without the W-093 row; rerun after applying). Bookkeeping for the head.

## 4. Ledger and reconciliation

- `dec-20261110-expression-sits-cell-is-unit` (open work: "his correction bears on that sentence and on R-7 and R-15"), `dec-20261111-pixel-voxel-cell-canvas` and `dec-20261111-cell-is-one-fixed-spot` ("to be drafted as TC-038") name this change; on application their disposition and `current_paths` follow.
- Reconciliation register (`records/runs/20261110-reconciliation/REGISTER.md`): R-7 ("Expression": W-018 against the text's remaining "expression(s)" at CP 59, 65, 71, 283) is answered by W-093 in the direction of keeping "expression" for what sits; the Lean names it lists are §2's matter. R-13 (a cell is a fixed place: what moves, drift, identity) gains W-093's picture (the spot stays; what sits is expression) but is not answered: whether expression changes between moments, and what an agent moves, stay his. R-15 (the interior section's wording) left the text with TC-036; nothing further from TC-038.
