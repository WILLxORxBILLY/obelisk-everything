# Evidence, checks and remaining obligations

## Source pins and cross-reads

Everything under this study directory is new. The starting point was [codex/consolidated-20261228](https://github.com/WILLxORxBILLY/obelisk-everything/tree/5d1b7f059cfdf9a834c082bda4a2f759b63b3e6d), commit `5d1b7f059cfdf9a834c082bda4a2f759b63b3e6d`. [Branch snapshot](branches.txt) lists the reviewed heads, including eight Claude branches, at the last comparison for this study. These sources can keep moving. [History](history/README.md) gives the separate media, archive and recovery pins. The proofs and tests used our own checkout and separate build trees.

* [Algorithm row 63](https://github.com/WILLxORxBILLY/obelisk-everything/blob/ca84c7a305831edce740ad092ec9f3fb04b9c5b4/algorithm-20261223/ALGORITHM.md) forces XOR or its complement at informative fusion under full independent variation with an essential shared variable on each side. [The packet consequence](crossing/README.md#can-a-second-private-comparison-erase-the-switch) includes an independent binary proof and the restricted pairing criterion.
* [Framework](https://github.com/WILLxORxBILLY/obelisk-everything/blob/3e90670caf0f7b335d4f1670d32c6ff53c8700aa/framework-20261223/CHAIN.md) treats laws that can see multiplicities separately from the bare register. Its balanced starts concern which interactions occur under stated law hypotheses. Our balance is a signed mean for a specified comparison. The copy and distance work on the language branch, the Beal length tests, enlistment, Turok searches and archive organization in the other heads supply no choice of context weights or packet wiring used here.
* [Codex report parity](https://github.com/WILLxORxBILLY/obelisk-everything/blob/c7be1276defdb83744ab370e699346eb21ec9e56/new/report-parity/IDEALS.md) includes a common-law obstruction on covered opposite pairs. If the zero word is missing, inversion precludes vanishing of every nontrivial character mean under one law. Each question admitting a separate fair witness remains possible. The [shared-boundary study](https://github.com/WILLxORxBILLY/obelisk-everything/blob/a633699f71fa0ee615bd8b0d62ae6daad56552aa/OBELISK-RESEARCH.md) likewise distinguishes the fixed menu of available questions from access to either operand of a comparison. The old product reading does not in general supply both incident readings.

## What passed

* **Direct evidence.** [Receipts](history/evidence.txt) cover the joined screen reconstruction, both named ZIPs, selected master members, and S09 media. The linked native entropy session remains unidentified at the T04 view level. A reported theorem or a visible file link is recorded as testimony unless we have its source and a new check. The historical `Return.obl` bytes remain unlocated. The [reconstruction](native/Return.obl) matches the expectation using a specified independent preparation.
* **Unmodified source.** [66 v6 inputs and the audit](formal/archive.log), including the requested nine modules, [seven packet dependencies](crossing/lean.log), and the later [quarter-turn and pair-law sources](history/replay.txt) compiled in isolation. The v6 audit prints dependencies for 110 declarations. See [formal scope](formal/README.md) for the retained warnings.
* **New Lean results.** [Bounds, refinement, counts, chart and reach](formal/new.log), [packet obstruction](crossing/lean.log), [binary fusion](crossing/fusion.log) and [finite-word separation](native/mathlib.log) passed. The two runs checking `Reach.lean` overlap. New proof files use no added axiom or proof placeholder. Printed dependencies are subsets of `propext`, `Quot.sound` and `Classical.choice`. These are local Lean checks, with no CI or whole-archive build.
* **Native judgments.** [Five tables](native/replay.log) contribute 72, and [the third turn](succession/check.log) adds nine. The pinned evaluator with the archive's v8 stand-in accepted all 81 and rejected 81 individually reversed tests at the intended judgment. Adapted certificates checked all 81 statements in Lean. The [raw attempt](native/raw.log) failed. `StandardComplexity` needs an import chain including `PanelEntropy`, absent from the searched sources. The copies omit the unused import. Three large positive all-pairs proofs also use [explicit decoders](native/decoder.lean.inc). The [change protocol](native/README.md#reproducing-the-checks) and hashes make the difference auditable.
* **Independent controls.** [Exact arithmetic and finite checks](checks.log) cover 8,382 count tables, 32,883 refinement pairs, all 255 nonempty supports for three bits, 2,825 affine kernels, and the three-turn example. [Packet checks](crossing/verify.log) include all 588 native rows and a search through 4,096 contexts. [Actor, panel, word and recurrence controls](history/controls.txt) test the late-morning derivations. Entropy decimals and plots are numerical. Exact bounds come from proofs.
* **Written proofs.** These include the two-record threshold, subset-sum cost, continuation quotient and joint rank, rational classification and density, exact label sufficiency, actor menus, sequence hypotheses, and paid-selector results. The formal logs specify narrower statements where applicable.

The first remaining experiment is to derive a context projection and paired interventions from the proposed application, before looking at curvature averages. Check that every permitted hidden flip agrees with its packet bit, that the context weights match, and that further allowed probes respect the proposed quotient. If only passive counters are available, test the baseline against a cover first. This single pair already defeats the proposed decoder. None of these checks selects a law of physical execution.

## Reproduce

Use a checkout with the source paths present. The run used Python 3.12.14, Rust and Cargo 1.88.0, Lean 4.36.0 (611c117b), and [Mathlib](https://github.com/leanprover-community/mathlib4/tree/fc4f59e577feb1a4956671bc04ac18aaaf8cd842) at `fc4f59e577feb1a4956671bc04ac18aaaf8cd842`. From the study root, with this Lean on PATH and `MATHLIB` set to the absolute prepared Mathlib checkout, run the following commands. Each successful command returns zero. The optional raw import diagnostic in the native chapter returns one.

```bash
export MATHLIB
export WORKDIR="$(mktemp -d)"
python3 formal/verify_logs.py
python3 verify.py
python3 crossing/verify.py
python3 history/controls.py
bash history/replay.sh
bash formal/check.sh archive
bash formal/check.sh new
bash crossing/check.sh
lean -DwarningAsError=true crossing/Fusion.lean
bash native/check.sh
python3 -I native/replay.py "$WORKDIR/verified"
python3 -I succession/check.py "$WORKDIR/verified"
```

[Evidence replay](history/README.md#reproduce) gives the separate steps for the two-part master inspection and optional recording verification. To rebuild the figures and PDF use `python3 atlas/build.py` with NumPy 2.3.5 and Matplotlib 3.10.8, then `python3 build_report.py` with Graphviz, Pandoc 3.1.11.1 and XeLaTeX. Links to archived sources in the PDF point to the base SHA or a separate named pin. Links within the study use its task branch.
