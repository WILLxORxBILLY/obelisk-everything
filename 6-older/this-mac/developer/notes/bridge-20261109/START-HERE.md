# Start here: the bridge between the theory track and the data track

**Closed 2026-11-09, about 17:31 CST.** The theory session has verified this folder's work and folded it into `notes/model-update-20261109/` and `UNIFIED-MODEL-20261109.md`, which are the model. This folder is the record. Its last state, what changed on the theory side after it was written, and what is still open: `RECONCILIATION.md`, section "Closed". All 65 tests pass against the theory code's current defaults.

Agent-written 2026-11-09 (CST), 13:36 to 14:15. Billy's order is in `ORDER.md`, verbatim. This folder answers its three parts. It is new work in a new folder; nothing outside `notes/bridge-20261109/` was written, and nothing was committed.

**Read this first: the theory track is the authority (his ruling, about 14:22).** While this folder was being written, the theory session gave persuadability its own law on his orders of 13:56 and 14:13. That law is the model's. `RECONCILIATION.md` says, result by result, what here holds for the law, what was rerun on it, and what does not apply to it. In short: parts 1 and 2 hold and were rerun on the law; **part 3's gate is not the law**, and of part 3 only the co-moving-frame theorem and the finding on junctions carry over. Each part file has a status block at its top.

**Then read `PROOFS-FOR-THEORY.md`** (his order of about 14:36: prove what bears on the theory session, and follow what a proof takes away with an alternative). Eight results on the theory track's own code. One of them (T9) corrects this folder: moments tick only on uptake, so a ring with nothing lit has no moments, and two results first written for "a ring at rest" are restated. The two that matter most: under the law a single stray firing starts a wave under load, and no cell rests below the passing threshold while a wave runs; and a one-line alternative, in which order content opens a gate only together with persuasion, passes both criteria of the theory track's own check at both closing rates.

**And `WIDER-GATE-CHECK-RESULT.md`:** the product form, now the law's default by his 15:56 order, tested across noise and load. It cuts stray firings everywhere and lengthens the front under load; with no load it shortens the front.

**What was and was not touched.**
- No real record was opened: no protest rows, no county tables, no chronologies, none of the five sealed movements.
- The theory track's code (`notes/model-update-20261109/py/`) was imported read-only. No file there or in `notes/social-physics-20261109/` was changed.
- Nothing was trained by optimisation. Every record is simulated by the law itself.

## The three parts, one line each

| Part | File | Result |
|---|---|---|
| 1. The wave under the moment clock | `CLOCK-ALIASING.md` | By calendar window a refractory wave looks self-exciting (7 of 8 settings). Reading the clock off the record separates wave from chain reaction with no fit: 0 forbidden firings in about 111,000 against 21,506 in about 122,000. |
| 2. The two-anchor compass encoder | `COMPASS-ENCODER.md` | A channel's place on the compass is the angle of one eigenvector component. Two anchors that are not opposite fix the turn and the flip, and then the loop's direction is measured. On shuffled simulated records: 288 of 288 channels placed, direction 12 of 12. |
| 3. The travelling meld | `TRAVELLING-MELD.md` | A three-phase gate on persuadability makes a melded block travel one cell per moment, proved under eight inequalities. In the frame that moves with it the block's slow modes are real; in the lab frame the same modes rotate. |

## What to read first in each file

Section 0 of each file is the answer in plain words. Then:
- **Part 1:** A4 (why the lull changes sign), A5 (the test with no parameter), A6 (the cap on synergy), and §3's table.
- **Part 2:** E3 to E5 (the read, the anchors, the direction), E10 (it survives calendar windows), and §5 (channels are not cells).
- **Part 3:** item 1 of §0 (the biology runs the other way at the front), G3 (the block), G4 (the co-moving frame), and §4's table.

## Findings he should see before anything is built on this

1. **The gap-junction premise.** The order says junctions open at the wave front. The measurements say they close where neighbours differ, which is at the front. Closing in the wake is supported. The meld travels under either reading (TRAVELLING-MELD §0 item 1, §3).
2. **Opposite anchors fail.** Outer and inner cannot serve as the two anchors. Outer and input can (COMPASS-ENCODER E4).
3. **Weekly tables cannot carry the wave test.** The record must be fine enough that most windows hold one moment or none (CLOCK-ALIASING A7).
4. **One reading failed to be tested.** Getting synergy back on single-moment windows: too few cases in the run (CLOCK-ALIASING §3).
5. **Channels are not cells.** With two channels per cell, about three quarters landed in the right cell (COMPASS-ENCODER §4, §5).
6. **The travelling meld is thin.** At the declared weights it needs load above 0.4, and it is fragile at the noise levels the field law was run at (TRAVELLING-MELD §4).
7. **Three of my own statements were wrong and were corrected here:** the encoder's rule for choosing the eigenvector; the encoder's guaranteed tolerance (it forgot the anchor's own error); and the travelling-block theorem, which lacked the no-backward-block condition. The tests found the first and third.

## What is his to rule (one at a time, when he wants)

1. Which reading of the gate the model carries: opening on uptake, as he ordered, or the voltage match the measurements show.
2. Whether the general coupling may be fitted on simulated records, through his gates. It is the next step for part 2 and was not done.
3. Which features of a real record become channels, and which two are the anchors.
4. Whether any of this is folded into the theory track, the measurement map or the pre-registration of the spatial test.

## How to check it

```
cd /Users/wrm/Developer/billy/notes/bridge-20261109/py
python3 -E -s -B -m unittest test_clock_alias                                        # 12 tests, about 30 s
/Users/wrm/Developer/boyd-jeff/.venv/bin/python -B -m unittest test_compass_encoder   # 14 tests, about 50 s
/Users/wrm/Developer/boyd-jeff/.venv/bin/python -B -m unittest test_travelling_meld   # 12 tests, about 5 s
```
`/Users/wrm/Developer/boyd-jeff/.venv/bin/python -B -m unittest test_canon_sync` runs 6 more on the theory track's law as it now stands. `python3 -E -s -B -m unittest test_for_theory` runs 21 more for `PROOFS-FOR-THEORY.md`. All 65 pass against the theory code as it stood at close-out. `-B` keeps Python from writing bytecode beside the theory track's code. Parts 2 and 3 need numpy and scipy, which the boyd-jeff environment has; nothing was installed.

## Files

| Path | What |
|---|---|
| `ORDER.md` | his question and order, verbatim, and the agent's reading of it |
| `CLOCK-ALIASING.md`, `COMPASS-ENCODER.md`, `TRAVELLING-MELD.md` | the three parts |
| `PLAN-1-clock-run.md`, `.sha256` | the part 1 run, declared before it ran. A note on the first failed attempt was added below the plan afterwards, so the checksum is of the text above the line "## Note added after the first attempt" (checked: it matches) |
| `py/clock_alias.py`, `py/compass_encoder.py`, `py/travelling_meld.py` | the code |
| `py/test_*.py` | 65 tests |
| `py/run_part1.py`, `run_part2.py`, `run_part3.py` | the runs |
| `runs/part1.json`, `part2.json`, `part3.json` and logs | their outputs |
| `lit/L1-…`, `L2-…`, `L3-…` | three literature strands (Opus 5.5, medium effort), each with its sources and how each was read |
| `lit/em.py`, `lit/em-calls.jsonl` | the Emergent Mind helper and its log: 283 calls |
| `PROOFS-FOR-THEORY.md`, `py/for_theory.py`, `py/test_for_theory.py`, `PLAN-2-gate-check.md`, `py/run_gate_check.py`, `runs/gate-check.json` | what this folder has proved that bears on the theory track, and the alternatives |
| `RECONCILIATION.md` | this folder against the theory track: what holds, what was rerun, what does not apply; findings for him |
| `py/canon.py`, `py/test_canon_sync.py`, `py/run_part1_canon.py`, `py/run_part2_canon.py`, `runs/part1-canon.json`, `runs/part2-canon.json` | the law as the theory track now has it, and this folder's results on it |
| `py/theory_sync.py`, `THEORY-SNAPSHOT.json` | what the theory track looked like at the last reconciliation, and a check of what has changed since |
| `CHECKSUMS.sha256` | checksums of every file here at the time of writing |

## Limits of this work

- I did not read the biology papers, or most of the other papers, myself. The strands did, and they mark what they read in full, in part, or cite from memory. A panel would want the Levin quotes checked against the PDF, as the strand says.
- The three parts are separate. The gate of part 3 was not run inside the full law with its order, fatigue, counter species and clock. The encoder of part 2 was not run on a record read through the arc clock of part 1.
- Plan 2 of the noise run and the spatial development run were live in other sessions while this was written. Nothing here uses their results.
