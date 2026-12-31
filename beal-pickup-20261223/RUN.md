# How to regenerate every saved output

Agent-written, 2026-12-25. Plain Python 3, standard library only. Run from this folder. Times are
from one machine; outputs carry their own `[Ns]` timings, which differ run to run.

## Scripts that need no arguments

Each writes the matching `.out` when run as `python3 NAME.py > NAME.out`. All were rerun on
2026-12-25 in a fresh copy and matched their saved outputs, apart from timings. The rerun also
found one output made by an inline script, now saved as `b16_parity_classes.py`, and one with
no saved output, now saved (`b16_m13.out`).

    b05_invariant_set  b16_decoder  b16_digits  b16_m13  b16_p5_classification  b16_parity
    b16_parity_check  b16_parity_classes  b16_parity_decoder  b16_sharpness  connectedness
    continuation  cylinder_f18  cylinder_f18_check  cylinder_f18_factors  cylinder_f18_path
    cylinder_f18_rate  cylinder_f18_verify  cylinder_join  cylinder_two_mirror  entropy_geometry
    f18_mixture  finite_checks  fork_bridges  fork_occurrence  fork_occurrence_probe  fork_replay
    fork_replay2  least_and_balance  persistence  quarter_turn_actors
    quarter_turn_types  step_adds_distinction  turn_derived  turn_from_grammar
    update_from_grammar  update_no_erasure  b05_invariant_set  formulation_stops  existence_search

`quarter_turn_cost.py` takes the dimension: the saved output is `python3 quarter_turn_cost.py 2`.
`f18_process.py` runs to m = 100 by default. The saved output is `python3 f18_process.py 130`
(about 2 minutes).

## Scripts that need arguments (commands as run in the session)

| Saved output | Command |
|---|---|
| `b16_local.out` | `python3 b16_local.py 5 34 2:5 3:3 5:2` |
| `b16_local_64_81.out` | lines cut from a 12-minute run of `python3 b16_local.py 5 20 2:6 3:4` (the file says which lines) |
| `b16_local2.out` | `for L in 5 6 7; do python3 b16_local2.py 5 $L 6 8 9 11 12 13 14 16 17 18 19 21 22 23 24 26 27 28 29 31 32; done` |
| `b16_local2_p5_deep.out` | `for spec in 2:8:4 2:9:4 2:11:3; do python3 b16_local2.py 5 $spec 6 8 11 16 $MS; done`, with `$MS` the lengths in the file's header lines |
| `b16_local2_p7.out` | `python3 b16_local2.py 5 2:5 6 8 11 16 17; python3 b16_local2.py 7 2:5 $MS; python3 b16_local2.py 7 3:3 $MS; python3 b16_local2.py 7 2:6 $MS`, `$MS` as in the file |
| `b16_structured_p5.out` | `python3 b16_structured.py 5 13,4,3 14,4,3 16,3,2 17,3,2 13,6,3 14,6,3 11,9,3 11,11,3` |
| `b16_structured_p5b.out` | `python3 b16_structured.py 5 16,4,2 16,5,2 13,8,3` (the last job was not finished) |
| `b16_structured_p7.out` | `python3 b16_structured.py 7 23,2,2 22,2,2 23,3,2 22,3,2 24,2,2 23,4,2 22,4,2` |
| `b16_structured2_p5.out` | `python3 b16_structured2.py 5 16,12,3 13,10,3 16,16,3 13,14,3` (first two jobs finished) |
| `b16_structured2_p5_28plus.out` | `python3 b16_structured2.py 5 28,3,2 29,3,2 31,3,2 32,3,2 33,3,2 34,3,2` |
| `b16_structured2_p5_31plus.out` | `python3 b16_structured2.py 5 31,2,2 32,2,2 33,2,2 34,2,2 31,3,2 32,3,2` |
| `b16_structured2_p7.out` | `python3 b16_structured2.py 7 23,3,2 24,3,2 26,3,2 27,3,2 23,5,2 24,4,2` |
| `b16_structured2_p7_30plus.out` | `python3 b16_structured2.py 7 30,3,2 31,3,2 33,3,2 34,3,2 37,3,2 38,3,2 30,4,2 31,4,2` (first job finished) |
| `b16_m13_search.out` | `python3 b16_m13_search.py 8,4` (about 3 minutes) |
| `b16_p7_m23.out` | `python3 b16_p7_m23.py 3,2 4,2 5,2 6,2 7,2 8,2 9,1` (about 6 minutes) |
| `b16_p7_symmetric.out` | `python3 b16_p7_symmetric.py 30,56,8 31,56,8 33,56,8 34,56,8 37,49,7 38,49,7 30,70,10 31,70,10` (first four jobs finished) |
| `cylinder_f18_cosets.out` | `python3 cylinder_f18_cosets.py 2,4 3,8 4,8` |

`b16_lift.py` (arguments: prime, depth, trials, lengths, e.g. `python3 b16_lift.py 5 18 3000 11 12 13 16 17`)
has no saved output; it was a search tool whose finds are reported in section 2b.

## .obl

- Native programs: `cd rooted && python3 gen_native.py && python3 gen_native_b14.py && python3 obl_native.py *.obl`
  (saved: `rooted/native.out`). The reader is checked against the engine's own output by
  `python3 rooted/validate_reader.py` (saved: `rooted/validate_reader.out`, 111 of 111).
- Table-form programs: `python3 gen_b16_obl.py`, `python3 gen_parity_obl.py`, then
  `python3 obl_mini.py B16-decoder.obl B16-parity.obl` (saved: `B16-*.obl.out`).

## Lean

Install Lean 4 with elan (`curl -sSfL https://raw.githubusercontent.com/leanprover/elan/master/elan-init.sh | bash -s -- -y`),
then `lean lean/UpdateForm.lean`, `lean lean/PairLaw.lean`, `lean lean/Readings.lean`, `lean lean/QuarterTurn.lean`, `lean lean/Orders.lean`, `lean lean/Formulation.lean` and `lean -j1 lean/Necessity.lean` (about a
minute; saved: `lean/check.log`, which also holds the rerun of
`20261222-repo-obelisk-obl-foundations/obl-a1-a2-derivation/Boundary.lean`).

## Quotes

`python3 check_drive_quotes.py` (saved: `check_drive_quotes.out`).

`bash lean/build_kernel.sh SCRATCH_DIR` rebuilds the register kernel (`Fundamental.lean` and its
import `Obelisk/Recovery.lean`), reruns it, and checks `lean/Distinction.lean` against it (saved:
`lean/kernel_check.log`).

`bash lean/build_traceturn.sh SCRATCH_DIR` builds `UpdateForm` and `PairLaw` as modules and checks
`lean/TraceTurn.lean` against them (saved: `lean/traceturn_check.log`).

`python3 algorithm/run_algorithm.py` runs the six-step algorithm and checks its `.obl` passes (saved: `algorithm/run_algorithm.out`).
`python3 algorithm/run_algorithm2.py` (saved: `algorithm/run_algorithm2.out`); `lean lean/Grown.lean`.
`pip install ortools`; `python3 b16_p7_collisions.py` rebuilds and checks the 11 p = 7 collisions (saved: `b16_p7_collisions.out`, `.json`); `lean -j1 lean/Collision7.lean`; searches: `b16_p7_sym.py m V Ku secs [CB]`, `b16_p7_fixedA.py Ku V MMAX secs`.
`pip install ortools fpylll cysignals`; `python3 b16_lattice.py p m V a0 u1,u2,.. secs` (one case); `python3 b16_scan.py p UMAX MMIN MMAX secs out.json [m-list]` (scans; section 16b).
`python3 b16_symmetric_law.py` (saved: `b16_symmetric_law.out`): order 8 for every symmetric collision; the stronger parity exclusions for p = 7, 11, 13 (section 16c).
`python3 b16_exponential.py 4 6 19 200 20` (saved: `b16_exponential_k4.out`, `.json`); `lean -j1 lean/Collision146.lean` (section 17).
`lean -j1 lean/B16Seven.lean` (every length from 136); `python3 b16_bruteforce.py`, `python3 b16_crosscheck.py` (saved `.out`; section 18).
`python3 b16_scan_general.py 4 20 b16_p7_general.json 32,27,24,26,23,34,31,33,30,41,38,40,37,64`; `lean -j1 lean/Collision37.lean`; `lean -j1 lean/B16SevenAll.lean` (section 19).
`python3 b16_filters.py` (saved `b16_filters.out`); `python3 b16_scan_filtered.py 5 6 30 b16_p7_filtered_K56.json 23,24,26,27,32,64,30,31,33,34,38,40,41,45,47,52,54` (section 20).
`python3 b16_m32.py`, `python3 b16_m64.py` (saved `.out`); `python3 b16_local2c.py K secs m1,m2,.. [n]` (the automated 2-adic test; section 21).
`python3 b16_local3c.py K secs m1,m2,.. [n]` (3-adic central test; section 22).
`pip install highspy`; `python3 b16_joint_highs.py m K e secs` (joint search; section 23); `lean -j1 lean/Collision23.lean`.
`lean -j1 lean/Forced32and64.lean` (about 5 minutes; section 27).
`lean -j1 lean/B16FiveFinal.lean` (section 30).
`lean -j1 lean/IdealPTE.lean` (section 34).
`python3 f18_best_count_proof.py` (section 35, about 2 minutes).
