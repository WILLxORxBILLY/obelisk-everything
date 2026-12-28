# FIVE: check of the changes file

Agent-written, 2026-12-23. Checked 33 entries: 16 changes, 1 digest, 15 rows, the bearing. Nothing was run.

**What held.** All 114 evidence quotes are exact. Every old text occurs once. Every addition starts from its old text. The three quotes in new text sit inside stored quotes of ids on the same line. All ids print. No "ladder" or "chain"; nothing sorted by who wrote. Replayed counts are marked as the note's replay, and the two receipts hold the same numbers. Nothing is dropped. Sixteen entries need a fix.

## Faults, worst first

1. **Change 5 (B2), high.** It says that with a contact missing "recurrence with both copies present is impossible, by a Lean statement". That is false without one more condition. In the same model, with contact 2–3 gone, 110 → 211 → 110 over contact 1–3 returns with both copies present. The Lean statement `need_edge` has the hypothesis `reached`: a receiving state must be met. The report and the note say so.
2. **Change 10 (B3) and row 10, medium.** "One change alone keeps both copies" holds only with the contacts 1–2 and 2–3 and no third. The Lean list `letters` has only those; the report says a triangle admits other periods.
3. **Change 4 (B2), medium.** It leaves out three ordered sites, no guard, no spare site. With one spare site the report's own word of 13 contacts puts both copies in fixed places.
4. **Change 2 (A2b), medium.** Right content, wrong place: it cuts the thread's next sentence, "A no-preference rule leaves that table", from its table. Fixed as a parenthesis; the end of that bullet is a better anchor.
5. **Digest, medium.** It names no study, garbles one sentence, and drops the receiving state and the note's part 7. Rewritten at 190 words.
6. **Row 9, medium.** It does not say which contact matters for which y.
7. **Low.** Change 9: wrong id for "no first event"; DN-FIVE-46 fits. Change 1: Lean gives S then D for one pivot, D then S for the other. Change 12: the note does not report the two tests. Change 13: the Boolean formulas come from a separate encoding. Change 8: opposite parity is missing; "a third result" miscounts. Change 7: the swap is of the two even labels. Change 15: no status. Row 4: the merge loses two at the pair 0, 2 only. Bearing: sound, one addition below.

**No fault:** changes 0, 3, 6, 11, 14; rows 0 to 3, 5 to 8, 11 to 14.

**When applying.** Changes 0, 3, 4, 5, 7, 10 and 13 point to text that other changes of this file add. Several corrected additions pass 80 words.

## Bearing

No contradiction: I agree. One thing left out supports the main statement. The map of the same branch (Map.md line 88, ST-B108-003) states the remaining question nearly as the thread does and says the results "do not supply that universal implication". The thread does not hold it.

## Missed by the writer

- **Order of contacts.** The maximum is 3n(n−1)/2 when the kept orientations agree and 3(3ⁿ−2n−1)/4 when they alternate (ST-B012-024): exponential against 3(n−1).
- **The counting principle** behind the missing contact: a deterministic rule is one-to-one on the states that return (ST-B071-003).
- **Part 1:** of 288 copying maps, 18 keep the total charge and one is stable. Lean `unique_two_states` has no row.
- **Part 6:** six of fifteen turns lift; 64 assignments in four orbits; two wires with one blank output differ on 8 of 81 pairs of demands, on neither demand alone.
- **Part 4:** the radius results of the survival report.
- **A join.** Bridge.md line 50: the handoff selects the same table as the earlier no-preference rule of gap 3. No record holds that line yet.
- Also: 64 local policies leave two (Cycle.md); nine obstructions of five demands pass every test of four (Ports.md); the record's real sign convention is one of the three that split (DN-FIVE-56).

## Not done

Not read: most study notes of the five folders beyond the eight main reports, the four Lean files and three notes. No proof rebuilt, no hash checked.
