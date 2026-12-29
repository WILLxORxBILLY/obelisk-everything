# Bare pair sources and checks

[Argument](README.md) · [Parent index](../INDEX.md) · [Prior crossing study](../crossed/README.md)

* [F5](../../../1-obl-language/20261222-repo-obelisk-obl-foundations/sources/spec/F5/text.md) supplies the profiles. [F13](../../../1-obl-language/20261222-repo-obelisk-obl-foundations/sources/spec/F13/text.md) retains the derivation distinction. [F18](../../../1-obl-language/20261222-repo-obelisk-obl-foundations/sources/spec/F18/text.md) is linear on profiles. [F21](../../../1-obl-language/20261222-repo-obelisk-obl-foundations/sources/spec/F21/text.md) takes the observation as supplied. A classification of readings does not select one or execute a history.
* The framework's [Steps 104–112][chain] separate lasting, loss, relabeling and carrying. [TwoIsForced][original] defines `Th`, `Made`, `Reading` and `Carries`. The historical `without_the_turn` already refutes unrestricted carrying by counting positive nodes modulo three, with one maker recoverable given the first. Counting is blind to order. The [new witness](Seed.lean) distinguishes every reversal, is lossless in both directions and fails with $c$ itself an original seed. [Origin](Origin.lean) also works directly with the unmodified ordered terms. [Step 83][adding] keeps the makers. No step in these examples requires replacing them.
* Research base `9de415df26419dd20e6240ad8db14ff43e0b9bda`. All eight Claude branch heads matched the previous [pins](../crossed/BRANCHES.tsv) at intake. The updated [parallel exploration](https://github.com/WILLxORxBILLY/obelisk-everything/commits/b7869dd8bf09c96df9f442204578389d762461bc) concerns recurrence and survival for families of continuations. Here we study equality of two evaluations of an ordered firing.

## Replay

Use a checkout containing the referenced Git objects. [verify.py](verify.py) retrieves `TwoIsForced.lean` unchanged at `7c929b8e8855339944c1118b9f31f3c6421e4789`. With Lean 4.15.0 on PATH run `python3 -IB verify.py Seed` or omit names to rebuild all top-level proofs. It uses an empty temporary search path and strict warnings, compares every dependency report and checks for placeholders. [First clean build](logs/seed.txt) · [11 upstream reports](logs/TwoIsForced.log) · [9 Origin](logs/Origin.log) · [7 Seed](logs/Seed.log).

With Lean 4.36.0 on PATH use `python3 -IB native/seed.py /path/to/kernel /path/to/obelisk-lang` as described in the [native note](native/README.md). [Source](native/Seed.obl) · [receipt](native/Seed.json) · [certificate](native/Seed.cert.lean) and [14 reports](native/Seed.lean.log) · [companion](native/SeedRows.lean) and [4 reports](native/SeedRows.lean.log) · [log](native/seed.log). All ten judgments passed. All ten individual reversals failed at the changed index. We use the [archived stand-in build](../FIRST-SESSION.md). Raw `certify` exits 2 on missing `StandardComplexity`. The replay omits exactly that unused import and verifies the resulting export, without claiming compiler correctness.

[chain]: https://github.com/WILLxORxBILLY/obelisk-everything/blob/7c929b8e8855339944c1118b9f31f3c6421e4789/framework-20261223/CHAIN.md#L496
[original]: https://github.com/WILLxORxBILLY/obelisk-everything/blob/7c929b8e8855339944c1118b9f31f3c6421e4789/framework-20261223/checks/TwoIsForced.lean#L5
[adding]: https://github.com/WILLxORxBILLY/obelisk-everything/blob/7c929b8e8855339944c1118b9f31f3c6421e4789/framework-20261223/CHAIN.md#L285

## Cyclic return and fourth powers

[Theorem and scope](RETURN.md) · [table closure](Return.lean) and [4 reports](logs/Return.log) · [equivalence](Exact.lean) and [7 reports](logs/Exact.log) · [clean replay](logs/return.txt) with `python3 -IB verify.py Exact`. The [independence argument](PROBES.md) and [enumeration](probes.py) with [output](logs/probes.txt) are separate. Run `python3 -IB probes.py`.

[Native examples](native/ROUND.md) · [program](native/Round.obl) · [receipt](native/Round.json) · [certificate](native/Round.cert.lean) and [85 reports](native/Round.lean.log) · [bridge](native/RoundRows.lean) and [7 reports](native/RoundRows.lean.log) · [log](native/round.log). Use the same native command with `native/round.py`. All 22 judgments passed and 22 individual reversals failed. The same raw export limitation applies.

## Symmetry and recovery

[Two answers per meaning](BINARY.md) · [proof](Binary.lean) with [15 reports](logs/Binary.log) · [isolated replay](logs/binary.txt). [All ternary classes](CENSUS.md) · [enumeration](census.py) and [output](logs/census.txt). [Period-four counterexample](FOURTH.md) · [calculation](fourth.py) and [output](logs/fourth.txt). Run `python3 -IB census.py` and `python3 -IB fourth.py`. The orbit census and the comparison for minimality are a paper argument with independent finite computation.

[Native witness and scope](native/FOURTH.md) · [source](native/Fourth.obl) · [receipt](native/Fourth.json) · [certificate](native/Fourth.cert.lean) and [38 reports](native/Fourth.lean.log) · [bridge](native/FourthRows.lean) and [8 reports](native/FourthRows.lean.log) · [log](native/fourth.log). Use the native command above with `native/fourth.py`. All 18 judgments passed and 18 individual reversals failed. The same raw export limitation applies.

## Exact bounds and tests

[One actor and the parity obstruction](PERIOD.md) · [Lean](Period.lean) · [8 reports](logs/Period.log). [The three equivalences](UNIVERSAL.md) · [130 active cells](Rows.lean) and [6 reports](logs/Rows.log) · [fourteen tags](Universal.lean) and [15 reports](logs/Universal.log) · [equivalences](Limits.lean) and [6 reports](logs/Limits.log). Run `python3 -IB verify.py Universal` for [the first replay](logs/universal.txt) and `python3 -IB verify.py Limits Period` for [both extensions](logs/bounds.txt). Regenerate the proof from the local suite module with `python3 -B make_rows.py | cmp - Rows.lean`.

[Optimality argument](SUITE.md) · [174 comparisons](comparisons.tsv) · [independent saturation and rank check](suite.py) · [log](logs/suite.txt). Run `python3 -IB suite.py`. The adaptive lower bounds and minimum costs are paper proofs, with the ranks and the finite lists checked in Python.

[Native projection](native/TAGS.md) · [source](native/Tags.obl) · [receipt](native/Tags.json) · [certificate](native/Tags.cert.lean) and [71 reports](native/Tags.lean.log) · [bridge](native/TagsRows.lean) and [5 reports](native/TagsRows.lean.log) · [log](native/tags.log). Use the same native command with `native/tags.py`. All 14 judgments passed and 14 single reversals failed. The same raw export limitation applies.

## Four short comparisons

[Proof and minimum costs](CYCLE-SUITE.md) · [short tests](Short.lean) and [5 reports](logs/Short.log) · [clean build](logs/short.txt) with `python3 -IB verify.py Short`. [Check of 16 cases](cycle_suite.py) and [results](logs/cycle_suite.txt) from `python3 -IB cycle_suite.py`. Lean proves equivalence with carrying under cyclic return. The adaptive lower bound and classification of smallest refinements preserving the sign are paper proofs.

## All right-carrying quotients

[One left test](UPGRADE.md) · [Lean](Upgrade.lean) and [7 reports](logs/Upgrade.log) · [sixteen possibilities](QUOTIENTS.md) · [completeness proof](Quotients.lean) and [8 reports](logs/Quotients.log) · [clean build](logs/quotients.txt) with `python3 -IB verify.py Quotients`.

[Projection table](native/FLAGS.md) · [native](native/Flags.obl) · [receipt](native/Flags.json) · [certificate](native/Flags.cert.lean) and [58 reports](native/Flags.lean.log) · [bridge](native/FlagsRows.lean) and [7 reports](native/FlagsRows.lean.log) · [log](native/flags.log). Use the native command with `native/flags.py`. The runner rebuilds the Tags dependencies. All 24 judgments passed and 24 single reversals failed. The same raw export limitation applies.

## Carrying by the two original actors

[Positive theorem, smallest counterexamples and scope](LOCAL.md) · [propagation](Local.lean) and [8 reports](logs/Local.log) · [counterexample](LocalSplit.lean) and [8 reports](logs/LocalSplit.log) · [isolated replay](logs/local.txt) with `python3 -IB verify.py Local LocalSplit`. Minimality and classification are by hand with [enumeration](local_seed.py) and [output](logs/local_seed.txt) via `python3 -IB local_seed.py`.

[Native seed-actor check](native/LOCAL.md) · [program](native/Local.obl) · [receipt](native/Local.json) · [certificate](native/Local.cert.lean) and [15 reports](native/Local.lean.log) · [bridge](native/LocalRows.lean) and [4 reports](native/LocalRows.lean.log) · [log](native/local.log). Use the native command with `native/local.py`. All 8 judgments passed and 8 individual reversals failed. The same raw export limitation applies.

## Two seed actors with unrestricted loss

[Classification, derivations and limitations](SEED-BOUND.md) · [independent saturation and quotients](seed_bound.py) · [output](logs/seed_bound.txt). Run `python3 -IB seed_bound.py`. The 29 and 15 congruence classifications, ten-state deduction and optimality claims use paper proofs and finite checks.

[Sixteen-state realization](Bonus.lean) and [8 reports](logs/Bonus.log) · [elementary steps](SeedSteps.lean) and [6 reports](logs/SeedSteps.log) · [170 active cells](SeedTable.lean) and [1 report](logs/SeedTable.log) · [arbitrary legal trees](SeedClose.lean) and [4 reports](logs/SeedClose.log) · [both tests and a third actor](Third.lean) and [3 reports](logs/Third.log). Run `python3 -IB verify.py Third`. Regenerate the kernel proof with `python3 -B make_seed.py | cmp - SeedTable.lean`. The search is outside the trusted proof. [Native Local](native/LOCAL.md) checks the smallest failure. The upper bound uses the original Lean reading.

[Full strict Lean 4.15.0 build](logs/all.txt) includes 19 local proof files with 135 dependency reports and the 11 reports from the unchanged source. Only standard Lean dependencies or none occur. The report counts are per printed declaration.

## Complete replay

Use the repository with Git access to the pinned objects, Python 3.10 or newer, Lean 4.36.0 on PATH, and the archived stand-in Rust build described in [the earlier replay](../FIRST-SESSION.md). Supply the path to the Lean 4.15.0 executable for the original framework proofs. Run from this directory.

```sh
python3 -IB replay_all.py /path/to/obelisk-lang /path/to/lean-4.15.0/bin/lean
```

[Runner](replay_all.py) · [combined result](logs/replay.txt) · [strict build and source hashes](logs/all.txt). The runner rebuilds the pinned dictionary in temporary storage using [the crossing verifier](../crossed/verify.py), matches its build through `Net.lean`, and separately rebuilds the framework proofs. It compares the seven Python studies, all 174 comparison rows, both generated proofs, and all six native replays with their recorded output. The total of 96 original judgments includes both `prove` and `refute` forms. Each of the 96 reversed controls changes one judgment and fails only at that position. The native exports and their six bridges have 316 dependency reports, counting each file once.

The command checks the native programs and the Lean exports after removal of the unavailable, unused import. Each unmodified `certify` attempt exits 2. The evidence makes no claim that the compiler is verified. The finite native examples do not prove general necessity. The universal proofs use the pinned Lean definitions, while the combinatorial lower bounds and classifications are identified separately above.

## Branch receipts

Work is on `codex/report-parity-20261228-24d3d68`. The parent of the first increment here is `9de415df26419dd20e6240ad8db14ff43e0b9bda`. The eight [Claude pins](../crossed/BRANCHES.tsv) matched again after the proofs.

| Increment | Commit |
|---|---|
| Ordered trees and lossless example | `e86ef7c2ec5ff56f717e4e07a9a58b893fc127e6` |
| Fourth-power equivalence | `bc5530f96e5f6ce13fb16b72dec50aadec3801d5` |
| Symmetry, census and period four | `f3ae456fc11b157a9c98237584db2baabc8cf1d8` |
| Fourteen-state proof and optimal tests | `c54fb5d2ce7506f4495cfc9c7426e457429554e6` |
| Optimal tests after cyclic return | `491e7006a8638b044818e1eb2cef26bbfb8970f1` |
| All right-carrying quotients | `6a7ac337c8a71341e4873273d057511d56556768` |
| Carrying at the seeds and a smallest failure | `1ac1124e798620c8f0746e0785303c52721dec9d` |
| Upper bound from two actors and two final comparisons | `a3bec170c30fbd037f38088986886b5c70ca5ed2` |
