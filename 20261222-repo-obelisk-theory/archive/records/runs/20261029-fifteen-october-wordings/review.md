# Review: TC-028, Will's four 15 October wordings reach the carriers

tracker #105. Reviewer: starscream. Owner: alpha-trion (carriers, register notes, contract block); head (register fix, re-pins, index row, W-067-tc, test_research patch). Reviewed commit **7b4f9263244eaa1ab42b0a256355ad26ee271f53** on `claude/obelisk-head-handover-a8d468`. Date 2026-10-29. Read-only except this file; nothing committed; the builder was not run.

## Verdict: PASS WITH FIXES

The carrier edits are exact, the scope is right, and every check reproduces as stated. The fixes are all in what describes the change. Two of them matter: the plain-words gloss of change 1 in WILL-TABLE.md says more than the sentence and is false in one case, and TC-028/RESULTS.md still describe the state before the head's register fix. No carrier line needs to change.

## What I reproduced

- **Fidelity.** I stripped the trailing `*Applied 2026-10-29 …*` note and compared each carrier with the register statement and with `rules_on.wording` in APPROVALS. They are byte-equal for RULES 163 (CL-180/W-004), RULES 121 (CL-156/W-009) and THEORY 379 (CL-189/W-006). THEORY 337–343 is the CL-187/W-011 list with "energy;" gone, in list layout, with `$L2$`. The diff touches only those lines plus the notes, and no line moves.
- **The three things dropped from line 163** (the "G29" label and bold type, "S49 said only …", the SECTION2-DRAFT.md pointer) are covered by the ruling. CL-180's `revised_from` is the whole old line, and the approved wording is the whole replacement, so W-004's "recommended revision" replaced the line in full. One caveat: the 15 October proposal message is not on this machine, so I cannot confirm that Will saw the dropped sentences next to the new ones. The dropped caveat still stands at its source: S49 in `theory/current-source/RULINGS.jsonl` reads "This is a placement, not a claim of independence." Nothing in meaning, shape, number or proof changes.
- **Completeness of "four".** I listed every register row whose `carrier_note` says "predates the revision". CL-184 and CL-011 (W-007, W-008) are retired and succeeded through S54 (CL-194). C-001 and C-008 (W-012, W-013) have no carrier. CL-005, CL-022 and CL-038 are 22 October rows handled by TC-020 notes. So the four are the complete set of live 15 October rows whose carriers were never edited.
- **Register.**
  - `check --statements`: FAIL, 59 differences (0/0/1/21/0/9/0/0/28), differences sha256 `619261b7c3d94a535b986b9f7f5f2042cb0c4faef8ccd66fc42ae8b44179ff9c`, register `78381bdc…`, committed map `8289e40e…`, rebuild map `46e3d877…`. These match `KNOWN_*` in test_claims_register.py and `REGISTER_SNAPSHOT` in check_all.py.
  - `--citations`: PASS. Plain `check`: "stale" only, with no index or ruling error.
- **Check-script suite:** 21 failed / 114 passed / 76 subtests. The failing set is identical, name for name, to `outputs/01-failing-before.txt`.
- **Research contract:**
  - THEORY.md sha256 is `cedbdd70…`, which equals `tc028Refresh.theorySha256.successor`.
  - `check_research.mjs` (run with OBELISK_NODE_MODULES and the loader hook through NODE_OPTIONS) shows only the 9 baseline errors, and pinnedDocuments is 119 / `b76c1301…`.
  - `node --test test_research.mjs`: 15/16, and the one failure is the pre-existing CLI test.
- **Adversarial cases, on scratch copies.**
  - (a) I changed RULES 163 "more than a right angle" to "less than". `check --statements` exits 2 (INCOMPLETE): the recomputed key pins the carrier text.
  - (b) I put "energy" back into the §9 list. `check_research` reports "Theory section changed: 9." and "THEORY.md sha256 differs from tc028Refresh". Both guards bite.
- **Research observation (point 6).** It is correct. D12 is `⟨x_q,x_p⟩ + (1−h_q)(1−h_p)`. For two cells half a turn apart this is `−r r′ + d d′`, with d = 1−h.
  - At A's level (d = 0) it is `−r r′ < 0`, so Will's sentence is true as worded.
  - Below that level, with both cells on the surface (r = d, r′ = d′; allowed by A13 "on or beyond"), it is exactly 0. D13 is strict, so the two cells do not oppose.
  - The TC-020 note on RULES 162 ("at any height … more than a right angle") is therefore overstated. Changing it changes theory text, so leaving it unapplied and listing it for the head is correct. It needs to reach Will's list (tracker #106 or a question), not stay a footnote.

## Findings, ranked

**M1 (medium): WILL-TABLE row 1, "What it means", says more than the sentence, and it is false in one case.**
- **What the table says.** "Same fact: two places on opposite sides of the axis, seen from the point at the top of the cone, are more than a right angle apart."
- **What the sentence says.** It is limited to A's own level, and that limit is gone from the gloss.
- **Why it is false.** As a general statement it fails for two cells both on the cone's surface (exactly a right angle; see point 6 above).
- **What the table leaves out.** It never mentions the unchanged note directly above the sentence: by Will's 22 October ruling, nothing sits at that level.
- **A smaller instance in TC-028.** Its "picture" says "Here is what its sentence says" but draws cells at height 0.5, which is TC-020's reading, not the sentence's level.
- **Fix: replace the row 1 cell with:**
  > The same fact, in the words you chose, without the bold type and without an internal label. In a picture: stand at the point at the top of the cone and look at two places at that same height, on opposite sides of the axis; the two lines from you to them open wider than a right angle. "The pole placement" is your 12 October ruling that puts global, output, local and input a quarter turn apart around the axis. The note just above this sentence is unchanged: by your words of 22 October, "sliding straight out would constitute another A altogether", nothing sits at that height, and the note says the fact still holds lower down.

  The head decides whether to add the point 6 correction ("lower down, if both places sit exactly on the cone's surface, the angle is exactly a right angle, not wider") here or as its own question. Either way, the table must not assert the general version.
- **In TC-028**, retitle the picture "what the 22 October note says, lower down" or add one line saying so.

**M2 (medium): TC-028 and RESULTS.md describe the state before the head's register fix, and they are the record of what landed.**
- **Stale statements in TC-028:**
  - "not committed by the owner";
  - "No statement, status, approval, key or `carrier_note` was edited" (the four keys were changed);
  - the check "reports INCOMPLETE … That fix is the head's to decide";
  - "until it is added, `check` reports TC-028 missing";
  - "W-067 has `tc: null`";
  - "test_research.mjs needs `'tc028Refresh'`";
  - "Tests run: after … 39 failed / 98 passed; 14/16".
- **Stale statements in RESULTS.md:** "In plain words" and the pins table ("not re-pinned").
- **The comments.** The comments in test_claims_register.py and check_all.py stack "NOT re-pinned" on top of "re-pinned". They can be read in order, but they contradict each other.
- **Fix:**
  - Add a dated "Applied by the head (7b4f926)" section to TC-028. It should list the builder change, the four key changes old → new (CL-156 `95743c92…→a3f2b401…`, CL-180 `4616f957…→18e4201d…`, CL-187 `846a34bd…→eb252a22…`, CL-189 `0b394346…→27686549…`), the index row, the W-067-tc row, the test_research line, and the final results (59 / `619261b7…`; 21/114, same 21; 15/16).
  - Add the same short addendum to RESULTS.md.
  - Trim the "NOT re-pinned" sentences from the two code comments, or mark them "superseded below".
- **This is bookkeeping, not meaning.** The key recompute and the one-condition builder widening change no statement, status or approval. The builder's internal scope string "encoding choice, marked not ruled" does not reach the register (0 occurrences). Case (a) shows the key still pins the carrier text. So it falls within W-066's "check configuration such as re-pins". One gap: the register rows themselves carry no trace of the key change, so TC-028 is where it must be written.

**L1: The four dated notes are new sentences in the theory text, and WILL-TABLE does not show them.**
- Will asked for "every changed sentence before and after". The table only describes the notes ("a short dated note: 'Applied 2026-10-29', followed by your 15 October words").
- The W-011 note also says "'energy' is no longer in this list", and the W-006 note says "the sentence that followed here is removed".
- **Fix:** add the four notes word for word, as a row or a short list under the table, each marked "(before: nothing)".

**L2: The WILL-TABLE bullet on the line below change 4 misquotes it and misses the point.**
- Line 122 says "is likewise ADDED". It does not say "not ruled".
- What Will needs to know is that "likewise" now points back at a line that no longer says added.
- **Fix: replace the bullet with:**
  > The line just below change 4 is from 22 October and is about cells. It says the newer bookkeeping words for cells ("drew in", "tilt rose", "turned") are "likewise ADDED", meaning added and not yet ruled by you. "Likewise" pointed at the line above, which after change 4 no longer says added. Your 15 October words came before cells, so they do not cover the cell words. The clean-up will bring this line to you on its own.

**L3: WILL-TABLE row 2 does not say what the removed aside said.**
- Will may read the removal as a qualification lost.
- **Fix: replace the row 2 meaning cell with:**
  > The aside is gone, as in the wording you chose. It repeated a caution from your 12 October ruling on where the four poles sit: "This is a placement, not a claim of independence." That caution still stands in the ruling itself.

**L4 (cosmetic, no fix needed):** `checkedDocuments.atCommit` is `e6e65f3`, but count 119 includes TC-028, which first exists at 7b4f926. The note explains this, and a commit cannot name itself.

## The two narrower readings (point 2)

Both are right, and neither needs a question to Will now.
- **"Energy."** W-011's wording, the register statement and CURRENT-POSITION §5 all take energy out of the list only. Lines 346 and 348 are other approved rows that W-011 did not rule on, and removing "energy" from the list does not contradict the density sentence.
- **Line 122.** It is TC-020's text about cells, written a week after W-009. Rewording it would be a theory edit the head may not make alone (W-066).
- Both are correctly listed under "does not decide" and in the table. The line 122 "likewise" now dangles, and it belongs in tracker #106's queue for Will (see L2).

## What I did not check

- The 15 October Hermes exchange (not on this machine); I relied on the APPROVALS fields, as the owner did.
- Lean: no `.lean` file is in the diff, and I did not build.
- `python -m pytest package/tests` and a full `check_all.py` run (no package file changed).
- The rendered HTML of THEORY line 344 (I assume the two-space-indented note renders as a continuation of the last list item).
- The S-number and quotation provenance of the S49 text beyond `current-source/RULINGS.jsonl` row S49.
- That the remaining 15 October rulings (W-001 to W-003, W-005, W-010) are plain approvals with matching carriers. I checked only rows that carry a "predates the revision" note.
