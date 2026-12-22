# Obelisk

**A geometric research framework for representing systems relative to a local reference—and distinguishing activation from measured change.**

Obelisk begins with a fixed reference, an axiom **A**, represented by the apex of a cone. Labelled **cells** occupy positions on or outside its lateral surface. A declared drawing rule turns their configuration into a region; the region's volume outside the reference cone is its exterior residual. Comparing that residual across observations gives a signed measure of change. Activation is a separate quantity.

The project combines a written theory, machine-checkable conditional mathematics, a Python implementation, and an interactive browser viewer. It is **research software, not an empirically validated theory of cognition or society**. The geometry does not decide what an observed passage, institution, or organism means.

## Explore

- **Understand the framework:** [Theory](theory/THEORY.md).
- **See and manipulate it:** [3D viewer and flow explorer](package/viewer/README.md).
- **Understand the current scientific position:** [Research status](docs/RESEARCH.md).
- **Inspect assumptions and formal results:** [Lean proofs](theory/proofs/README.md).
- **Run a calculation:** [Python usage](docs/USAGE.md).
- **Extend or explain the project:** [Architecture](design/ARCHITECTURE.md) and [contributing](CONTRIBUTING.md).
- **Know exactly which edition this is:** [Publication provenance](PUBLIC-EDITION.md).

## Quick start: a real calculation

Python **3.12+** is required; the base calculator has no runtime dependencies. Clone this repository, then:

```sh
python3 -m venv .venv
.venv/bin/python -m pip install ./package
.venv/bin/obelisk window --example --output result.json
```

The bundled synthetic example exercises input validation and the State Law. It does **not** measure text or select an axiom. To supply your own declared observations:

```sh
.venv/bin/obelisk window --input package/examples/synthetic-window.json --output result.json
```

On Windows, use `.venv\Scripts\python.exe` and `.venv\Scripts\obelisk.exe`. Do not install an unrelated package named `obelisk` from a public package index; this project has not published a PyPI distribution.

## Quick start: the viewer

With Node.js **22.12+** and npm:

```sh
cd package/viewer
npm ci
npm run dev
```

Open the loopback address printed by Vite. The **Cells** scenario supports changing height, direction, departure and activation, with three implemented drawing rules. The separate `flow.html` entry compares trajectories under explicitly synthetic dynamics. Build with `npm run build`; preview with `npm run preview`.

The viewer bundles Three.js locally. It needs no API key, language-model account, private transcript or Python server. The models shown are declared demonstrations—not fitted descriptions of real systems. Some older scenarios retain historical expression terminology and fixed-ray application choices; the cell scenario implements the newer movable-cell geometry.

## The essential distinctions

- **Reference is not measurement.** An application declares A and how observations map into its geometry.
- **Activation is not progress.** L2 describes activation; L3 describes normalized endpoint residual reduction.
- **A missing reading is not zero.** The calculator distinguishes Absent, Inoperative, Unsigned, contradictory input and a numerical reading.
- **Proof is not empirical validation.** Lean checks encoded statements under explicit hypotheses.
- **The drawing remains open.** Tent/shadow, sector, Minkowski sweep and fin remain candidates. The tent is a working test default, not a universal theory choice; the fin family is not implemented.
- **Dynamics are additional assumptions.** Gradient-driven shrinking in the flow explorer is a synthetic experimental law, not a claim that real systems follow it.

## Repository map

```text
theory/                 current public explanation and research connections
  proofs/lean/          pinned Lean sources, dependency manifest and axiom reports
package/
  src/obelisk/          calculator, geometry, candidate drawings and synthetic worlds
  tests/                self-contained software tests
  viewer/               Vite/Three.js viewer and flow explorer
docs/                   usage, research status and verification evidence
design/                 software architecture
```

Private dialogue, raw approvals, internal coordination records and historical source-audit dumps are deliberately not in this public repository. They are preserved separately; the public explanation must stand on its own.

## Verify

```sh
.venv/bin/python -m pip install -e './package[worlds]' pytest
.venv/bin/python -m pytest package/tests -q
cd package/viewer
PYTHON=../../.venv/bin/python npm test
npm run build
npm run test:browser
npm run test:production
```

Lean is optional and separate from application runtime:

```sh
sh theory/proofs/reproduce.sh
```

See [verification](docs/VERIFICATION.md) for actual execution, skips, inherited failures repaired for this edition and the limits of each check.

## Author and licensing

Obelisk is developed by **William Miller** with AI-assisted research and engineering. Original software is MIT-licensed; original published theory prose and diagrams use CC BY 4.0. These are material-specific scopes, not alternative licenses for every file. [License scope and exclusions](LICENSE.md).
