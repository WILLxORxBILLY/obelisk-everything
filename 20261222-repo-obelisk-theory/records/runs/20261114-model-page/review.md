# Review: TC-044 as applied in 887ee79d (tracker #219)

Reviewer: starscream (independent; the author was alpha-trion). 2026-11-14.
Commit reviewed: `887ee79d` on `claude/head-b7231f99-20261113`. Base: `ee1019ab` (main). All files were read from git objects (`git show 887ee79d:...`), not from the working copy.

**Verdict: pass with changes (5 findings: none must-fix, 2 should-fix, 3 notes).**

## What I reproduced

- **Item 1, byte for byte.** I applied `records/runs/20261114-model-page/PROPOSED-CHANGES.diff` (as committed in `85689159`, unchanged at `887ee79d`) with `patch` to `theory/CURRENT-POSITION.md` at `ee1019ab`. It applied cleanly, with no fuzz or offset. The result is `cmp`-identical to the file at `887ee79d`. The sha256 values match TC-044's (`fcd1fac6...` before, `02b63518...` after). `CURRENT-POSITION.md` is the same at `ee1019ab` and `85689159`. **Pass.**
- **Quotations.** Every quotation of Will in the new paragraph is an exact substring of the `quotes` field of its ledger row, and each row is `owner_statement` and typed: rows 517 (`msg-844`, 2026-11-13, opens "Also"), 541 (`msg-3652`, 2026-11-14), 542 (`msg-3722`, 2026-11-14) and 549 (`msg-7751`, 2026-11-14). The dates are right. None of them is a paste or another assistant's wording.
- **APPROVALS.jsonl.** The file went from 150 rows to 151, with the key order kept. Only W-017, W-024, W-095, W-099 and W-103 changed, and in each only `binding` changed, as a strict append (the old string is a prefix of the new). W-105 is new. Its `verbatim` is an exact prefix of row 558's quote. Its `input` and `binding` label the reading as the head's.
- **Archive.** All eight archived lines in `theory/history/CURRENT-POSITION-superseded.md` equal the base lines 25, 37, 65, 267, 275, 281, 305 and 307 exactly (checked by script). The block's form follows TC-036 to TC-038: a dated header, the authority, a "Lines not listed" sentence, and each line in a fenced block. **Pass.**
- **Register.** I cloned the repository into my scratchpad and checked out `887ee79d`, with `main` set to `ee1019ab`. There `claims_register.py check` reports only the three expected new refused entries, with no binding or history error. I then ran `build` in that clone only; it reported no history errors.
  - CL-215, CL-022, CL-222, CL-228, CL-240 and CL-225 retire to CL-245 and CL-247 to CL-251 under W-105.
  - The new paragraph mints CL-246 under W-105.
  - CL-231 stays retired with `successor_id` CL-240 and `successor_approval` W-103: a retired row is copied as recorded. The chain CL-231 → CL-240 → CL-250 therefore survives.
  - CL-011 and CL-184 are held against the refused agent line, still pointing at CL-194.

## Findings

**1. Should-fix. `theory/APPROVALS.jsonl` W-054 and W-050, and `CURRENT-POSITION.md` line 39.** The approved text still says "Will answered "3" on 2026-10-29, choosing this reading (W-054)". "This reading" now means "drives what is expressed across cells", but the reading he chose said "moves cells" (W-054's `scope` quotes the option as put to him). Likewise "Nothing here says how what is expressed at cells changes (W-050)" and "The theory itself does not say how what is expressed at cells changes. [W-050]" cite W-050 for a silence he was never asked about. His "The second" answered whether the theory should say how cells move. W-105's binding admits the change ("W-054's reading otherwise unchanged"), but neither W-054 nor W-050 got a dated note, although they are the two rows whose cited content changed most. The rows that did get notes (W-017, W-024) changed less.
*Fix (records only, no theory text):*
- Append to W-054's `binding`: "*Note 2026-11-14 (agent-written; tracker #219):* the reading he chose said "moves cells"; under W-105 (TC-044) the approved text reads "drives what is expressed across cells", and its "choosing this reading" now refers to that rewording, the session's, not to the words he was shown. See W-105."
- Append to W-050's `binding`: "*Note 2026-11-14 (agent-written; tracker #219):* he chose silence on how cells move; under W-105 (TC-044) the approved text cites this row for silence on how what is expressed at cells changes, the session's rewording. See W-105."
- When the agent line is settled through the declared-rewording path, the tail could read "choosing this reading as then worded, with "moves cells" (W-054; reworded under W-105)". That is theory text, so only on his word.

**2. Should-fix. `CURRENT-POSITION.md` line 269, the W-095 note, TC-044, the FORMAL-STATEMENT E1 note and the PANEL-BRIEF note: "This is his intended meaning of absorption, work done on the interior, and not a stipulated law".** Taken plainly, the first half over-reads him. "his intended meaning of absorption as work done on the interior" is the wording of the other assistant's review (row 553, item 6, an `owner_paste`). His own typed word on this very sentence is "this was me trying to LARP. i'm not trying to create my own physics here ..." (row 549). That disowns the sentence as role-play and does not affirm a meaning. "Not a stipulated law" is supported by row 549. "His intended meaning" is supported only by a forwarded text in another voice. The citation "(his sentence of 2026-11-14 in section 2)" supports only the second half. The W-095 note quotes "this was me trying to LARP." but never says where "intended meaning" came from.
*Fix (records):* append to W-095's note, and add to TC-044's "Approvals": ""his intended meaning of absorption, work done on the interior" is the wording of the review he forwarded on 2026-11-14 (ledger dec-20261114-b7231f99-msg-8087, row 553, item 6; another assistant's text, sent as it stood), not his typed words; his own typed word of this sentence is "this was me trying to LARP." (row 549)."
*Theory text (only on his word):* "This is not a stipulated law: of it he wrote on 2026-11-14 "this was me trying to LARP. i'm not trying to create my own physics here ..."". Whether the absorption reading is kept is then a question of substance for him, not of wording.

**3. Note. `CURRENT-POSITION.md` line 277: "As reviewed on 2026-11-14: the boundary extends to A without an imposed cutoff. Whether the incident flux or any field vanishes at A remains to be derived."** This passes the brief's test. It does not claim that A receives nothing, and "L1" appears only to disclaim its use. "No imposed cutoff" keeps W-099's "no arbitrary cutoff distance". But "As reviewed" names no reviewer, and the two sentences are the forwarded review's item 1 almost word for word ("physical field" became "any field"). *Fix:* in W-099's note (or W-105's binding) add "the two sentences follow item 1 of the review forwarded on 2026-11-14 (row 553), another assistant's wording".

**4. Note. `CURRENT-POSITION.md` line 29, the new paragraph.** It chooses no law, and no quotation is altered. Two framings are the session's and go slightly past his words:
- "and, of the boundary," puts in front of the cone's boundary his general remark about systems ("in systems wherever you look there are boundaries that form naturally").
- "is to be derived ... and then tested" strengthens his "i will be guided by the way things work in the natural world".

W-105's binding labels both as the session's, which is adequate. One step goes further: TC-044's "After" and the topics in `current.md` and `decisions.md` say "the inside of the cone is an interior field" and "the boundary (one that forms naturally)". His "quasi boundary (what you had been referring to as surface)" supports the first, but the page itself holds "What the inside holds" back as his (section 7). *Fix:* none required in the approved text. In TC-044's "After", prefer "the interior field, bounded where the surface was ('what you had been referring to as surface')".

**5. Note. Minor bookkeeping.**
- (a) Removing CL-231's succession entry loses no record. The register keeps CL-231 → CL-240 (I confirmed this by building in a scratch clone). Keeping the entry would raise "Invalid claim succession", because its `to_text` no longer exists, and re-pointing it would overwrite a retired row's successor. Removal is right, but the bindings file should say so. *Fix:* add one sentence to TC-044's "Approvals" or "Verification": "CL-231's succession entry (to CL-240, W-103) is removed because its successor words are gone; the register keeps CL-231's successor_id CL-240, and CL-240 now retires to the W-105 line."
- (b) The `to_text` edits for CL-011 and CL-184 are needed (otherwise there is no match). They keep `approval: S54` and the old reason, which is acceptable for a held succession.
- (c) TC-044 has the typo "**A.**Your" (missing space).
- (d) PANEL-BRIEF's table row still heads its claim column "A itself receives nothing". The ruling-column note says the claim is no longer carried, but a reader of the first column sees the old claim. Consider striking it through or prefixing "(history)".
- (e) `records/runs/INDEX.md` was regenerated with folders from #217 and #218. That is harmless but outside TC-044's scope.

## What I did not check

- That draft 2 and the diff were actually sent to Will at about 14:21Z. The transcript is not in the repository; I relied on the record.
- Whether row 558 is his word to apply. That is the head's reading, and it is labelled as such.
- The Lean build. No Lean file changed.
- `make check`.
- The seven formal carriers (#223).
- The declared-rewording guard work (row `msg-8643`).
- Ledger rows beyond those cited.

STATUS #219-R: pass with changes (5 findings: 2 should-fix, 3 notes; none must-fix before main)
