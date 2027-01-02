# Package fix for the two pre-run findings (tracker #26)

```text
owner: ratchet          reviewer: starscream (fix-review.md)          tracker: #26
base: main 5fe2714      changed file: package/src/obelisk/regions.py (+ tests)
lead's instruction (2026-10-24): hold the frozen v2 run; fix both defects as a bounded software
  change, same numbers elsewhere, regression tests, no declared setting or threshold changed;
  the protocol owner re-pins as v3 after Will's word to merge.
```

The findings and their diagnosis are in `../FINDINGS.md`. This file is the fix's record.

## What changed

`package/src/obelisk/regions.py` only. `flow.py`, `polar.py` and the other pinned files are untouched.

1. **`TIE_TOL = 1e-14`, `_tie`, `_Section.rho_on`.** `_piece` no longer splits a theta piece whose probes disagree only at rounding level. If every probe's winning radius equals the first winner's radius on that winner's own branch to `TIE_TOL · a`, the piece is integrated along that branch, as a uniform piece is. If that agreement holds across the piece (it is checked at the probes, the same assumption a uniform piece rests on), the area moves by at most about `TIE_TOL · a² · (hi − lo)`. Real crossings are split as before: the review found none accepted as a tie in 115 adversarial slices, and |new − old| ≤ 2.2e-14 on the 104 the old code could finish.
2. **`_group_terms`, `drawing_rule`, `drawing_gap`.** Gaps are now added over the wedge groups: the closed form for a lone cell, and the group's own quadrature otherwise (sections cut at that group's heights for the tent and the sweep, `sector_rule` for the sector). The bracket is the sum of the groups' error estimates. This is the sum `flow.drawn_gap` descends. `tent_rule`, `sweep_rule` and `section_gap_estimate` still integrate all cells at once, so the existing section tests keep testing sections.
3. Module docstring: a "Wedge groups" paragraph.

Tests added: `test_regions.ReachTests.test_cell_hovering_above_the_floor_is_cheap` and `test_rounding_ties_are_not_split`, and `test_flow.TwoCellTests.test_reported_gap_is_the_flows_gap`.

## New blob ids (for the v3 re-pin)

```text
regions.py  479199403dd2   (was f065417530e8; aad762e8e712 at b2f35c2 before the review's comment/docstring errata, same code)
flow.py 37252adce6fa  polar.py d7cc584590d5  window.py 7b034de22895  normalize.py df955819509d
cells.py d38ca69ad3b9  geometry.py bfa15e79a747  worlds/flow_world.py cb0d33e1a421
worlds/reading.py 47b0e0d817c6   (all unchanged)
```

## Before and after (this machine, `/usr/bin/python3`; `before-after.md`, `scripts/`)

| case | before | after |
|---|---|---|
| seed-3 world, records 7–11, tent `drawing_rule` (a cell at height 1.14e-4) | 43.6, 60.7, 135.9, 81.0, 146.3 s | < 0.001 s (`drawing_rule`); 0.07 s all-cells sections with error estimate |
| hand-made group (0.95, 0, 0.45) + cell at height 1.14e-4, 60° apart, tent sections | 9.39 s, 126 994 pieces | 0.09 s, 1 250 pieces; value 0.092449253701172407 in both, bit for bit |
| reduced end-to-end driver run (development seed 3, 8 records), tent step-level job | killed unfinished after more than 20 min | 20 s; whole 43-job run 242 s wall |
| seed-3 start (groups [[0, 2], [1]]), tent: reported gap − `flow.drawn_gap` | 5.71e-9 | 0 |
| same, sector / sweep | 1.1e-16 / 3.3e-16 | 1.1e-16 / −1.1e-16 |
| 7 configurations × 3 drawings (`before-after.md`): `flow.drawn_gap` | — | bit-identical to before in all 21 (and in the review's 5 configurations, incl. a two-group sector case and a covered cell); measured, not proved in general |
| same: all-cells section integral (`section_gap_estimate`) | — | bit-identical to before in all 14 tent/sweep cases |
| same: `drawing_rule` gap, new − old | — | ≤ 2.7e-15, except the two-group tent case (−5.71e-9, the intended change); on the review's hand-made multi-group configurations up to 2.2e-7 (tent) and 7.8e-8 (sweep), inside the old brackets |
| two-cell tent and sweep `gradient` at (2, 0, 0.6) + 60° | 2.28 s / 2.33 s CPU for 3 calls | 2.27 s / 2.30 s; vectors bit-identical |

The 0.07 s figure is the all-cells section integral on those floor-hover records, after the tie fix. `drawing_rule` itself takes under 1 ms there, because the cells sit in separate wedge groups and use closed forms.

## Tests (verbatim summaries; outputs kept here)

- New modules, default: `Ran 45 tests in 27.940s  OK (skipped=2)` (`tests-output.txt`, final `regions.py`). Before the fix it was 42 tests, OK.
- New modules, `OBELISK_LONG=1`: `Ran 45 tests in 3187.247s  OK` (`tests-long-output.txt`). Run on the fix before the docstring paragraph was added; the code is identical.
- The new tests on the **old** package: `test_cell_hovering_above_the_floor_is_cheap FAIL (126994 not less than 5000)`, `test_reported_gap_is_the_flows_gap FAIL (5.710462713803821e-09 not less than 1e-12 : tent)`, and (review L3) `test_rounding_ties_are_not_split` also fails there, with 8 and 32 probes differing by 3.47e-14. On the fix all three pass. The third test checks only that the result does not depend on the probe count on one degenerate slice. Real crossings are covered by the existing union-by-angle and #17 tests.
- All package tests, uninstalled (`run_tests.py all`): `Ran 173 tests  FAILED (failures=6, errors=13, skipped=31)` (`tests-all-output.txt`). The FAIL/ERROR set is identical to #21's recorded run (`diff` empty). Those are the `test_cli` and `test_installed` tests that need the installed console script.
- `python -m pytest package/tests` (venv `~/.venvs/obelisk`, `PYTHONPATH` set to this worktree's `package/src`, since the venv's editable install points at another worktree):
  - With `package/tests/repository` ignored: `1 failed, 170 passed, 2 skipped, 38 subtests passed` (`pytest-output.txt`). The failure is `test_installed.py::InstalledWindowTests::test_console_example_writes_a_synthetic_reading`, the pre-existing editable-install failure recorded on #21. It fails identically on the unmodified package.
  - Without the ignore, collection stops on `package/tests/repository/test_retained_obelisk_integrity.py`, `No module named 'oversight'` (`pytest-output-collection-error.txt`). That is pre-existing: it needs an outside module.
- #21's report script (`report-output.txt`, about 1 h under load) against its recorded outputs:
  - Every printed number is identical to `report-output-after-review.txt` (sections A, B, D, E, H, I, K) and to `report-output-CFGJK-before-review.txt` (sections C, F, G, J).
  - The single-cell brackets in section B now print ±0.0e+00, because they are closed forms.
  - Section C's two-cell tent prints 0.97452, as the after-review value does; the old 0.97433 was the pre-review 8-probe value.
  - Only timings differ. Section J's are longer because that file was timed at 8 probes before #21's review, and this run shared the machine.

## What this does not do

- It does not edit the protocol. The run still refuses on the v2 pins (`regions.py: blob aad762e8e712 != pinned f065417530e8`) until the protocol owner issues v3.
- It changes no declared setting. `Z_SUB`, `Z_ORDER`, `PROBES`, the sector defaults, every threshold and every flow setting are as they were. `TIE_TOL` is a new numerical tolerance inside the section quadrature. **But ε's inputs change** (review M1). The `drawing_rule` brackets that PROTOCOL §5.1 builds ε from are now sums of per-group error estimates, with lone cells at ±0. Their widths moved on multi-group configurations, for example tent 5.9e-6 → 7.2e-6 and 9.3e-6 → 1.7e-5, and sweep 4.4e-8 → 3.1e-7. So ε's formula and floor are unchanged, but its per-window values move by up to about 1e-6. The v3 dated reason must name this as well as the new pins.
- The flow's trajectories are unchanged as far as measured: `drawn_gap` and the gradients are bit-identical on every case compared. The reading's gaps change for configurations of more than one wedge group, by up to 2.2e-7 on the review's cases, and so do the brackets (above).
- Lone cells in `drawing_rule`/`drawing_gap` always use `gap_one_cell` at its defaults with error 0, whatever settings the caller passes (review L2). `flow.drawn_gap` always did this. No caller passes settings, so no number changes; the docstring now says so.
- No frozen start was run.

## Review (fix-review.md, starscream: pass with changes) and what changed

- **M1** (record): the measured range of the gap and bracket changes replaces "about 1e-9" in FINDINGS and here. The ε consequence for v3 is stated above. The old sweep mismatch (7.8e-8) is recorded in FINDINGS.
- **L1**: the tie bound is reworded as conditional, about `TIE_TOL · a² · (hi − lo)`, in the `regions.py` comment, FINDINGS and here.
- **L2**: the `drawing_rule` docstring now says lone cells take `gap_one_cell` at its defaults with error 0, as `flow.drawn_gap` does. No code change.
- **L3**: the third test's failure on the old package is recorded, and its comment now says what it checks.
- Default suite after the errata: `OK (skipped=2)`, 45 tests. The errata touched comments and docstrings only, so the long-suite and report runs above (on aad762e8e712) stand for the code.
- Driver re-review (driver-review.md, last section): F4–F8 pass, and one change was required. A C10 job with empty rows must FAIL; it now does (`run_protocol.py`, C10 "the run has steps"). The self-test passes.
