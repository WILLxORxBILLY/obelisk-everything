# Operation evidence

[Overview](README.md) · [Research index](../INDEX.md) · [Eight Claude pins](BRANCHES.tsv). This study continues `codex/report-parity-20261228-24d3d68` from `9f3354cfac913542a8dd9eb8fe0f952d71b1e78e`.

Run `python3 -IB verify.py /path/to/lean Fair` with Lean 4.36.0 and Python 3.10 or later. Omit the module for all top-level proofs. The [isolated runner](verify.py) takes prior modules from pinned Git objects, checks the mechanical [OnlyThoseTwo port](../access/FIRING.md), enforces warnings as errors, rejects placeholders and compares all dependency reports byte for byte. [Source comparison and proof scope](FAIR.md#source-comparison).

[Permission and eventual appearance](FAIR.md) · [Fair.lean](Fair.lean) · [15 reports](logs/Fair.log) · [rebuild](logs/fair.txt).

[Paired runs](TOGETHER.md) · [Together.lean](Together.lean) · [Return.lean](Return.lean) · [7](logs/Together.log) and [4](logs/Return.log) reports · [combined replay with `Return`](logs/return.txt).

## Native checks

[Five-role example](native/SYNC.md) · [Sync.obl](native/Sync.obl) · [SyncRows.lean](native/SyncRows.lean) · [32 judgments, 32 reversal controls and 49 reports](native/sync.log). Run `python3 -IB native_replay.py /path/to/obelisk-lang` with Lean 4.36.0 on PATH and the [archived stand-in build](../FIRST-SESSION.md). [The runner](native_replay.py) rebuilds the pinned dictionary before replay. Raw `run` passes. Raw `certify` exits 2 for missing `StandardComplexity`. The [shared verifier](../six/native/replay.py) checks that only that unused import is removed before Lean checks the exported proofs and the independent bridge. [Fresh log](logs/native.txt). No compiler correctness claim.

[Full partner coverage](TEN.md) · [FiveSpace.lean](FiveSpace.lean) · [kernel certificate](Data.lean) · [Ten.lean](Ten.lean) · [5](logs/FiveSpace.log), [1](logs/Data.log) and [9](logs/Ten.log) reports · [replay with `Ten`](logs/tenCore.txt). Run `python3 -IB certificate.py` to reproduce the finite input data in memory. The [native check](native/GATES.md) uses [Gates.obl](native/Gates.obl) and all ten columns of product replies, checked by [ten judgments, ten negative controls and 21 reports](native/gates.log). The native runner above now checks both examples with the same export limitation.

[Size and discrepancy bounds](MINIMA.md) · [finite audit](pairs.py) · [output](logs/pairs.txt). The general minima are hand proofs.

[First-act boundary](BOUNDARY.md) · [Boundary.lean](Boundary.lean) · [7 reports](logs/Boundary.log) · [combined replay](logs/all.txt). The two-assignment equivalence and the impossibility of a reader in the ten-position example are formal. The criterion for families of assignments follows by the indicated set argument.

[Exact cost of distinguishing two inputs](COST.md) · [Distance.lean](Distance.lean) · [PathCost.lean](PathCost.lean) · [Walk.lean](Walk.lean) · [Exact.lean](Exact.lean) · [6](logs/Distance.log), [7](logs/PathCost.log), [8](logs/Walk.log) and [7](logs/Exact.log) reports · [combined replay](logs/all.txt). The path criterion and persistence are formal. The unbounded family and density interpretation are by hand.

[Only one independent choice remains](LAST.md) · [Last.lean](Last.lean) · [Prefix.lean](Prefix.lean) · [3](logs/Last.log) and [5](logs/Prefix.log) reports · [replay](logs/all.txt). [Finite elimination](rank.py) · [44 gates](logs/rank.txt) · [proof generator and recipe check](prove_rank.py). [Last.obl](native/Last.obl) · [replay and reversal controls](native/last.py) · [results](native/last.log). The [native runner](native_replay.py) now covers all three examples.

[Every individual is one act away](READY.md) · [Immediate.lean](Immediate.lean) · [Ready.lean](Ready.lean) · [6](logs/Immediate.log) and [6](logs/Ready.log) reports. The bound of seven and the two orders at every stage from 44 are formal. Uniform growth is a hand consequence.

## Combined replay and receipts

[Fresh isolated Lean run](logs/all.txt) · [fresh dictionary and three native runs](logs/native.txt) · [branch snapshot](BRANCHES.tsv). Python 3.12.14 and Lean 4.36.0. All 24 modules compiled with warnings as errors. The 184 dependency reports comprise 96 from this study and 88 from the pinned predecessors. No placeholder dependencies. All reports are empty or restricted to `propext`, `Classical.choice` and `Quot.sound`. The three separate native replays passed 48 judgments and rejected 48 individual reversals, with 175 additional Lean reports including the Sync bridge. The stand-in compiler build, missing unused import and scope of the exported checks are described [above](#native-checks). In particular, the infinite statements use Lean, and the size lower bounds and geometric identifications use the cited hand arguments.

From this directory with the starting Git commit available, Lean 4.36 on PATH and the [archived build](../FIRST-SESSION.md) as the binary, the following checks exit zero.

```sh
set -eo pipefail
python3 -IB verify.py "$(command -v lean)" | diff -u logs/all.txt -
python3 -IB certificate.py
python3 -IB pairs.py | diff -u logs/pairs.txt -
python3 -IB rank.py | diff -u logs/rank.txt -
python3 -IB prove_rank.py
python3 -IB native_replay.py /path/to/obelisk-lang | diff -u logs/native.txt -
```

All seven increments were pushed individually to `codex/report-parity-20261228-24d3d68`, starting from `9f3354cfac913542a8dd9eb8fe0f952d71b1e78e`. The closing index commit records the receipts below.

| Commit | Result |
|---|---|
| [b765c45cc8453c59f2b00972148e88394c353668](https://github.com/WILLxORxBILLY/obelisk-everything/commit/b765c45cc8453c59f2b00972148e88394c353668) | Permission, exhaustive histories and eventual positive evidence |
| [47652d2006834a63ed2b79d75721e5eb296bc692](https://github.com/WILLxORxBILLY/obelisk-everything/commit/47652d2006834a63ed2b79d75721e5eb296bc692) | Synchronized infinite histories and recurring participation, five-role native check |
| [449725bd2521ff6e3ee623d02940676493349d86](https://github.com/WILLxORxBILLY/obelisk-everything/commit/449725bd2521ff6e3ee623d02940676493349d86) | Full coverage on ten positions and the size bounds |
| [e941a65b7415b35703efea98b47dd358ae5415cc](https://github.com/WILLxORxBILLY/obelisk-everything/commit/e941a65b7415b35703efea98b47dd358ae5415cc) | First-act criterion and failure of any reader of the performed positive history |
| [8d2371f26463df71088ef8eac6237f5afe05140c](https://github.com/WILLxORxBILLY/obelisk-everything/commit/8d2371f26463df71088ef8eac6237f5afe05140c) | Sharp cost of a distinguishing history with product reuse |
| [4d389d515d4fa46563011d2fe49f0a3a4bb85268](https://github.com/WILLxORxBILLY/obelisk-everything/commit/4d389d515d4fa46563011d2fe49f0a3a4bb85268) | Optimal 44-act prefix, exact residual ambiguity and native checks |
| [f05fc53f8395326436b03c3fddce240b0ec64389](https://github.com/WILLxORxBILLY/obelisk-everything/commit/f05fc53f8395326436b03c3fddce240b0ec64389) | Seven decisive partners already present for every individual at every stage from 44 |

## Balance and sampling

Continuation from `7f38e3b2f6573740ee22b54d40d620d7937c588a` on the same research branch. [Eight updated pins](BALANCE-PINS.tsv). The [framework](BALANCE.md#scope-and-replay) law source still matches the checked port after the mechanical changes are reversed. The [algorithm advance](https://github.com/WILLxORxBILLY/obelisk-everything/blob/2e1777615ae58f571b8210bfd78cdefd961f8e45/algorithm-20261223/checks/lean/Chain.lean) includes `perp_perp_span`, `change_forced` and `bilinear_forced`, concerning the origin of operations. Our comparisons already have the frame identities. The power-sums branch moved to its $p=11$ search.

[Indefinite balance](BALANCE.md) · [Shell.lean](Shell.lean) · [nine reports](logs/Shell.log) · [isolated build](logs/shell.txt) · [finite construction](balance.py) · [replay](logs/balance.txt). Run `python3 -IB balance.py | diff -u logs/balance.txt -`. [Rounds.obl](native/Rounds.obl), [checker](native/rounds.py) and [native results](native/rounds.log) add 20 judgments, 20 reversal controls and 31 reports under the [same export limitation](#native-checks).

[An unordered set of role parities suffices](SUPPORT.md) · [Support.lean](Support.lean) · [five reports](logs/Support.log) · [replay](logs/support.txt). The replay theorem is formal. Its rank consequences are by hand.

[Equal total availability and the exact information in per-role parities](EQUAL.md) · [Python counterexample](equal.py) · [output](logs/equal.txt) · [LocalCounts.lean](LocalCounts.lean) · [six reports](logs/LocalCounts.log) · [build](logs/localCounts.txt). [Counts.obl](native/Counts.obl) · [checker](native/counts.py) · [results](native/counts.log). Run `python3 -IB equal.py | diff -u logs/equal.txt -`. The 23 native judgments, 23 reversal controls and 47 reports concern the local eight-site arithmetic and the initial completion. The equal-count infinite extension and the dimension formula are hand proofs.

[Sharp coverage and discrepancy bounds on the ten positions](CENSUS.md) · [Weights.lean](Weights.lean) · [five reports](logs/Weights.log) · [replay](logs/weights.txt) · [finite closure audit](census.py) · [results](logs/census.txt). Run `python3 -IB census.py | diff -u logs/census.txt -`. The case analysis and upper bounds are by hand. The finite weights and four-point identity use Lean. The witnesses and exact frequencies also have an independent Python check.

[Sharp coverage with an opposite-bit promise in the fixed geometry](OPPOSITE.md) · [Opposite.lean](Opposite.lean) · [three reports](logs/Opposite.log) · [replay](logs/oppositeLean.txt) · [Python](opposite.py) · [closure, projections and rank](logs/opposite.txt). Run `python3 -IB opposite.py | diff -u logs/opposite.txt -`. The dimension bounds are by hand.

[Almost sure recovery under a specified external distribution](UNIFORM.md) · [Exposure.lean](Exposure.lean) · [seven reports](logs/Exposure.log) · [isolated replay](logs/exposure.txt). This is a conditional hand proof, with its source comparison and dependencies in the note. Lean verifies finite algebra and inequalities. No adopted probability or scheduling law.

[Matching the entire tail of a sequence and every fixed word frequency](NORMAL.md) · [Stream.lean](Stream.lean) · [ten reports](logs/Stream.log). The general realization of individual runs and the numerical reserve bound are formal. The choice of words and application to the ten roles are by hand. [Finite arithmetic in Rounds.obl](native/Rounds.obl).

[Exact meaning sequences and the fraction of common realizations](CONTACTS.md) · [Contacts.lean](Contacts.lean) · [five reports](logs/Contacts.log). The count of fresh choices and the permission test use Lean. The infinite-word comparison uses a stopped likelihood ratio, proved by hand under the external uniform distribution.

[Two-sided waiting bounds at act 44](WAITING.md) · [Waiting.lean](Waiting.lean) · [eight reports](logs/Waiting.log) · [Waiting.obl](native/Waiting.obl) · [native bridge](native/waiting.py) · [30 judgments, 30 reversals and 129 reports](native/waiting.log). The menu and production inequalities are formal. The clique bound and the probability arguments are by hand.
