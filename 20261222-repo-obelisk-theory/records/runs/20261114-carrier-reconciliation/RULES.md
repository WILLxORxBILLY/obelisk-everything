# theory/formalization/RULES.md: statements changed or marked (tracker #223, TC-045)

Agent-written (alpha-trion, for the head session `b7231f99`), 2026-11-14. Applied by `tools/apply.py` with `tools/edits_rules.py`. RULES.md is an approval carrier of the claims register (S52 and INTERIOR rows). Every statement cell the register binds is unchanged word for word: the edits are in the header, in plain-words cells, and in unregistered note paragraphs. IDs, sections and table order are kept.

| # | Where | Old words | New words, or "marked history" | Now follows |
|---|---|---|---|---|
| R1 | header, line 3 | "The encoding itself stays PROPOSED until Will approves it." | approved in five items (S52), not ratified; the blanket PROPOSED wording does not reverse it | S52; STATUS.md |
| R2 | header, end of line 3, and a new paragraph | "W-093 ... is not carried into this file's rows; carrying W-090 and W-093 into the carriers is open (tracker #137)." | carried by a new dated paragraph: how to read the file now (cell one fixed spot, same point every moment; expression what sits at a cell; no content; `place e` the point of the cell; the 2026-10-22 instruction to read "expression" as "cell" is history; which sentences are history) | W-018, W-090, W-093, W-101, W-105 |
| R3 | A9 plain | "For cells (TC-020): the cells present at the moment, one position per cell per moment" | each expression at its position, at a cell that is the same point at every moment; the TC-020 reading marked history | approved §2; W-090, W-093 |
| R4 | A10 plain | "A cell's height and direction may differ between moments; departure stays d = r − (1 − h) at the current height." | marked history: that reading is history since W-090; departure "at the cell's height" | W-090; approved §2 (S51) |
| R5 | A13 plain | "Cells lie on or outside the cone, the place expressions had (... carried to cells by W-018)" | "Cells lie on or outside the cone ..., and expression sits at cells (W-093); ... tilt from A is kept as a quantity only, with no meaning (W-091)" | W-093, W-091 |
| R6 | §A, after "Deliberately not axioms" | (none) | note: drawing rule open, named rules archived, no cylinder, no field or boundary law, activation given from outside with no formula | approved §2; W-086, W-092, W-105, W-055 |
| R7 | T10 plain | "Will's cylinder candidate works." plus "Whether the candidate ... stays a candidate is not decided" | marked history; no cylinder, so not a rule or normalization of the model and no normalization built on it is a candidate; no formula selected | W-092, S45 |
| R8 | §E head note | "`CURRENT-POSITION.md` line 81 keeps ..." | line number dropped; dated note: W-103's one self-duality condition back, no row restored; moving rows history since W-090 | W-103, W-091, W-090 |
| R9 | §E1, "**For cells (TC-020, W-024, W-026):**" | bookkeeping for turning cells, with a bare W-090 quote | marked history, ended by W-090 | W-090 |
| R10 | §E4 head note | "The content-identity item stays." | stays as written (bound, CL-178); its "content" and "by label ... after a turn" marked history; the approved sentence "Each application declares cell identity across records." | W-105, W-090; approved §2 |

**Register.** `make pins`: 382 rows {approved 206, retired 57, unapproved 119}, unchanged in number and status. Against `main` (`5cbe6e17`), beyond carrier line positions, one row changed: CL-137 (T10), its `plain` field now the new plain-words cell. CL-100 (A9) and CL-104 (A13) keep their recorded plain words (the builder keeps them for rows bound to amended lines). No row retired, no row minted, no succession, no `refused_rewordings` declaration. Refused entries: 19, all known at the base.

**Stopped on, not changed.** The statement cells that still picture the October model, because the register binds them by their exact words and rewording one would retire an S52 or INTERIOR row and mint its successor under S52, an approval of words Will never saw (an over-claim the register cannot express otherwise): A13's "i.e. tilt from A in [45°, 90°)" (a quantity only, noted in its plain words); T10's statement "the cylinder room is `2π/3`; the candidate `n x = x / (2π/3)` satisfies A11 on gaps within the cylinder" (marked history in its plain words); the archived §E rows; E4's content-identity bullet (CL-178, marked by the E4 note); and the refused rows A10, D9, D10, T27 to T32 and the E3 and E5 notes, already history. A statement change there is for a change record that Will's approval covers by name, or for the head to settle.

Counts: restated 4 (R1, R2, R5, R6), marked history in place 6 (R3, R4, R7, R8, R9, R10).

Checks after this document: guard clean on RULES.md; `claims_register.py check` exit 0.

**After review-223 (2026-11-14).** The old words above are abridged; every replaced passage, exactly as it stood at `main` `5cbe6e17`, is in [`theory/history/CARRIERS-superseded-20261114.md`](../../../theory/history/CARRIERS-superseded-20261114.md), under this table's numbers. The review's fixes to this document are listed in [ROUND2.md](ROUND2.md).
