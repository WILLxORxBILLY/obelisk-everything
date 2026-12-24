# PGLA: check of the changes

Agent-written, 2026-12-24. 41 entries checked (14 replacements, 20 rows, 6 audit rows, the bearing). 18 faults: 0 high, 5 medium, 13 low. All 89 evidence records are exact; every id prints; every quote is word for word; every old text occurs once.

## The four corrections

All four are right against the sources and agree with the verdicts of 21 December. That answer refutes that the graph "always determines" (main.md line 3226) and that it forces the next graph "whenever" either direction is permitted (line 2981). It proves the exact condition: "Verdict — PROVED" (lines 3064 to 3082). Lean has it: `both_directions`, `fixed`, `record_alone` (obl-forced-29580/Probe.lean lines 35, 15, 51); the report states it (reader.py lines 48 to 50). Section 1 needs no change.

Does a corrected sentence say more than its source? In three places.

1. **Correction 1, medium.** The status paragraph now says that the graph fixes the next graph "exactly when no port has more than one positive contact". Both sources add at once that every such turn leaves the graph unchanged, and that a turn needs a positive contact (reader.py line 50; main.md line 3068). Without that the exception reads as a real forced step; it is the case where nothing changes. The pointer "(item 3 above)" names the wrong condition.
2. **Corrections 0 and 2, low.** "Where the two directions differ, one bit separates them" cites the verdict table alone. That verdict is on the example (line 3101: "in this example"). The general form is Lean `one_bit` (Probe.lean line 62), which the evidence file holds and the sentences do not cite.
3. **Correction 0, low.** "The graph then stays as it is" stands before ids that do not hold it.

Correction 3 is right; one wording fault.

## The other medium faults

- **Addition 13.** "No choice of target escapes the linear ceiling" undoes correction 3: the ceiling is proved for odd weight only; the source proves that every decision can be padded to an odd target (pnp-ceiling/README.md lines 63 to 71). The source's own limit, the lower-bound problem "remains" (line 71), is missing; record ST-B009-009 holds it.
- **Addition 12.** "An exact repair" with no word on what is repaired, under the heading of a method that cannot pass linear. The source repairs the record, not the bound (README.md lines 55 and 71).
- **Audit row 0.** Called missing, and there. The verdict "more than the report" rests on "no report in the folder names the other four". The page text in view.js of that folder (lines 6, 10, 27; linked in Runtime.md line 3) shows Fresh, Signed, Odd and TwoCopies and says what they state. Rows 4, 7, 8, 9 and addition 11 carry the same phrase (low). No record holds those lines yet.
- **Addition 7.** Right in content, wrong by one sentence in place: the next sentence, "This holds ... marks it proved [WRITE-UP-Q87]", would then point to a program on nine typed-in cases.

## Low faults

Addition 5: one id is of another folder. Addition 8: the join to the test for a choice is the writer's reading, unmarked. Addition 10: "covers" for a `force` judgment; "shows no advantage" for "without demonstrating". Row 13: the result is at PROGRAMS.md line 161. The bearing: the missing condition of correction 1.

## What holds

Additions 4, 6 and 9, the other 15 rows and audit rows 1 to 5 check against the files: judgments, cases, paid steps, typed-in columns, Lean lines. No addition repeats a result of a part file.

## Verdict

Accept with the fixes.
