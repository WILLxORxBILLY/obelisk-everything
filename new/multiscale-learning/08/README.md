# Multiscale Geometry and Learning · VIII

**A seven-cell magnetic record can choose its next operation, correct a single error and test every winding without firmware.** Rev C implements that rule with fixed gates and event-driven delays. The record supplies the phase and data for a repeating four-transition test. In live service it requests a pair, retains their product, requests a later target and returns the target through the stored relationship.

**Status · Unbuilt.** Mathematics, native replay, circuit simulation and board checks are complete for the stated models. There is no physical qualification or claim of an operating specimen. This design eliminates the MCU, stored program, calibration table, periodic clock and external command selection. It still uses a conventional hardwired sequencer, power, volatile timing state and analog sensors. Native describes the comparison algebra and feedback policy. It does not mean that a magnetic contact alone supplies logic, energy or time.

[Offline interactive atlas](atlas.html) · [Proofs](THEOREM.md) · [Build and qualification](BUILD.md) · [Electrical analysis](ELECTRICAL.md) · [Evidence ledger](SOURCE.md) · [Handoff](HANDOFF.md) · [Complete release](Obelisk-Scale-VIII.zip)

![Exact information loss and simulated detection and voltage](Plate.png)

## The separation

1. **Three transitions identify.** Each transition tries A on the four stale contacts. The contacts still wrong are exactly the B mask. Their identities reveal the corresponding A directions. The possible assignment maps shrink from 128 to 8 to 2 to 1. Two transitions necessarily leave a blind coordinate. The result generalizes to an exact rank formula.
2. **Four transitions qualify movement under the fault model.** Testing both directions requires at least 14 changes. The shortest cycle P₀ → F₀⁰ → P₁ → F₁⁰ → P₀ makes 16 changes in exactly 24 winding pulses, regardless of orientation. With one winding silently doing nothing, the final contact check stops every one of 1,792 modeled combinations within the lap, even when voltage bits read normally. It needs no stored copy of the assignment map.
3. **A missing observation still matters.** A single-error repair needs three incident line checks to exclude doubles locally. On restart 35 half-written patterns are indistinguishable from ordinary double faults. A reliable interruption witness would permit safe endpoint recovery by intersection. Rev C stops at these records. No exactly-once recovery is claimed.

## Design files

| Board | Copies | Manufacturing | Inspection |
|---|---:|---|---|
| Fixed comparison and timing network | 1 | [Mesh layers](Mesh/VIII-fab.zip) | [Schematic](Mesh/Schematic.pdf) · [PCB](Mesh/VIII.kicad_pcb) · [Bare board](Mesh/board.png) |
| Magnetic cell and differential sensing | 7 | [Cell layers](Cell/VIII-fab.zip) | [Schematic](Cell/Schematic.pdf) · [PCB](Cell/VIII.kicad_pcb) · [Bare board](Cell/board.png) |

[Full BOM](BOM.csv) · [Voltage deck](Load.cir) · [Oscilloscope screen](scope.py) · [Print plate](Plate.pdf)

The joint clamp and gate-drive revision reduced worst modeled idle-winding current from 37.85 to 8.27 mA on the normal-path grid. The model still reaches a brief 5.925 V across the idle winding. Treat secondary pickup, contact timing, startup, input edges and actual simultaneous rail load as unresolved until measured. No code is uploaded to the device. The included Python programs generate and verify the design offline.

## Matched cost

The comparison is for the same quiescent XY → delayed T service with seven future classes, one binary upset corrected and doubles rejected. Every implementation needs a physical input contract, write service, energy, readout and sequencing. The diagnostic and interruption contracts differ where stated.

| Implementation | Explicit resources and exclusions |
|---|---|
| Deterministic state-space or future-class machine | Seven states, ≥3 logical bits, ≥7 binary positions with this fault contract. Software can keep exactly the same encoded state and use the same two-wave policy. A transition table, processor, memory technology, sensors and actuators cost extra. No probabilistic model is required. |
| Binary threshold network | Same seven protected positions. Seven radius-one detectors on signed inputs use 49 weights at threshold 5. Corrected bits use seven OR units with 24 positive input links total (six nonempty weight-four centers), plus seven inputs to a valid OR. Add phase and product logic, verification, memory, driver selection and timing. A threshold can implement AND, three can implement XOR. These counts cover the stated decoder, not an entire neural controller. |
| [VII Rev B](../07/README.md) | 123 fitted positions including MCU, crystal, two decoders, seven dual-coil relays, 14 drivers and 14 TVS parts. 2,404 text bytes, 18 initialized RAM bytes plus stack and peripherals, two EEPROM bytes. Sequential writes with scans, ADC checks and ≥1 s wait per pulse. Includes an interruption guard and factory script. |
| VIII Rev C | 178 Mesh + 7 × 41 Cell = **465 fitted positions** plus eight boards, seven signal links and power harness. 56 logic packages on Mesh, 230 combinational outputs including unused and inverted outputs, 22 physical flip-flops including unused channels, 15 RC stages. Seven relays, 14 MOSFETs, 56 diodes, seven additional AND packages, seven references and 14 comparator channels. No persistent guard, UART or compiled factory script. Two masked drive windows per transition with automatic test or live data. |

Both revisions change eight bits and use 8–16 pulses per ordinary pair-plus-target, excluding repair and test. Four simultaneous coils are possible in VIII. With a hypothetical 120 ms maximum, 5.25 V and 55 mA over a rectangular active interval the winding allowance is 34.65 mJ per pulse or 554.4 mJ for sixteen. Include edges, clamp losses, logic, indicators, sensing, wiring, conversion, idle and restart costs in any measured comparison. Automatic cycling continuously expends energy and mechanical life. No efficiency, lifetime, neural superiority, quantum advantage or learning improvement follows.

## Reproduce

Extract the release and enter its directory. Use the versions in SOURCE.md with Lean, Rust, g++, KiCad CLI and ngspice on PATH. Install the Python dependencies in a clean environment. Optional browser tests require Playwright and /usr/bin/chromium.

~~~sh
sha256sum --check --quiet SHA256SUMS
python -m pip install -r requirements.txt
CHECK_BROWSER=1 sh replay.sh
~~~

The archive includes the historical interpreter and vendored Rust dependencies. Set REPLAY_PARENT to a writable scratch directory if desired. CHECK_CAD=0 skips regeneration while retaining the independent Gerber audit. The full replay was tested with regeneration and browser checks. Regenerate the distribution from a repository checkout with python package.py and the pinned Git objects and Cargo cache. For a short audit run python audit.py, python circuit.py and python scope.py --test.

Read BUILD.md before connecting any hardware. The idle automatic mode overwrites prior data. The atlas is a standalone local HTML file.
