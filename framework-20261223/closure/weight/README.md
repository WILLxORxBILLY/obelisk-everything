# closure/weight: the weight on readers, forced where nothing is kept

Framework session, Jan 2, 2027. Read `WEIGHT.md` first. Plate: `PLATE-weight.svg`.

In one line, as corrected after the Ellis session's attack: the weight on readers is a reading, so decision 3 applies to it in its
reading form (step 64: "a reading that no turn changes"). With nothing kept, readers of a linked start are one orbit of turns
(Ellis, `all_alike`) and each kind counts once; that takes the choice out of step 186. With a record, only the turns that leave it
alone fire (step 64): an open answer is still half and half, but kinds of reader weigh alike only within each orbit of those turns
and are free across. The first version's "stands or falls with the trace rule" is withdrawn.

Replay: `bash replay.sh` (python3; set `OBL` for the native files, `LEAN_BIN` and `MATHPROJ` for the Lean file).

| File | What |
|---|---|
| `WEIGHT.md` | the report: collision, forced, each premise removed, counts, attack points |
| `lean/ReaderWeight.lean`, `.log` | 13 theorems, standard axioms (Mathlib v4.15.0) |
| `weight_scan.py`, `.log` | all linked starts to 6 items; E6, E7, E8; readers against charged meanings; the inventory by meaning |
| `gen_obl.py`, `obl/W1_pair.obl`, `obl/W2_e6_readers.obl`, `obl/W3_row_control.obl` | native judgments, 5, 7 and 4 |
| `plate.py`, `PLATE-weight.svg` | the plate, drawn from the log |
| `replay.sh`, `SHA256SUMS` | the replay and the checksums |
