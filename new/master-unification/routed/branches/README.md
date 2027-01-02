# Advancing branches and the silent-action test

[New theorem and proofs](SILENCE.md) · [Native derivation](Quiet.obl) · [Precision checks](audit.log) · [Delta ledger](delta.json) · [Dependency graph](graph.json)

The [incoming snapshot](../refs-in.tsv) contains 52 heads. Compare the 51 heads at the [previous cutoff](../../data/refs-3.tsv), adding [the first master publication](https://github.com/WILLxORxBILLY/obelisk-everything/commit/e56379f83097ec85fa6d1d5e1f064afdadc3e9e1) as the baseline for its new branch. Five heads advanced through 18 commits. The ledger preserves those commits and 92 file changes with their exact blob IDs. Subsequent advances in this same pass are outside that fixed comparison.

## Which claims affect a cleanup proof?

* [Master incoming](https://github.com/WILLxORxBILLY/obelisk-everything/blob/29f0a9f172c8b72605289855835543464d4ad343/new/master-unification/incoming/20270102-cross-lane-composition.md) requires the actual fixed grades to survive. Read both updates together. [The new orbit analysis](SILENCE.md) asks how much larger the implementation must be if each signed action leaves a permanent event bit. Under the original grade-hit contract no such enlargement is necessary. Requiring literal identity on every miss rules out the stipulated anticommutation on the populated bank.
* [Joint acquisition](https://github.com/WILLxORxBILLY/obelisk-everything/tree/c1f79b007a3fdfc59c0b58077915cd3bd9d7b841/new/joint-acquisition-frontier) supplies six additions on Gram consistency, comparison counts, sign and entropy, nonfree corners, the minimal signed lift and difference-cover support. The six notes and two associated JavaScript checks were read. The checks were replayed, the rank-four six-point difference set was rechecked, and the actual rank-eight grade and profile actions were compiled with the Rust reader. The bare orbit theorem assumes sharp operator tests, much stronger than asking only for output bits.
* [Force discovery](https://github.com/WILLxORxBILLY/obelisk-everything/tree/d9fcbd66d54314c7ff0d6b7cc3842ac7b9a0f3ce/new/discovery-free) revises both the price and allowed cut. All six new notes and relevant program passages were read. Independent bit-parallel evaluation matches all 524,288 answer bits of each of five circuits. Recomputing the 155 possible first helpers yields a maximum reachable 12 of 13 sparse indicators under the one-helper restriction. The supplied two helpers cover all 13. Recomputing the 181-product program's ranks gives 154 and 160 at the two interfaces, with shared-factor kernels of dimensions 22 and 23. All 64 deletion deficits equal the number of deleted sites. The reduction from 2k to k products explicitly reopens downstream circuitry. It cannot be applied to an inaccessible event history. No timing experiment or optimizer trajectory was rerun.
* [Fork/Beal](https://github.com/WILLxORxBILLY/obelisk-everything/tree/a59b8c4424b8c1ffdda9bb57f753f4449de26b4f/new/fork-beal/after/fives26/native) shows why pairwise-complete calibration can hide a wrong gate. The report, construction, alias witness and independent symbolic auditor were inspected. Both archived native sources and opposite judgments were run. All 4,488 outputs agree on 256 calibration rows. The introduced error at y938 is forced on the additional row and free on the union. The pinned independent auditor was replayed on its full 40-variable polynomial contract. This is an upper bound of 4,454 products. No optimality claim follows.
* [Claude's Gaussian update](https://github.com/WILLxORxBILLY/obelisk-everything/blob/3fc619fe8417ca9fb1fdccc4761715db8b2413f2/deep-pass-20261222/candidates-20270101/CROSS-FAMILY.md#L120-L126) corrects the scope of a numerical claim. The changed text and plot generator were inspected. The sampled minima and reference curve are evidence on a search domain. They do not prove a dimension-independent quadratic inequality. No Gaussian rerun is claimed. This remains an independent correction.

The graph distinguishes newly written arguments, source claims and tested statements. The file ledger is mechanical custody. It does not imply a line-by-line review of every generated netlist, search trace, figure or array.

## Repeat

Use this directory in a Git clone containing the pinned branch objects. The recorded versions were Python 3.12.14, Node 24.22.3 and Lean 4.36.0. Set BIN to the absolute path of the historical obelisk-lang executable built from [these pinned inputs](../../native/README.md), including the documented replacement comparison and receipt dependency.

```bash
set -euo pipefail
python3 -B ledger.py --check
python3 -B audit.py "$BIN" | diff audit.log -
lean -DwarningAsError=true Record.lean | diff Record.log -
```

The three positive native programs and their inverted judgments return 0 and 2 respectively. The checker verifies matching evidence and hashes the receipts. The standard-library Python harness executes the two small reviewed numeric scripts under Node and the reviewed independent polynomial script in an isolated Python invocation. Its own controller checks use direct truth columns. [Record.lean](Record.lean) proves three real signed monomial obstructions for arbitrary basis types under the stated edge-invariance hypotheses. The [axiom log](Record.log) lists only propext, with no admissions. The general induction and quantum readout arguments are written proofs.
