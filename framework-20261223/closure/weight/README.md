# closure/weight: the weight on readers is forced

Framework session, Jan 2, 2027. Read `WEIGHT.md` first. Plate: `PLATE-weight.svg`.

In one line: the weight on readers (which reader one is) is a reading, so decision 3 applies to it as step 26 and step 64 apply it
to the trace rule; readers of a linked start are one orbit of turns (Ellis, `all_alike`); so each kind of reader counts once. The
weight stands or falls with the trace rule, and step 402's own rule ("equal for readers that a turn carries into each other,
free between the others") leaves no others.

Replay: `bash replay.sh` (python3; set `OBL` for the native files, `LEAN_BIN` and `MATHPROJ` for the Lean file).

| File | What |
|---|---|
| `WEIGHT.md` | the report: collision, forced, each premise removed, counts, attack points |
| `lean/ReaderWeight.lean`, `.log` | 11 theorems, standard axioms (Mathlib v4.15.0) |
| `weight_scan.py`, `.log` | all linked starts to 6 items; E6, E7, E8; readers against charged meanings; the inventory by meaning |
| `gen_obl.py`, `obl/W1_pair.obl`, `obl/W2_e6_readers.obl`, `obl/W3_row_control.obl` | native judgments, 5, 7 and 4 |
| `plate.py`, `PLATE-weight.svg` | the plate, drawn from the log |
| `replay.sh`, `SHA256SUMS` | the replay and the checksums |
