# SPINE: check of the changes file

Agent-written, 2026-12-23. Read: both notes, the seven evidence files, the edge table, the controls, the Lean and `.obl` files behind the rows, the thread at each change. Nothing was run. 40 entries checked: 21 changes, 2 digests, 16 rows, the bearing statement.

**Verdict.** The five corrections hold against the sources. All 155 quotes are exact, every id prints, every old text occurs once. 17 entries need a fix. None is a wrong result; most are a dropped condition. Corrected texts are in the structured result.

## Faults, worst first

1. **Change 19** (medium). The 73 against 8 qubits is exact only "within shared-record construction" (Atlas late-memory file, line 13). The change drops this and does not explain s and n. No stored record has that line: add one.
2. **Change 14** (medium). "The smallest case" is not in the source and is false: two bits already do it.
3. **Digest 0** (medium). "Nine Lean files": the archive holds ten. No study is named.
4. **Change 12** (medium). The bound 2m/(2m + e) needs both symbols to have runs of at least m. It is a bound, not an exact law.
5. **Change 11** (medium). Which lower bound is not said (direct access limited, every answer kept).
6. **Change 8** (medium). "494 of 704 full maps" drops the hypothesis that the 704 meet. S^⊥ is not explained.
7. **Change 9** (low). The lemma needs "at least r" and "for each fixed input of the first part".
8. **Change 18** (low). The message says that one more demand, no reversal, picks one of the two behaviours.
9. **Change 1** (low). The cited sentence is about a neighbouring example.
10. **Change 5** (low). "That report" has no antecedent.
11. **Change 4** (low). "The leading coefficient" of what: the exponent m²/2.
12. **Change 13** (low). The return chance is for independent round trips.
13. **Row 7** (low). `Order.obl` does not state the count of three; Lean needs `attained` beside `only_three`.
14. **Row 15** (low). Not a result; restated as the shared-cost law.
15. **Row 9** (low). `separation` is a second statement.
16. **Digest 1** (low). No study is named.
17. **Bearing** (low). Not every result is an exact law: some are bounds and rates with attainment conjectured.

## The named results, and the thread

- **Compression defect.** D = PT²P − (PTP)² = L*L, common binary experiment; one open bit exactly when PTP = 0 on the least carrier. Written proofs. The thread is right.
- **Force is not a selector.** Two tests of existence, four outcomes; two selectors disagree on 246 of 648 relations, in the exchange model with supplied effects. Reported. The thread is right.
- **Entropy as rank.** Turn model with m supplied anchor pairs: entropy and least fixed repair are m − j. Written; one Lean theorem by the report. The thread lacked it (change 6).
- **Quarter turn by least memory.** Needs the entry condition. The thread was too wide (change 3).
- **Rank is not cost.** L = dim E + dim(E ∩ S^⊥); turns L or L + 1. Counts by search. Absent from the thread (change 8).
- **Selector cost.** Selector law: written, eight lemmas. `Shared.optimal` is the law for independent blocks: reported Lean end to end, no source. The thread gave name and status to the shared-control law (changes 0 to 2).

## Missed by the writer

- A correction: the row *arithmetic decoder* in `C2b.md` drops p at least 5, m below p(p − 1)/2, p not dividing m.
- A known trace keeps every distinction; loss enters by selection (Beal arc, lines 44 to 66).
- Windows of k readings: one full cycle with half reversal at k = 2, none at k = 3, 4, 5 (line 625).
- The midnight incidence identity (part II, first paragraph).
- The retention law N = 2m − max(0, t − 1) (line 382).
- The cost of a period, ord_p(2) (line 565).
- Recognition at depth three, differentiation at depth four (Fork-Blueprint arc, line 207).

## Not done

Not read: `Resume.obl`, `Seven.obl`, `Factors.obl`, the 24-cell Lean file. Messages: only M02, M05, M09, M11, at the named lines.
