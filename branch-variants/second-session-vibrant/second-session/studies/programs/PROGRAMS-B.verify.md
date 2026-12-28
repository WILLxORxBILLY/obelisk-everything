# Check of PROGRAMS-B.md

Agent-written, 2026-12-23. I did not write the table. Nothing from the collection was run. My scripts read files as text: `/tmp/claude-0/s/359679107335/scratchpad/bw/scripts/pbv_*.py`.

## What I did

All 42 rows read against their cards. Files opened for every "less", "more" and "empty or typed in" row, and for 7 of the 14 others. All 504 evidence ids exist, sit in the row's study, and their quotes are exact.

## What holds

- Verdict counts (17, 8, 13, 3, 1) match the rows as written.
- concord-29159: 73 strict files, 168 force judgments, 33,492 bits; 99 local judgments. Leaf33 repeats Leaf1's table; Opposite is an identity; Group1 leaves one chain unjudged.
- history-control 172 and history-replay 63 judgments; paid-step formulas.
- frame-query: 71 judgments; banks 3,912 prove and 184 refute; `chiBit` is one typed-in column in all 64 banks.
- force-return: 65 judgments; identities 6 of 10, 5 of 8, 10 of 14; Pulse has 9 of 391 paid lines feeding a judgment.
- Regrow's one judgment holds by construction. Metric's `bounded` is typed in; 13 paid nodes.
- Lean theorem counts match the files, except the two named below.

## Faults

High
- concord-29159: `Orientation.cert.lean` line 152 states `og_one_gate_feasible_18 = false`. `Exact.lean` proves it `= true`, and the README says Lean rejected the file. The row only says the theorem is "about one gate". The "What recurs" Lean bullet also omits false certificate rows.

Medium
- identity-29199: the row itself says the labels and the orientation column are typed in, yet the typed-in column is empty and the verdict is plain "less". Counts become 16 and 9.
- 24-cell: the folder copy has 88 theorems, 54 fewer, not 18 fewer. 18 is the gap in `#print axioms` lines. The larger file is in a Drive zip outside the collection tree.
- obl-direction-29580: "1 Lean of 41 files" is wrong. The folder holds 298 files, 16 Lean and 76 `.obl`.
- "0 .obl on the list" hides unread programs with judgments in rows marked "same": maximal-29199 (2), self-admit-29199 (3), necessity-29078 (2), obl-a1-a2-derivation (1), obl-unified (2). Also enactment-3e80: `Path.obl`, 256 judgments, cited by the report.

Low
- Counts: gravity-complexity has 17 Lean files, not 18; transfer 18, not 22; disagreement-bridge 8 at the top and 20 with `input/`; `Futures.lean` has 7 theorems, not 6; history-control has 28 `.obl`, 27 read.
- Unread `.obl` not named: concord-29078 (5 files, 143 judgments), concordance-29199 (5, 51), interference-29078 (6; five hold no judgment), hc4-obl-compose (9), metric (`Futures.obl`), clocks (`Obstruction.obl`).
- witness-29078: two of Carry's four theorems are about XOR masks, not the code. The typed-in targets of Compile, Derive0, Learn and Trace are not listed.
- compose-contact: "no two reads cover" overstates; Fork tests two of three pairs.
- parity-wyner: the seven listed results are not the seven challenge statements.
- Study names of the OB-EARLY-1 rows are not full paths.

## Not checked

Proofs were not rebuilt. Long literal columns were counted, not read. For p5, pnp-cycle4 and pnp-cycle7 I checked counts only.
