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

This section records the earlier cut at `7f38e3b2`. For the current checks and commands use [the continuation receipts](#continuation-replay-and-receipts).

[Fresh isolated Lean run](logs/all.txt) · [fresh dictionary and three native runs](logs/native.txt) · [branch snapshot](BRANCHES.tsv). Python 3.12.14 and Lean 4.36.0. All 24 modules compiled with warnings as errors. The 184 dependency reports comprise 96 from this study and 88 from the pinned predecessors. No placeholder dependencies. All reports are empty or restricted to `propext`, `Classical.choice` and `Quot.sound`. The three separate native replays passed 48 judgments and rejected 48 individual reversals, with 175 additional Lean reports including the Sync bridge. The stand-in compiler build, missing unused import and scope of the exported checks are described [above](#native-checks). In particular, the infinite statements use Lean, and the size lower bounds and geometric identifications use the cited hand arguments.

At that cut, with the starting Git commit available, Lean 4.36 on PATH and the [archived build](../FIRST-SESSION.md) as the binary, the following checks exited zero.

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

## Continuation replay and receipts

The nine results below continue from `7f38e3b2f6573740ee22b54d40d620d7937c588a` on `codex/report-parity-20261228-24d3d68`. The law and the record are the ones in [OnlyThoseTwo](../access/OnlyThoseTwo.lean). Frequency conditions describe particular legal witnesses. The uniform distribution in the probability results is external. A run that makes the evidence available need not contain an expression that interprets it.

### Source comparison

[Eight tips](BALANCE-PINS.tsv) compare the previous study with origin on December 29, 2026. All eight earlier pins are ancestors of or equal to the listed tips. Five advanced. These are comparisons to work reported on those branches, independent of the local verification below.

* [Framework steps 97, 124 and 126](https://github.com/WILLxORxBILLY/obelisk-everything/blob/fd7c5a09bb045149e3387e933c54cc9e3a8eb2b3/framework-20261223/CHAIN.md) distinguish steering with memory and remaking from assumptions on views that respect turns from both sides. [OneMark](https://github.com/WILLxORxBILLY/obelisk-everything/blob/fd7c5a09bb045149e3387e933c54cc9e3a8eb2b3/framework-20261223/checks/lincoln/past/OneMark.lean) addresses constructing the allowed things under specified steering. Our question concerns every legal history without an imposed steering procedure. [OnlyThoseTwo](https://github.com/WILLxORxBILLY/obelisk-everything/blob/fd7c5a09bb045149e3387e933c54cc9e3a8eb2b3/framework-20261223/checks/OnlyThoseTwo.lean) still has SHA-256 `f1fc5a935ed1fb4b751b11e218b56549ba2f7e9ac7218ca1c636732dd7c55f6d`, the input to the port check. For the earlier equal-share claim and its proof dependencies see [Lincoln comparison](UNIFORM.md#historical-scope).
* [Algorithm, Count7](https://github.com/WILLxORxBILLY/obelisk-everything/blob/8c8c8445a5582edbe9542247cad278b0105f5898/algorithm-20261223/checks/lean/Chain.lean#L10646) counts operation patterns with the given invariance. This study fixes the operation throughout.
* [Language, Pairing](https://github.com/WILLxORxBILLY/obelisk-everything/blob/100510412ce4ce205a40738a19ee70d3734bf7c7/obl-20261223/checks/Pairing.lean) distinguishes two kinds of full states on ends. `ask_allEnds` specifies an actual question, which we do not impose.
* [Turok swap calculation](https://github.com/WILLxORxBILLY/obelisk-everything/blob/768e4a0d2837bb0205c82ba2440d5a2806b8f094/framework-20261223/checks/turok/obl/Swap_1_Rule.obl) tests a supplied finite table on hidden block pairs. The [power sums update](https://github.com/WILLxORxBILLY/obelisk-everything/commit/58d00b0a6bcbc854e1ea4db6d0b07a03b82b6a9b) reports an undecided search at $p=11$. Neither gives a sampling law for these histories.

### Reproduction

Run in this directory in a checkout containing the pinned predecessor `9f3354cfac913542a8dd9eb8fe0f952d71b1e78e`. Use Python 3.12.14, Lean 4.36.0 on PATH and the [archived stand-in build](../FIRST-SESSION.md). Set `OBL` to the absolute path of that executable. The run here used `/workspace/scratch/obltest/w/fundamental/rust/target/debug/obelisk-lang`.

```sh
set -eo pipefail
python3 -IB verify.py "$(command -v lean)" | diff -u logs/complete.txt -
python3 -IB certificate.py
python3 -IB prove_rank.py
for task in pairs rank balance equal census opposite
do
  python3 -IB "$task.py" | diff -u "logs/$task.txt" -
done
python3 -IB native_replay.py "$OBL" | diff -u logs/recheckNative.txt -
```

[Isolated Lean rebuild](logs/complete.txt) passed all 33 modules, 242 dependency reports, including 58 reports for the nine additional proof files. The runner checks hashes for the starting law and compares each module's dependency output. No `sorryAx`. Dependencies are standard or empty. [The previous combined run through Stream](logs/totals.txt) is retained as an intermediate checkpoint.

[Six native programs](logs/recheckNative.txt) passed 121 judgments. All 121 single reversals failed at exactly the intended judgment. The six Lean exports and the Sync bridge give another 382 dependency reports. The earlier [five-program run](logs/fullNative.txt) predates Waiting. The raw compiler's `run` succeeds and `certify` exits 2 for a missing unused import. The [shared verifier](../six/native/replay.py) removes only that import before Lean checks each export. The proof claims for infinite histories and stochastic laws are limited as described in each entry. There is no compiler correctness claim. All combined runners and the finite Python checks exited zero.

### Pushed results

| Commit | Study |
|---|---|
| [0f36d322771594d7a0fb0273422fa854044fb009](https://github.com/WILLxORxBILLY/obelisk-everything/commit/0f36d322771594d7a0fb0273422fa854044fb009) | [Indefinite balance of partner counts](BALANCE.md) |
| [910cc77fce01d9b5319e6c049d4c27a0ad74dad3](https://github.com/WILLxORxBILLY/obelisk-everything/commit/910cc77fce01d9b5319e6c049d4c27a0ad74dad3) | [Replay from the set of role parities](SUPPORT.md) |
| [145e19af0fb24e296810284439e58992a2cb0b8a](https://github.com/WILLxORxBILLY/obelisk-everything/commit/145e19af0fb24e296810284439e58992a2cb0b8a) | [Equal total availability and recovery from separate counts](EQUAL.md) |
| [9bb28671c98f1cd30f3e869e36051bf9c14e5f60](https://github.com/WILLxORxBILLY/obelisk-everything/commit/9bb28671c98f1cd30f3e869e36051bf9c14e5f60) | [Sharp coverage and discrepancy bounds for arbitrary rivals](CENSUS.md) |
| [1fca079a23008f1fd10ab3d740cb05de6f002dc2](https://github.com/WILLxORxBILLY/obelisk-everything/commit/1fca079a23008f1fd10ab3d740cb05de6f002dc2) | [Sharp bounds with opposite intrinsic answers on six sites](OPPOSITE.md) |
| [b0c0f4632008bb83880a8ddcb147b2cde1bfc4a2](https://github.com/WILLxORxBILLY/obelisk-everything/commit/b0c0f4632008bb83880a8ddcb147b2cde1bfc4a2) | [Almost sure recovery under external uniform sampling](UNIFORM.md) |
| [4d860e6c13048b5b6634e97523c07b7862e12e8d](https://github.com/WILLxORxBILLY/obelisk-everything/commit/4d860e6c13048b5b6634e97523c07b7862e12e8d) | [Matching finite patterns and an entire tail](NORMAL.md) |
| [0311fc3e5caab080d52ddd8f63a696c390ca4026](https://github.com/WILLxORxBILLY/obelisk-everything/commit/0311fc3e5caab080d52ddd8f63a696c390ca4026) | [Exact infinite meaning sequences with a shared realization](CONTACTS.md) |
| [455c57a04c10ca2f8510ea84730b22d2067b5b12](https://github.com/WILLxORxBILLY/obelisk-everything/commit/455c57a04c10ca2f8510ea84730b22d2067b5b12) | [Short mean wait with polynomial tails](WAITING.md) |
