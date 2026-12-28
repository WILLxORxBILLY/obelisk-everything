# PGLB: check of the changes (cards PG-011 to PG-018)

Agent-written, 2026-12-24. I checked 50 entries: 1 correction, 10 additions, 24 rows, 14 audit rows and the bearing. I opened the files at the lines; I ran nothing from the collection. Faults: 31 (1 high, 8 medium, 22 low). Every verdict is *fix*; the texts are in `PGLB.verify.json`.

## The worst fault

**Addition 8 (B3, seam-29078): a condition dropped.** The new sentence says that the two old sends stay allowed at every state. The report says this only of the 6n states before the new participant H sends (`Read.md`, lines 13, 17, 23). After H sends, only one old sender can send, once (line 45). The fix names the states before H sends.

## Medium

- **Addition 3 (standing-3e80):** the word *deterministic* is dropped (`Proof.md`, lines 5 and 13). Without it the bounds 270 and 296 fail.
- **Addition 5, rows 13 and 14, audit rows 10 and 11 (task 85 after loss; TwoTap):** the `covers` proofs given as the result cannot fail. In `Resume85.obl` and `TwoTap.obl` the targets are built from the very bits that cover them. In `Acquire85.obl` the typed index has eight different values, so the refutations with fewer bits hold by counting. The content is the `force` lines against typed columns and the refutations on the built decoders.
- **Audit row 9 (obl-echo-audit-3e80): called missing, and it is there.** Two files name `view.obl`: `whole-3e80-obl/Map.md`, line 83, and `concordance-29199/Programs.md`, line 164. The row also leaves out the last six judgments of the program.
- **Audit row 0 (quotient-3e80):** two theorems given to Lean and prose alone have a program in the same folder (`Controls.obl`, `Feedback.obl`, card PG-010); the Triangle theorem is a paper corollary, not Lean; 12 of 36 crossing judgments of `Orbit.obl` compare an expression with itself.
- **Audit row 13 (silent-seed):** the verdict hides judgments that hold by form in `Coupled.obl` and `Gap.obl`.

## Low (in short)

- Addition 1: *starts from less* ranks two studies with no source; the test columns are typed in.
- Addition 2: the limit *up to a constant* is missing for `Orbit.obl`.
- Addition 4: a loose join; the number that fits (task 30, record DN-PGLB-23) was unused.
- Addition 6: a sentence with no id.
- Addition 7: *another study* is the study that the cell already cites.
- Additions 9 and 10, rows 8, 12, 19, audit rows 4 and 7: judgments that hold by rule or by form are not named; `Pair.obl` has eight judgment lines, not seven.
- Rows 2 and 3: status words that no cited record holds.
- Row 23: the result is in `PROGRAMS.md` already; the row adds counts.
- Audit rows 1, 2, 3, 6: small wordings; four circuits, not eight copies.

## What stands

- The correction to B2 is right against `arkenos-source-3e80/Read.md`, line 9.
- All 58 evidence records are exact. Every old text occurs once. Every id prints. No addition repeats a result that the thread holds.
- The counts in the rows agree with the files, but for `Pair.obl`.
- Bearing: right in substance; nothing contradicts the main statement. Two small fixes: not every file works on typed tables; the sentence before table B of A1 (two, three and six requests) was not named.

## Not done

- The 71 policies, 186 release, store and encoder files and 49 colour tables: text counts and samples, not every line.
- Lean files: statements only; no proof rebuilt.
- Five passages that the fixes lean on have no record yet; the result file lists them with file and line.
