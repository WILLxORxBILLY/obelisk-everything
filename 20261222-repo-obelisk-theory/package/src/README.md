> **ERA label (agent-written 2026-11-14, tracker #231; bookkeeping, it adopts and retires nothing).** This software was written module by module while the theory was changing, and several modules open on the October picture as if it were current. It is not. Which parts belong to which picture is listed in [package/ERAS.json](../ERAS.json), one group per module: **current** (implements what the approved text states today), **history** (rests on a picture a later ruling ended; kept runnable and tested as software; not the model) and **not-settled** (the record does not settle it). The current model is stated in [theory/CURRENT-POSITION.md](../../theory/CURRENT-POSITION.md); [theory/current.md](../../theory/current.md) opens with it in plain words. The docstring of every module under `obelisk/` opens with its label. A docstring or README that says "the theory" and cites `theory/THEORY.md` sections describes the picture of its date, not the current text.

# Source code

## Purpose

This folder will contain Obelisk's reusable software implementation.
`src` is the conventional abbreviation for source.

## Content responsibilities

1. **Data structures:** represent model objects, records, windows, and declared application inputs.
2. **Validation:** distinguish valid inputs, missing evidence, and contradictory data.
3. **Computations:** implement the defined geometry and State Law with explicit application choices.
4. **Public interface:** expose operations and structured, inspectable results.

The implementation must not silently select an axiom, measurement method,
normalization, or drawing rule. This describes its responsibility; it does
not select a data schema, algorithm, or application method.

## Accepted implementation boundary

Python is the initial runtime language. The implementation belongs to one
installable Python project, with a public Python interface and an `obelisk`
command. Applications use this interface; `src/` does not depend on applications,
experiments, or test code. It must not require test fixtures or proof tools at runtime.

## Current state (2026-11-14, agent-written, tracker #231)

Current: `window.py` (the State Law over one window of supplied records, with a gap from a supplied volume), `normalize.py` (two maps a caller may name), `geometry.py` for the reference cone, departure, the cell domain and the gap from a supplied volume (its `pairing_b` and `opposes` are history, W-091, and `is_expression_position` is the package's own older domain, superseded by the approved text's, so `geometry.py` is current by parts), `cli.py`, `__main__.py`, `__init__.py` and the packaged example `obelisk/examples/synthetic-window.json`. Their authority is the State Law and the geometry in [theory/CURRENT-POSITION.md](../../theory/CURRENT-POSITION.md) (sections 2 and 4).

History, kept runnable and tested: `cells.py`, `polar.py`, `regions.py`, `drawing.py`, `flow.py`, `worlds/` (`planted.py`, `reading.py`, `flow_world.py`, `rivals.py`, `rival_scoring.py`, `sorting.py`) and the viewer. They rest on cells that move between moments (withdrawn by W-090, "a fixed place"), the angle test from A (W-091, "the angle test from A has no meaning. it does not belong in the theory."), and the tent and the drawing rules for the envelope (W-085, W-086, "archive it. no longer part of the theory").

Not settled: `meg.py` and `worlds/planted_agents.py` (whether goal-directedness measures activation as W-082 defines it).

## History: the October summary of the software (written before 2026-11-10; kept unchanged below)

`obelisk/` calculates one explicit window for Python 3.12 or later.
`window.py` accepts the invocation, endpoint records, and window, validates
them, and applies the State Law. `normalize.py` contains two maps a caller
may name, `signed_unit_fraction` and `signed_tanh`, with their scope left to that caller.
`geometry.py` implements the cone volume, departure, cone membership, the
pairing B, opposition, and the gap obtained from a supplied state-space volume.
`cli.py` reads JSON and writes JSON. `obelisk.__version__` reports installed
package metadata. The base runtime uses the Python standard library.

With the optional extra `worlds` (`pip install ".[worlds]"`, numpy and scipy):
`drawing.py` computes the two candidate drawing rules, hull and shadow, side by
side and selects neither; `meg.py` is the MEG activation instrument (L2) for a
finite MDP; `worlds/` holds the planted world (W1), the self-sorting-array
world (W2) and the reading chain that routes every reading through
`window.assess`. These are instruments and worlds an application declares,
not theory. See the
[license scope](../../LICENSE.md) for original software code and the
usage guide (canonicle `oversight/experiments/guide/USAGE.md`, not in this repository) for inputs, outcomes, and limits.

See [architecture](../../design/ARCHITECTURE.md).
