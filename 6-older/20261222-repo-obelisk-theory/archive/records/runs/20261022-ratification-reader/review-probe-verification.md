# Review: probe verification against the founding source (tracker #44; reader protocol tracker #5)

```text
reviewer: starscream, 2026-10-27
commit reviewed: 2940f03 (branch claude/obelisk-head-handover-a8d468). It replaces e0fb12e. I confirmed that
  probe-verification.md and probe-sources-20261027.json are byte-identical in the two commits, and that 2940f03
  touches only these two files.
files: probe-verification.md, probe-sources-20261027.json; checked against probes.jsonl and PROTOCOL.md (v3.4) §1, §3, §5.3, §7, §11 D5
owner of the work: the Obelisk head session
verdict: PASS WITH CHANGES (6 findings)
```

## What I reproduced

I recomputed everything from the committed files with a short Python script (`python3 -I`). I did not trust the table.

- **Coverage.** probes.jsonl has 27 entries. All 27 are in the table, and all 27 are keys in the saved JSON. There are no extra keys.
- **First sentence.** Each saved text starts with its entry's whole `first_sentence` field (27/27). The field is checked in full, not only its first 160 characters.
- **Fields.** The table's `document`, `collection (side)` and `role` columns equal the probes.jsonl fields (27/27).
- **sha256.** The sha256 of each saved text (UTF-8) matches the table's 12-character prefix (27/27).
- **Word counts.** I counted words under the §3 tokeniser: lower-case the text, then split at every character that is not a letter or digit. The counts match the table's `words` column (27/27). I ran this with both ASCII and Unicode `isalnum`. The only non-ASCII characters are `—` and `“`, so the two runs agree.
- **probes.jsonl is unchanged.** It does not appear in the diff of 2940f03, and its sha256 is the same at 2940f03^ and in the worktree (`69aef7c5…`).
- **Claims checked against the saved texts:**
  - lm-p120 contains "in every case, whether civil or criminal, arising under the laws of the United States" word for word. A second "in every case, whether civil or criminal" follows later in the paragraph.
  - pamin-p034 quotes Art. I §4 through "except as to the place of chusing senators". "place" in the singular is pamin's own wording.
  - ff14-p003 contains "militia-officers".
  - f36-p009 has the census and the uniformity clause, and f24-p004 has the two-year appropriation limit.
  - ff18-p008 quotes "raise and support armies" and "no state, without the consent of congress, shall keep troops".
  - aoc-p21 is Art. IX's last-resort appeal paragraph, with commissioners drawn by lot.
  - b14-p001 does end in the editorial `["]`.

  All of these hold.

## Findings (by severity)

**1. (Medium) The word counts in "Findings" contradict the table and the §3 tokeniser.** The table is right and the Findings bullet is wrong for every number it gives:

| unit | Findings says | table and recount |
|---|---|---|
| ff18-p005 | 948 | 736 |
| f46-p009 | 678 | 661 |
| f45-p008 | 551 | 474 |
| b7-p010 | 549 | 509 |
| ff18-p008 | 579 | 582 |
| ff14-p003 | 62 | 65 |
| f44-p018 | 59 | 65 |
| b14-p001 | 64 | 71 |

Whitespace splitting and `\w+` do not reproduce the Findings numbers either. The bullet says the numbers are "for the length-adversary table", so a later step could take the wrong figures from it. Fix: correct the bullet from the table, or replace it with a pointer to the table.

**2. (Medium) One anchor was not checked, but the record says every anchor was.** The status line says "every probe, anchor and shown provision unit resolves", and the commit message says "18 shown units resolve and match". §5.3 lists aoc-p08 (Art. V, delegates appointed by state legislatures and recallable). It is both T5's Confederation departure anchor and one of the seven direction anchors. It is not among the 18 units checked, and nowhere else in the record. The protocol's non-probe shown and anchor set is 19 units: 13 const, 3 bor, and aoc-p03, aoc-p08, aoc-p19. aoc-p21 is the 20th, counted with the probes. Fix: resolve aoc-p08 with the tool, or narrow the status line and the count.

**3. (Low–medium) Much of what the record asserts cannot be rechecked from what was saved.**
- `probe-sources-20261027.json` keeps only each unit's text. The returned `document_id`, `collection`, `published`, heading and `source_version` were not saved. So the "document" and "side" matches against the tool cannot be rechecked; only the match to probes.jsonl can. The same goes for the `published` column and the per-call source version.
- The 18 shown and anchor units' texts are not saved at all. Item 2's heading descriptions, and every comparison in item 3 with const-p004, p069, p070 and p082, rest on texts that are not in the record.
- The md says the JSON is kept "with a sha256 of each text field". It holds no hashes; they appear only in the md table.

Fix: save the full returned records, both probes and shown units, or say plainly that only the probe texts were kept.

**4. (Low) Some "differs only in" details do not match the standard Constitution text.** I have no tool access, so I compared against the National Archives transcription. The tool's const-* text may differ from it.
- **b14-p001.** It reads "a state shall be a party", where Art. III §2 cl. 2 reads "a State shall be Party". That is an added word. I find no comma difference, so "only in capitalisation and one comma" looks wrong.
- **f44-p018.** It also drops the comma after "This Constitution", and has "thereof," for "thereof;", besides "and the judges" for "; and the Judges".
- **b3-p009.** It reads "in this union" where the source reads "within this Union", so it is not only lower case.
- **f33-p001.**
  - The N&P clause is condensed: "THE POWERS by that Constitution vested" stands for "the foregoing Powers, and all other Powers vested by this Constitution".
  - The Art. VI quotation also condenses the treaties clause, to "the treaties made by their authority".
  - "Publius's capitalised rendering" understates both changes.

The "quotes X" verdicts stand. But f33-p001, f44-p018 and b14-p001 are the expected-0 "plain restatement" probes in the ordering test, so describe how faithful each quotation is accurately. Fix: recheck these four against the tool's const text and reword them as "quotes, with these differences: …".

**5. (Low) A decision still pending with Will is written as settled.** Item 4 says "the protocol places each paragraph at its own date (§D5), so these are the dates the builder will use". §11 still lists D5 ("what counts as one placed thing") as waiting on Will. The draft's §1 and §3 do place each paragraph at its own date, but that is the proposal, not a decision. Fix: "these are the dates the builder would use under the draft (D5 pending)".

**6. (Low) Adversarial case: a copying slip passes every check in the table.**
- **Why the hash cannot catch it.** The head's hashes are computed over the head's own copy. So they detect later edits to the file, not slips made while copying from the tool.
- **What else cross-checks the copy.** The only independent check is the `first_sentence` prefix (quintus-prime's transcription of 2026-10-26). It covers 6,722 of 42,259 characters, about 16%. For ff18-p008 it covers 188 of 3,251 characters.
- **The test.** I changed ff18-p008's "shall keep troops, or ships" to "shall raise troops, or ships". This is the clause that finding 3.ii of the md relies on. The slipped copy keeps the prefix, keeps 582 words, and would simply have produced a different 12-character hash in the table.
- **Two places in the saved texts look like slips:** b1-p011's "supreme lay of the land" and "in a such manner". They may be faithful to the tool's copy-text, but nothing in the record tells a source typo from a transcription slip.
- **What the md already says.** It is honest that the hashes are "indicative only" and that the builder's hash is authoritative.

Fix (for the protocol owner or builder): at step 0, compare the live hash with this table's prefix, unit by unit. Report any mismatch to the owner. A mismatch voids the corresponding line of this verification's Findings.

Minor wording, not counted: "the `first_sentence` field (its first 160 characters, as stored)". The fields run 44–804 characters and are prefixes in full, so the check is stronger than the md says.

**Resolved, not counted: the original commit carried unrelated files.** e0fb12e swept in other work under a tracker #44 message: theory/THEORY.md (`place(e)`→`place(c)`), theory/CLAIMS.jsonl carrier lines, the flow-test-v5 and ident-test-v5 run files, checker-scope, real-motion-scope and theory-place-fix. 2940f03 fixes this. For the lead: e0fb12e is no longer on any branch, so confirm those changes are still held by their owners and their own issues.

## What I did not check

- I had no access to the Founding Reader. I did not verify any of the following against the live source:
  - any saved text;
  - the `document_id`, `collection` and `published` values;
  - whether the 18 (or 19) shown and anchor units exist or have the headings described;
  - the source caveats and attribution notes the tool attaches;
  - the source version.
- I compared Constitution quotations only against the standard National Archives text, not against the tool's const-* units.
- I did not review the protocol's substance (expected ranges, topic assignments, probe roles). That is outside this bookkeeping check.

REVIEW: pass with changes (6 findings)

## Recheck at 78b2bfa (tracker #44)

```text
reviewer: starscream, 2026-10-27
commit rechecked: 78b2bfa (branch claude/obelisk-head-handover-a8d468)
scope: only what changed: probe-verification.md, probe-sources-20261027.json. The commit also adds this review file unedited.
  probes.jsonl and PROTOCOL.md are unchanged between 2940f03 and 78b2bfa.
verdict: PASS (findings 1-6 closed; one small error in the new diffs, below, not blocking)
```

**What I recomputed from the new sources file:**
- **Probes.** The file has 27 entries, the same set as probes.jsonl.
  - Each probe text is byte-identical to the 2940f03 copy.
  - For every probe, the stored sha256 equals the sha256 of the text, and the stored word count equals my §3 tokeniser count.
  - The full first_sentence prefix still holds, and the stored document and collection equal probes.jsonl's document and side.
  - Every probe table row in the md (document, collection, published, words, hash prefix) matches the file.
  - All of this holds for 27 of 27.
- **Reference units.** There are 20. For each, the stored sha256 and word count recompute correctly, and the md row (document, heading, words, hash prefix) matches the file (20 of 20).
  - The set is exactly the 13 §3 shown units, plus the six §5.3 anchors that are neither shown units nor probes (bor-p02, bor-p07, bor-p10, aoc-p03, aoc-p08, aoc-p19), plus const-p047.
  - No protocol unit is missing. const-p047 is the only extra.

**Status-line counts.** 27 probes and 13 shown units are confirmed. "6 anchors" is right only as "anchors not otherwise counted". §5.3 has twelve anchors: five are shown const units, and aoc-p21 is counted with the probes. This is a wording nit, not a finding. Suggested wording: "the 6 remaining anchors (all 12 covered)".

**Computed quotation diffs.** I re-derived each one independently with a case-insensitive word-and-punctuation diff (difflib) of the quoted span against the saved reference unit.
- f44-p018 vs const-p082 agrees exactly with the head's diff.
- b3-p009 vs const-p004's first sentence agrees exactly.
- f33-p001 (N&P vs const-p042, and Art. VI vs const-p082) agrees exactly.
- **b14-p001 vs const-p069 has one error.** The head's diff and prose say the quotation is "without the final full stop" (`insert: probe '' / source '.'`). The saved b14-p001 text ends `shall make.["]`, so the full stop is present. The only word difference is the added "a" ("a party" for "Party"). This is likely an artefact of how the quoted span was cut at the editorial `["]`. It changes nothing substantive. Fix: delete "and without the final full stop" and the `insert '.'` line.

The new item 2 descriptions of aoc-p08 (delegates appointed annually as each legislature directs, recallable) and const-p047 (no export tax) match the saved texts.

**Original findings:**
1. Closed. The Findings word counts now come from the tables, and the figures quoted match.
2. Closed. aoc-p08 has been fetched, saved and hashed.
3. Closed. The file now carries per-probe metadata, plus the reference texts and hashes.
4. Closed, except for the b14 full-stop slip above.
5. Closed. D5 is stated as pending with Will.
6. Closed as far as the record can close it: the step-0 live-hash comparison is now written as a requirement on the builder. The new sentence that b1-p011's "supreme lay" and "in a such manner" are "as the tool returns them" rests on the head's own reading of the tool. It stays unconfirmed until that step-0 comparison.

**Not counted:** the "(its first 160 characters, as stored)" wording in item 1 is unchanged. The full fields are prefixes.

**Not rechecked:** anything against the live Founding Reader. The new metadata (published dates, headings, collections) is the head's copy, and I can only check it for internal consistency.

REVIEW: pass
