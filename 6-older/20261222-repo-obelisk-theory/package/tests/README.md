> **ERA label (agent-written 2026-11-14, tracker #231; bookkeeping, it adopts and retires nothing).** A passing test here shows the software does what it says, not that the picture it computes is the current model. Each test file belongs to the picture of the module it exercises, as [package/ERAS.json](../ERAS.json) lists them. **Current:** `test_window.py`, `test_cli.py`, `test_installed.py`, the cone, departure and gap tests of `test_geometry.py`, and the normalization tests of `test_worlds.py`. **History** (the picture a ruling ended; kept runnable): `test_cells.py`, `test_polar.py`, `test_regions.py`, `test_drawing.py`, `test_flow.py`, `test_flow_world.py`, `test_planted_cells.py`, `test_rivals.py`, `test_rival_scoring.py`, the pairing and opposition tests of `test_geometry.py`, and the planted-world, reading and sorting tests of `test_worlds.py`. **Not settled:** the MEG and planted-agent tests of `test_worlds.py`. `test_eras.py` checks that ERAS.json and the module labels agree. `repository/` checks the retained 2026-10-18 record, outside these pictures. The current model is stated in [theory/CURRENT-POSITION.md](../../theory/CURRENT-POSITION.md); [theory/current.md](../../theory/current.md) opens with it in plain words.

# Tests

## Purpose

Tests check whether the software behaves as specified. They are different
from mathematical proofs and investigations whose outcomes are not known.

## Content responsibilities

1. **Calculation tests:** known inputs and independently established expected outputs.
2. **Boundary tests:** zero, missing evidence, contradictory inputs, and geometric limits.
3. **Integration tests:** validation, computation, and result reporting working together.
4. **Regression tests:** cases that exposed defects and must not recur.

Passing tests do not prove the theory or validate an empirical mapping.

## Accepted dependency boundary

Tests may import and exercise `src/` and applications. Runtime code must not
import test code or require test fixtures. Test tools stay separate from normal
runtime dependencies. Users do not need them for an application run.

## Current state

[test_window.py](test_window.py) covers readings, numeric zero, Absent,
Inoperative, Unsigned, contradictory L1/L2 pairings, missing evidence, and
invalid input. [test_geometry.py](test_geometry.py) covers the defined
geometry formulas and domain checks. [test_cli.py](test_cli.py) runs the
fixture, a contradictory input, and an invalid input through `obelisk.cli`.
It also checks that both help screens state the supplied-input limit and that
a prose field is rejected without a result file. [test_window.py](test_window.py)
rejects text, corpus, essay, and document fields as window inputs.
[test_installed.py](test_installed.py) repeats the install-facing checks with
the standard-library `unittest` framework: help, version, rejected commands,
metadata, the packaged synthetic example, contradictory input, invalid input,
and the Python interface. The package checker copies that file outside the
source checkout and runs it against fresh wheel and source-archive
installations. It also runs the checkout tests against each clean install.

The documentation checker retains its separate tests under
[.github/scripts](../../.github/scripts/). The model tests use `unittest`.
See [architecture](../../design/ARCHITECTURE.md).
