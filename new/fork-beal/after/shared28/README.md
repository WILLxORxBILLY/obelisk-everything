# Report 28 · Verification and source ledger

[Proof report](REPORT.md) · [Interactive atlas](atlas/index.html) · [Cross-session handoff](HANDOFF.md) · [Pinned objects](pins.json) · [Manifest](SHA256SUMS)

| Result | Written proof | Independent checks and limitations |
|---|---|---|
| One extra product and exact correction bill | [Protected](PROTECTED.md) | [Factor.lean](Factor.lean) checks toggle, radical, corrected differences, additivity and the packet arithmetic. [Transport.lean](Transport.lean) maps general programs to restrictions, compresses by rank and proves the conditional bill, correction arithmetic and unit-vector independence. The complete induction and applications are written. |
| Core retest | [Scope](PROTECTED.md) | [Core transcript](core.log) and [decision graph inputs and results](core.json). Pinned Swift Core, including the inherited regression. Core is used for the finite partition problems. The compiler and cost proofs are separate. |
| Protected programs | [Generator](panel.py) | [Native receipts and data](evidence.json), [log](panel.log). All 704 and 3,234 returned words checked by the interpreter, 34 judgment pairs. Python checks all 33,264 packet words, 832 missing differences, 47 syndromes with 41 raw forty-bit fixtures and every output of the peer live bank. |
| Deep-wire bound | [Simultaneous cut](Isotropic.md) | [Lean](Isotropic.lean) checks three weights, two-axis arithmetic and the gate reversal. [Iteration](isotropic.py) imports the previous screen. The isotropic extension, erasure proof and general code bound are written. |
| All anchors and complete cubes | [Moving anchors](PREFIX.md), [one spare](QUADRATIC.md) | [Local census and native controls](anchors.py) check the 2,048 additive tables against 15 binary masks and 105 unordered bases, 300 plane witnesses, and both versions of the 2,048-row cut. [Polar](Polar.obl) uses eight written products to compare two seven-product candidates sharing their first six. Five judgment pairs. The moving-anchor and general quadratic proofs are written. |
| Historical promises | [H1–H6](historical/README.md) | [Odd.lean](historical/Odd.lean) checks the cylinder implication and a private-bit step. [Cut](historical/Cut.obl) and [Private](historical/Private.obl) supply 52 judgment pairs. [Separate pins](historical/sources.json). |
| Visualization | [Exact arrays](atlas/data.json), [test](atlas/render.py) | [Render receipts](atlas/render.log). Every source panel can be opened below the chart. All plates use the same offline page. |

The five new native files exercise **91** original verdicts and their **91** polarity reversals. [The unchanged harness](../closure21/native.py) requires identical values and evidence with the reversed expectations failing. Lean 4.36.0 checks 16 new named declarations. The dependency prints are [here](iso-lean.log), [here](factor.log), [here](transport.log) and [here](historical/lean.log). Some mathematical results depend on standard classical Lean infrastructure. None supplies an executable choice operator to .obl. No hardware run or uncharged physical read is asserted. The proof argument, native tests and script-level exact computation have different scopes.

## Atlas

[Live keys](atlas/keys.png) · [Observed parity masks](atlas/reads.png) · [Gate reversal](atlas/gates.png) · [CNF cut](atlas/cut.png)

Open [index.html](atlas/index.html) locally. The selected live key carries across to the parity panel. Toggle any read to see its syndrome and the deletion pair. In the gate panel select a formal row, change the linear mask or inspect a pair of labels. In the SAT panel choose one of four literal formulas, a prefix and a suffix. All axes are discrete. A selected cell has its exact value shown in text. The uncertainty on two fives is an unresolved one-product interval. No interpolation, noise distribution or continuous geometry is inferred. Embedded source SHA-256 values refer to the underlying JSON files before presentation fields are selected. Static PNGs show a snapshot only.

## Replay

Run `bash replay.sh` from this directory or from `study/after/shared28` after extraction. The replay checks the manifest, the new work, and the unchanged [Report 27 chain](../dual27/README.md), including the [historical native build instructions](../bank24/README.md#run). The sorted regression transcript must match [previous.log](previous.log).

* `REPO` is an absolute path to a Git object source containing the commits in [pins.json](pins.json), [historical/sources.json](historical/sources.json) and the inherited pins. The isolated branch by itself need not contain the peer objects. No network is needed once they are present.
* `BIN` points to the Rust CLI, SHA-256 `b22ccb27b1bec7737ba31a36884b184b3ae9c62c18ac21b091aa79e704750606` here. `SWIFTC` points to Swift 6.0.3 with GNU ld.bfd.
* `M` points to built mathlib `fc4f59e577feb1a4956671bc04ac18aaaf8cd842`. Use Lean 4.36.0 `611c117bfaf7b7ae1cfcf246ce6fba31e8f509e9` on PATH. GNU C++17, Python 3.12, Python Playwright, Chromium 156.0.8078.79 at `/usr/bin/chromium`, Bash, Git and coreutils are external. Screenshot byte equality also depends on fonts and browser build.
* Set `V6` to the folder of v6 `OPEN.md` and `THEORY.md` at `5ef91bb9c3c6b99046c3fd0d788605ac82b76e89` for the two additional Git blob checks used in the author replay. Neither file is copied into this study. The ledger verifies those bytes without attempting to reprove every historical declaration.

The 29 routing, peer and primary objects, five older source paths and the external v6 pair are separately identified. The results here are new deductions or scoped reproductions. For exact provenance of the old December 21 text, see [the historical separation ledger](../../PROVENANCE.md).
