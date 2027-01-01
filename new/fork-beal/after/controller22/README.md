# Report 22 · Verification ledger

[Report](REPORT.md) · [Joint cost](COMPILER.md) · [Optimal flags](FLAGS.md) · [Interactive atlas](explorer.html) · [Pins](pins.json) · [Checksums](SHA256SUMS) · [Study](../../INDEX.md)

Open `explorer.html` in a browser. **Wires** starts at stationary E. Click p43 to see its factors. **States** keeps the selected state and offer. Try state 6 and C to see a locally enabled dead end. **Prices** counts every shift by the rigorous lower bound with all state quadratics required. Enter a key to recompute the two ranks or open an attained circuit. The computation is local. Source links in this standalone view point at the pinned publication. For relative offline links use [States](atlas/index.html) and [Wires](circuit/index.html).

| Evidence | What is checked |
|---|---|
| [Generator](model.py), [cases](rows.json), [log](model.log) | Grade pairing, quotas, trap, signed supports, two closures and comparison with 21. |
| [Original Core and native profiles](core/README.md), [Swift log](core/core.log) | 10 finite calls, 70 generated decision programs, 67 native verdicts. Includes the one-bit horizon proof. |
| [Formal bank argument](formal/README.md), [dependencies](formal/Joint.log), [denial](formal/denial.log), [anchor](formal/anchor.log) | Characterization for arbitrary slack, affine invariance, all-name denial obstruction, 10 native judgments. |
| [Depth proof](depth/README.md), [dependencies](depth/Depth.log), [elimination](proof.json), [log](proof.log) | Abstract dimension, translation and dual lemmas. Exact instances, symmetry, reset bill and degrees independently by Python. |
| [Sweep](sweep/README.md), [rank frequencies](sweep/sweep.json), [receipt](sweep/sweep.log) | C++ rank kernel, Python recomputation and exhaustive checks of the constraints on shifts. |
| [Synthesis](synth.py), [nets](nets.json), [costs](synth.log), [bench](execute.py), [native receipts](cad/execution.json), [feedback](execute.log) | 14 concrete designs. Each has 25 native judgments with fixed-evidence reversals on 425 rows plus 1,155 HDL runs. |
| [Flag law](FLAGS.md), [enumeration](flags.py), [data](flags.json), [receipt](flags.log) | 16,275 first-plane/second-gate tests for m two and 7 native toggle judgments. |
| [State plate](atlas/plate.png), [wire plate](circuit/plate.png), [price plate](prices.png), [linked check](explorer.log) | Rendered counts and bars, all outcomes, 529,550 wire values, 68 occupied rank pairs, state transfer and five viewport widths. |
| [Separate four-case view](../closure21/frontier/README.md) | An earlier visual request. 606 settings and 75 native judgments with controls. No assigned weights enter Report 22. |

Report 22 has 434 original native verdicts and 434 failed reversed controls, excluding the four-case supplement and repeated trials. The 34 Report 22 Lean dependency checks cover the named general lemmas. The exact circuit counts, finite certificates, compiler, feedback, rigidity proof and platform behavior have their separate evidence. No end-to-end verified native compiler or physical execution is claimed.

## Reproduce

Use a checkout containing the commits in [pins.json](pins.json) and original Swift sources at `b2f02922558bfaf4bf1c8ac11f0aa12c6337d578`. An extracted study can be run against a separate checkout. Git objects and toolchains are external dependencies. Run here with absolute paths for `REPO` (that checkout), `BIN` (the [native CLI](../../native/README.md), digest in [core.log](core/core.log)), `SWIFTC` (Swift 6.0.3 on Linux) and `M` (built mathlib `fc4f59e577feb1a4956671bc04ac18aaaf8cd842`). Lean 4.36.0, Python 3.12, Playwright, Chromium 156.0.8078.79 at `/usr/bin/chromium`, g++ with C++17, GNU ld.bfd and Icarus Verilog 12.0 (`iverilog` and `vvp`) were used. `IVL` is optional for a relocated Icarus installation and names its ivl backend directory. Our Debian `iverilog_12.0-2+b1_amd64.deb` has SHA-256 `febe027d2d3f5a7e570844d55758339ab5490acc09f404f214a8719d89d07056`. Browser pixel hashes can depend on fonts and browser versions.

```bash
bash replay.sh
```

The script compares stored evidence without regeneration, checks the checksums before and after, and stops on mismatch. [Pin check](pins.py) reads historical files directly. All local controls are deterministic. Plate labels, identifiers, workloads and exact probabilities in the separate weighted example have only the units stated. Finite counts give no empirical frequencies, processor cycles or hardware dimensions.
