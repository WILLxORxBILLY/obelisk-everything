# Verification and limitations

[Local checksums](SHA256SUMS) · [New graph](graph.json) · [Historical verification](../obl-settlement-20261220/Checks.md)

## What ran

| Evidence | Scope |
|---|---|
| [62 original and extended models](proof/results.json) | Lean checked 766 projected propositions. The prior prefix contains 343 and the extensions 423. There are 739 covers, 23 force, two build, one reuse and one compile. Recorded dependencies for these finite goals are `propext`. |
| [Release theorem](proof/Release.log) | Four results on the arbitrary-domain equality and conflict criterion. General proof, separate from finite searches. |
| [Fresh release tables](proof/handoff.json) | 350 judgments in Rust and Lean. Two per original unmet demand. Input labels are supplied here. |
| [Direct encoders](proof/encoders.json) | 97 output comparisons in Rust and Lean. XOR and AND circuits compute baseline labels from named fields. |
| [Store and release](proof/storage.json) | 542 judgments in Rust and Lean across 62 new programs. W is derived before group outputs. Exhaustive lower bounds for this family are independent Python calculations. |
| [Eight historical rows](proof/repair.json) | 24 new finite Rust and Lean checks, [nine parametric declarations](proof/Repairs.log), additional written proofs and exact enumeration. |
| [Choice](live/decision.json) and [counterexample](live/pair.json) | 127,384 row evaluations against a separate set-based policy and seven additional coverage judgments. Regressions and controls can overlap. No Lean claim about all runtime decisions. |
| [Owner lineage](live/history.json) and [restart](live/restore.json) | Eleven accepted revisions plus rejection tests. One clean process and four interruption points. A local, single-writer experiment. |
| [Browser checks](qa.log) | Offline reader controls, historical registry, reference distributions, inquiry and new release explorer. |

These sets are scoped. The 350 demand judgments recur inside the 542 integrated checks. The 766 checks include earlier finite material. Do not sum them as independent discoveries. The prior 3,936 translated claims are maintained in the graph and reader. The earlier programs were inspected as source and saved evidence. This pass executed new programs and checked new Lean translations.

The candidate native binary is pinned to `70acc6732b5438e0b0577c6497e2f5756c27b362a485778742bed04fdc35136f`. The checker is Lean 4.36.0. The [imported core](proof/Kernel.lean) matches the prior shared finite rules. The [static translator](proof/reader.py) uses a restricted fragment with explicit special cases. It binds namespaces by source digest and then ordinal. It is part of the trusted path. A formal proof of the source parser, the entire emitter or the equivalence of two arbitrary machines is outside these checks.

In particular [study 7](../BlindSpots62/models/7.obl) uses a parity obstruction on rows 2,3,8,9 and a one-product construction using cY and YQ. [Study 8](../BlindSpots62/models/8.obl) uses the supplied positive pair. [Study 11](../BlindSpots62/models/11.obl) uses successor order 0,1,3,2 and the stated complement observation. These limited translations do not license a general solver for those words. Input ranking is part of the finite host projection. See [local predicates](proof/Local.lean) and [source maps](proof/cards.json).

The [independent audit](audit.py) parses the executable prefix of every stored program with a separate stack evaluator. It checks 422 rows, verifies that release operations use only constants and stored bits, checks both directions on equal views, and tries every smaller named field subset for each fixed store. It also checks declaration logs, source digests, local reader links, question IDs and database integrity. It trusts the bound table values. [Audit result](audit.log)

## Reproduce from this folder

The following commands read adjacent source and toolchain files and regenerate this study’s derived evidence. Run with assertions enabled. The large census is a dated external snapshot. Repeating discovery against a changing machine will not reproduce that snapshot byte for byte.

~~~sh
shasum -a 256 -c SHA256SUMS
LEAN="$HOME/.elan/toolchains/leanprover--lean4---v4.36.0/bin/lean"
"$LEAN" -j1 -DwarningAsError=true proof/Release.lean
"$LEAN" -j1 -DwarningAsError=true proof/Repairs.lean
python3 -B proof/banks.py
python3 -B proof/privacy.py
python3 -B proof/handoff.py
python3 -B proof/encode.py
python3 -B proof/storage.py
python3 -B proof/repair.py
python3 -B live/decision.py
python3 -B live/pair.py
python3 -B live/relay.py
python3 -B live/restore.py
python3 -B joined/graph.py
node render.mjs
node qa.mjs
python3 -B audit.py
~~~

The selector generator reuses a scratch batch name and keeps its last batch plus the source and output digests of every batch. Native receipts and graph files have distinct purposes. The HTML has embedded case data for offline use. Code, original studies, historical logs and externally mounted source links require the corresponding local files. The bundle contains private evidence locators. Publish a separately reviewed projection if sharing outside the original research environment.
