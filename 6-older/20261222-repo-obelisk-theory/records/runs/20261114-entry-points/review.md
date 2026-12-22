# Review: the entry points state the current model (tracker #228)

Reviewer: starscream (independent; not the owner). Reviewed commit `9df29e18` on branch `worktree-agent-a07f45bf7ad55036b`, the whole change being `git diff 5b0c7141 9df29e18`. I worked read-only in the owner's worktree. All experiments ran in a scratch clone at `9df29e18` (`.../scratchpad/r228/clone`, with `.arkenos/` and `.github/scripts/node_modules` copied in using `cp -cR`). Nothing was downloaded or installed, and I fixed nothing.

**Verdict: pass with changes (11 findings: 2 must-fix, 6 should-fix, 3 notes).** Most of the restatement is faithful. Every quotation attributed to Will that I checked is verbatim, and every bracketed key exists. The rule files change no rule, role, permission, lead paragraph or activation text. `CURRENT.md` re-renders byte for byte. The older STATUS notices and the October checkpoint are byte-identical to before. Two things must change before merge. First, the statement calls ten candidate records "proved", and four of them are open. Second, the "three kinds" sentence in AGENTS.md and in the operating state is a working rule, wider than the approved text and drawn from a forwarded assistant's text, placed in a rule file under a brief that allowed only pointers and current-state statements there.

## Findings

### 1. must-fix: candidate records called "proved" that are open
`theory/current.md` line 28 (the "What is proved" paragraph) says: "Further results proved since (candidate records C-079, C-080 and C-086 to C-095) are proved under their own encodings and adopted by nothing."
- C-089, C-091, C-094 and C-095 have `status: open` in `theory/conjectures/`. C-094 is a scratch study. C-093 is `proved` with `lean: []`, so it is a paper proof, not a Lean build.
- C-079 and C-080 are not "since": W-103 names them as the records behind items 1 to 3 ("(C-080, with C-079)").
- `STATUS.md`'s new top section says the reverse: "ten candidate records, C-086 to C-095, are open, none adopted". Six of the ten carry `status: proved`.

So the two entry pages contradict each other, and neither matches the records. **A fix must** state the status record by record, or say "candidate records C-086 to C-095, some proved (Lean or paper, as each record says), some open; none adopted". It must drop C-079 and C-080 from "since", and make STATUS agree.

### 2. must-fix: a working rule, not a pointer, put into AGENTS.md and the operating state
The new first bullet of `AGENTS.md` (line 3), the operating-state direction `direction-same-page-current-model-20261114`, and therefore `CURRENT.md` line 47 say: "Three kinds of statement are kept apart: what the things are is Will's, in his sentences only. What follows is proved … How the things behave is derived from how such things work in nature and tested, and nobody picks a law." The operating state cites "(W-105)" for this.

- **Where the framing comes from.** It is the forwarded Gemini text inside Will's message of 2026-11-14 18:40Z (head transcript line 9620): "Your 3-tier authority split (1. Yours: intended ontology/meaning; 2. Proved …; 3. Nature's … never chosen by decree or blocked by approval gates)". That is another assistant's wording. Will's own typed lines in that message are "we need the whole repo to be on the same page and not regressive and entropic", "you know exactly what the fuck i mean too. here is the latest from gemini chat", and the closing sentence about the breakthroughs.
- **What W-105 supports.** The approved text (CURRENT-POSITION line 29, W-105 binding) supports something narrower: these sentences say what the things are; how the two fields and the boundary behave is to be derived from the natural world and tested; "No law of either field or of the boundary is chosen."
- **"Nobody picks a law" is wider.** It covers every law and every person, Will included. His correction of 2026-11-11 (`dec-20261111-law-of-dynamics-is-not-a-pick`) rejects a law being put to him, or settled, as a pick. W-100 is his own "there is only the law that …".
- **"In his sentences only" contradicts the approved text and the statement itself.** Much of the approved text is approved session wording, not his sentences: S49's cone, the W-093 question he answered "1st", the W-054 agent reading.
- **Where it sits.** AGENTS.md is a rule file and governs where it conflicts with CLAUDE.md. The brief limited rule files to pointers and current-state statements.

**A fix must** do one of two things. (a) Reword it in all three places as a current-state restatement scoped like CURRENT-POSITION line 29 and the 2026-11-11 direction ("the approved text says … no law of either field or of the boundary is chosen; a law of dynamics is not put to Will as a pick"), and label the three-way arrangement as the session's arrangement of the approved text. Or (b) take the general rule to Will as a question, in plain words. "Only his sentences say it" must go in either case.

### 3. should-fix: "the boundary is not an object" is not in the approved text
`theory/current.md` line 20, item 4 heading. The source is `PAGE-DRAFT.md` item 6, an agent heading over Will's question "doesn't "surface" connote a physical object in space? …". It was a question, and W-105 / TC-044 did not carry it. The brief says the page draft is an index and the approved text wins. **A fix must** drop the clause or mark it as the page's reading of his question.

### 4. should-fix: W-100 moved out of its open-conjecture setting
Item 5 (line 21) lists W-100 under "What the things are" with a declarative heading. The approved text carries it inside "The surface — open conjecture". W-100's binding says: "Not decided by this row: whether the sentence is a law of the theory or a part of the open conjecture beside which it stands". The heading also turns "the points in expressionspace are cones which must cast" into "Each point outside casts", which drops "are cones". **A fix must** say that the sentence stands in the open-conjecture subsection and that its standing (law or part of the conjecture) is not decided.

### 5. should-fix: omissions that would mislead a cold reader
The statement never mentions:
- the three primitive axes (material/constitutive, local/global, input/output; C04) or the pole placement (S49);
- departure: "Distance beyond the cone's surface is the cell's departure", d = r − (1 − h), "Departure measures compatibility" (S49, S51; CURRENT-POSITION lines 53 and 67);
- moments "in order and nothing more … not a fourth axis" (S46).

At the same time the superseded list names "the fixity of the height withdrawn for the departure ray" as history. A reader can conclude that departure went too, when it is current and unchanged as a formula. Smaller gaps: H1, the incompatible-pairing rule checked first (S44), "including fewer than two records" under Unsigned, and "Windows are cut at every change of L1". **A fix must** add one line each for the axes, departure and moments.

### 6. should-fix: the checkpoint guard can be satisfied by a hidden copy
`.github/scripts/check_research.mjs` lines 178–183. Plants in the scratch clone:

| Plant | Result |
|---|---|
| One character changed inside the checkpoint | FAIL, as it must |
| Checkpoint moved to the top | PASS |
| A second "## Current planning state" with other text above it | FAIL, a correct failure but a misleading message |
| Heading deleted | FAIL, as it must |
| An exact copy of the 1,784 bytes placed above, then the visible checkpoint edited to "**Decided.**" | **PASS** |
| The copy hidden inside an HTML comment at the top, then the visible checkpoint deleted | **PASS** |

`indexOf` takes the first occurrence, so a planted copy satisfies the check. The old byte-0 check could not be passed by a hidden copy. `node --test .github/scripts/test_research.mjs` runs 18 of 18 and passes, and `check_research.mjs` passes on the commit. **A fix must** require exactly one occurrence of the heading, not inside a comment, and preferably pin the history heading line that now precedes it. Add the two plants as mutation tests.

### 7. should-fix: AGENTS.md marks a whole section "history", standing bullets included
The AGENTS.md section is renamed "## State on 2026-11-10 (history)" and given a note that "that statement and theory/CURRENT-POSITION.md govern".
- The section still holds standing facts: `research/handoffs/` "is held, not adopted"; where Will's 7–9 November rulings live; what `research/history/` covers; his relayed "a law of motion can most fucking certainly be part of obelisk."
- The only stale item was the map bullet, which is now separately marked.
- The note also gives the agent-written statement governing standing beside the approved text. The statement says of itself that the approved text governs.

**A fix must** mark only the map bullet as history, and say that the approved text governs.

### 8. should-fix: the walk missed a rule-text conflict, which needs Will's word
`CLAUDE.md` line 120, principle 3: "e.g. 2026-10-22: Will agreed content identity need not fix height; carriers and Lean still encode universal fixity — do not present that stale encoding as the current decision". Under W-090 and W-105 (a cell is the same point at every moment; no content) this example now points the wrong way, and it is rule text the owner may not edit. RESULTS' "Found and left" does not list it. **A fix must** add it there as a rule-text item for Will (a plain-words question when the head asks). It must not be edited.

### 9. note: quotation marks around words that are not Will's
The statement's header says "Words in quotation marks are Will's". These quoted words are not:
- "the same point at every moment" (line 41): the session's wording under W-105;
- "Zero net change is a valid reading." (line 26): approved S29 prose, not his typed words;
- "opposes" (line 45): the term of the angle-test construction;
- "What stays open": a section title.

Also:
- The W-101 fragment drops his caution ("i want to err on the side of caution calling cells "fixed"") under a heading that asserts fixity.
- The L3 sentence of 13 November ends at "there is no state", with no ellipsis, where the ledger row (`dec-20261113-6594689d-msg-885`) continues. TC-044 does the same.

Either narrow the header ("quotations attributed to Will are his") or mark the others.

### 10. note: two sentences say slightly more than their sources
- Item 7: "Measures along lines from A stay in the repository as quantities only, with no meaning and no constraint [W-091]". W-091 does not say this. It is the agent notes of TC-036 and TC-045 in PROOFS.md and RULES.md ("stay as quantities only, with no meaning or constraint attached"). Cite those.
- Superseded list, storing surface: "W-097 and W-098 are choices for that instrument". The approved text says items 1 to 3 use his choices in the records' encoding. It does not scope W-097 and W-098 themselves to the instrument, and W-097 stays in the surface subsection.
- Operating state and CURRENT.md: "Plain words come before labels in anything put to Will" is wider than CLAUDE.md's rule ("when asking Will a question"; "the rule is about questions put to Will"). The current.md and AGENTS.md wording is right.

### 11. note: STATUS will be stale at merge; evidence row missing
- `main` is now at `fbb6a186`, past `5b0c7141`: #230 is merged (`fbb6a186`) and the #219 fix-forward is merged (`3ec32c13`). "In progress" for #230 and #219 will be wrong when this lands.
- #222, #226, #229 and #230 appear nowhere in the repository at `5b0c7141`, so I could not check their descriptions.
- The operating-state direction cites a ledger row "recorded by the head" that does not exist yet. I checked the quoted words against the head transcript (line 9620) and they are verbatim. The row must be added before merge.
- README's October lead-ins now carry "; history" and "(history; module counts as of then)" inside their bold labels. Their body text is unchanged, but the labels are not byte for byte.

## Checked and found sound

1. **Quotations (1a, by script).** Every quotation attributed to Will is an exact substring of its APPROVALS verbatim (W-029, W-055, W-082, W-083, W-087, W-090, W-091, W-092, W-104) or of CURRENT-POSITION under the cited key (W-100, W-101, W-105). The W-105 sentences, the L3 sentence and the A question are also exact substrings of ledger rows `msg-844`, `msg-3652`, `msg-3722`, `msg-7751`, `msg-885` and `msg-802`. Every bracketed key exists (1c).
2. **Restatement (1b).** Items 1, 2, 3 (cone and height), 6, 7 (first and last sentences), 8, 9, 10, 11 and 12 match CURRENT-POSITION lines 23–31, 63, 73–77, 85, 108, 124–126, 136–138 and 166–191. `check_state_law.py`: 8 carriers, 34 formulas, 0 differing.
3. **"Open, held by him" (1e).** It matches TC-044's "What stays open" in substance on L3, the A question, and all nine items of the nature's list. "What the inside holds" comes from TC-044's note after review and W-091.
4. **Superseded list (1f).** The cylinder (W-092), the angle test (W-091 / TC-036, with W-103's one condition), the tent (W-085 to W-087), activation from cells (W-055), L1 for a distance (W-105), cells that move (W-090, W-093, W-105) and content (W-090, W-105) are each ended by the ruling named. Each "Now:" sentence is the approved text's.
5. **Rule files (3).** All six agent files receive the same added paragraph (one md5 for all six diffs) and nothing else. CLAUDE.md has additions only: a top note and an "Overtaken" line. AGENTS.md has one removed line (the map bullet, re-added marked as history) and its heading renamed. No permission, role, lead or activation text changed. Gemini's "anti-labelism" rule was not introduced.
6. **Generated front page (4).** `operating_state.py check` passes, and `render` leaves `CURRENT.md` unchanged (git clean). No older direction states a superseded picture as current. Line 29 carries a stale commit rule, which is rule matter outside this scope.
7. **STATUS (6).** Everything after "Earlier notices (history)" is byte-identical to the old `STATUS.md`.
8. **theory/README.md (8).** It has one "## Current planning state". Everything from it on is byte-identical to the old file. The new opening says nothing the approved text does not. README's section E line matches W-091 / TC-036.

## Not checked

- `make check`, `check_all.py`, `make pins` and the Lean build: the machine is loaded, and no Lean or theory file changed (`git diff 5b0c7141 9df29e18` touches none).
- The tracker itself, so tracker numbers and the descriptions of #222, #225, #226 and #229 are unverified.
- Pages below the front pages, beyond spot greps of `research/system-spec.md`, `research/registry.json` and the old guide in `theory/current.md`.
- `research/compiler-contract.md` beyond its added note.
- Whether Will's checkpoint instruction ("When we come back to this it should say exactly this") permits putting text above the checkpoint. The bytes are kept; whether the page's opening is covered by his instruction is his call.
