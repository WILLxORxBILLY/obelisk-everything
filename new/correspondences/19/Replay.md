# Replaying Correspondences 19

Unzip [the portable release](release/Obelisk-Correspondences-19.zip). From the extracted Obelisk-19 directory run

```sh
python3 -IB replay.py
python3 -IB compiler.py example.json
```

Python 3.12.14 was used. No third-party packages are needed for the default run. Leave assertions enabled. The harness verifies payload checksums, copied dependencies, four SVGs, PDF header, STL topology, generated HTML, contact tables, immersion masks, compiled circuits, negative cases and recorded results. It announces unavailable optional controls. For a full run set these environment variables before the first command.

| Variable | Required target |
|---|---|
| REPO | Absolute path of a clone containing the 124 pinned repository files and commits. Checks path resolution, Git blobs and SHA-256 |
| LEAN | Absolute Lean 4.24.0 binary. Runs `--trust=0 -DwarningAsError=true Control.lean` against Std and compares [axiom output](lean.txt) |
| OBELISK | Absolute Rust interpreter path. Build using `bash native-build.sh /absolute/fresh/directory /absolute/clone` and use the printed B. Pinned d92abba4 Rust and stand-in core, Cargo 1.90.0. The tested local executable had SHA-256 2c5b851da6d42f8bc592162f5541f6a03eaa8c0b44d48a1b5d93e1401e528603. Paths and build metadata may change this |
| CAD | Set to 1 with CadQuery 2.7.0 installed. Reimport the STEP solid, check validity, every hole, volume and single connected solid |

The optional tests compare exit statuses and output with captured baselines. Expected success is zero. Each deliberately inverted native control must exit 2. The eleven Lean lemmas check Boolean orientation, phase, retracing, a record lower bound, the explicit gate identities, local bijectivity and the unique 14-act abstract handoff. Only propext occurs in the dependency reports. There are no proof holes in this file. The general simulation, compiler, cyclic reconstruction, complexity and lower-bound arguments are written proofs.

### Which engine executes what?

* [Valve.obl](Valve.obl) checks the 18 combinations of guard, position and input comparison. [native.py](native.py) checks all returned bits, uses the returned table on 50,176 typed pairs and drives eight full two-execution Toffoli traces. Without the interpreter this uses the expected table.
* [Handoff.obl](Handoff.obl) uses 27 actual tag and connector profiles projected to their comparison matrix. [handoff.py](handoff.py) generates all 15 relevant arms internal to a T to O0 link at 15 snapshots, including a second sender memory variant. The cut stops before the next link. All 225 changes and destination comparisons are checked. The host supplies snapshots. This does not run a persistent .obl daemon or feed its output into a physical machine.
* [switches.py](switches.py) implements the Turing table construction for finite cyclic tapes. A table row holds (write bit, displacement, target state) with None for halt. See the end of the file for examples. Exact local guards are evaluated by the embedded Gram matrix. The host counts events, tests the unique enabled set and independently checks rows, writes, halting and divergent paths. Deleting acknowledgement arms must cause a stall. The 2,730-act demonstration uses nine squares. The atlas uses eleven for the same six-step head path.
* [compiler.py](compiler.py) accepts JSON keys n, input and gates. The last index in each gate is the target, preceding indices are controls, wire zero is least significant. The optional `--logical` after the filename bypasses the contact simulation. The output sites, bits and initial catalogue indices specify a complete load. The fast audit refreshes only changed incident pairs. Neither the reference tape nor the counting loop chooses an enabled arm. The word physical in simulator output denotes encoded tuples, never a hardware run.
* [embed.py](embed.py) and [switches.py](switches.py) verify the two separate embeddings. [audit.py](audit.py) verifies local alternatives and recovery. [endogenous.py](endogenous.py) checks both choices of relay on all sixteen processor and bus inputs.

### Visual replay

Open [atlas.html](atlas.html) offline, choose a trial, step or play, and export any frame as SVG. On small screens the figure scrolls horizontally. `python3 -IB browser.py` checks figures, trial controls, playback, mobile and desktop layout using Playwright 1.62.0 and Chromium 156.0.8078.79. Regenerate in a disposable copy with `python3 -IB display.py --write` and `python3 -IB browser.py --write`. The [plates](Plates.pdf) are printable vectors. Timestamps in PDF and STEP exports may change.

Run `python3 -IB card.py --write` to regenerate the STEP and STL. All dimensions are mm. The disc has radius 53, thickness 3, bore radius 5 and an index hole at (0,48). View from +z and read clockwise from the index. Radii 16,24,32,40 represent bit weights 1,2,4,8. There are 22 data holes plus the bore and index. The closed mesh has Euler characteristic −46. The disc is a record only. No tolerances or physical actuator are implied.

Run `python3 -IB pack.py` only in a clean payload directory to produce the deterministic archive. SHA256SUMS covers the payload except itself. The release directory is outside the archive.
