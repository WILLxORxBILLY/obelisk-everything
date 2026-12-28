# TC-025 The four drawings stay in play; the straight-down cone is a witness inside the proofs

```text
id: TC-025
status: applied
from: [TC-020, TC-021]
touches: [THEORY.md §8 line 316 (dated note), CURRENT-POSITION.md line 271 (dated note), formalization/RULES.md §E3 line 139 (dated note), formalization/SIGNATURE.md Σ-F34 line 133 (dated note), formalization/LEAN.md line 225 (dated note), CLAIMS.jsonl CL-166 and the exterior-links binding row (revised), CLAIMS.jsonl CL-035 and CL-203 (dated addenda in tc_applied, statements unchanged), proofs/CLAIM-MAP.md § exterior-links (dated notes, lines 73 and 77), formalization/ONTOLOGY.json DrawingRuleCandidate (status_note beside line 514; errata M1), proofs/CLAIM-MAP.md § wedges (dated note beside the summary at line 456, and an assumptions bullet; errata M1), proofs/claim-map.json wedges (assumptions entry beside the summary at line 2789; errata M1), proofs/lean/Obelisk/ReachInSweep.lean and check/ReachInSweepAxioms.lean (new, proof status only), registered in proofs/claim-map.json (claim reach-in-sweep), claims-bindings.json (reason binding), proofs/reproduce.sh and .github/scripts/check_proofs.py AXIOM_REPORT_MODULES; .github/scripts/test_claims_register.py and .github/scripts/check_all.py (register snapshot re-pin, applied by the head in 7bd9dfc; errata L2)]
level: core
ruling: W-040 (Will, 2026-10-27, head session obelisk-head-2-a53011): to "Which drawings stay in play: the four in the theory text, the three being tested, all five, or another set?", Will answered "The four"
```

tracker #80. Owner alpha-trion. Reviewer: to be named by the head (never the owner). Run folder `records/runs/20261027-drawings-in-play/` (`brief.md` is the head's brief verbatim; `RESULTS.md` has the checks, the line-by-line edits and what this does not establish).

## Context

Two lists of "drawings still in play" stood side by side (`records/runs/20261027-theory-place-fix/RESULTS.md`, Item 3).

- **The list of claims** (CLAIMS.jsonl CL-166 and the `exterior-links` row) said "The shadow and reach rules are **candidates**", from the pre-TC-020 sentence "The hull, shadow and reach rules are **candidates**" of RULES E3 line 139 (also SIGNATURE Σ-F34: "`convexHull`, `shadowCl`, `reach` as drawing rules"). TC-021 took the hull out under W-028 and kept the reach, because no ruling then covered it.
- **The theory text** (THEORY §8 line 316, CURRENT-POSITION line 271, the TC-020 notes on RULES E3 line 139 and SIGNATURE Σ-F34) named four: shadow, sector, Minkowski, fin. That list is TC-020's record of the field (D6), written by the research session of 2026-10-22; no Will words listed it.

Will has now ruled between them (W-040). This record applies his answer: dated notes beside the old sentences, two register rows revised by hand with the old wording kept, and a dated note on the claim map's sentence about the reach. A Lean lemma that the account rests on (the straight-down cone lies inside the slid cone) is added with proof status only.

### The picture, before and after

Take one cell beside the cone, below the level of the top point A, outside the cone: say a cell two units out from the axis, halfway up, `(2, 0, 1/2)`. Each drawing adds a region around it to the cone.

- **The tent (shadow).** The cell joined to every point of the cone by straight lines: the cone with a tent pitched out to the cell. It reaches down to the floor and up toward A.
- **The own-distance drawing (sector).** Everything in the fan of directions from A between the cone and the cell, out to the cell's own distance from A and no farther.
- **The slid cone (Minkowski sweep).** A copy of the cone, its tip slid along the straight line from A to the cell; everything the copy passes through on the way, cut to the slab between the floor and A's level.
- **The blade (fin).** A thin blade standing out from the cone toward the cell. The record describes the fin as a family of shapes ("the fin family (bounded per cell; the only bounded candidate listed …)", `records/runs/20261022-what-occupies/RECORD-PROPOSAL.md` line 223), not one shape; no carrier, Lean file or package module defines it.
- **The straight-down cone (reach).** A cone with the main cone's 45° sides, its tip at the cell, pointing straight down to the floor. This is the slid cone's **last position**: when the copy's tip has slid all the way to the cell, the copy is exactly this cone. The slid cone keeps every position from A down to the cell; the straight-down cone keeps only the final one. So wherever the straight-down cone draws, the slid cone draws too, and the slid cone draws more: the point `(1, 0, 3/4)`, halfway along the slide, is in the slid cone's region and in neither the cone nor the straight-down cone.

**Before.** The list of claims named the tent and the straight-down cone as the candidates. The theory text named the tent, the own-distance drawing, the slid cone and the blade.

**After.** Every list this record edits names the four (the carrier lines, register rows and claim-map passages in the table of edits below) [errata M1: was "Every list names the four"; lists it does not edit are under "Known residual lists"]. The straight-down cone is not a candidate; it stays inside the proofs as a witness (it is the drawing that shows the "dominance-respecting" condition is a real restriction, `reach_not_domResp`), and the new lemma shows its region always lies inside the slid cone's.

**What changes in shape.** None of the four regions changes. No region is added to the candidates; one region (the straight-down cone) leaves the candidates, and that region is always inside a region that stays (the slid cone's). No volume of any of the four drawings changes. What changes is which drawings the test on real motion may choose among.

## Will's rulings relied on (verbatim, from APPROVALS.jsonl)

| key | date | Will's words | used for |
|---|---|---|---|
| W-028 | 2026-10-22 | "no i don't believe so" | the hull stays out of the candidates (TC-020 D16, TC-021); its scope lists the remaining field as shadow, sector, Minkowski, fin |
| W-031 | 2026-10-26 | "Keep the tent as the working default; let a test on real motion decide the drawing." | nothing is chosen among the four; the tent stays the default for testing only |
| W-040 | 2026-10-27 | "The four" | the candidates are the four the theory text names; the straight-down cone is a proof witness, not a candidate |

W-040 answered the question "Which drawings stay in play: the four in the theory text, the three being tested, all five, or another set?", put after the head's pick ("keep the four the theory text names, the straight-down cone only as a witness inside the proofs"). Its recorded reading also says the cylinder, the bell and "penrosing it" are not candidates, and that the approval is approved, not ratified.

## Edits applied

### Carrier lines (dated notes appended on the same line; no line added, removed or moved; no old word changed)

| carrier | line | the old sentence kept | the dated note says |
|---|---|---|---|
| THEORY.md §8 | 316 | "Every remaining candidate (shadow, sector, Minkowski, fin) is a union of what each cell adds; the field is recorded in TC-020 and stays open." | **TC-025 (2026-10-27, W-040):** "The four" are the candidates; the reach rule is not a candidate and stays as a witness; for places in the slab its drawing lies inside the Minkowski drawing, as the slid cone's last position (`drawn_reach_subset_sweep`); no candidate is selected (W-031). |
| CURRENT-POSITION.md | 271 | the TC-018 trace sentence and the TC-020 summary ("… shadow, sector, Minkowski and fin remain …") | **TC-025 (2026-10-27, W-040):** "The four"; the reach, which the register had listed beside the shadow, is not a candidate and stays as a witness; nothing is chosen (W-031); the package draws three of the four (tent, sector, sweep), so a test built on the package now could choose only among three [errata M2: was "so the real-motion test as built chooses among three"; the carrier note is reworded the same way]. |
| formalization/RULES.md §E3 | 139 | "The hull, shadow and reach rules are **candidates**." and the TC-020 note | **TC-025 (2026-10-27):** of that sentence, the reach is no longer a candidate (W-040, "The four"); the candidates are shadow, sector, Minkowski, fin; the reach stays as mathematics and as a witness (`reach_not_domResp`, `drawn_reach_subset_sweep`); Lean proves dominance-respect for the hull and the shadow only; no rule is selected (W-031). |
| formalization/LEAN.md | 225 | "T27–T32 are conditional on a dominance-respecting drawing rule; hull, shadow and reach are candidates, not selected." and TC-021's hull note | **TC-025 (2026-10-27, tracker #80):** of "hull, shadow and reach are candidates", the reach is no longer a candidate (W-040, "The four"); the candidates are shadow, sector, Minkowski, fin; the reach stays as a witness (`reach_not_domResp`, `drawn_reach_subset_sweep`); no rule is selected (W-031). Added in round 2, on the head's instruction. |
| formalization/SIGNATURE.md Σ-F34 | 133 | "`convexHull`, `shadowCl`, `reach` as drawing rules; `DomResp`" and the TC-020 note | **TC-025 (2026-10-27, W-040, "The four"):** `reach` is no longer a candidate, stays as a witness and lies inside the sweep drawing for places in the slab; the candidates are `shadowCl`/`shadowOf`, `Sec`, `sweep` and the fin (not encoded in Lean); none is selected (W-031). |

### Register rows (CLAIMS.jsonl, by hand; `claims_register.py build` was not run)

| row | field | before (kept) | after |
|---|---|---|---|
| CL-166 | `statement` | TC-021's wording, "… The shadow and reach rules are **candidates**. …", kept in `tc_applied.statement_before` | "… The shadow, sector, Minkowski and fin rules are **candidates**; the reach rule is not a candidate and stays as a witness. …" (the condition sentence and "No drawing rule is selected (§12; G08/S50)." unchanged) |
| CL-166 | `revised_from` | the adopted wording ("The hull, shadow and reach rules are **candidates**.") | unchanged |
| CL-166 | `carrier_note` | TC-021's note, kept in `tc_applied.carrier_note_before` | names the TC-025 note on the carrier line and the reach's removal |
| CL-166 | `tc_applied` | TC-021's object, kept whole in `tc_applied.earlier` | TC-025 object: tc TC-025, tracker #80, authority TC-025 with W-040 (and W-028, W-031 cited), effect, text |
| exterior-links | `statement` | as CL-166 (kept in `tc_applied.statement_before`) | mirrors CL-166 as edited |
| exterior-links | `tc_applied` | TC-021's object, kept whole in `tc_applied.earlier` | TC-025 object: "statement mirrors CL-166 as edited"; `proof_summary` unchanged (it mirrors claim-map.json, which is unchanged) |

Round 2 (on the head's instruction), two dated addenda, statements unchanged. Each is an `addendum` object added inside the row's existing `tc_applied`, which is otherwise left as written:

| row | existing note kept | addendum (tc TC-025, tracker #80, authority W-040) |
|---|---|---|
| CL-203 (line 203) | TC-024's note, which said the two lists differ and "Will has to settle it" | W-040 has now settled which list is right: the carriers' four stand, the reach is not a candidate and stays as a witness; CL-166 and exterior-links now name the four; nothing is chosen (W-031); the trace ruling is untouched |
| CL-035 (line 35) | TC-020's `tc_note` and TC-021's `tc_applied` | under W-040 the shadow rule is one of the four candidates (with sector, Minkowski, fin); 'The shadow rule remains a candidate.' is true as written and kept; no rule is selected (W-031) |

Status, approval key and approval quote of both rows are unchanged (approved; INTERIOR, "this was a valid pass and it belongs in the theory formally"): W-040 names which drawings are candidates and does not re-approve the condition sentence. No other row's statement, status or approval changes.

### Claim map

- `proofs/CLAIM-MAP.md` § exterior-links: a dated **TC-025** paragraph beside (not replacing) the summary's sentence "The reach candidate is not dominance-respecting": the reach is no longer a candidate (W-040); `reach_not_domResp` stands as a witness; its drawing lies inside the sweep drawing (`drawn_reach_subset_sweep`, claim `reach-in-sweep`). `claim-map.json`'s `exterior-links` summary is left word for word, as TC-020's note on the same section was (check_proofs requires the summary to appear in CLAIM-MAP.md, and it still does).
- New claim `reach-in-sweep` (status `proved`) for the new module, with assumptions stating proof status only, and a CLAIM-MAP.md section of the same text.
- Registration elsewhere, needed for the module to pass the checks: `claim-map.json` `lean_files`, `inventory`, `added_files`; `theory/claims-bindings.json` `claim_map.reach-in-sweep` (`bound_to: []`, unapproved, "Registration only", as for `attraction`); `theory/proofs/reproduce.sh` (build step and axiom report); `.github/scripts/check_proofs.py` (one entry in `AXIOM_REPORT_MODULES`, without which a module with a report fails the check).

### Lean (proof status only)

`theory/proofs/lean/Obelisk/ReachInSweep.lean`, imports `Obelisk.WeekFacts` only, adds no definition:

- `reach_mem_sweep`, `reach_eq_sweep_last`: the straight-down cone of a place in the slab is the slid cone's slice at the end of the slide (`t = 1`).
- `reach_mem_cone`: the straight-down cone of a cone point stays in the cone.
- `drawn_reach_subset_sweep`, `volume_drawn_reach_le_sweep`: for any set of places in the slab (finite or not), the reach drawing is contained in the sweep drawing, and its volume is no larger.
- `Cells.drawn_reach_subset_sweep_at`, `Cells.volume_drawn_reach_le_sweep_at`: the same for the cells present at any moment.
- `sweep_not_subset_drawn_reach`: the containment is strict for the cell `(2·e₀, 1/2)` (witness point `(e₀, 3/4)`).

## What the package implements

The package draws **three of the four**: `package/src/obelisk/regions.py` line 115, `DRAWINGS = ("tent", "sector", "sweep")`. There is no fin. A test built on the package now could choose only among three drawings, not four [errata M2: was "The real-motion test as built therefore chooses among three drawings"; no real-motion test exists yet, and W-031's scope says one cannot be designed before a route from real text to positions exists]. Whether to build the blade is a question for Will, put by the head; it is not done here. The record holds two blades, not one: the depth-capped fin and the ball-capped fin (`records/runs/20261022-pplx-triage/PACKET.md` lines 76–79); the ball-capped one is a sub-rule of the own-distance drawing and is not separated from it by the floor and straight-pull properties (same packet, line 79; `records/runs/20261023-members-or-rules/PACKET.md` line 70) [errata L1: was "one blade chosen from the fin family, since the record describes a family, not one shape"].

## Not changed, and why

- **No drawing is chosen.** W-031 stands; the tent is the working default for testing only.
- **No Lean definition changes.** `Reach`, `reachFun`, `reachCl`, `reach_uncovers`, `reach_not_domResp` stay as they are; the Lean development defines every drawing it encodes and selects none. The new module adds lemmas only.
- **The package is unchanged.** No fin is added.
- **Other register rows.** CL-035's statement "The shadow rule remains a candidate." is true under W-040 and is kept word for word; CL-203's TC-024 note is kept word for word. Each gets only a dated addendum (round 2, above). No other row changes.
### Known residual lists [errata M1]

Lists this record does not change, and why:

- **`Obelisk/Interior.lean` line 19** (doc comment: "`reach` below are CANDIDATE drawing rules"): preserved upstream source, kept as history; the Lean definitions are unchanged by design.
- **The claim-map summaries of `week-facts`, `never-raises-instances`, `heredity`, `cell-admissibility` and `attraction`** (CLAIM-MAP.md lines 381, 402, 420, 437, 476; claim-map.json lines 1740, 1986, 2227, 2422, 3100) say "the three candidate drawings", as the `wedges` summary does. Only `wedges` is noted here, on the head's instruction. Each summary is also the register's pinned rebuild statement for its claim, so a note goes beside it (assumptions entry, paragraph) rather than into it; the same form would apply to the other five.
- **`ONTOLOGY.md` line 115** already lists the four and is not touched.

### Errata (starscream review of 7bd9dfc, `records/runs/20261027-drawings-in-play/review.md`, PASS WITH CHANGES)

- **M1** applied: "Every list names the four" narrowed (above, and in RESULTS.md and the line for Will); dated notes added to ONTOLOGY.json (`DrawingRuleCandidate.status_note`), CLAIM-MAP.md line 73, beside CLAIM-MAP.md line 456 (wedges) and in claim-map.json's wedges claim beside line 2789; residual lists named above.
- **M2** applied: "the real-motion test as built" replaced by "a test built on the package now could choose only among three" in the CURRENT-POSITION line 271 note (an edit inside the TC-025 note only; no older words touched), here and in RESULTS.md. THEORY.md line 316 is not touched: its note does not contain the phrase.
- **L1** applied: the pick is the head's (RESULTS.md); the two blades on record are named above.
- **L2** applied: this header's `touches` lists the two re-pinned test files; RESULTS.md gains the committed state; the test comment at `test_claims_register.py` lines 387–390 now reads "Re-pinned" and says CL-035 and CL-203 changed only in `tc_applied`.
- **L3** (research contract refresh for THEORY.md) is ratchet's under tracker #83, not part of this record.
- **Pin consequence of M2:** CURRENT-POSITION line 271 is a refused carrier line whose rebuild-side hash is pinned, so the M2 rewording moves one snapshot entry and the differences hash (register file and both map hashes unchanged). `records/runs/20261027-drawings-in-play/repin-candidate-errata.patch` re-pins both files; the head applied it in fe6492f [recheck R1].

- **APPROVALS.jsonl.** Not edited; W-040 is already recorded there with `"tc": "TC-025 (to be written)"`.
- **The approved sentence on RULES line 139 and Σ-F34's first words** are kept verbatim as history, under RULES.md line 3's convention.

## Consequences

| ruling | consequence | carriers | Lean |
|---|---|---|---|
| W-040 | the candidates are shadow, sector, Minkowski, fin; the reach is a witness only | THEORY 316, CURRENT-POSITION 271, RULES 139, SIGNATURE 133, LEAN.md 225, ONTOLOGY.json DrawingRuleCandidate (dated notes); CLAIMS CL-166, exterior-links (revised), CL-035, CL-203 (addenda); CLAIM-MAP.md exterior-links lines 73 and 77, wedges; claim-map.json wedges (dated notes) | none changed; `ReachInSweep.lean` added (the reach drawing lies inside the sweep drawing) |
| W-031 | nothing is chosen among the four; the test on real motion decides; a test built on the package now could choose only among three [errata M2] | CURRENT-POSITION 271 note | none |
| W-028 | the hull stays out | unchanged from TC-021 | none |

## Verification boundary

See `records/runs/20261027-drawings-in-play/RESULTS.md`: the register checks (plain, `--statements`, `--citations`) and `check_proofs.py` before and after, `test_claims_register.py` before and after, the Lean build and the axiom report. The register's pinned snapshot tests fail after any deliberate register or carrier edit until re-pinned; the head applied the re-pin in 7bd9dfc, completing four `check_all.py` fields the candidate patch had left at their old values [errata L2]; the errata's M2 rewording needed one further re-pin (`repin-candidate-errata.patch`), which the head applied in fe6492f [recheck R1].
