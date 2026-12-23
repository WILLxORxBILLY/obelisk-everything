# K2-drive-notes: check of step 3.17 (part B6)

Agent-written, 2026-12-23. Share: the opening paragraph, the 18 digests, the table of 36 rows, the count sentence. I read the sixteen notes and three READMEs in full, printed every record, and opened the source reports of the rows. About 440 statements checked. 14 faults: 3 medium, 11 low. No high fault.

## Faults, the worst first

1. **Medium. Opening paragraph.** "The exact source files that a note names are in the collection, with the same bytes." It is given as true of all the notes. It is not. I hashed every packed source file against the session's index of the repository (`all_labels.tsv`, which goes into zips). All files under `exact/` or `evidence/` of twelve archives are there, and the seven Lean files of the HOW archive. But none of its 21 message files (M01 to M21) is there, and only 48 of the 99 source documents of the passage register are. Three notes that the reading map links are among the 51 missing. Fix: state the two exceptions, marked **my check**.

2. **Medium. Custody digest.** "(22 December, 23:08 UTC)" is the Drive time of `V11-SPLIT-README.md` only. The Drive listing gives `V11-RECOVERY-SCOPE-AND-VERSIONS.md` 23 December 00:51 (its own line 3: "Last checked: 2026-12-23, approximately 00:50 UTC") and `V11-DRIVE-DELIVERY-COMPLETE.md` 23 December 02:52 (its line 3: "approximately 02:50 UTC").

3. **Medium. Witness digest.** "It selects 194 paths from the studies witness-29078, concord-29159 and seed-return-29159". The 194 paths lie in nine folders. The 153 fetched files are of five studies: concord-29159 93, witness-29078 26, history-control-29159 27, history-replay-29159 6, seed-return-29159 1. The other 41 are copies (`ALIAS-RECEIPTS.json`). The note gives only the counts by kind.

4. **Low. Receiver digest.** "Nobody put the version 11 master together again from the Drive." The record says only that this check did not (line 10).

5. **Low. Table lead.** "36 exact results": two results stand in two rows each. The countdown of `Oscillator.lean` is one row from the proof-bank note and one from the witness note; both cite the same line of `history-control-29159/README.md`. The 26,282 classes of the guarded step on six places are in the row of the execution note and in the row of the crossings note. Say 36 rows.

6. **Low. Angular addendum.** "both on all 243 labelled orders": "both" has no referent after four results. The README means the fibre law and the fair-entropy formula.

7. **Low. Recursive addendum.** "The last is carried unchanged" reads as the n² result. The record is about the sixth study, `concordance-29199`.

8. **Low. Row of the far-end test.** "For n laws, n tests." The source: at least n are needed; a permitted directed cycle attains n; an open chain cannot.

9. **Low, three digests** (trajectory note, its README, recursive memory note). The name and the Drive time stand twice, with a raw file label as head. "The second note" has no referent.

10. **Low. Passage register.** The script check is right (I ran my own: 5,259 of 5,259 passages word for word, 4,703 distinct). It is not marked **my check**.

11. **Low, two digests.** "The execution note" and "Proof bank and memory law" do not name their files.

## What held

- **Every note has a digest; no digest is of a missing note.** Twelve notes on the work, two addenda READMEs, four custody notes (three in one digest, the receiver note alone). Two more digests are of READMEs that exist inside archives (passage register, trajectory).
- **Drive times**: all others agree with the Drive listing. The order of time holds. Twelve notes, four custody notes and seventeen archives: counted, right.
- **Quotes**: all nine quoted strings are inside the stored quote of an id on the same line. No id is missing from the index.
- **Digests**: the counts of files by kind, the results in the notes' order, what was replayed and what was only reported, the limits and the last sentence each agree with the note.
- **Table**: all 36 rows agree with the notes in numbers and conditions. The cells Forced by, Taken as given and Status agree with the source reports that I opened: about thirty files, among them `SixReadings.lean`, `force-return` ("six Lean results"), the Fork report (page 19), `metric-29078` (six theorems, none the equivalence), `concord-29159` (2, n+1, n in the row's order), the four gamma reports and the Beal arc at line 631.
- **Count sentence**: I counted the roles in the fourth cells: requirement 11, admissible 25, context 13, differ 2, record 4. Right.
- **No digest and no row says that a later result follows from an earlier one.** Joins to the night are given as the note's reading.

## Not checked

I ran no script of the collection or of the Drive. Lean statuses are as the sources state them; I read theorem heads, not proofs. The hash check rests on the session's index.

## Verdict

Step 3.17 is sound in its mathematics, numbers and statuses. The table and its count sentence stand as written. Three medium faults are about custody and selection, not results: one sentence of the opening claims more than holds for two archives, one Drive time covers three notes but fits one, and one digest gives 194 paths to three studies when five supplied them. The rest is wording.

Fault list with exact old and new texts: `/tmp/claude-0/s/359679107335/scratchpad/bw/scripts/k2_faults.json`.
