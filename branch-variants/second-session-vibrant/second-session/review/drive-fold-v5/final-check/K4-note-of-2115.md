# K4: the hand-written entry on the note of 21:15 UTC

Agent-written, 2026-12-23. Read in full: the note, both source reports, six more reports. Read as text, not run: `Outside.lean`, `Recovery.lean`, `Collapse.lean`, both replay scripts. Nine faults: 1 high, 1 medium, 7 low. Old and corrected sentences: in my answer to the session.

## Faults, the worst first

1. **High. The decoder sentence drops a condition.** "a probe outside its two profiles": the probe must also tell the two ends apart (note line 34; README line 11; `Outside.lean` lines 9 to 10). As written it is false. In an isolated triangle the third profile is outside both ends and sees both, and no decoder exists. The claims of T-pub-08 and T-pub-15 drop the same word.
2. **Medium. A limit without its theorem.** "no finite bound on access" belongs to the graph theorem (note line 38; `dec18_synthesis/Proof.md` lines 3, 5, 23). The entry never states that theorem.
3. **Low. First result.** No standing: the limit is written mathematics (README line 271; ST-B098-005). No quantity, no "unlimited memory", nothing said to grow (README lines 3, 38 to 51).
4. **Low. Second result.** A criterion of what? Whether the signed operator norm tends to zero (note line 18; ST-B101-002). By its report it is Lean (`cocycle/README.md` line 101).
5. **Low. Third result.** No number (note line 23).
6. **Low. Replays.** The two ids cover parts 1 and 4 of four (parts 2 and 3: note lines 20, 29).
7. **Low. Open point.** "changes nothing" is the session's reading; the quote does not speak of the open point.
8. **Low. Closing.** "two source reports": ST-B098-003 is from a third.
9. **Low. Left out.** The ten-profile theorem (README line 19: written, not Lean; not replayed).

## What held

- **Selection.** Under `exact/`: 710 files, 144 `.md`, 499 `.lean`, 67 `.obl`; 380 distinct contents (132, 220, 28). `public-record-magic-limit`: 274, the collection's whole folder. `invariant-crosscheck`: 436 of 653; 217 Lean files left out. All 710 have the bytes of the same paths in the collection.
- **Results.** Numbers and models agree with the note and the reports. "Tends to 4ε²" is a limit in the source, about the encoder only (README lines 3, 13, 51). "Lean, by the study" is right for both statements (README lines 11, 15, 35; `Outside.lean` lines 14, 48, 85). The study's check log is not in the collection.
- **Quote and ids.** The quote is word for word in T-pub-11. All 16 ids print; each stored quote stands at its line.
- **No sentence** derives one result from another.

## Count 5

Confirmed: 6,653 rows, 5,268 distinct checksums, all in the repository. 5,267 recomputed from plain files, one from inside a `.gz` file. Four rows hold a second checksum (`audit_sha256`, "later version") that the repository does not hold.

## Verdict

Not ready as written: fault 1 makes a result false, fault 2 misplaces a limit. Counts, quote, ids and Lean tags hold. With the corrected sentences it can go into step 3.17.
