# TC-027 L2 stays given from outside; the theory never computes it from cells

```text
id: TC-027
status: applied
from: [TC-020, TC-024, TC-026]
touches: [CURRENT-POSITION.md lines 120 271 (dated notes), THEORY.md lines 20 148 (dated notes), formalization/SIGNATURE.md line 85 (Σ-F18), formalization/TRACE.md line 35, formalization/GAPS.md line 151, formalization/LEAN.md line 265, formalization/ONTOLOGY.json L2 mayDisaggregate I24 cell_rulings_2026_10_22, proofs/CLAIM-MAP.md lines 351 373, CONNECTED-RESEARCH.md line 367 (dated note), CLAIMS.jsonl CL-044 CL-045 (dated addenda; statements unchanged)]
level: core
ruling: W-055 (Will, 2026-10-29, head session obelisk-head-2-a53011): to core question 4, "Which is it: given from outside, computed from the cells, or still unsure?", Will answered "Keep it given from outside"
```

tracker #102. Owner alpha-trion. Reviewer starscream. Run folder `records/runs/20261029-l2-supplied-tc/` (`brief.md` is the head's brief). **Drafted, then applied on 2026-10-29 under tracker #103** (see "Application" below). The tables keep the old text beside the proposed text as reviewed.

## Application (tracker #103)

**Applied 2026-10-29** by alpha-trion on the head's brief `records/runs/20261029-apply-tc026-027/brief.md` (the head's judgement under Will's standing word "feel free to use your judgement on things, just note when you do"). Option 1's proposed texts were applied exactly as reviewed (b6e4d10), after TC-026's notes on shared lines, except for the trailing approval tag listed under "Changes at application"; the re-pins listed under Tests were made. Results, diffs, pins before and after and the checks: `records/runs/20261029-apply-tc026-027/RESULTS.md`. The application reaches `main` only on Will's word.

- **Back-reference.** This record carries W-055 (`APPROVALS.jsonl`, "Keep it given from outside"). APPROVALS.jsonl was not edited by the application; the head appended a correction row setting W-055's `tc` to TC-027 (8417dd0).
- **Not applied, by the record's own terms.** Nothing in Lean; the evidence file, REFERENCES.md and the package are unchanged (the package's "D5 open" strings are ratchet's, for a later issue).
- **Still open.** Will's question below is not answered by applying this record.
- **Changes at application.** The trailing tag ` [W-055]` was dropped from the CURRENT-POSITION line 120 note (the head's judgement on review finding 1, tracker #103). The register reads a trailing bracket tag as the line's approval: with it, a rebuild without the dated-note guard would attribute S44's sentence to W-055 instead of S44. The note already opens with "(TC-027, W-055)". Section A's row keeps the reviewed text, with the change noted beside it.

## Context

Will answered on 2026-10-29. The approval row is W-055 in `theory/APPROVALS.jsonl`. Will's words, verbatim: **"Keep it given from outside"**.

The question was put with the picture `records/runs/20261029-real-text-close/pictures/q4-l2-from-cells.png`. The left panel showed the tall bar given from outside; the right showed one small bar per cell, combined by a declared rule. The head put it in these words: "Which is it: given from outside, computed from the cells, or still unsure? My pick is to keep it given from outside, because every result on record was read under that rule and nothing yet shows a need to change it." Will's answer selects the head's pick.

W-055's binding (the recorded reading, not Will's words) says:
- L2 "is received by the theory as one value per window, or missing, and is never computed from cells or agents inside the theory".
- S44 and S48 stand, and TC-020's D5 is "closed in the supplied sense".
- "An application may measure or break activation down as it declares, but the theory's L2 is the supplied value".
- The aggregation characterization "stays as evidence only; it does not apply".

Its scope adds that this confirms "the three earlier approvals of the supplied reading". The QUEUE-CUT record names those three: "Yeah, receive"; "L2 is received, never computed from the units"; and S48.

The carriers still say this question is open ("Unsure", D5, "until ruled"). That was true from 2026-10-22 to 2026-10-29 and is now stale. This record lists every line that says so, and every line that says L2 might be computed from cells, with the exact old text, the exact proposed text and the reason.

**A labelling hazard, for whoever applies this.** "D5" names several unrelated things. Only the first is this record's subject:
- In TC-020 and the notes, D5 is Will's open question "L2 supplied or computed from cells?".
- In `formalization/RULES.md` line 47, D5 is the definition `ReadingDefined` (register CL-115).
- In `design/THEORY-TEXT-COMPARISON.md`, D5 is the comparison row "Pole angles", carried into the register as `comparison_rows: ["D5"]` on CL-016 and CL-017.
- In `design/PROGRAM-DESIGN.md` line 566, D5 is the `obelisk-theory` profile scope.
- In `package/src/obelisk/worlds/rivals.py`, D5 is the "D5 shuffled time" test.

Anyone who applies this record by searching for "D5" must leave all of the others alone (review F6).

### The picture, before and after

Take three cells of equal size at fixed places beside the cone. In world X their activations are 0.9, 0.9 and 0.1. In world Y all three are 0.5. In both worlds the same three cells move the same way over a window, so the region around the cone and its gap at the two endpoints are the same in X and in Y.

**The shape never depends on this ruling.** L3 is read from the two endpoint records of the region around the cone. So L3 is the same in X and in Y, under either answer. W-055 adds no cell, removes none, moves none, and changes no region, gap or L3. The surviving shape is identical before and after.

**What depends on it is only the number that multiplies L3.**
- **If L2 were computed from cells**, the theory would have to fix a combining rule and apply it. With the size-weighted average (the evidence file's candidate), X gets (0.9+0.9+0.1)/3 ≈ 0.633 and Y gets 0.5. Their readings V = L2 × L3 then differ by that factor, from a choice the theory made. That choice would also force answers to questions Will has left open. Does a cell at activation 0 count (D13)? What is a cell's size (D14)? What happens when only some cells are observed (D11)?
- **Under W-055** the theory takes whatever single value the application supplies for the window, or "missing". If the application reports 0.6 for both worlds, both read with 0.6. If it reports nothing, the window is Unsigned when A is fixed and in force throughout the window (L1 = 1 throughout), and Inoperative when L1 = 0 at some moment of it (THEORY §7). The theory does not look inside the number. How the application arrived at it, whether from its cells, from its agents or from something else, is the application's declaration (S28 item 3; CURRENT-POSITION line 116).

So W-055 changes who is answerable for the activation number. It does not change any shape. Before W-055 the carriers already received L2 "until ruled". After it they receive L2 as ruled, and the provisional wording goes.

## Routing evidence

**Sweep.** At `bbe20ec` on `claude/obelisk-head-2-a53011`, I searched:
- for `D5|computed from cells|compute[sd]? .*L2|L2.*comput|aggregat|received|receives|supplied|disaggreg`, case-insensitive, over `theory/CURRENT-POSITION.md`, `theory/THEORY.md`, `theory/formalization/*.md`, `theory/CONNECTED-RESEARCH.md`, `theory/RECONCILIATION-20261020.md`, `theory/proofs/CLAIM-MAP.md`, `theory/PROOFS.md` and `theory/README.md`;
- for `D5|computed from cells` over `theory/formalization/ONTOLOGY.json` and `theory/proofs/claim-map.json`;
- with a JSON scan of `theory/CLAIMS.jsonl` for any row whose text or notes match `D5|computed from cells|never comput|received|aggregat`;
- for `L2` in `theory/proofs/lean/Obelisk/StateLaw.lean` and `Cells.lean`;
- for `D5|aggregat|computed from cells` over `package/src`, `package/tests` and `.github/scripts`.

Hits that concern aggregation of evidence in general (CURRENT-POSITION 65, 195, 269; THEORY 346; the "aggregate expression" lines) are about other things and are not listed below.

**Rulings relied on.** W-rows quote the `verbatim` field of `APPROVALS.jsonl`. For S44 and S48 the cell gives the approved register wording (CL-044, CL-045); their `verbatim` fields hold the whole proposal text. G14 and Q10b are from `formalization/GAPS.md`.

| key | date | words (source as stated above) | used for |
|---|---|---|---|
| W-055 | 2026-10-29 | "Keep it given from outside" | the answer this record carries |
| S44 | 2026-10-12 | the approved wording "the theory receives L2 as one value per window, or missing, and never computes it." (CL-044) | confirmed |
| S48 | 2026-10-12 | "Agents are where an application may break L2 down and measure it; L2 is never computed from agents in the theory." (CL-045) | confirmed; the third of the three earlier approvals |
| G14 (GAPS lines 17, 147) | 2026-10-11 | Will: "Yeah, receive. L2 is essentially the degree of possible expression, so it scales from zero to one." | confirmed; the first of the three earlier approvals |
| Q10 / Q10b (GAPS lines 343, 361–365) | 2026-10-11 | the ruled reading recorded under Will's "yeah this checks out" (Q10) and his "yes" to the Q10b revision: "L2 is received, never computed from the units"; "Applications may break L2 down by unit"; after Q10b, "L2 is still received" (these are the record's ruled readings, not Will's own words) | confirmed; the second of the three earlier approvals (TC-020 line 117 and RECORD-PROPOSAL line 89 list it as Q10b) |
| W-019 | 2026-10-22 | "activation is what L2 is measuring." | unchanged; its scope says it does not decide D5 |
| W-027 | 2026-10-22 | "L2 is a degree" | unchanged; see Question 1 |
| W-054 | 2026-10-29 | "3" | context only: agents now have a referent (TC-026), and "L2 is never computed from agents" now has one too |
| W-050 | 2026-10-29 | "The second" | context only: nothing here concerns motion |

## New prediction

None. No region, gap or L3 changes (see the picture). A reading's V changes only through the value the application supplies, exactly as before.

## Options

1. **Recommended: dated notes, old words kept, no Lean change.** Append a dated TC-027 note to each line that says D5 is open. Leave every approved sentence as written. Add dated addenda to CL-044 and CL-045 without changing their statements. Lean already receives L2 as input data, so nothing there changes.
2. **Option 1, plus removing the provisional clauses** ("Until ruled, this line stands"; "until ruled, the received form stands") from CURRENT-POSITION line 120 and THEORY line 148. Not recommended. Those clauses are TC-020-era carrier text, kept under the convention that old wording stays beside dated notes, and a note saying "answered" is enough.

## Recommendation

Option 1. Proposed texts below. Each note is appended to the end of its existing line. No line is added, removed or moved. The notes avoid new `$…$` tokens so the theory's mathematics stays unchanged.

### A. CURRENT-POSITION.md

| line | old text (exact, the part concerned) | proposed text | reason |
|---|---|---|---|
| 120 | "- the theory receives L2 as one value per window, or missing, and never computes it. [S44] Whether L2 may instead be computed from cells by a declared aggregation was put to Will on 2026-10-22: "Unsure" (D5). Until ruled, this line stands; the aggregation characterization filed as evidence in TC-020 applies only if it is ever reversed." | append: ` **Answered 2026-10-29 (TC-027, W-055):** asked whether L2 is given from outside, computed from the cells, or still unsure, Will answered "Keep it given from outside". This line stands as ruled: the theory receives L2 as one value per window, or missing, and never computes it, from cells, agents or anything else. An application may measure activation, or break it down, as it declares; the theory's L2 is the value it supplies. The aggregation characterization filed in TC-020 stays evidence only and does not apply. [W-055]` | D5 answered. S44 confirmed. **Changes at application (tracker #103):** applied without the trailing ` [W-055]` (review finding 1; see Application). |
| 154 | "- the theory receives L2 as one value per window, or missing, and never computes it." | **no change** | True as written. It has no note now, and adding one would create a new refused-line pin. |
| 110 | "… Will: "activation is what L2 is measuring." and "L2 is a degree": a system of identical cells at activation x has L2 = x whatever their number. …" | **no change** | Its meaning under a supplied L2 is open (Question 1; see "What W-055 does not decide"). |
| 116 | "The definition names no measured population (S28 item 3). Each application declares its measurement, weighting, aggregation, and calibration. …" | **no change** | Already says what W-055's binding says about applications. |
| 122 | "Agents are where an application may break L2 down and measure it; L2 is never computed from agents in the theory. [S48] (The agent's referent is open after TC-020, D4.)" | **no change in this record** | S48 is confirmed. TC-026 (in review) already proposes the only note for this line ("L2 is still never computed from agents in the theory"). One writer per line. |
| 247 | the same S48 sentence | **no change** | True as written |
| 271 | "… They leave open, in Will's words, … whether L2 may be computed from cells ("Unsure"), …" | append (after TC-026's note if that is applied first): ` **TC-027 (2026-10-29, W-055):** of the items listed above as left open, whether L2 may be computed from cells is answered: Will, "Keep it given from outside" (L2 stays supplied). This note concerns that item only.` | D5 answered. The other items stay with their own rulings. |

### B. THEORY.md

| line | old text (exact, the part concerned) | proposed text | reason |
|---|---|---|---|
| 20 | "… the open items that the rulings left (containment of every cell, what an agent is, whether $L2$ may be computed from cells, the drawing rule, and others listed in TC-020) are not decided here." | append (after TC-026's note if that is applied first): ` *Note, 2026-10-29 (TC-027, W-055):* whether the activation value may be computed from cells has since been answered: it stays given from outside (§5).` | The preamble's list is stale on this item |
| 148 | "$L2$ is one system-level scalar per window. The theory receives that value, or receives missing evidence. It does not calculate $L2$ from agents, cell coordinates, or the gap. Whether $L2$ may instead be computed from cells by a declared aggregation is open (TC-020, D5: "Unsure"); until ruled, the received form stands." | append: ` *Answered, 2026-10-29 (TC-027, W-055):* asked whether this value is given from outside or computed from the cells, Will answered "Keep it given from outside". The received form stands as ruled. An application may measure activation or break it down as it declares; the theory takes the value the application supplies.` | D5 answered |
| 146, 162, 164 | the degree sentence; "An application declares its measurement, weighting, aggregation, and calibration. …"; "Agents can be measurement units within an application. They are not a mandatory population from which the general theory computes $L2$. …" | **no change** | Consistent with W-055. Line 164's agent clause is TC-026's. |

### C. formalization/RULES.md

**No change.** RULES has no note that L2 might be computed from cells. Its State Law takes L2 as data (§C), and line 159 lists L2 among what TC-020 left unchanged. RULES line 47's "D5" is the `ReadingDefined` definition, a different item (see the labelling hazard above).

### D. Other formalization carriers, the claim map and the evidence file

| file:line | old text (the part concerned) | proposed text (appended) | reason |
|---|---|---|---|
| SIGNATURE.md 85 (Σ-F18) | "… Received per window and never computed by the theory (G14, Will 2026-10-11: "Yeah, receive."); whether it may be computed from cells is open (D5, "Unsure"). \|" | before the closing `\|`: ` **TC-027 (2026-10-29, W-055, "Keep it given from outside"):** D5 answered; received, never computed by the theory, from cells, agents or anything else.` | D5 answered |
| TRACE.md 35 | "\| `WindowData.L2 : Option L2Val` (received); `Incompatible`; no agent computation \| Lean ✓ (D5 open) \|" | in the last cell, after "(D5 open)": ` **TC-027 (W-055):** D5 answered in the received sense; the Lean encoding (input data) already is that sense.` | Lean already matches |
| GAPS.md 151 | "**Note 2026-10-22 (TC-020, W-019, W-027):** … Asked whether L2 is supplied or computed from cells, Will: "Unsure" (D5); the ruling above stands until he decides. …" | ` **Note 2026-10-29 (TC-027, W-055):** Will, "Keep it given from outside": the ruling above stands, and D5 is answered in its sense.` | GAPS keeps history and carries dated notes, as TC-020 did here |
| LEAN.md 265 | "… any aggregation of activation (D5 open)." | after "(D5 open)": ` [D5 answered 2026-10-29, TC-027, W-055: no aggregation of activation is to be encoded; L2 stays received]` | D5 answered. TC-026 proposes a separate note on line 264. |
| LEAN.md 183–205 (`L2.lean`, `Nested.lean` drafts) | "… candidate finite-unit/region architecture, not the scalar L2 …"; "L2/Nested introduce candidate state/aggregation data, not the supplied scalar L2 or its measurement." | **no change** | Already says these are not the theory's L2. W-055 confirms that. |
| ONTOLOGY.json `L2.status_note` (line 311) | "… received per window stands (D5 open: \"Unsure\")." | ` TC-027 (2026-10-29, W-055, \"Keep it given from outside\"): D5 answered; received per window stands as ruled.` | D5 answered |
| ONTOLOGY.json `mayDisaggregate.status_note` (1075), `I24.status_note` (1498) | "… whether L2 may be computed from cells is open (D5, \"Unsure\")." / "Whether L2 may be computed from cells is open (D5, \"Unsure\"); the received form stands. …" | to each: ` TC-027 (W-055): D5 answered; the theory never computes L2, from cells, agents or anything else; an application may break activation down as it declares.` | D5 answered. TC-026 proposes separate agent notes on the same two fields; apply both together. |
| ONTOLOGY.json `cell_rulings_2026_10_22.scope` (1610) | "… I24's received L2 stands with D5 open; … Open: D2, D4, D5, D6, D8, D11, D12, D13, D14, D15." | ` TC-027 (2026-10-29, W-055): D5 answered; I24's received L2 stands as ruled.` | The summary's open list is stale on D5 (and on D4 and D15, which TC-026 should note too; TC-026 does not list this field, see "Stale elsewhere") |
| CONNECTED-RESEARCH.md 23 | "L2 is the received system-level scalar; …" | **no change** | Consistent |
| CONNECTED-RESEARCH.md 367 | "… frame the question of whether L2 is supplied or computed from cells ([93] … ) …", among "questions TC-020 leaves open" | append to the paragraph: ` *Note, 2026-10-29 (TC-027, W-055):* the question whether L2 is supplied or computed from cells is answered: Will, "Keep it given from outside". The sources stay prior art for context.` | Answered question (review F5). Check that the note keeps every `requiredConcepts` phrase once. |
| REFERENCES.md 761, 769, 777, 785 | "Bears on whether $L2$ is supplied or computed from cells (TC-020, D5)"; "Bears, with 95, on whether $L2$ could be computed from cells (TC-020, D5) …"; "Bears on whether $L2$ could be computed from cells (TC-020, D5)"; "Bears, as a framing only, on whether $L2$ is supplied or computed (TC-020, D5): …" | **no change** | Bibliographic annotations, and `REFERENCES.md` is pinned whole (`currentEdition.referencesSha256`). The CONNECTED-RESEARCH 367 note records the answer (review F5). |
| RECONCILIATION-20261020.md 28, 63 | "fixed A, L1, supplied L2, evidence --> verdict / V"; "… not the theory's supplied scalar L2." | **no change** | Consistent |
| proofs/CLAIM-MAP.md 351 | "… no aggregation of activation, … D2, D4, D5, D6, D8, D11–D15 of TC-020 stay open." | ` (TC-027, 2026-10-29: D5 is answered by W-055; no aggregation of activation is to be encoded.)` | D5 answered. TC-026 proposes its own note here; apply both together. |
| proofs/CLAIM-MAP.md 373 | "… no aggregation of activation (D5), …" | ` (TC-027: D5 answered by W-055; L2 stays received.)` | Same |
| proofs/claim-map.json 1367, 1732 | the same sentences as assumption strings | **no change** (recommended) | Leaves the committed-map pin alone, as in TC-025 and TC-026 |
| `records/runs/20261022-what-occupies/evidence/aggregation-characterization.md` line 9 (header block) | "status: evidence, not adoption. Will holds adoption authority." | **no change** | The file is a verbatim paste of an outside conversation, filed in a closed run folder ("text below is as pasted"). W-055's binding, the CURRENT-POSITION 120 note and this record already say that it stays evidence only and does not apply (review F3). |
| `theory/changes/TC-020-…md` line 117 ("Left open: D5") | "- **D5, L2 from cells.** Whether L2 stays received … or may be computed from cells by a declared aggregation. …" | **no change** | A ruled record; its "Left open" list is history. This record carries the answer. |

### E. CLAIMS.jsonl

These edits are by hand, with no `claims_register.py build`. **No statement changes.**

| row | status | statement (old = new) | proposed edit |
|---|---|---|---|
| CL-044 | approved | "the theory receives L2 as one value per window, or missing, and never computes it." | add a TC-027 addendum to `tc_applied`: {tc TC-027, tracker #102, authority W-055, effect "annotation only: D5 answered in the supplied sense; statement unchanged and confirmed", text: "TC-024's note recorded that CURRENT-POSITION line 120 carried TC-020's open question (D5, Will: \"Unsure\") and that S44 stood until Will ruled. W-055 (Will, 2026-10-29, \"Keep it given from outside\") rules it: the theory receives L2 as one value per window, or missing, and never computes it, from cells, agents or anything else. Line 120 gains TC-027's answered note; line 154 is unchanged. Status and statement unchanged."} |
| CL-045 | approved | "Agents are where an application may break L2 down and measure it; L2 is never computed from agents in the theory." | add a TC-027 addendum: {tc TC-027, tracker #102, authority W-055, effect "annotation only: second clause confirmed; statement unchanged", text: "W-055 (\"Keep it given from outside\") confirms S48's second clause and says an application may measure or break activation down as it declares. No carrier line of this row is edited by TC-027."}. TC-026 also proposes an addendum on this row; see Tests, item 5. |
| CL-042 | approved | "The definition names no measured population (S28 item 3). Each application declares its measurement, weighting, aggregation, and calibration. …" | none. Consistent with W-055. |
| CL-040, CL-066, CL-197, CL-024 | approved | sentences that mention evidence of activation, an aggregation rule for density, or "the aggregate expression" | none. Not about computing L2. |

### F. Lean

**No change, and nothing proved changes.** `Obelisk/StateLaw.lean` line 67–68: "L2 over the window: received, a known value in `[0,1]` or missing (G03, G14)." `L2 : Option L2Val` is a field of the window's input data, and no Lean definition computes it from cells, agents or places. `Cells.lean` has no activation field. W-055 is the reading that Lean already encodes, so no theorem's statement or hypotheses change. The draft `L2.lean` and `Nested.lean` in `formalization/draft/` are already labelled as not the supplied scalar.

## What W-055 does not decide

- **How an application measures activation.** No measurement, weighting, aggregation or calibration rule is supplied (S28 item 3). The evidence file's capacity-weighted form is not adopted.
- **D11, coverage beside L2.** Whether a partly observed window may carry its value on the observed cells together with a coverage figure, or is simply Unsigned. Will: "i'm not sure on 2".
- **D12, directedness or intensity.** Whether activation is directedness toward A or intensity. Both are degrees.
- **D13, the activation-0 cell.** Whether a cell with activation 0 is present in the configuration.
- **D14, cell size.** Whether cells have a size or capacity of their own.
- **Whether a cell's own activation is a theory quantity at all.** The carriers speak of "a cell with activation 0" and "identical cells at activation x", but the theory never combines them. W-055 leaves open whether per-cell activation is a theory notion or only an application's.
- **Whether an application's breakdown must agree with the value it supplies.** For example, must per-cell figures an application reports combine, by its own declared rule, to its supplied L2? Not decided.
- **How agents relate to what L2 measures.** Agents now have a meaning (W-054, TC-026), and S48 lets an application break L2 down by agents. W-055 does not say whether an agent's activity is what activation is, or how the two relate.
- **The sentence "a system of identical cells at activation x has L2 = x whatever their number"** (CURRENT-POSITION 110, THEORY 146), the one place where the carriers relate cells' activation to L2. Under a supplied L2 it is either a condition on how applications measure or a picture of the word "degree". Which one is open (Question 1). It is left unchanged here because it is open, not because W-055 leaves it untouched.
- **Activation's relation to shape.** Still unspecified (standing fact). W-055 neither connects L2 to the region around the cone nor separates them.

## Stale elsewhere (flagged, not handled here)

- **The package still says "D5 open"** in docstrings and one emitted note. Ratchet owns this; no test pins any of these strings. The locations:
  - `package/src/obelisk/flow.py` line 44
  - `package/src/obelisk/cells.py` line 32
  - `package/src/obelisk/worlds/reading.py` lines 23–24, plus the output note "supplied scalar; no aggregation of cell activation (D5 open)" at lines 200 and 259
  - `package/src/obelisk/worlds/flow_world.py` lines 23–24
  - the viewer: `package/viewer/README.md` line 73, `package/viewer/src/cells.js` line 9, and `package/viewer/src/app.js` lines 363 ("whether it may be computed from cells, and with what weights, is open (TC-020, D5)"), 527 and 549

  `package/src/obelisk/worlds/planted.py` line 59 ("L2 stays a supplied scalar: nothing aggregates cell activations") is consistent with W-055 and was wrongly listed in the draft (review F5).

  The behaviour already matches W-055: every path takes L2 as a supplied scalar. Changing the emitted note changes the output of future runs only, not past run records.
- **APPROVALS.jsonl W-055** has `"tc": null`. On application, the head may set it to "TC-027 (applied, tracker #102)".
- **ONTOLOGY.json `cell_rulings_2026_10_22.scope`** also lists D4 and D15 as open. TC-026, as corrected after its review (80e173e), now proposes a note for them on the same field. [Updated after review; the draft said TC-026 did not list it.]

## Proved statements and tests that applying this would change

**Proved statements: none.** Lean already encodes L2 as received input. No theorem's statement or hypotheses change.

**Tests and checks that move when Option 1 is applied** (each needs a re-pin in the same step):

1. `.github/scripts/test_claims_register.py` `KNOWN_ENTRIES`: the refused-line hashes for `theory/CURRENT-POSITION.md:120` and `:271`, the differences hash, and `KNOWN_REGISTER_SHA256` (CL-044 and CL-045 addenda). `check_all.py`'s copy of the register pin must agree (`test_check_all.py`). Line 154 is left unnoted, so it does not become a newly refused line.
2. `.github/scripts/research_contract.current-edition.json`: the THEORY.md §1 digest (line 20; §1 runs from line 7 to line 21, digest `683c7047…`, review F2), the §5 digest (line 148) and the whole-file sha256. All three go in a new `bindsTheoryText` refresh block. [Corrected after review: the draft said line 20 was in the preamble.]
2a. **Research checker document pin (review F1; live on the branch).** `checkedDocuments` pins the set of checked Markdown paths, and `test_research.mjs` lines 24–27 assert it. With the TC-026 and TC-027 files added, the set is **114 documents, sha256 `59151b417683026cd0bddd95753c92ab03d9996eeb58a77cf4cccb13b9b5f92a`** (starscream's recomputation at 0d322ec), against the committed pin of 112 (`b6d1f408…`). The head re-pins at application, with a pin-history entry naming both records (tracker #101, #102). Until then `test_research.mjs` fails on the branch. `theoryMath` is unchanged if the notes are written without `$…$` as proposed.
3. `claims_register.py check` reports "TC-027 missing from index" until the index row is added. The head added it at 0d322ec, and starscream confirmed the index check passes.
4. `check_proofs.py` and `python -m pytest package/tests`: unaffected. No Lean file, claim-map.json entry or package file is edited.
5. **Shared lines with TC-026.** Both records append to CURRENT-POSITION 271, THEORY 20, CLAIM-MAP.md 351 and 373, ONTOLOGY.json `mayDisaggregate`, `I24` and `cell_rulings_2026_10_22.scope` (TC-026 now notes the scope too), and CL-045. Both touch the THEORY §1 digest (line 20) and the §5 digest (lines 164 and 148). They share one research refresh block and one `checkedDocuments` re-pin. Applied separately, each re-pins the same entries twice. Applied in one step, with TC-026's notes first, there is one re-pin.
   - CL-045 would hold two addenda in `tc_applied`. TC-025 used a single `addendum` object, so two addenda need a list form, for example `addenda: [ … ]`. That is a small schema choice for the head. Check `claims_register.py check --statements` after it.

**Index row for `theory/changes/README.md`** (for the head to add):

`| TC-027 | L2 stays given from outside; the theory never computes it from cells | draft | TC-020, TC-024, TC-026 | CURRENT-POSITION.md 120 271; THEORY.md 20 148; SIGNATURE Σ-F18, TRACE 35, GAPS 151, LEAN.md 265, ONTOLOGY.json L2 mayDisaggregate I24 notes; CLAIM-MAP.md 351 373; CLAIMS CL-044 CL-045 addenda; CONNECTED-RESEARCH.md 367 | W-055 (Will, 2026-10-29): "Keep it given from outside" |`

## Questions for Will

Applying Option 1 does not need this answered.

1. **Equally active cells.** On 22 October you said "L2 is a degree". We took that to mean that if every cell in a system is equally active at some level, the system's activation is that same level, however many cells there are. Now that the activation number is always given from outside, is that a rule any application's own way of measuring must obey? Or is it only a picture of what "a degree, not an amount" means?

## Will's ruling (verbatim)

W-055, 2026-10-29: "Keep it given from outside"

## Consequences

| ruling | consequence | carriers | Lean |
|---|---|---|---|
| W-055 | L2 is received per window, or missing, and never computed by the theory, from cells, agents or anything else; D5 answered; S44, S48 and G14 confirmed | CURRENT-POSITION 120, 271; THEORY 20, 148; SIGNATURE 85; TRACE 35; GAPS 151; LEAN.md 265; ONTOLOGY.json L2, mayDisaggregate, I24, cell_rulings scope; CLAIM-MAP.md 351, 373 (dated notes); CLAIMS CL-044, CL-045 (addenda, statements unchanged) | none. `WindowData.L2` already received. |
| W-055 | the aggregation characterization stays evidence only and does not apply | CURRENT-POSITION 120 note; the evidence file itself is not edited | none |
| W-055 with S28 item 3 | how activation is measured, or broken down by cell or agent, is each application's declaration | none new (CURRENT-POSITION 116 already says it) | none |

## Changes after review

tracker #102. Starscream reviewed the draft as committed at 0d322ec (`records/runs/20261029-l2-supplied-tc/review.md`, committed at 3f6be7f): pass with changes, 9 findings. Changes made by alpha-trion in this file only. TC-026, the README and every carrier were left untouched, and nothing was committed.

- **F1 (document pin; the head's re-pin).** Added as item 2a under Tests: 114 documents, sha256 `59151b41…5f92a`, against the committed pin of 112. This replaces the "not computed" remark that TC-026's pins section carries for the second increment; TC-026 itself is not edited here.
- **F2 (THEORY §1).** Line 20 is in §1 (lines 7–21). Item 2 now lists the §1 digest beside §5 and the whole-file hash. Item 5 now names the shared §1 digest, the single refresh block, the single document re-pin and the shared ONTOLOGY.json scope field.
- **F3 (evidence file).** The proposed note on `aggregation-characterization.md`, and its sentence "may cite it as prior art", are dropped. The file's row is now "no change", for the reasons the review gives. The header's `touches` and the Consequences row are updated to match.
- **F4 (S44's "never computes it").** The notes for CURRENT-POSITION 120, SIGNATURE Σ-F18, ONTOLOGY.json `mayDisaggregate`/`I24`, the CL-044 addendum and the Consequences row now say "never computes it, from cells, agents or anything else", not "from cells or agents". The quotation of W-055's binding in the Context keeps its own words.
- **F5 (missed lines).**
  - Added: a dated note for CONNECTED-RESEARCH 367, and a "no change, pinned" row for the four REFERENCES.md annotations (lines 761, 769, 777, 785).
  - Added to the stale list for ratchet: the viewer's "D5 open" strings (viewer README 73, `cells.js` 9, `app.js` 363, 527, 549).
  - Removed from that list: `planted.py` 59, which is consistent with W-055.
- **F6 ("D5" has other meanings).** The labelling-hazard paragraph now lists all five: TC-020's question, RULES D5 (CL-115), the comparison row on CL-016 and CL-017, PROGRAM-DESIGN line 566, and the rivals.py test.
- **F7 (Unsigned).** The picture now says a missing L2 gives Unsigned only when A is fixed and L1 = 1 throughout, and Inoperative when L1 = 0 at some moment (THEORY §7).
- **F8 (rulings table).** The heading now says where each row's words come from. A Q10 / Q10b row is added with its GAPS source, marked as the record's ruled reading rather than Will's own words, and the three earlier approvals are numbered.
- **F9 ("does not decide"; question wording).** Added: how agents relate to what L2 measures, and the "identical cells at activation x give L2 = x" sentence stated plainly as open. The CURRENT-POSITION 110 row no longer says W-055 does not touch it. In the question for Will, "The record took that to mean" now reads "We took that to mean".
- **Also updated.** The "Stale elsewhere" bullet about the ONTOLOGY.json scope field, now that TC-026 notes it.

## Verification boundary

**Applied 2026-10-29 under tracker #103** (9785475, with the review corrections recorded in `records/runs/20261029-apply-tc026-027/RESULTS.md`, "Changes after review"); the checks run at application are there. The paragraph below is the draft's boundary, kept as written:

This record is a draft. Nothing in it was applied or run against the carriers. The line numbers and old texts were read at `bbe20ec` on `claude/obelisk-head-2-a53011`. If TC-026 or another record is applied first, they must be re-read. The test consequences were read from the check scripts' source, not run. When the head applies Option 1, run these before and after the edits, and re-pin as listed:
- `python3 .github/scripts/claims_register.py check` (plain, `--statements`, `--citations`)
- `check_proofs.py`
- `node .github/scripts/check_research.mjs`
- the register and research tests
- `python -m pytest package/tests`

A passing check adopts nothing. Will's "Keep it given from outside" is approved, not ratified.
