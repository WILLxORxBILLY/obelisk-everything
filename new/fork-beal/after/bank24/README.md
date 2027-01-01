# Report 24 · Replay ledger

[Proof report](REPORT.md) · [Offline explorer](explorer.html) · [Manifest](SHA256SUMS) · [Source pins](pins.json) · [Study index](../../INDEX.md)

Open `explorer.html` directly. Switch between parallel and path wiring. Select sets of sites to inspect every sign corner and its separating product or matched twin. In section 6 change the early and late indices to inspect the original response row. In section 5 vary the integer mask selecting a contrast. The native tab follows any of the 44 histories through the Bristol wires and either legal register menu. The CNF tab links widths to emitted clauses, literals, assignments and exact occupied records.

[Parallel](parallel.png) · [Path](path.png) · [Square](square.png) · [Three parallel](triple.png) · [Local symmetry](core/atlas/plate.png) · [CNF prices](encoding/atlas/plate.png) · [Fibre](encoding/atlas/fibre.png) · [Sizes](encoding/atlas/sizes.png)

All underlying quantities are exact discrete calculations. Labels, row order and masks have no distance interpretation. Product bars have a linear zero baseline with the displayed maximum for each wiring. Subpixel differences require the printed numbers. The cuts use distinct input sets. Multiplicities, proof weights and denominators measure no physical likelihood, timing or provenance. The plots do not supply asymptotic evidence beyond the written arguments.

## Evidence and limits

| Stage | Replayed checks |
|---|---|
| [Source audit](pins.py) | 32 pinned paths including the Blueprint parser and matching archived catalog and StandardComplexity. Additional source hashes in the benchmark and CNF checks. |
| [Acquisition](core/README.md) | Original Swift finite solver, legal-prefix regression, 44 histories, 16 tap patterns, two-product synthesis and full closure. [29 Lean checks](core/finite.log). |
| [Early bank](EARLY.md) | [Swift](suffix.log) tests suffix actions, probes and 45 decision graphs. [Native evidence](suffix_native.json). [Nine exhaustive spans](early.log). [Decoding](early_xor.log). |
| [Pruning](BODY.md) | [Six Lean dependency reports](Prune.log) for the normalized plan and protected interface. Earlier protected and word-cube reconstructions rebuilt. |
| [Joint contrast](contrast/README.md) | 28 Lean declarations about linear observations, attainable corners, offsets, lower orders and single minors. |
| [Common futures](FUTURES.md) | [Native register and paths](obtain.log), [direct tables, gate counts and graph tests](test.log), [XOR translation](translate.log). |
| [Four turns](FOUR.md) | [Exhaustive gates](four.log), [integer tests](defect.log), [five Lean reports](Defect.log) on the additive test. |
| [Benchmarks](bench/README.md) | [S₄ and HC₄](bench/verify.log), [emitter](bench/emit.log), [five original modules and 45 dependency reports](bench/kernel.log). |
| [CNF encoding](encoding/README.md) | [1,056 address/table instances, 44 brute-force model checks and reversals](encoding/verify.log). |
| [Archive](../../standard/README.md) | [Fresh 38-module run](../../standard/replay.log) uses the existing reconstructed `PanelReplay` import in place of the unavailable panel dependency. No assertion that `PanelEntropy` was recovered. |
| [Browser](render.py) | [Linked views](render.log) check 90 subsets, 399 corners, 36 bars, early responses, 8,192 masks and six viewport widths. [Cells](core/atlas/render.log) and [literal CNFs](encoding/atlas/render.log) have separate exhaustive checks. |

The twelve native programs carry **117 judgments plus 117 opposite controls** counting repeated acquisition checks on both menus. The CLI must preserve each judgment's evidence when its polarity is reversed and reject that opposite. Finite outputs receive additional direct checks. The 68 new Lean reports cover the listed lemmas. The projection, basis constructions, all-size prices, circuit transformations, counting classifications and complexity bounds combine written proofs and computational controls. These are not full compiler correctness proofs or physical attestations. See [the missing quantifier](../../GAP.md).

## Run

In this folder or `study/after/bank24` after unpacking the study, run the following with absolute environment paths as in [Report 23](../dynamic23/README.md).

* `REPO` is a Git object source with the commits in [pins](pins.json), the StandardComplexity archive `5d1b7f059cfdf9a834c082bda4a2f759b63b3e6d`, the Swift archive `b2f02922558bfaf4bf1c8ac11f0aa12c6337d578` and correction `c4f1af4340be98dc23e78de0009e1bb60e258caf`. The current branch alone need not contain peer history.
* `BIN` is the [native Rust CLI](../../native/README.md), SHA-256 `b22ccb27b1bec7737ba31a36884b184b3ae9c62c18ac21b091aa79e704750606` on the replay host. `SWIFTC` is Swift 6.0.3 Linux with GNU ld.bfd. The [Swift wrapper](../dynamic23/finite/original.py) changes Darwin to Glibc in Wire.swift only.
* Use Lean 4.36.0 commit `611c117bfaf7b7ae1cfcf246ce6fba31e8f509e9` on PATH and `M` pointing to built mathlib `fc4f59e577feb1a4956671bc04ac18aaaf8cd842` with its built dependencies. Python 3.12, Bash, Git, GNU coreutils, Playwright Python and Chromium 156.0.8078.79 at `/usr/bin/chromium` were used. Exact screenshot bytes depend on renderer and fonts. The historical object store and external toolchains are separate inputs.

```bash
bash replay.sh
echo 1101001010 | python3 -IB early.py compile one
echo 1101001010 | python3 -IB early_xor.py any 0 1 1 1
printf '1101001010\n1100\n' | python3 -IB early.py run any
echo 1101001010 | python3 -IB bank.py price future
echo 1101001010 | python3 -IB four.py bounds
python3 -IB encoding/chart.py emit 2 2 2 11000110 | python3 -IB encoding/chart.py answer
```

[Replay](replay.sh) compares regenerated outputs with logs and checks the submission manifest before and after. The archive and benchmark builds run in separate temporary directories. No project dependency cache or network is needed once the pinned objects and toolchains are present.
