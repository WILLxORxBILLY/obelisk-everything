# The joined reading: how the position was built and tested

Agent-written, 2026-12-23, by the second deep-pass session.

The position is the part "A joined reading" of `../../ALGORITHM-LATEST-FIRST.md`. This folder holds the steps that led to it.

| Step | Files | What it is |
|---|---|---|
| 1 | `THESIS-first-draft.md` | Ten claims by the orchestrating agent, written after it read the register of the language (D1 to D7, F1 to F22) in full. This draft has faults. It is kept so that the corrections can be seen. |
| 2 | `B1-base-and-code.md`, `B2-history-and-newest.md` | Two agents built their own joined statements. They were told not to read the draft or the two sessions' accounts. |
| 3 | `R1-register.md`, `R2-code.md`, `R3-newest.md`, `R4-history.md`, `R5-rival.md` | Five agents tried to refute the draft: from the register, from the code, from the newest texts, from the history of 2026-12-12 to 18, and from three rival readings. |
| 4 | `CRITIC.md` | One agent compared all seven results and listed what must change. |
| 5 | `FACTCHECK.json` | Three agents tested the rewritten text sentence by sentence: 133 sentences, 47 faults. All are corrected in the account. |

Each `.evidence.jsonl` file holds the quotes that a report rests on, with file, line, date and speaker label (396 records). `NEW-EVIDENCE.jsonl` holds 82 more records by the orchestrating agent. A script checked each quote word for word against its file.

## Result

- The three readings (the draft and the two independent ones) agree on a skeleton: one relation between a record and an answer, read at all record values (recovery) or at one (force); a colliding pair when it fails; the same test on futures; and choice left outside.
- The refuters and the critic changed ten points of the draft. The largest: the register names the whole layer of judgment "Force logic", so force is not one use among others; the "minimum repair" is not the "minimality" of the register; "binary x sign" is larger than the algebra of `other` and `change`.
- No verdict of "holds" was given to all ten claims by any refuter. No claim was overturned at its centre.
- After the tests, the orchestrating agent made one calculation of its own (`../../tools/sign_check.py`, its own script): the register's comparison is the sign that two of Core's signed words pick up when they change order. It joins the two starting points on three counts. It is not a Lean proof.

## Limits

- Nobody ran any program or proof.
- The statement that no user message defines the algorithm as the recovery test rests on a keyword search.
- The newest texts (the overnight sessions and the Drive files of 2026-12-22 and 23) are AI texts, and many are rebuilt from screen recordings.
