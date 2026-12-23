# PUB: check of the changes and of the entry written by hand

Agent-written, 2026-12-23. 30 entries: 12 replacements, 16 rows, the bearing statement, the entry of step 3.17, in the changes file of 23:09:13 UTC (it changed once while I read; all read again). Read in full: the note, 15 reports (7 more in part), both replay scripts. Opened as text: 22 Lean files, 15 programs. Nothing was run. 20 faults: none high, 5 medium, 15 low.

## Faults, the worst first

1. **Medium. Replacement 6 (B2) gives a ceiling as a value.** "whatever its memory, then has contrast 4ε²". The source has the ceiling at unlimited memory (`public-record-magic-limit/README.md` line 3). A small memory gives less (lines 59, 221).
2. **Medium. Replacement 8 (B4) drops three conditions of the graph theorem.** "Over a division ring of characteristic zero": the source asks for the harmonic projective line over an associative ring that meets the port law (`dec18_synthesis/Proof.md` line 3). The law excludes rings where a² + b² = −1 has a solution (line 39).
3. **Medium. The entry, graph sentence.** One condition is still missing: the *full* graph of distinct exchanges on distinct pairs (`Proof.md` lines 3, 23; the note, line 38).
4. **Medium. Replacement 11 (C3), where it lands.** "One such constant" makes the cube constant one of the open constants of the note of 19 December. That note lists four others and never names this study (`verbatim-29199/von.md` line 1894). No source joins them.
5. **Medium. Bearing statement.** "an outside witness is a third position that sees exactly one end". The probe's row must also differ from both ends (`invariant-crosscheck/README.md` line 11).
6. **Low, 15.**
   - Quantifier or hypothesis dropped: replacement 9, row 14 (one test for each k); replacement 4, row 10 (distinct places; e at least 1).
   - Replay too wide or unmarked: replacement 0 (`replay.py` compares the decoder test with K applied twice, not the probe condition); replacement 1 (the triangle statement was replayed).
   - Status with no record: rows 0, 1 ("interpreter receipt, by the proof file"; the grounding file says it, DN-PUB-129). Rows 3, 4, 5, 6, 8 have the words with no record. Row 7 lacks one id.
   - Row 6: the folder has a Lean one-bit collision, `hidden`.
   - Entry: five (below).

## The entry written by hand

- **Counts: right.** My script on `exact/`: 710 paths (144 `.md`, 499 `.lean`, 67 `.obl`); 380 distinct checksums (132, 220, 28). The archive has all 274 files of `public-record-magic-limit` and 436 of the 653 of `invariant-crosscheck`.
- **The sentence on 1.576322: right.** `response` is the deepest folder and the last in the note's list. The number stands in the note (line 25), the report (line 5), the proof file (lines 7, 128) and `Probe.lean` line 266. It has no standing: written steps beside Lean checks (`Proof.md` line 130).
- **Closing lines: right but for the last.** Nine faults, one high; six readers; 220 files (the six lists hold 220); three more faults. The last sentence reports this check before it was made.
- **Three more.** The derived table is not defined. "Its four parts": the note has five. Two of the four sources of part 4 have no word.

## What held

Every number. Every status "Lean" that I opened. The typed columns, by my own count: `Repair.obl` (slot equals price; a fibre of 11), `Bound.obl` (1,992 cases; last carry 1), `Joint`, `Orbit`, `Color`, `Arm`. All quotes and all 181 ids. Replacements 2, 3, 5, 7, 10 stand as written.

## Missed by the writer

- The cubic identity of part 3 with its one-signing condition: the one count of part 3 that the note replayed.
- The reduction that joins the two numbers of the cube game (`joint/README.md` line 19; DN-PUB-96, uncited). By the reports 1.576322 lowers the upper end e^(1/2).
- The note's own sentence on the necessary comparison.
- "A repair tag and invariant target answer the same fibre question in opposite directions".
- C4 line 5: "its 499 Lean files", paths counted as files.

## Verdict

Sound, with repairs. The medium faults are conditions lost in the plain wording. With the corrected texts the package can go into the thread.
