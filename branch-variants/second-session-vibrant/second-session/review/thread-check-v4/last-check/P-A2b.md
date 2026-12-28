# Check 5, key P-A2b: the 43 changes of the last round in part A2b (section 3.3)

Checked 43 entries. 33 hold as they stand. 10 entries carry a fault; none is high. All 177 ids of the part print, and every quoted string stands inside the stored quote of the id right after it (script check). For each entry I printed the records, opened the cited file at the line and read around it.

## Faults, worst first

1. **Medium, not fixed (entries 10 and 39).** Two changes had the same old text. The two sentences of entry 39 ("So the turn by a named actor is free ... N24a") now stand at the end of the silent-turn bullet of entry 10, after "the actors are supplied". There the "So" follows from nothing, and the bullet seems to say both that a silent turn makes the product and that the turn is free. Replacement: start a new bullet for the two sentences.

2. **Medium, wider than the source (entry 3).** The cell now says that two more routes "reach the round cone", and puts the two sharp readings first. The record and the atlas line for that system (line 45) give only the minus sign between the two readings and the choice d² = 2. Only the quadratic law (line 51) names the round cone. For that law the file also asks that it is formally real and that the special symmetries are not trivial; "only when" is not in the file. Replacement given.

3. **Low, wrong status (entry 4).** "A later card of that night reports it Lean-checked." The record is a recovery note that read a card from the screen. The card names "central fusion", not this theorem by name, and its report was not recovered. Replacement says so.

4. **Low, a condition dropped (entry 4).** The theorem needs each reading to depend on the shared part (the file: "shared essential coordinates"). I checked on single bits: when one reading ignores the shared part, 48 other decoders survive; when both depend on it, only the difference and its mirror do. "Share a part" should be "each depend on a shared part".

5. **Low, a condition dropped (entry 41).** The file's table holds "under the exchange laws and charge compatibility". The cell gives only the exchange laws.

6. **Low, unclear (entries 11 and 15).** Same cause as fault 1: entry 15's sentence "Beyond one such pair ..." now follows the bullet of entry 11, not the sentence it was written for. Also "the zero set" of the form should be the active profiles where the form is zero (the file: "nonzero zero set"), and "the silent ones too" can be read as silent things; the file means disagreements of pairs that do not cross.

7. **Low, unclear (entry 8).** "The table does not fix shared access to a probe" cites a row of a survey table, which is a report on the shared-probe study. Row 2 of the same part (entry 2) states the same fact from the study itself. Also "takes exactly" should carry the file's "from every other and from no change" and "at minimum". Replacement cites the study.

8. **Low, a condition dropped (entry 16).** "each third row": the file says any third row, "including either endpoint". The test with the pair's own rows is part of the condition.

9. **Low, unclear (entry 20).** After the two new limits, "Without such a condition" has no clear referent. Check N8 is about maps that keep every comparison and nothing more.

10. **Low, contradiction (entry 1).** "One word has two uses" is now followed by three.

## What holds

- **From the reports on the bodies.** Entry 2 (shared-probe counter-model and the equivalence; cited in an answer of 20 December 23:55 UTC). Entry 5 (two end-point comparisons; the correction at the head of the file is carried). Entry 6 (the two laws of return). Entry 7 (the two starts not joined; both quotes exact). Entry 9 (the compiler note; wording "reports" is right for a one-line progress note). Entry 10 (silent turn: I redid the construction by hand and it is right; the Lean status is the answer's own). Entry 11 (threshold: I recomputed 2, 9, 35, 135 and found by brute force at rank four a largest set of 9 with exactly 10 such sets, as the file says; Lean is from the later answer, as the text says).
- **Doubts settled.** Entries 12, 13 (brute force to five things: holds), 14 (holds for 2 to 7 names), 17, 18, 19, 21 to 38, 40, 42, 43. The conditions that these entries added are in the files at the cited lines.
- **Repeats, not faults.** Entry 25's last sentence repeats the sentence on FX-A2b-06 in the same bullet. T-dict-19 is now cited in rows 3 and 6. Entry 37's record is a reading digest; a study file (context-1220, line 43) states the same result.

## Not checked

- No Lean file was built or opened; every status is the source's own.
- The dates 17 and 20 December of entries 10 and 11 come from the records; I found only indirect support in the transcripts.
- Entry 1: the quote is from a ledger of quotes; I did not open the session behind it.
- Entry 9: the calculus in which the compiler works is not named in the note; the Lean file was not found here.
- Pre-existing sentences of the part that the last round did not touch.
- Sections 3.7 and 7, to which the part points, beyond a check that section 7 gap 2 holds ST-B106-006 and the bilinear-form result.
