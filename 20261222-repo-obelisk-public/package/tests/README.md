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

Self-contained public tests run with `python -m pytest package/tests -q`.
The historical Canonicle repository-integrity tests are kept in the private
source archive, not counted as passing tests here. They import monorepo-only
`oversight` modules and are not application behavior tests.
See [verification](../../docs/VERIFICATION.md) and [architecture](../../design/ARCHITECTURE.md).
