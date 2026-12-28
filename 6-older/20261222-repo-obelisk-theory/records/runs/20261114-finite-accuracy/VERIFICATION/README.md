# Verification: the cost of the interface at finite accuracy

**tracker #226** (third part). Agent-written, 2026-11-14. Candidate mathematics about the
records' encoding; adopts nothing. Statements: `../STATEMENTS.md`. Proofs: `../DERIVATION.md`.

## Run

    cd records/runs/20261114-finite-accuracy/VERIFICATION
    PY=/Users/will/Developer/obelisk/package/.venv/bin/python
    $PY -B run_all.py                           # the four checkers, about 15 seconds
    $PY -B compare_states.py                    # tables.txt, under two minutes
    $PY -B states_without_oscillation.py full   # states_without_oscillation.txt, a minute and a half
    $PY -B fitted_state.py full                 # fitted_state.txt, about ten minutes
    $PY -B worst_case_table.py                  # worst_case_tables.txt, about twenty-five minutes
    $PY -B worst_case_table.py A:128 worst_case_tables_128.txt     # one size more, about an hour

The interpreter is the main checkout's virtual environment, read only (numpy, scipy). Nothing is
installed, downloaded or written outside this folder; each table script rewrites its own text
file.

## What each file does

| File | Statement | Arithmetic | Checks, planted errors |
|---|---|---|---|
| `finite.py` | helpers: the chain on depths, the two readings, trajectories, the observability operator, the cut chain, a tally | floats; the cut chain also exact | (none of its own) |
| `check_horizon.py` | F1 | the core of (b) in exact rationals; the rest floats | 14 checks, 3 planted |
| `check_delay.py` | F2 | floats | 4 checks, 2 planted |
| `check_encoding.py` | F3 | the dyadic split in exact integers; the rest floats, random numbers seeded | 24 checks, 5 planted |
| `audit_paired.py` | F5 (audit of I9 of the second part) | exact rationals; the pattern at rest in floats above n = 6 | 35 checks, 2 planted |
| `run_all.py` | runs the four checkers | | 77 checks, 12 planted in all |
| `compare_states.py`, `tables.txt` | F4: mean-square-best forecast table, projected state, the first family of coarser boards, smaller board, singular-value counts, the time grid | floats | tables, no pass or fail |
| `worst_case_table.py`, `worst_case_tables.txt`, `worst_case_tables_128.txt` | F4: a forecast table fitted for the worst case | floats; linear programmes (scipy, HiGHS) | tables |
| `fitted_state.py`, `fitted_state.txt` | F4: the projected law with its encoding and reading fitted for the worst case | floats; linear programmes | tables |
| `states_without_oscillation.py`, `states_without_oscillation.txt` | F4: the reviewer's calibrated coarser board and weighted projection | floats | tables |

A planted error is a deliberately false version of a statement; it counts as caught when its
check fails. A checker exits with code 0 only if every check passes and every planted error is
caught.

## What the checks do not show

- A check on examples is not a proof. The proofs are in `../DERIVATION.md`; the checks test the
  statements on particular laws and would catch a wrong formula, not a gap in an argument.
- Floating point: tolerances are 1e-9 to 1e-12 on quantities of order one.
- **The time grid.** `check_horizon.py` samples time at 12 points per 1/R. The tables of
  `compare_states.py` (A to D and F), `fitted_state.py` and `states_without_oscillation.py`
  sample at 4 points per 1/R; `fitted_state.py` fits on 1 point per 1/R and judges on 4;
  `worst_case_table.py` fits on 1 and judges on 16. Table G of `tables.txt` shows that grids 4
  and 12 times finer move the numbers of table A by at most one; the reviewer found the same on
  a grid 16 times finer. "At every time of the horizon" in the tables means at every time of the
  grid.
- `check_delay.py` tests the cited inequality of Borwein and Erdélyi on examples only.
- `check_encoding.py` shows the random-sign readings working on 16 positions with 6,000
  readings, and the sampled damped oscillations on 13 depths with 20,000 pairs for each side:
  far more numbers than the boards have. Both constructions pay only on enormous boards, and the
  checks are of their algebra, not of their usefulness.
- Every number of the table scripts is the least r at which one construction succeeds: an upper
  bound on the least for its kind. The fits are alternating linear programmes started from the
  mean-square-best readings; another start might do better. `worst_case_table.py` searches by
  bisection and takes for granted that the fit succeeds at every r above the least.
- The tables are computation at N ≤ 256 for five laws with the same totals at every depth.
- `audit_paired.py` reads the eight examples of the second part as data and checks them; it does
  not repeat the search that found them, nor the exhaustive searches of I9 (d).
