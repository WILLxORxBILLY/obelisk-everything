# PGOB: check of the changes for the cards PG-032 to PG-044

Agent-written, 2026-12-24. 31 entries checked. 17 faults: none high, 5 medium, 12 low. Nothing to drop. Corrected texts: `PGOB.verify.json`.

**Worst: the change to bridge 10 of section 1 (A1).** The result is right. I read `CommonReturn.lean` in full: theorem `observed_effects` has three hypotheses and says that one legal return word for each signal exists exactly when acts with equal signals leave equal observed effects on every row. That has the form of the recovery test; `Return.md` of the fuller copy heads it *When the intersection becomes an equality test* (line 19). The wording must not go in as written. "Does not reduce to row 8 in every case" can be read as "in every case it does not reduce", which is false: the bridge names a special case two sentences before. The sentence gives no conditions, no status, no study and no folder, and it holds only if the addition to B3 goes in. And the old sentence was not false: the source says "a universal reduction" and the thread quotes that just before. So this narrows a right sentence. My text states the three conditions and the status.

**Medium.**
- B2, composition claim: "a shortest common run to the one request whose reply is the answer" reads as the earliest answer. The study's own schedule (3,3,6) answers at request three, where two is possible. The last step (keep the triples that none beats) was left out.
- B2, hidden act: the condition that waiting is one of the acts was dropped (`Duties.md` line 80). Without it the sentence is false.
- B3, receiver: line 519 of `Receiver85.obl` (both receipt bits fix the table after the act) holds by construction and was not named so. Same in row 10 and audit row 2.
- A2c, triangle: after the sentence on C76 it reads as a case of that sign class. It is another model, edge signs of a graph; no source joins them.

**Low.** The row of C2b: right against `Blueprint.md` line 524; its last sentence names no folder. B3, choice: "states when" for conditions that are only enough; theorem `triples` names no act. Row 11 drops two conditions. Row 15: one of three statements is judged. Rows 4 and 8, audit rows 0 and 1, the addition to C1: the count of judgments that cannot fail is too low. Bearing: "the exact added conditions" is too strong.

**The counts, by my own scripts** (`bw/scripts/pgobv_count.py`, `pgobv_trivial.py`; text only, nothing run). All of the writer's numbers stand: 853 files, 545 distinct texts, 14,303 judgments (each a `prove`), 209 of the form `force(g,1,g,1)`; also 226 pairs, 238 policies, 303 and 79 repeats. Two things more. With each distinct text counted once there are 9,249 judgments, 153 of that form. And 49 more judgments cannot fail (15 and 34 files): a return judgment on an entry that no request rewrites, as in `Duty85M6P127.obl` lines 155 to 157 and 183. So at least 258 of 14,303.

**What stands.** Every quote is word for word in its record; every id resolves; each old text occurs once. The deadline triples agree with `fronts.json` and `visible.json`. Neither Lean file has a `sorry`. No result is in the thread already: I searched the parts for the folder name, the ids and the numbers.

**Bearing.** Right: no contradiction.

**For the coordinator.** Two pairs of additions share a paragraph (B3 *An accepted duty*; B2 *Release*) and older sentences cut them apart; "under this public contract" then follows the wrong contract. I could not move them.
