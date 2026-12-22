# tracker #237 and #238; agent-written by starscream; reviewed at 529f2ea9

Independent review of branch `claude/head-d1e4e452-20261114` at `529f2ea9` (three commits over `main` at `98502ed6`: `fb75a861`, `8dc3bb4a`, `529f2ea9`), in the working copy `.claude/worktrees/head-d1e4e452`. I wrote none of the work under review. The three readings `intake-225.md`, `intake-226.md` and `intake-234.md` were used as reference and not re-reviewed. Nothing is adopted by this review. Only this file was written. All scripts and extractions are under the scratch folder `/private/tmp/claude-501/-Users-will--claude-spares-spare-nkXdCZ/d1e4e452-08eb-4903-ad17-9882596e3609/scratchpad/review-head/` (scripts in `scripts/`, the zips in `x49/`, `xthr/` and `xinv/`). Python was run with `-I` and nothing from an archive was executed.

## Verdicts

- **Part 1, the filing (#238): pass.** 3 findings, all notes.
- **Part 2, the intake page (#237): pass with changes.** 12 findings: 3 must-fix, 6 should-fix, 3 notes. The must-fix items are wording on the page Will is to read. Fix them before the page is put to him. Nothing on the page adopts anything, and the bookkeeping claims no more authority than one pasted prompt gives.

---

## Part 1: the filing (#238)

### What I ran (my own scripts, not the owner's)

1. **Zip identity.** `shasum -a 256` on the three zips in `~/Downloads`: `9b5b7c47…c8be`, `cbebb1db…5d89`, `ff87c156…107a`, all as stated. Member counts after extraction: 129, 204 and 54.
2. **Byte comparison** (`scripts/cmp.py`). Every committed file under the three folders (PROVENANCE and CHECKSUMS excluded) was compared with its zip member. For each edited member I took the original and replaced every email-shaped string with `[omitted: email address]` and the handle with `[omitted: account handle]`, then compared the result with the committed bytes.
   - 49–62 folder: 25 identical, 3 edited. All 3 rebuild exactly from the original with the declared replacements: 6 emails each, 0 handle.
   - Thread folder: 78 identical, 6 edited, all 6 exact. Handle replacements: `transcript_verbatim` 4, `turn_043` 4, `turn_045` 1, `node_text` 5, `nodes` 2, for 16 in all. Email replacements: 6 each in `transcript_verbatim`, `turn_053` and `node_text`, for 18 in all.
   - Investigator folder: 50 identical, 0 edited.
   - No committed file lacks a zip member. Every count matches PROVENANCE and `redactions.tsv`. So the only differences are the declared replacements.
3. **The handle.** I took it from the zips by the host-name shape described in the earlier PROVENANCE (`obelisk-fold-study.<handle>.chatgpt.site`). There is one distinct candidate, with 103 occurrences across the three zips. It is never printed.
4. **Scan of all 207 files the three commits add or modify** (`scripts/scan.py`, counts only). Results:
   - Emails: 4, all in `reviewer-scripts/b3_adversarial_225.py`. They are Python matrix products (`x@T.conj`), not addresses.
   - Key-like `sk-…`: 42 matches. Every one is `sk-foundations` or `sk-breakthrough`, inside the words "obelisk-foundations" and "obelisk-breakthrough".
   - Other key shapes (`ghp_`, `AKIA`, `xox?-`, `AIza`, JWT): 0. Phone shapes: 0. Street-address shapes: 0. Secret assignments: 0. Private-key blocks: 0. Signed-URL parameters: 0. Account handle (case-insensitive): 0.
   - Binary files: 0. Files over 8 MiB: 0.
5. **Exclusions.** No `share_*` payload, `original_export`, `query.py`, image or zip is in the diff. The only executables added are the run folders' own scripts.
6. **CHECKSUMS.** `shasum -c` in each folder: 0 failures. There are 28, 84 and 50 lines, covering every committed member. PROVENANCE is not listed, as in the earlier folder's pattern.
7. **New versus duplicate** (`scripts/dedupe.py`, independent of `compare.tsv`).
   - I hashed every file in `founding-archive-20261114/` and `founding-archive-continuation-20261114/`, plus every sha256 named in their PROVENANCE files (the listed-not-committed members and the redacted originals). I then classified all 387 zip members against that set.
   - Result: 162 are new and committed; 8 are new and not committed; 195 are already held; 22 duplicate another member of this intake.
   - The 8 new members not committed are 2 share payloads, 5 portraits and `query.py`. That is exactly PROVENANCE's list, with the stated reasons.
   - No committed member was already held or duplicated. 195 + 22 + 8 = 225 = 101 + 120 + 4, the stated not-committed totals.
8. **Ledger rows 605 and 606** (`scripts/ledger.py`). I checked all 34 evidence entries, not a sample of ten.
   - Every quote is a verbatim substring of its `source_path` file, on the stated `line`.
   - Every quote is also a substring of the share payload's text for the stated `message_id`, and every one of those nodes has role `user`.
   - In row 605, 19 of the 22 quotes are the whole message. The other three are as the row states:
     - turn 51 (`b277f24b`) is the part after `## My request:`, and the part before it is a "# Selected text:" reply-quote of a REPORT.md passage;
     - the 16:28 message (`6c32a340`) is the 18-character lead-in to a 1,746-character pasted report;
     - turn 58 is a heading-only quote of a 44,291-character paste.
   - None of the 20 typed quotes in row 605 appears in assistant text, except "oh also idk if you saw this yet", which an assistant echoed later.
   - In row 606, all eleven paste first-lines are found in the steering chat's assistant text, after normalising whitespace and markup. Turn 12 is not.
   - The typed, paste and lead-in marks are plausible throughout, and the pastes are recorded as pastes.
9. **What PROVENANCE says.** All three PROVENANCE files state plainly what is left out, with reasons. Each says the email blanking is "a bookkeeping decision of the head session `d1e4e452` … not Will's word … reversible by his 'undo'". The STATUS bullet repeats this to Will.

### Findings (Part 1)

1. **Note.** `research/handoffs/investigator-archive-20261114/PROVENANCE.md` (the "Checked against its share payload" paragraph) and ledger row 606, the entries for turns 4, 5, 7 and 10.
   - For these four turns only 22/23, 21/23, 55/66 and 47/49 of the 120-character windows match the steering chat. The unmatched windows (up to 11 in turn 7) were not examined.
   - Each is still recorded as "NOT HIS WORDS", though the row also says "any words of his inside it are not separated by this check".
   - Smallest fix: read the 18 unmatched windows once. If any holds wording of his, quote it as a separate typed-inside-paste entry; otherwise add one line saying they were read and hold none.
2. **Note.** `records/runs/20261114-archive-intake/brief.md` says "redact only the account handle". The filing also blanked email addresses. This is declared everywhere as the head's decision and follows the earlier filings' no-email state, so it is not hidden. But the brief and the result disagree. Smallest fix: one dated line in `RESULTS.md` saying the head widened the brief, and when.
3. **Note.** The three PROVENANCE files say "Agent-written 2026-11-14" and also "read 2026-11-15 about 02:00Z", and ledger row 607 is dated 2026-11-15 in a folder named `20261114`. These are local and UTC dates mixed without a label in the header line. Smallest fix: add "(UTC)" or "(local)" to each date.

---

## Part 2: the intake page (#237)

### What I ran

1. **Build logs** (`scripts/logs.py` plus `grep`).
   - **`reproduce-225.log`:**
     - sha256 `541aaacd…373d`, as stated;
     - `REPRODUCE_EXIT=0`, ending `Sun Nov 15 02:24:48 UTC 2026`;
     - 105 `axiom-report:` lines;
     - 10,644 `depends on axioms` entries and 306 "does not depend";
     - the axioms named are only `propext` (10,632), `Classical.choice` (8,580) and `Quot.sound` (9,287);
     - `sorryAx` 0, `error:` 0, and 3,481 lines starting `warning:`.
   - **`reproduce-integ-225.log`:**
     - sha256 `645de918…87c9`, as stated;
     - exit 0;
     - 106 `axiom-report` lines;
     - the gate's last lines are as quoted, and its one `sorryAx` occurrence is the gate's own "none names sorryAx" sentence;
     - only the three standard axioms are named.
   - **Per module in the integration log:** StokesCone has 185 report lines for 96 distinct declarations, FoldClosure 35 for 20, and FoldBridge 37 for 22. See finding 9.
   - The diff adds no `.lean` file. I did not run `lake` or `lean`, per the brief.
2. **Lean statements**, read with `git show 72fb6aa9:` on `FoldClosure.lean`, `FoldBridge.lean` and `StokesCone.lean` (Part B: `jones_linear`, `jones_diag`, `two_angles`).
3. **Section A** checked against each record's own "Proof status and limits" (C-086 to C-095).
4. **The bar** checked against `theory/CURRENT-POSITION.md`, "Proved results under stated encodings" (W-103), and the proof-status sections of C-079 to C-085.
5. **The quoted direction of 2026-11-11** checked against ledger row 241 (`dec-20261111-tight-ship-watch-and-order`).
6. **Adversarial case for item 7.** The rule M(ρ)ᵢⱼ = √(ρᵢρⱼ) sends every non-negative density to a positive semidefinite table (rank one: determinant ρ₁ρ₂ − ρ₁ρ₂ = 0, trace ≥ 0) with the density on its diagonal and non-zero off-diagonal entries. It breaks only linearity. So "amounts give no both-at-once" is false once the linearity hypothesis of `no_coherence` is dropped, and the page drops it.

### Answers to the brief's specific questions

- **"Proved in Lean in general form"** (SUMMARY l.76): true of `closure_iff` and `projectable_iff` in their own scope. That scope is exact prediction, by one linear law (or, with `projectable_iff`, one deterministic map), through a surjective linear view, with no time, positivity or approximation (intake-225 §3 item 3). It is not true of the bundle the sentence is attached to: #226's classification theorems and C-088 and C-090 are proved by hand. Finding 5.
- **"The fold … produces no 'both at once'"** (l.40, l.77): not a fair plain reading.
  - `no_coherence` does not involve the fold at all. It says that any rule from densities to tables that is linear, keeps positivity and puts the density on the diagonal gives a diagonal table.
  - `reading_factors_iff` is about when a table-valued linear reading passes through the fold.
  - The module's own docstring keeps the alternative the page drops: "it is either extra data or a rule that does not respect mixtures". Finding 2.
- **"The two different 45°s"** (l.35): `two_angles` bundles arithmetic clauses. The doubling is `jones_linear` (a real pair at angle θ has its arrow at 2θ), and the 45° pair is `jones_diag`. Together they prove what item 2 says, for real pairs, inside the Jones/Stokes map onto the two-by-two tables. Finding 3 concerns the pick, not item 2's sentence.
- **The bar against W-103.** The approved text itself says "Each is a Lean theorem under the encodings stated with it", so SUMMARY l.7 restates the approved text accurately. That wording carries its own stated limits: item 1's "not proved" bracket, item 3's "checked by computer arithmetic, not proved" for three to eight bands, and item 6's "assumed, not proved" existence of curves. Each underlying record (C-079 to C-085) has a Lean module with only standard axioms. Finding 6 concerns the quotation used to justify the bar.
- **Ended pictures, Will's words, laws, picks.**
  - No ended picture is stated as current. Content, the cylinder and the instrument are each fenced.
  - No law is put to Will as a pick.
  - Every pick is labelled the head's (l.3).
  - Two places give a word more reach than its source: "boundary" in E (finding 5) and C-092's "any candidate for memory" (finding 4).
- **Bookkeeping.**
  - The CLAUDE.md note, the STATUS bullet, the owner line (with the regenerated CURRENT.md) and ledger row 607 are accurate.
  - Each records the opening message as a paste with no typed words.
  - Each reads it as naming the session head, and as nothing more: not theory text, approvals, adoption, a law, `main`, pushes or deletions.
  - The handover page (l.1, l.3) supports "closed out on 2026-11-15".
  - The only reach is finding 12.

### Findings (Part 2), ranked

1. **Must-fix.** `SUMMARY.md` l.39 (item 6), l.77 and l.85 (question 3).
   - The claim: "The fold forgets depth, and folding two sheets onto one loses at most one bit (finite case)", listed under "What it proves in Lean".
   - The reading (intake-225 row 14) says Lean covers only the kernel facts (`push_eq_zero_iff`, `push_fst`, `pushL_surjective`): "rest Hand". Row 20, "at most 1 bit for the two sheets", is "Hand + Num". The bit is not Lean.
   - Question 3 puts it to Will for the approved text under a bar that requires Lean.
   - Fix: move "at most one bit" to "What it does not prove in Lean". Put only the kernel statement ("folding sums down each column; what it cannot see is exactly the patterns with zero column totals") in question 3.
2. **Must-fix.** `SUMMARY.md` l.40 (item 7), l.66 and l.77.
   - The claim: "In plain words: the fold does not produce the 'both at once' part of a table; that part has to be put in."
   - `no_coherence` is not about the fold, and it holds only for rules that are linear (respect mixtures), keep positivity and put the amounts on the diagonal.
   - My adversarial rule √(ρᵢρⱼ) keeps positivity and the diagonal and produces off-diagonal parts, failing only linearity.
   - Fix: "no rule that respects mixtures and keeps the amounts on the diagonal can make a 'both at once' part from amounts alone; it has to be put in, or come from a rule that does not respect mixtures." In E, drop "the fold … produces no 'both at once'" or replace it with this sentence.
3. **Must-fix.** `SUMMARY.md` l.47 (pick) and l.86 (question 4).
   - The pick says items 2, 5, 6 and 7 "stand free of the table encoding".
   - Item 2 does not. `jones_outer` sends a pair to `stokesJ`, the two-by-two table, and "the cone's 45°" is the slope-one relation r = S0 of that table cone (intake-225 row 5: "Rests on: Jones/Stokes map").
   - Item 7 is also stated about two-by-two tables (`reading_factors_iff` uses `Matrix (Fin 2) (Fin 2) ℂ`; `no_coherence` uses square complex tables).
   - Fix: say that item 2 rests on the table encoding and stays with items 1, 3, 4 and 8 until Will says whether a place is written as a table. Say that item 7 is about tables but needs no identification of a place with one.
4. **Should-fix.** `SUMMARY.md` l.19 (C-092 pick) and l.77.
   - The pick says "it says what any candidate for memory must have", and E says "Memory, where it appears, comes from how the inside answers (C-092)".
   - The record's scope is "One stored quantity under a steady drive with linear loss, under an agent's store law". #234's account of memory (intake-234 rows 14 and 23) is a different mechanism: motion that keeps its depth meeting a slanted side.
   - Fix: say "in one stored quantity under an agent's store law, a second resting state needs reflection that falls steeply as it fills, or an outside that answers". Drop the E sentence, or attribute it to that setup.
5. **Should-fix.** `SUMMARY.md` l.74–76 (E, first bullet) and l.38.
   - The heading "What a boundary can know" reads Lean's "view" as the theory's boundary. `FoldClosure.lean` says under "What is not established": "Any reading of a view, a fold or a law as an object of the theory". The approved boundary is one that forms naturally (W-105).
   - "Proved in Lean in general form" is attached to #226, C-088 and C-090, whose results are by hand. #226 part 3 is about approximate prediction, where leaks are allowed.
   - Fix: retitle it "What a partial view can predict exactly". Say "the general criterion (one linear law, a view that loses some directions, exact prediction) is a Lean theorem; its uses in #226, C-088 and C-090 are by hand".
6. **Should-fix.** `SUMMARY.md` l.7.
   - Will's words are given in quotation marks as "a high bar for what gets adopted and for how it gets adopted". That is the ledger's agent-written summary.
   - His typed words (ledger row 241, `dec-20261111-tight-ship-watch-and-order`) are "have a high bar for what gets adopted and importantly HOW it gets adopted and HOW it becomes authoritative".
   - Fix: quote his words exactly, or remove the quotation marks.
7. **Should-fix.** `SUMMARY.md` l.74.
   - "Three sessions, working apart, reached the same two things." Ledger row 605, filed in this same branch, records Will relaying "the follow-ups for each of the three idle sessions" drafted by one steering chat.
   - So the lanes were not independent in the sense "working apart" suggests to a reader. The convergence may partly reflect common steering.
   - Fix: "Three sessions, steered from one chat but working separately, …", or drop the convergence claim.
8. **Should-fix.** `SUMMARY.md` l.70 (D pick) and l.66.
   - The claim: "Its negative result is the useful part and is numerical."
   - The reading has the straightening theorem (row 23) as "P, E", proved by hand and checked exactly, and Theorem 1 (row 14) as "P, E (D1–D4)". The memory-time numbers are numerical.
   - Fix: "its negative result (the cone's shape alone does not cause memory) is proved by hand and checked exactly; its memory-time numbers are numerical."
9. **Should-fix.** `LEAN-BUILDS.md` l.10 and l.22.
   - The claim: "10,644 declarations reported with axioms, 306 with none" and "StokesCone 187 declarations reported, FoldClosure 35, FoldBridge 37".
   - These are report lines, not declarations. The modules carry their own `#print axioms`, so declarations are reported twice.
   - My count of distinct names: StokesCone 96, FoldClosure 20, FoldBridge 22 (matching intake-225's 97/20/22 names), and about 10,351 overall for the branch log. For StokesCone I find 185 report lines, not 187.
   - Fix: say "report lines", and give the distinct counts.
10. **Note.** `SUMMARY.md` section A footing for C-089 (l.21), C-091 (l.22) and C-095 (l.24) understates what the records say, on the safe side:
    - C-089 items 1, 2 and 6 are proved by hand;
    - C-091 items 2 to 5 are proved by hand from the classical item 1;
    - C-095 has a Lean part (C-082's `ConeStateSpace` theorems) and exact checks.

    "Open: limits numerical only" and "Open." Fix: copy each record's split.
11. **Note.** `SUMMARY.md` l.17 and l.20.
    - C-088 "answers Will's own question of 2026-11-12". The record says it "separates two readings" of that question; item 1 answers one of them.
    - C-093 item 1 "needs no setup at all". The record's assumption is a continuous single-valued field of the form f(r, z)e^(imφ) with m ≠ 0.
    - Fix: "answers one reading of …" and "needs only a continuous field that turns round the centre line".
12. **Note.** `CLAUDE.md` l.45–60.
    - The note is accurate and claims nothing beyond the paste. But it is an edit to the rules file, which the working agreement reserves to Will ("Never without Will's word: … the rules (this file …)").
    - The note's own "the rules beyond this paragraph" presumes the paragraph itself is within the head's reach, following the precedent of `b7231f99`. That session's opening carried one typed line of his; this one carries none.
    - Fix: none on the branch. When this goes to `main`, put the CLAUDE.md paragraph to Will by name, rather than counting it in a general yes.

---

## What I did not check

- I did not build Lean (`lake` or `lean`), per the brief. Build success rests on the two logs.
- I did not open `ROOTS.json` on `claude/integ-225-d1e4e452`, and did not check ratchet's integration RESULTS or its `make check` claim.
- I did not verify the counts PROVENANCE gives for the uncommitted share payloads (emails 135, signed-URL parameters 64 and so on). I checked only that the payloads are not committed.
- I did not re-run `payload_messages.tsv`'s count of 34 messages after the cutoff, or the 93 visible user messages of the canonical share, beyond the 22 and 12 messages in the ledger rows.
- I did not check, beyond the reading's counts, the claims about what the archives' own `MISSING_MATERIAL.md` and `provenance/missing.md` say or omit.
- I did not open `intake-226.md`'s full tally for "56 statements, 53 hold"; I accepted it from the reading.
- I did not read the 18 unmatched windows of investigator turns 4, 5, 7 and 10 (finding 1 of Part 1).
- I did not re-review the three readings, or check "Reviewed" in section A against each record's review file.
- `make check`, `check_all.py` and `check_docs.py` were not run on `529f2ea9`.
- I did not check the `records/runs/INDEX.md` rebuild or `research/history/README.md` beyond its row count (607).

REVIEW #238: pass (3 findings, notes)
REVIEW #237: pass with changes (12 findings: 3 must-fix, 6 should-fix, 3 notes)
