# Software architecture

Original explanatory prose, CC BY 4.0. Original implementation code is MIT; see [license scope](../LICENSE.md).

Obelisk is one research framework with separate implementation and evidence layers. The Python package does not depend on a browser or proof toolchain; the browser viewer does not need a Python service or model API. Lean checks mathematical statements, not observation truth.

## Python boundary

`package/src/obelisk/window.py` validates an explicitly supplied invocation, window and endpoint records before applying the State Law. `geometry.py` implements the reference cone and pairing. `normalize.py` contains selectable normalizations; using one is an application declaration. `cli.py` is the JSON interface.

Optional modules implement candidate drawings (`drawing.py`, `polar.py`, `regions.py`), synthetic dynamics (`flow.py`), an application activation instrument (`meg.py`) and worlds (`worlds/`). Their NumPy/SciPy requirements belong to the optional `worlds` extra. The base calculator remains standard-library-only. An instrument that computes a value is not a newly adopted universal L2 law.

The public example is shipped inside the installed package's resources, so editable installs, wheels and source distributions find the same data. `package/examples/synthetic-window.json` remains a convenient readable input.

## Browser boundary

`package/viewer` is a Vite application with locally bundled Three.js, not a CDN page. `src/app.js` owns the scenario adapter and maintained scene. `cells.js` and `flow.js` implement pure geometry/dynamics ports checked against Python. `flow.html` is a separate lightweight trajectory explorer. Saved-view validation is not a general arbitrary-observation importer.

Keep the reference cone separate from the drawn envelope. Display mesh padding is not the numerical gap. Do not identify configuration with full predictive state or interpolate additional observations merely because animation interpolates display frames.

## Mathematics boundary

`theory/proofs/lean` holds the actual formal development and dependency pins. Preserved historical definitions coexist with later cell modules. Read hypotheses and domains before transporting a result to cells or an empirical system. Axiom-report scripts show kernel dependencies; absence of `sorry` does not remove structure-field assumptions.

## Public/private boundary

The public repository contains explanatory successors, code, formal statements, executable tests and bounded scientific status. It does not contain private chat logs, the founder approval corpus, internal agent coordination or the raw archive. Those are not application runtime requirements. Historical source files remain in separate private custody.

Changes to software behavior require regression tests. Changes to empirical meaning must be explicitly identified; a refactor, passing build, publication or archival import does not adopt a new scientific claim.
