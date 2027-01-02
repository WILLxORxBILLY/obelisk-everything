# Report 27 · Verification ledger

[Numbered proof](REPORT.md) · [Cross-session delta](HANDOFF.md) · [Offline explorer](atlas/index.html) · [Four static plates](atlas/README.md) · [SHA-256](SHA256SUMS) · [Source object audit](pins.json)

## Scope of the checks

| Claim | Evidence | Limit |
|---|---|---|
| First parity exactly at six | [Tail proof](TAIL.md), relying on [Report 26](../fives26/REPORT.md) | Written argument, including averaging and the degree-six comparison |
| No optimal subspace in the six-product example | [Proof](SIX.md), [finite enumeration](six.log), [Six.obl](Six.obl) | Rank argument written. 1,024 distinct pair words checked natively, 8 verdict pairs. |
| Five independent directions on every line, 43-coordinate closure, threshold theorem | [Full proof](FULL.md), [Lines.obl](Lines.obl), [mixed test](lines.log) | Written general proof. Two-site native control 36 rows, 5 verdict pairs. |
| Arbitrary layouts and shifts | [Proof](filters/README.md), [local enumeration](filters/pack.log), [census](filters/pairs.log) | Recursive criterion exact. Negative screen necessary. Three selected templates. |
| Structural Lean support | [Pack.lean](formal/Pack.lean), [dependencies](formal/Pack.log) | Nine declarations including recursive exactness, disjoint translates, normalized cubic expansion and conditional arithmetic. No claim Lean decides the seven-gate question. |
| Arithmetic presentation | [Evidence](history/README.md), [Lean](history/Moments.lean), [Moments.obl](history/Moments.obl) | Eight declarations and 8 native verdict pairs. Exact arithmetic external to the interpreter. |
| 50-product lower bound | [Written and computational proof](peer/README.md), [counts](peer/cut.log), [source](peer/raw.bin) | Plane enumeration is a finite C++/Python certificate. Lean checks algebraic components only. |
| Repair and affine decoding | [Core evidence](core/README.md), [Keys.obl](core/Keys.obl) | 10 native verdict pairs. 46 pivots supplied, one computed. Positive derivation uses supplied exact current record identifiers. |
| Visual integrity | [Render audit](atlas/render.log) | Six browser widths. Exact bytes depend on the pinned browser and installed fonts. |

Overall the new work includes 17 Lean declarations and 31 native judgment pairs. Each native control adds the reversed judgment on identical evidence and requires the opposite result. The [historical source](../../PROVENANCE.md) and [prior replay](previous.log) remain separate. Neither proof by rank nor a mathematical replay establishes physical acquisition.

## Reproduce

Run `bash replay.sh` in this directory, including from `study/after/dual27` in the release archive. Use absolute paths. Follow [Report 26](../fives26/README.md#replay) including [Report 24's pinned native build and historical objects](../bank24/README.md#run). Set `REPO` to a Git checkout with the [22 pinned objects](pins.json) and prior research and upstream commits, `M` to built mathlib at `fc4f59e577feb1a4956671bc04ac18aaaf8cd842`, `SWIFTC` to Swift 6.0.3 and `BIN` to the built Rust CLI. Use Lean 4.36.0 at `611c117bfaf7b7ae1cfcf246ce6fba31e8f509e9` on PATH, GNU C++17 with 128-bit unsigned integer support, Python 3.12 with Playwright, Chromium 156.0.8078.79 at `/usr/bin/chromium`, Bash and GNU coreutils. The archive supplies study files. Prior Git objects and toolchains are external. The offline page needs no such setup.

The replay checks the manifest both before and after work. It replays Report 26, which reaches the earlier solver, force, repair, reuse and compiler regressions. The prior status lines are compared as a multiset because those tests run concurrently. The direct controls are regenerated and compared byte for byte. Run `bash peer/replay.sh` for the standalone plane census, `bash filters/replay.sh` for all the axis controls, and `bash atlas/replay.sh` to check the explorer alone.
