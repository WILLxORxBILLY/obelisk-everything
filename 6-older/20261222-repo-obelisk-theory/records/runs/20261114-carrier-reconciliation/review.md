# Review: the companion documents restate the approved text (tracker #223, with #220's guard)

Reviewer: starscream (independent; not the owner of the reconciliation, alpha-trion, or of the guard, ratchet). Agent-written, 2026-11-14.
Reviewed commit: `32e8e379` on branch `worktree-agent-afa59b971781b3748`, `git diff 5cbe6e17 32e8e379`. Read-only: nothing on the branch was changed.

**Verdict: hold.** Three findings must be fixed before `main`: an approval status promoted with no ruling (S52 covered RULES.md, not SIGNATURE, SYNTAX or ONTOLOGY); a new claim about L3 in THEORY §11 and GAPS O1; and two items the approved text leaves open dropped from ONTOLOGY.json's list of open items. Each fix is small and stated below, and no wording needs to go to Will. After them the verdict would be pass with changes.

## What I reran (all at `32e8e379`)

- `git diff 5cbe6e17 32e8e379 -- theory/CURRENT-POSITION.md theory/APPROVALS.jsonl`: empty. `main` has since moved to `719ba0a4`, which touches nothing under `theory/` or `.github/`.
- `python3 .github/scripts/check_state_law.py --report`: 8 carriers, 27 formulas, 0 differing, exit 0. This matches RESULTS.
- In a throwaway local clone with the ignored folders copied by `cp -cR` (nothing downloaded): `claims_register.py check` exit 0 (382 rows {206, 57, 119}, 19 refused entries, all known at the base). `make pins` twice leaves the tree clean. `make check` exit 0. `check_all.py` overall exit 0, with `state-law/guards` and `state-law/formulas` PASS and `register/statements` KNOWN (the 19 known refused entries). The clone is removed.
- The register, row by row against the base: no id was added or removed, and no status changed. Only carrier positions moved, plus CL-137's `plain`. This matches TC-045.
- I attacked the guard with 17 planted changes (results in finding 5) and ran a sentence-level comparison of old and new text for all ten files (finding 6).

## Findings, by severity

### Must fix before main

**1. Approval status promoted without a ruling.** At SIGNATURE.md:3 and :8 (Basis R), SYNTAX.md:3, ONTOLOGY.md:3 and ONTOLOGY.json:5–6 (`"status": "APPROVED in five items (S52, 2026-10-11), not ratified"`), the new text says: "Will approved the formal encoding in five items (S52) … the blanket PROPOSED label this file carried does not reverse that approval". It also deletes "Only Will's words change a status" from SIGNATURE.
- *What is wrong:* S52's verbatim words are "I approved the formal encoding (RULES.md) in five items". REVIEW.md lists the parts approved: RULES.md A1–A13, D1–D8, §C, the not-axioms, and LEAN.md §3. SIGNATURE, SYNTAX and ONTOLOGY were never put to Will. STATUS.md's sentence about the PROPOSED headers sits in its paragraph on the interior adoption, and it cannot extend S52 to files S52 does not name. SIGNATURE's Basis R line also makes "the encoding is approved (S52)" apply to every R row, including rows written after 2026-10-11 (Σ-S9 Cell, Σ-S8a Agent). S52 could not have approved those.
- *Fix:* restore the three headers to "every item in this file is PROPOSED. Only Will's words change a status.", and add one sentence: "S52 approved the encoding as RULES.md and LEAN.md §3 state it (REVIEW.md); where a row here restates a RULES.md item, that item's status is RULES.md's." Set ONTOLOGY.json `status` back to `"PROPOSED"` and give `status_rule` the same sentence. Change the SIGNATURE Basis R line to "The encoding is PROPOSED here; RULES.md carries the approved encoding (S52)." RULES.md's own header change is correct and stays.

**2. A new claim about L3.** At THEORY.md:421 and GAPS.md:429 (O1): "A standing configuration read at one moment, the change between two records, and the net exchange across the boundary over a window are three different quantities, linked by calculus and a balance law, and not interchangeable."
- *What is wrong:* neither the approved text nor TC-044's "What stays open" has a third quantity (the net exchange across the boundary) or the claim that the quantities are "linked by calculus and a balance law". That clause asserts a structure, a balance law joining L3 to a boundary flux, which no ruling gives. TC-044 says only: "They are different kinds of quantity. One compares two records; the other is read off one configuration." (Item 1 of TC-044's "Where they part".) The sentence appears to come from the pasted direction drafted with another assistant. TC-045 does not list it as such.
- *Fix:* replace the sentence in both places with "They are different kinds of quantity: one compares two records; the other is read off one configuration (TC-044, "What stays open")."

**3. ONTOLOGY.json drops two open items.** At ONTOLOGY.json:1634 (`cell_rulings_2026_10_22.scope`): "D2 (containment, "Idk yet"), D8, D13 and D14 stay open as the approved text section 12 has them."
- *What is wrong:* the old list was "Open: D2, D4, D5, D6, D8, D11, D12, D13, D14, D15". Of those, D4, D5 and D15 were answered (W-054, W-055) and D12 is treated in finding 8. That leaves D6 (the drawing rule: "Its drawing rule stays open", approved §2) and D11 (coverage beside L2, "i'm not sure on 2", which approved §12 lists by name). The new sentence leaves both out, so the reader is told they are closed.
- *Fix:* "D2 (containment, "Idk yet"), D6 (the drawing rule), D8 ("unclear"), D11 (coverage beside L2, "i'm not sure on 2"), D13 and D14 stay open as the approved text has them (§2, §12)."

### Should fix

**4. Provenance of two answers lost in THEORY.md:164 (and SIGNATURE §7).** The text reads: "The surface adds up what arrives by the two arms (W-097: "Yes, it adds them"). The records' encoding also carries … (W-098)."
- *What is wrong:* the approved text records W-097 as "the label of a reply button; typed or clicked not shown". CLAUDE.md requires that a click be recorded as a click with its label. The approved text also says that W-098's three choices came from a plan another assistant wrote, were kept "in the session's words", and were accepted by Will's "Ok I accept your objections". The carrier drops both qualifications. The same line adds "Whether this cast is a law or part of the conjecture is not decided." That sentence is in neither the approved text nor TC-044; it is the agent's judgment on Will's word "law".
- *Fix:* write "Asked whether the surface adds what arrives by the two arms, Will answered "Yes, it adds them" (the label of a reply button; typed or clicked not shown; W-097)". Write "… even split between the two arms: choices from a plan another assistant wrote, kept by a session in its words, which Will accepted ("Ok I accept your objections", W-098)". Delete the "law or part of the conjecture" sentence. The approved text already places W-100 under the open conjecture.

**5. Guard holes that leave formal definitions unchecked.** I planted `V = L2 + L3` (or a reversed L3 sign) in a scratch copy, once per form:

| Planted form | Result |
|---|---|
| RULES D8 `` `V x y := x + y` `` | passes the guard, **caught by the register** (CL-118 binds the cell; `check` reports the register stale, and the history rules refuse a rebuild) |
| RULES D7 `` `L3 n W := n <$> (- rawChange W)` `` | passes the guard, caught by the register (bound cell) |
| SIGNATURE Σ-F21 `` `V : ℝ → ℝ → ℝ := (·+·)` `` | **passes every check** (guard, register, proofs, docs) |
| SIGNATURE Σ-F20 `:= n ∘ (fun W => - rawChange W)` | **passes every check** |
| SYNTAX `rawChange W` row, `pure (g − g′)` | not compared (same class) |
| ONTOLOGY.json V node `"plain": "L2 + L3."` | **passes**: ONTOLOGY.json is not a carrier, although #223 lists it as one (decisions.md is not a carrier either) |
| `$$\begin{aligned} V(W) &= L2(W)+L3(W)\end{aligned}$$` | passes (`&` sits between V and =) |
| `*V* = L2 + L3` (Markdown emphasis) | passes (`*` becomes a product before the relation is read) |
| `V(W') = …`, `V_W = …`, `V ≔ …`, `$L_3(W) = n(…t − …t′)$` | pass |
| `V is the sum of L2 and L3` | passes (prose) |
| reversed `L2 + L3 = V`; `\mathrm{V}(W) = …`; Σ-F21 plain cell `V = L2 + L3.`; plain `V = L2 + L3` | caught |

The reversed equation is caught only because "L3 = V" is read as an L3 equation. That is luck, not design.
- *What matters:* SIGNATURE's typed definitions of V and L3 are the formal statement in a companion document, and nothing binds them. A change to the typed cell alone leaves SIGNATURE contradicting itself, and no check sees it. ONTOLOGY.json is in #223's scope but outside the guard.
- *Smallest fix:* add ONTOLOGY.json to `CARRIERS`, reading its string values as lines. Add a short `EXACT` table to `check_state_law.py`: SIGNATURE.md must contain `` `V : ℝ → ℝ → ℝ := (·×·)` `` and `` `L3 : Normalization → Window → Option [−1,1] := n ∘ rawChange` `` exactly once each, and SYNTAX.md must contain `pure (g′ − g)` exactly once, with the remedy message naming them as the encoding's spelling of the approved formulas. In `prepare`, drop `&` and map `≔` to `=`, and strip `*`/`_` emphasis that wraps V, L2 or L3 before `*` becomes a product. RULES D7 and D8 need nothing more, because the register binds them. Note the holes in the docstring.

**6. History condensed rather than kept, and earlier agent-written labels removed.** Comparing old and new text sentence by sentence, many ended October sentences are gone from their place and survive only as a summary paragraph. The per-document tables give the old words "abridged" and point to git. Substantive cases:
- THEORY §3: TC-023's dated qualification of 2026-10-27 (the "three kinds of place" paragraph) is replaced by one summary sentence.
- THEORY §3: TC-026's record of the reading put to Will for W-054 ("is whatever moves cells toward a target pattern and back to it when disturbed, and is not itself a cell") is cut to the two words "moves cells".
- THEORY §1, §3, §4 and §10, SIGNATURE Σ-C1 and Σ-S15, RULES §E1, and ONTOLOGY.md: dated notes labelled "agent-written, session `62d1a55c`" or "Note 2026-11-13 (agent-written; tracker #137, #212)" are merged into new unlabelled prose, which loses who wrote them.
- ONTOLOGY.json `Agent.referent_note`: Will's D15 quotation "i don't know these things." is dropped.
- GAPS G11: "Reading sent back as Q5a" is the record of what was put to Will before his "your recommendation is correct". Its formula line is rewritten into words. G12, G13 and G16's "RULED, not ratified:" statements, the session's record of the rulings, are reworded too.

The brief's standard is that every removed sentence reappears marked or is listed with a reason. The tables list each passage, but with abridged old words, and the "No exemption" rule of #220 forced the rewrites of the question and ruling records.
- *Fix:* append the exact old passages, grouped by file, with the date and the ruling that ended each, to one history file outside the guard's carriers (for example `theory/history/CARRIERS-superseded-20261114.md`, in the TC-029 manner). Point to it from each per-document table. Restore the removed "(agent-written, session …)" labels beside the History paragraphs that now carry those notes' content. Restore "i don't know these things." (D15) in `Agent.referent_note`.

**7. Stale current statements left in ONTOLOGY.json.**
- Line 442, `Agent.name_status`: "Current meaning follows W-008 and S54". W-008 is history by the file's own `referent_note`. Fix: "Current meaning follows W-054 (TC-044's words under W-105) and S54; W-008 is history."
- Line 142, the `Expression` node: `plain` still reads "How content manifests relative to A at a moment; the unit the model maps". Fix: "What sits at a cell (W-093); not a unit. History: "How content manifests relative to A at a moment; the unit the model maps" (no content, W-105)."
- Line 1152, the `compatibilityOf` status_note: "read from the cell's departure at its current height". "Current height" belongs to the travelling picture. Fix: "at the cell's height" (as I34 was fixed).

**8. How D12 is cited (brief item 6).** ONTOLOGY.json:1634 says D12 "is answered by W-082, as the project's working agreement records it (CLAUDE.md, "What activation means")".
- *Whether it is supported:* yes. CLAUDE.md says "The old open question "directedness toward A or intensity" is answered by this ruling, not open". W-082's approval row scope says "Supersedes, as Will's latest word on L2's meaning, any earlier record that treats that meaning as open". W-083's scope says "Given, not an open question (Will's instruction of 2026-10-30)".
- *What is wrong:* a theory carrier should cite the approval rows, not the working agreement. It should also say what TC-020 says, that D12 "was listed by the lead session and not put to Will". "Answered" is therefore a reading under W-082, not his answer to that question.
- *Fix:* "D12 (directedness toward A, or intensity; listed by the lead session and not put to Will, TC-020) is not open: W-082, whose approval row is recorded as superseding "any earlier record that treats that meaning as open", with W-083 ("Given, not an open question"); CLAUDE.md, "What activation means", records the same."

**9. GAPS O7 leaves out one open item.** At GAPS.md:435, O7 lists containment, two cells at one point, cell size and a cell with activation 0. Approved §12 also lists "coverage beside L2 ("i'm not sure on 2")". Fix: add it to O7. THEORY §3's sentence of open items should then match too.

**10. LEAN.md:24 reads as if the approved results were candidates.** The text: "the six proved results of W-103 are theorems under stated encodings (`Trunk`, …), candidate records that adopt nothing". The six statements are in the approved text (W-103), none of them a law; only the Lean modules and the records are candidate encodings. Fix: "the six proved results are in the approved text (W-103) as theorems under the encodings stated with them, none a law; the Lean modules that carry them (`Trunk`, …) are candidate encodings that adopt nothing".

### Notes

- **N1.** The tracker #221 pointer ("the candidate record on V as a projection") points at a record that is on the head branch, not on `main`. Commit `33261975` calls it "the reading V as a shadow". At merge, cite it by its C- id and file name.
- **N2.** The diagram in ONTOLOGY.md now has the nodes IF, ES, QB and the edge `sitsAt`, which ONTOLOGY.json lacks. The page still says the JSON is its machine-readable version, with 42/54/34. Either add them to the JSON or say on the page that the diagram has three nodes the JSON does not.
- **N3.** The W-101 paraphrase ""fixed" in the physics sense is/as a coordinate transformation" (RULES header, SIGNATURE Σ-S9, ONTOLOGY Cell) restates his caution as a definition. Quoting him, as THEORY does, is safer. decisions.md set the precedent.
- **N4.** TC-045's `touches:` omits `theory/CLAIMS.jsonl`, `theory/changes/README.md` and `records/runs/INDEX.md`. Its "Register" section covers the first.
- **N5.** RESULTS says "`git diff main -- …` is empty". Today that is true against both `5cbe6e17` and `719ba0a4`. Write the commit, not "main".

## Brief items, briefly

1. **New claims:** findings 1, 2 and 4 (the cast sentence). I found no L2-as-magnitude-read-off-the-cone wording (the "activation is its magnitude" lines restate approved §3), no cosine, no density matrix, no adopted shadow landing and no "A receives nothing". Ended items still stated as current: finding 7. Everything else I sampled (cells travelling, "expression" = "cell", content, the cylinder, the angle test) is marked.
2. **History:** finding 6.
3. **Quotations:** I checked W-082, W-083, W-090, W-092, W-093, W-095, W-100, W-101, W-104 and W-105 as quoted in the new text against APPROVALS and CURRENT-POSITION; all are exact. Provenance problems: findings 4 and 6 (D15).
4. **Guard:** finding 5.
5. **O1–O8 and THEORY §11:** findings 2 and 9. O2–O6 and O8 are in the approved text's or TC-044's words, with no pick. The #221 pointer is only a pointer (N1).
6. **D12:** finding 8.
7. **Bound cells:** clear enough. T10's plain cell begins "History."; §E and §8 are archived at their heads, and the 2026-11-14 notes add W-090. E4's content-identity bullet is marked only by the note at the head of E4, but it sits inside archived §E, so it is marked twice over. A13 is the weakest: its plain cell says tilt is "kept as a quantity only, with no meaning", which is adequate because the range [45°, 90°) only restates "on or outside the cone, below A's level". I did not judge the rewording (tracker #224).
8. **TC-045:** accurate against the diff for the carriers. The approved text is confirmed unchanged. Gaps: N4, and it does not name finding 2's sentence as coming from the pasted direction.
9. **Checks:** all confirmed (above).

## What I did not check

- I did not build Lean, since no Lean file changed. I did not compare THEORY.md's archived §8 and §11 bodies line by line beyond confirming that their archive notes are intact.
- I did not read every one of the roughly 290 old fragments the sentence comparison flagged. I read THEORY's list in full and the quoted fragments of the others.
- I did not review `tools/*.py` beyond what the diff shows they produced, and I did not rerun #220's own unit tests apart from `check_all`'s lanes.
- I did not judge the wording against Will's intent (W-105).

STATUS #223-R: hold: three must-fix (status promoted from S52 to SIGNATURE/SYNTAX/ONTOLOGY; new "linked by calculus and a balance law" claim in THEORY §11 and GAPS O1; D6 and D11 dropped from ONTOLOGY.json's open list); seven should-fix; five notes
