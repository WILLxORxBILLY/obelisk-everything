# Using the Python package

Original explanatory prose, CC BY 4.0. [License scope](../LICENSE.md).

## Install and invoke

From this repository, Python 3.12+:

```sh
python3 -m venv .venv
.venv/bin/python -m pip install ./package
.venv/bin/obelisk --help
.venv/bin/obelisk window --example --output result.json
```

The example is a **synthetic declared window**, included as an installed package resource. Copy [the readable input](../package/examples/synthetic-window.json) and change its explicitly declared values; do not describe invented values as observations.

```sh
.venv/bin/obelisk window --input input.json --output result.json
```

The command writes structured JSON. Invalid JSON, contradictory observations and filesystem errors return a nonzero process exit with diagnostic JSON on stderr. Well-formed windows can yield a reading or a nonnumerical status. Inspect the status, not just whether a result file exists.

## What you supply

The invocation identifies a fixed axiom or its absence and an ordered interval. The window identifies its endpoints and whether the invocation/operativity conditions hold. Endpoint records supply the geometric evidence. The input names its normalization and supplies activation evidence. Read the fixture and [validator](../package/src/obelisk/window.py) for the exact accepted schema.

The calculator does not read a text, determine a cell, infer its coordinates, identify A, establish operativity, or select a drawing or normalization on your behalf.

## Python API

```python
import json
from obelisk.window import assess

with open('package/examples/synthetic-window.json', encoding='utf-8') as stream:
    supplied = json.load(stream)
result = assess(supplied)
print(result)
```

`InputError` reports invalid declarations. Treat missing, contradictory and zero evidence differently; do not replace missing values with zero.

## Optional geometry and synthetic worlds

```sh
.venv/bin/python -m pip install './package[worlds]'
```

This installs NumPy/SciPy for candidate-region volumes, synthetic flow and world/instrument modules. Explore `regions.py`, `polar.py`, `flow.py`, `drawing.py`, `meg.py` and `worlds/` under [source](../package/src/obelisk/). These are explicit software/application choices, not universal empirical mappings or a new adopted activation formula. The base window calculator does not require these dependencies.

The independent [browser viewer](../package/viewer/README.md) needs Node, not a Python service. Lean is for [proof reproduction](../theory/proofs/REPRODUCTION.md), not application runtime.
