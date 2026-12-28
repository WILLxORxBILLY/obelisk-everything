# PROGRAMS-A: check report

Agent-written, 2026-12-23. I did not write the table. Nothing from the collection was run. My two scripts only counted text: `/tmp/claude-0/s/359679107335/scratchpad/bw/scripts/pa_ids.py` and `/tmp/claude-0/s/359679107335/scratchpad/bw/scripts/pa_obl.py`.

## What was checked

All 34 rows against their cards. Files opened for the 14 rows of the fourth verdict and for 14 of the other 20.

## What holds

- All 238 ids exist in the evidence files and belong to the study of their row.
- Every judgment count that a row states matches the file (counted lines that start with `prove` or `refute`). Every theorem count matches.
- No Lean file in the 34 folders has `sorry`, `axiom` or `native_decide`, read or unread.
- The empty and typed-in claims hold in every file I opened, in 11 of the 14 fourth-verdict rows without change.

## Faults

High:
1. **concord-29078, verdict "same".** Wrong. Read.md states general results that no program holds: at least N force tests for N = 2^k, the support claim for every k, the stabilizer test, the least record width. Two judgments in Proof.obl judge a reading against itself. Orbit.obl is six typed-in columns. The folder has 5 Lean files; the row says 0.
2. **concordance-01a290db, verdict "same".** Wrong. Join.md itself says the graph argument and the identification of the two constructions are written proofs. The counts 16 of 256 and 4, 10, 34 are script runs. Should be "less than the report".

Medium:
3. **concordance-29199, files.** The folder has 3 Lean files (Audit, Masks, Selection). The row says 0. Masks.lean was on the reading list and the card skipped it.
4. **hc4-obl-compose.** Target.obl judges 63 equalities between pasted columns. Pair.obl builds an XOR at cost 0, true by its form. The typed-in field is empty, so by the table's own rule the verdict should be the fourth. The folder has 6 Lean files, 2 read.
5. **gamma-query, typed-in field.** Compact.obl is five typed-in three-entry columns (`exclusive` is typed equal to `b0`). Ties.obl and Extra.obl are typed-in tables. The row lists Compact and Ties as carried results with no such note.
6. **standing-cross, typed-in field.** Plane.obl also judges `mark` against `mark` three times. Binary, Crossings and Returns are typed-in tables; `markConflict` is a typed zero column.
7. **Notes.** The verdict tally changes: 16 fourth, 17 plain less, 0 same, 1 no report.

Low:
8. Line totals: Orbit.obl has 4,656 lines, not 4,616. Closure.obl has 591, not 551. Expansion.obl has 43,999 and OrbitGuards.obl 28,170.
9. gamma-compose: the folder holds 5 more .obl (examples) and 5 more Lean (scratch certificates), unread and unnamed.
10. "None more": cards record program content that the reports lack (five: the six-contact encoder; concordance-3e80: `exactMenu`). The table has no place for it.
11. gamma-reduction: Dispute.obl types in `chooseB` and `noTest`.

## Limits

Six Lean files (gamma-order, gamma-logic, five, wiring, ent-orth-cost, axiom-return) were only counted. "110 of 116" in Candidates.obl rests on the card; I confirmed 74 literal blank judgments and the zero column `e0x1`. No stored memory fact was used.
