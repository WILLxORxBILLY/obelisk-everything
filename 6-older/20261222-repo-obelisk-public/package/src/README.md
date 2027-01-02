# Python implementation

Original public explanatory prose, CC BY 4.0. Implementation code is MIT; [license scope](../../LICENSE.md).

`obelisk/` is the installable Python package, not a future placeholder. Python 3.12+ is required.

- `window.py`: validate explicit invocations, windows and endpoint evidence, then apply the State Law.
- `geometry.py`: reference cone, departure, pairing, opposition and gap from a supplied region volume.
- `normalize.py`: selectable normalization functions, not a universal chosen normalization.
- `cli.py`: JSON input/output and packaged synthetic example.
- `polar.py`, `drawing.py`, `regions.py`: conditional geometry and drawing implementations.
- `flow.py`: declared synthetic flow, not a universal dynamical law.
- `meg.py`, `worlds/`: application-specific instrument and synthetic world code using the optional `worlds` dependencies.

The base calculation uses only the standard library. Optional worlds use NumPy/SciPy. An application instrument is not a new general definition of L2. Runtime code must not depend on test fixtures or proof tools.

[Usage and installation](../../docs/USAGE.md), [architecture](../../design/ARCHITECTURE.md), [theory](../../theory/THEORY.md).
