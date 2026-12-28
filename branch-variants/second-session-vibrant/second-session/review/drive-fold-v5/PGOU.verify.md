# PGOU: check of the changes

Agent-written, 2026-12-24. 48 entries checked: 11 replacements, 24 result rows, 12 audit rows and the bearing statement. I opened each source at the line and ran nothing from the collection; my counts read files as text (`bw/scripts/pgouv_*.py`). Corrected texts: `PGOU.verify.json`.

17 faults: 1 high, 5 medium, 11 low. One row to drop.

## The worst first

1. **Replacement 9 (B4, the bank), high.** "The largest such body" has no source and is false. The bank has 206 files and 14,226 judgments. The folder `GrandRead/native` of the observatory study has 862 program files (554 distinct), all on typed tables, with 14,440 judgments by my count. Fix: "One large body of this kind". Its other numbers hold by my count.

2. **Replacement 3 (B2, the monitor), medium.** A condition is dropped. The prices 1, 1, 1, 0 are for forming the record. The finer record of sums is free to form, but the answer still costs one paid step, in the decoder (README line 88; `Affine.obl` lines 21 to 24). As a total price the first sentence is false.

3. **Replacement 2 (B3, the generated study), medium.** "A route bit that an earlier one supplied" stands right after a bullet that ends "one route bit are supplied" for another study, the graph of 235 points. The source means the input bit of the substrate study. Also "of the plane" drops that the Lean check is on a plane of two bits.

4. **Row 4 (necessity), medium, drop.** `PROGRAMS.md` line 175 has this row already: same programs, same judgments.

5. **Row 21 (`Mark.obl`), medium.** The commutator column is typed equal to the target column, so that proof holds by construction; the row does not say so. And the refuted records are the whole draws, not the single bits.

6. **Audit row 10 (the bank), medium.** Verdict "same as the report", while its own fourth cell lists typed tables, 44 repairs by construction and 180 distinct bodies against the report's claim. It should be "less, and some judgments are empty or typed in".

## Low

- Row 16: "only with a calibration bit" is true of `Reports.obl` only; `Outcomes.obl` and `Exits.obl`, in the same row, need none.
- Row 1 and audit row 8: `Cost.obl` has 16 judgments, not 15; the study has 42, not 41.
- Row 5: "reading it is paid" should be: the choice is written with 48 paid steps; no least count is judged.
- Row 11: "silent turns move nothing" is in no judgment.
- Row 20: `reject.obl` may be a control meant to fail.
- Row 23: the 144 signs are not forced equal to a typed table.
- Audit row 1: the alternation is in Lean (`feedback`).
- Audit rows 3 and 5: the only judgments check typed columns; the verdict should say so.
- Bearing: same dropped condition as replacement 3.

## What holds

Replacements 0, 1, 4, 5, 6, 7, 8 and 10 hold against the sources. The correction (replacement 0) is right: `Step1.obl` line 15 has 48 paid steps. Old texts occur once; additions start with them; the three quotes are exact. All 88 evidence records match their files; all 167 ids resolve.

## Bearing

Right in substance: nothing here contradicts the main statement.

## Missed by the writer

`PROGRAMS.md` part 1 has rows for the Lean files of common-29199, interference-29078 and necessity-29078, the last with "same as the report". Audit rows 0, 3 and 4 will stand beside them with another verdict. `concordance/peers` holds 94 program files that no row names.

## Verdict

Usable after the fixes.
