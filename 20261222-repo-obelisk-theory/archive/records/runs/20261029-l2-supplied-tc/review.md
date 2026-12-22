# Review: TC-027 (L2 stays given from outside; the theory never computes it from cells)

tracker #102. Reviewer: starscream. Owner: alpha-trion. Reviewed: `theory/changes/TC-027-l2-stays-given-from-outside.md` and its `theory/changes/README.md` index row, as committed at **0d322ec** on `claude/obelisk-head-2-a53011`. Every carrier is byte-identical between `bbe20ec` (the commit the record read from) and 0d322ec. The only later commit, 3ffaf6b, adds my TC-026 review and nothing else. All checks ran on a `git archive` export of 0d322ec in my scratchpad. Nothing in the repository was edited except this file, and nothing was committed.

## Verdict: PASS WITH CHANGES

The record is faithful to Will's words. It supplies no measurement, weighting or aggregation rule, keeps every approved sentence in place, and needs no Lean change: `StateLaw.lean` lines 67–68 already take `L2 : Option L2Val` as window input, and `Cells.lean` carries no activation. Its D5 hits in the carriers are complete. The two register rows that need addenda (CL-044, CL-045) are the right ones: a JSON scan of the register for `D5`, "computed from cells", "never comput" and "L2 is received" also matches CL-016 and CL-017, but only through their comparison-row label "D5", which is another thing (F6), and CL-115, which is RULES' D5. The shared-lines plan with TC-026 is sound. Two pin claims are wrong or missing. The edit it proposes to the evidence file should be dropped.

## Findings, by severity

**F1 (medium; live on the branch). The research checker's pinned document set is now 114, and TC-027 does not list it.** I recomputed the set from the definition in `research_contract.current-edition.json` `checkedDocuments`. The method is the same one that reproduced the committed pin byte for byte at fe9c30e in the TC-026 review. At 0d322ec the set is **114 documents, sha256 `59151b417683026cd0bddd95753c92ab03d9996eeb58a77cf4cccb13b9b5f92a`**, against the committed pin of 112 (`b6d1f408…`, contract lines 133–134). The two added paths are the TC-026 and TC-027 files. Item 3 of "Tests and checks" (record line 172) names the index row as the thing that "applies already, to this draft", but not this pin. `test_research.mjs` lines 24–27 therefore fail on the branch until the head re-pins, with a pin-history entry naming both records.

**F2 (medium; would fail on application). THEORY.md line 20 is in §1, not in the preamble, so §1's section digest moves too.** Record line 171 says "(line 20 is in the preamble)". This is the same error as TC-026's F2. `## 1. What the model represents` runs from THEORY.md line 7 to line 21, and its digest `683c7047…` is pinned in `tc020CarrierRefresh.sections` and enforced by `check_research.mjs` lines 155–160. If both records are applied in one step, the refresh block must carry the §1, §3 and §5 digests and the whole-file sha256. Add these to item 5's list of shared things:
- the §1 digest, which both records touch through line 20;
- the single research refresh block;
- the single `checkedDocuments` re-pin;
- `ONTOLOGY.json` `cell_rulings_2026_10_22.scope`, if TC-026 takes my finding F5 there.

**F3 (medium–low). Do not edit the evidence file. If a note is written anyway, cut its last sentence.** Record line 122 proposes inserting a note line into the header block of `records/runs/20261022-what-occupies/evidence/aggregation-characterization.md`. Its header says "text below is as pasted": the file is a verbatim paste, made by Will, of an outside conversation, filed in a closed run folder, and its header records where it came from. A run record is history, and CLAUDE.md principle 6 ("one writer per shared file") points the same way. The status the note would add is already recorded in three places: W-055's binding ("stays as evidence only; it does not apply"), the CURRENT-POSITION 120 note this record proposes, and this record itself. Recommended: no edit. Separately, the sentence "An application that declares its own aggregation may cite it as prior art" goes beyond W-055, and "prior art" is the wrong label for a commissioned derivation. The record itself invites the cut.

**F4 (low; fidelity). Several notes narrow S44's "never computes it".** The CURRENT-POSITION 120 note (record line 85) restates the approved line as "never computes it from cells or agents". The CL-044 addendum text (line 131), the SIGNATURE Σ-F18 note (line 109) and the `mayDisaggregate`/`I24` notes (line 115) say the same. S44's approved words, Will's "Keep it given from outside" and W-055's binding ("never computed from cells or agents") together say more than that: the theory computes L2 from nothing. THEORY 148 already adds "agents, cell coordinates, or the gap". A reader could take the narrowed form to leave room for computing L2 from something else. Fix: "never computes it, from cells, agents or anything else", or simply quote S44's words unqualified.

**F5 (low; completeness). Lines left out of the list.**
- `CONNECTED-RESEARCH.md` line 367 says the nLab sources "frame the question of whether L2 is supplied or computed from cells", among "questions TC-020 leaves open". That question is now answered. A dated note, or a "no change" row with a reason, is needed.
- `REFERENCES.md` lines 761, 769, 777 and 785: "Bears on whether $L2$ is supplied or computed from cells (TC-020, D5)". The file is pinned whole (`currentEdition.referencesSha256`), so list these as "no change, pinned".
- The package stale list (record lines 153–158) leaves out the viewer: `package/viewer/README.md` line 73, `package/viewer/src/cells.js` line 9, and `package/viewer/src/app.js` lines 363, 527 and 549. All say "D5 open". Line 363 says "whether it may be computed from cells, and with what weights, is open".
- The same list wrongly includes `package/src/obelisk/worlds/planted.py` line 59, which says only "L2 stays a supplied scalar: nothing aggregates cell activations" and is consistent with W-055.

**F6 (low). "D5" has more than two meanings, so the labelling-hazard paragraph (record line 30) is incomplete.** Besides TC-020's question and RULES line 47's `ReadingDefined` (register CL-115), "D5" is also:
- a row of `design/THEORY-TEXT-COMPARISON.md` ("Pole angles"), carried into the register as `comparison_rows: ["D5"]` on CL-016 and CL-017;
- `design/PROGRAM-DESIGN.md` line 566 (profile scope);
- `package/src/obelisk/worlds/rivals.py` ("D5 shuffled time").

Anyone applying this by searching for "D5" must leave all of these alone.

**F7 (low). "If it reports nothing, the window is Unsigned" (record line 40) holds only when A is in force throughout.** Under THEORY §7 (lines 247–249 of the State Law block), a missing L2 gives Unsigned when A is fixed and L1 = 1 throughout. If L1 = 0 somewhere in the window, the result is Inoperative. Add that qualifier.

**F8 (low). The rulings table (record lines 55–66) is headed "verbatim from APPROVALS.jsonl", but not all its rows are.**
- G14's words come from `formalization/GAPS.md` lines 17 and 147, not from APPROVALS.
- The S44 and S48 cells give the approved register wording, while their APPROVALS `verbatim` fields hold the whole proposal text.
- Q10b ("L2 is received, never computed from the units"), one of the three earlier approvals that record line 26 quotes and that TC-020 line 117 lists among D5's sources, has no row.

Relabel the column and add Q10b.

**F9 (low). Two additions to the "does not decide" list.**
- How agents, which now have a meaning under W-054, relate to what L2 measures. S48 lets an application break L2 down by agents. W-055 does not say whether an agent's activity is what activation is.
- The sentence "a system of identical cells at activation x has L2 = x whatever their number" (CURRENT-POSITION 110, THEORY 146). This is the one place where the carriers relate cells' activation to L2. The record leaves it unchanged and routes it to the question for Will, which is right. But "W-055 does not touch it" (record line 87) understates the point: under a supplied L2 the sentence is either a condition on how applications measure or a picture of the word "degree", and the record should say plainly that this is open.

## The checks of the brief

1. **Completeness.** My own search covered the carriers, formalization files, CLAIM-MAP, `claim-map.json`, ONTOLOGY.json, the design files, the conjectures and the package. It found every line the record lists, at the stated line numbers and with the quoted old text, all checked at 0d322ec. The additions are in F5 and F6.
2. **Fidelity.** No measurement rule is supplied, and Will's words are quoted exactly. "An application may measure or break activation down as it declares" is W-055's binding (the head's reading), and it restates CURRENT-POSITION 116, S28 item 3 and S48; it is not new. Exceptions are F3 (the "prior art" sentence) and F4.
3. **Does not decide.** D11 to D14, the measurement rule, whether per-cell activation is a theory quantity at all, consistency of an application's breakdown, and activation's relation to shape are all present. Additions are in F9.
4. **Pins** (read from the check code):
   - CURRENT-POSITION 120 and 271 are refused-line entries in `test_claims_register.py` lines 434 and 438.
   - Line 154 is not refused, so a note there would mint a new refused line; the record is right to leave it alone.
   - `KNOWN_REGISTER_SHA256` (line 396) and `check_all.py` (line 74) agree at `102a579c…` and would move with the addenda.
   - THEORY §5 holds line 148, and the whole-file pin is in `tc025Refresh`.
   - The proposed THEORY notes contain no `$…$`, so `theoryMath` holds.
   - Wrong or missing: §1 (F2) and the document count (F1).
5. **Shared lines with TC-026 and the one-step application.** The list is correct (CURRENT-POSITION 271, THEORY 20, CLAIM-MAP 351 and 373, ONTOLOGY `mayDisaggregate` and `I24`, CL-045, THEORY §5). Leaving CURRENT-POSITION 122 to TC-026 keeps one writer per line. The point that CL-045 would carry two addenda is right: TC-025's precedent (CL-035, CL-203) is a single `addendum` object, and `--citations` checks every hand-written field, so a list form must still resolve the TC- and W- ids. Additions are in F2.
6. **RULES' unrelated "D5".** Correctly identified (`RULES.md` line 47, `ReadingDefined`; register CL-115) and left alone. More meanings are in F6.
7. **The question for Will.** It is in plain words, it quotes his "L2 is a degree", and it is needed: it is the open point in F9. One small change: "The record took that to mean" should become "We took that to mean", since "the record" is our word, not his. It is correctly marked as not blocking.
8. **Register check at 0d322ec** (read-only; `build` was never run):
   - Plain `check` exits 1 with only "theory/CLAIMS.jsonl is stale", which is the known accepted state; the register sha256 still equals the pin.
   - There is no "TC-027 missing from index" error. Deleting the README row brings it back, so the index check is live.
   - `--statements`: 59 differences, differences sha256 `cf97c224…`, unchanged from fe9c30e and equal to the pin in `check_all.py`.
   - `--citations`: PASS. `check_proofs.py`: PASS.

## Not checked

- `node` research tests and `check_research.mjs`: `markdown-it` is not installed and I do not install packages. F1 and F2 rest on recomputation with the checker's own definitions; that recomputation reproduced the existing pins exactly in the TC-026 review.
- `pytest package/tests`: pytest is not installed. The record edits no package file.
- A Lean rebuild: no Lean file changed.
- The tracker itself: I had no tool to read it. Issue #102 is taken from the coordinator's message.

REVIEW: pass with changes (9 findings)

## Recheck at 00a94ba

tracker #102. Scope: `git diff 0d322ec 00a94ba -- theory/changes/TC-027-l2-stays-given-from-outside.md`, which is the only file the commit changes (75 lines). Read as a word diff. Sourcing checked against GAPS.md at 00a94ba. Re-ran the read-only checks on a `git archive` export of 00a94ba:
- Plain `check`: only the known "stale" line.
- `--citations`: PASS.
- Document-set recomputation: 114, `59151b41…5f92a`.

**Verdict: PASS.** All nine findings are closed. Nothing added goes past W-055. One low leftover in the index row (R1) is the head's to fix, since the head owns the README. It does not block application.

| finding | status at 00a94ba |
|---|---|
| F1 document pin | Closed. Item 2a records **114, `59151b417683026cd0bddd95753c92ab03d9996eeb58a77cf4cccb13b9b5f92a`** against the committed 112. My recomputation at 00a94ba gives the same value. It is the head's re-pin, naming tracker #101 and #102. |
| F2 §1 digest | Closed. Item 2 lists §1 (lines 7–21, `683c7047…`), §5 and the whole file. Item 5 names the shared §1 digest, the single refresh block, the single document re-pin and the shared ONTOLOGY.json scope field. |
| F3 evidence file | Closed. The note and its "prior art" sentence are dropped, and the row is "no change" with the right reason. The header's `touches` and the Consequences row are updated. See R1 for the index row. |
| F4 "never computes it" | Closed. CURRENT-POSITION 120, SIGNATURE Σ-F18, ONTOLOGY.json `mayDisaggregate`/`I24`, the CL-044 addendum and the Consequences row now read "from cells, agents or anything else". The only remaining "from cells or agents" is inside the Changes section, describing the old wording. |
| F5 missed lines | Closed. CONNECTED-RESEARCH 367 has a dated note. The note cites no source id and adds no heading, so the citation-set and heading checks hold; the row itself asks that `requiredConcepts` be confirmed at application. The REFERENCES.md four are listed as "no change, pinned". The viewer strings were added to the stale list and `planted.py` 59 removed. |
| F6 meanings of "D5" | Closed. All five are listed: TC-020's question, RULES line 47 `ReadingDefined` (CL-115), the THEORY-TEXT-COMPARISON row on CL-016/CL-017, PROGRAM-DESIGN line 566, and the `rivals.py` test. They match what I found at 0d322ec. |
| F7 Unsigned | Closed. The record now says a missing L2 gives Unsigned when A is fixed and L1 = 1 throughout, and Inoperative when L1 = 0 at some moment, which matches THEORY §7. |
| F8 rulings table | Closed. The heading now states the source of each kind of row. The new Q10/Q10b row is sourced correctly: GAPS line 338 has Will's verbatim "yeah this checks out…"; line 343 holds the ruled reading "L2 is received, never computed from the units"; lines 361–365 hold the Q10b revision ("Q10b answered 'yes'"; "L2 is still received"). The row says plainly that these are the record's ruled readings, not Will's own words, and numbers the three earlier approvals in the same order as QUEUE-CUT. One caveat for readers: Q10's units were units of content (the old agent node), so this row confirms "received", not anything about cells. |
| F9 does-not-decide; question | Closed. Added: how agents relate to what L2 measures, and the "identical cells at activation x" sentence stated plainly as open. The CURRENT-POSITION 110 row now points to the question instead of saying "does not touch it". The question reads "We took that to mean". |

Nothing in the diff adds a measurement, weighting or aggregation rule. The CONNECTED-RESEARCH note quotes Will's words exactly, and "the sources stay prior art for context" repeats that paragraph's own "retained for context". The added "does not decide" items only mark things as open.

- **R1 (low; the head's).** The `theory/changes/README.md` index row for TC-027, unchanged since 0d322ec, still lists "aggregation-characterization status line" among what TC-027 touches, and does not list CONNECTED-RESEARCH 367. The proposed row text inside the record (line 194) has the same stale entry. Update both when the head next edits the index.

Not rechecked: lines of TC-027 outside the diff (unchanged since my review at 0d322ec), and the node research tests (`markdown-it` is not installed).

REVIEW (recheck): pass
