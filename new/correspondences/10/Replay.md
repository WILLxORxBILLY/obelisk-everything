# Replay from a clean extraction

In Obelisk-10 run the following with standard Python 3.10 or later. Keep assertions enabled.

```sh
sha256sum -c SHA256SUMS
python3 -IB replay.py
```

The portable run needs no network. It compares deterministic console logs and all five generated .obl sources, verifies the 512-bit trace internally, regenerates the decision trees in memory and checks the plate structures. Open atlas.html locally for the controls.

| Program | Scope |
|---|---|
| hexagon.py | Exact gauge arithmetic, 512 return histories, ordinary and fixed pairs, all rectangles |
| blind.py | Adaptive depth recursion and exhaustive fixed schedules for four tasks, two exported trees |
| pilot.py | Exact rational pulse examples, dephasing and Pauli identities |
| native.py | Nappe.obl and Detector.obl plus all signed fixture variants |
| panel.py | Panel.obl, 48 installations and an invalid transcript. Seven output bits give b,u,v and four membership bits in that order. The last output is validity. |
| charts.py | Rank6.obl and Rank8.obl, trace.txt, marked edge and cross-matrix tests |
| Return.lean | Eight local lemmas covering cyclic gauge cancellation in additive integer notation, sign evaluation, symbolic return, observational induction, eight-entry scan, completion parity, blank offset and cross ratios. No claim of full Lean formalization. |

Set any of the following absolute paths and rerun the Python command to enable the corresponding verification.

* LEAN is Lean 4.24.0. The command is `lean --trust=0 -DwarningAsError=true Return.lean`. The kernel log declares propext and Quot.sound for close and propext for blind. The remaining six print no axioms. There is no sorry or native_decide.
* OBELISK is the obelisk-lang executable. Obtain it via `bash native-build.sh /absolute/fresh/directory /absolute/clone` with Rust and Cargo 1.90.0, the locked dependencies and commit d92abba4 available. The inherited build helper checks the original language and stand-in core trees. The program runs 68 interpreter invocations and validates each input source digest. It does not control laboratory equipment.
* REPO is a Git checkout containing all historical pinned objects. BLOBS optionally points to a bare Git directory for the peer objects in a split store. The 367 original path/blob and SHA-256 checks include recovered archive pins. The replay extracts both original comparison submatrices and independently checks all 512 words and sign bits against upstream data. A shallow default clone can lack those objects.
* NODE with REPO also reruns the two reviewed joint JavaScript programs from the pinned sources after digest verification, comparing the parsed outputs with the original JSON. The portable release does not redistribute the archived corpus or compiler toolchains.

For an optional rendering check run `python3 -B browser.py` with Python Playwright and chromium on PATH. It verifies all four static exports, layout and interactive calculations. The four standalone SVGs can be opened without JavaScript.
