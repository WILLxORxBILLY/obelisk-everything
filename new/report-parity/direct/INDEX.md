# Direct products from two starts

[Main argument](README.md) · [Research index](../INDEX.md) · [Earlier two-actor theorem](../bare/SEED-BOUND.md)

## Sources and status

This study continues from `c836b7be28857f7dd40811c676623d33de933da2`. [Eight remote tips](BRANCHES.tsv) were compared with the [previous pins](../crossed/BRANCHES.tsv). Only the framework advanced, by one commit to `8132b39cfe7a5cbd29a19d5d509f929279c00157`. The [new Step 118][step] takes carrying on both sides as a premise. In particular [`Count.together_carries`][count] receives `h : R.Carries`. The step adds the parities of the start items, then appeals to the Step 116 argument on paper. Both pairs here have the same parities. This argument cannot give carrying from those parities. The source `TwoIsForced.lean` is unchanged. The separate [parallel study][parallel] distinguishes continuation and preservation for supplied executions. Here the inputs are just the two legal construction trees in each comparison.

* [`TwoIsForced`][source] defines `Th`, `Made`, `Reading` and the turns. [`ByDepth`][depth] and [`ByDepthExists`][exist] give the depth lists, the binary plane and complete-run theorems. [Step 96][order] keeps the two orders separate.
* The [previous study](../bare/INDEX.md) identified the two tests, the exceptional direct products, and the six-state obstruction. Here we verify their exact readings in the framework's own semantics and identify the six-state bit with membership in its depth-one list. These are questions about ordered derivations. No added selection or firing rule is involved.

## Verification

Run from `new/report-parity/direct` with Lean 4.15.0 on PATH. The Git objects for both pins must be available. [verify.py](verify.py) materializes the three framework modules and needed prior proofs from their pinned Git objects in a fresh directory. It checks the strict build, source hashes in the transcript and exact dependency logs. Use `python3 -IB verify.py Depth` for [the first build](logs/depth.txt) or omit the module names for all local top-level proofs. Warnings are errors. The verifier rejects placeholders and nonstandard dependency reports.

[Depth.lean](Depth.lean) · [11 reports](logs/Depth.log) · upstream [ByDepth](logs/ByDepth.log), [ByDepthExists](logs/ByDepthExists.log), [TwoIsForced](logs/TwoIsForced.log).

[step]: https://github.com/WILLxORxBILLY/obelisk-everything/blob/8132b39cfe7a5cbd29a19d5d509f929279c00157/framework-20261223/CHAIN.md#L585
[order]: https://github.com/WILLxORxBILLY/obelisk-everything/blob/8132b39cfe7a5cbd29a19d5d509f929279c00157/framework-20261223/CHAIN.md#L426
[count]: https://github.com/WILLxORxBILLY/obelisk-everything/blob/8132b39cfe7a5cbd29a19d5d509f929279c00157/framework-20261223/checks/OneOpposite.lean
[source]: https://github.com/WILLxORxBILLY/obelisk-everything/blob/8132b39cfe7a5cbd29a19d5d509f929279c00157/framework-20261223/checks/TwoIsForced.lean
[depth]: https://github.com/WILLxORxBILLY/obelisk-everything/blob/8132b39cfe7a5cbd29a19d5d509f929279c00157/framework-20261223/checks/pending/ByDepth.lean
[exist]: https://github.com/WILLxORxBILLY/obelisk-everything/blob/8132b39cfe7a5cbd29a19d5d509f929279c00157/framework-20261223/checks/pending/ByDepthExists.lean
[parallel]: https://github.com/WILLxORxBILLY/obelisk-everything/blob/745231d88a72b42a8d7f75c7ef8428fa8564e3c3/new/open-exploration-20261228/capacity/Crossing.md

### Native depth comparison

[Direct.obl](native/Direct.obl) · [native receipt](native/Direct.json) · [export](native/Direct.cert.lean) and [50 reports](native/Direct.lean.log) · [bridge](native/DirectRows.lean) and [6 reports](native/DirectRows.lean.log) · [replay](native/direct.py) and [result](native/direct.log).

Use Lean 4.36.0 on PATH. Supply the directory containing the compiled `ForceDictionary.olean` and the [archived stand-in executable](../FIRST-SESSION.md). Run `python3 -IB native/direct.py /path/to/kernel /path/to/obelisk-lang`. All 17 judgments passed. Each individual reversal failed only at the changed index. Raw `certify` exits 2 for the missing `StandardComplexity` module. The [shared runner](../six/native/replay.py) drops precisely the unused import, checks the resulting certificate with strict warnings, then checks the bridge and compares the files byte for byte. This is a check of the examples and resulting proofs. Compiler correctness is outside the claim.

## Sharp cardinalities

[Lower bounds and witnesses](MINIMUM.md) · [Lean](Minimum.lean) · [14 reports](logs/Minimum.log) · [clean replay](logs/minimum.txt) using `python3 -IB verify.py Minimum`. The [native comparison guide](native/README.md) gives the six-state tests. The five-state witness with a carrying repeated seed is checked separately in Lean.

## Signed readings, recovery and symmetry

* [Signed lower bounds](SIGNED-MIN.md) · [Lean](SignedMin.lean) · [11 reports](logs/SignedMin.log) · [clean replay](logs/signed.txt) with `python3 -IB verify.py SignedMin`. Only standard Lean dependencies occur. The arguments use the source's `Made`, `rd` and `KeepsSecond`. The dual recovery condition is spelled out in the file.
* [Other sharp bounds](EXTREMA.md) · [enumeration and witnesses](extrema.py) · [output](logs/extrema.txt) with `python3 -IB extrema.py`. The symmetry lower bounds, counting recurrence and classification arguments are mathematical proofs with finite Python checks. These parts have no claim of a general Lean formalization.
* [Twelve states](native/TWELVE.md) · [Twelve.obl](native/Twelve.obl) · [receipt](native/Twelve.json) · [export](native/Twelve.cert.lean) and [33 reports](native/Twelve.lean.log) · [bridge](native/TwelveRows.lean) and [9 reports](native/TwelveRows.lean.log) · [script](native/twelve.py) and [log](native/twelve.log). Use `python3 -IB native/twelve.py /path/to/kernel /path/to/obelisk-lang` with the versions above. All 13 judgments and 13 separate negative controls behaved as expected. The same unused-import limitation applies. The bridge checks the table and all active pairs. The count of automorphisms follows by hand from generation, symmetry and the four pattern counts.

## Recurrence and the finest quotient

[Proof and limits](REUSE.md) · [single active use](Reuse.lean) and [10 reports](logs/Reuse.log) · [recurrence](ReturnTest.lean) and [7 reports](logs/ReturnTest.log) · [finest quotient](Core.lean) and [6 reports](logs/Core.log) · [clean replay](logs/reuse.txt) with `python3 -IB verify.py Core ReturnTest`. These proofs use the original `Alike` and [the earlier seed theorem](../bare/SeedClose.lean). The two seed hypotheses are explicit. All tree comparisons are restricted to legal derivations.

## All actors and active pairs

[The exact failure list and the cost of keeping both leaves](REUSE.md#where-can-a-carrying-equation-fail) · [Routes](Routes.lean) and [4 reports](logs/Routes.log) · [Leaves](Leaves.lean) and [3 reports](logs/Leaves.log) · [replay](logs/routes.txt) with `python3 -IB verify.py Routes Leaves`.

[Finite check](native/REUSE.md) · [ReuseRows.lean](native/ReuseRows.lean) · [script](native/reuse.py) and [log with 6 new reports](native/reuse.log). Run `python3 -IB native/reuse.py /path/to/kernel /path/to/obelisk-lang`. It replays Direct.obl and imports the original DirectRows bridge. Of 2,480 right carrying comparisons in the eight readings, 22 fail. Every failure has the predicted actor meaning and order.

## Any finite list of right turns

[Result](REUSE.md#every-finite-sequence-of-right-turns) · [Paths.lean](Paths.lean) and [8 reports](logs/Paths.log) · [build through this increment](logs/paths.txt). To reproduce this transcript in later checkouts, run `python3 -IB verify.py Core Depth Leaves Minimum Paths ReturnTest Reuse Routes SignedMin`. The proof uses the finite tag theorem and induction on lists of arbitrary length.

## Exact depth sets

[Argument](SPECTRUM.md) · [Spectrum.lean](Spectrum.lean) and [6 reports](logs/Spectrum.log) · [isolated build](logs/all.txt) with `python3 -IB verify.py`. The positive extensions and impossibility of depth two concern legal trees in the original syntax. Their implications for arbitrary lasting readings require the two indicated seed hypotheses.

[Spectrum.obl](native/Spectrum.obl) · [receipt](native/Spectrum.json) · [certificate](native/Spectrum.cert.lean) and [38 reports](native/Spectrum.lean.log) · [bridge](native/SpectrumRows.lean) and [3 reports](native/SpectrumRows.lean.log) · [runner](native/spectrum.py) and [log](native/spectrum.log). Run `python3 -IB native/spectrum.py /path/to/kernel /path/to/obelisk-lang` with the same prerequisites and import limitation as above. The 8 judgments and 8 negative controls concern the finite representatives at depths one, three and four. The induction for all depths is in the 4.15.0 proof.

## Complete replay

Use Lean 4.36.0 on PATH and pass the archived [Obelisk executable](../FIRST-SESSION.md#what-was-independently-checked) and Lean 4.15.0 explicitly. The Git object store must include the two pins above and the [dictionary verifier's](../crossed/verify.py) pins `a633699f71fa0ee615bd8b0d62ae6daad56552aa` and `e2caa82851b9fc2144d9d158049e333a03b44015`.

```sh
python3 -IB replay_all.py /path/to/obelisk-lang /path/to/lean-4.15.0/bin/lean
```

The [runner](replay_all.py) compares the [strict source build](logs/all.txt), [enumeration](logs/extrema.txt), fresh dictionary through `Net.lean` and all four native logs with the recorded bytes. [Combined receipt](logs/replay.txt). The 4.15 build checks 28 files with 197 dependency reports, including 80 reports from the ten new modules. The three distinct .obl programs contain 38 judgments. All 38 individual reversed controls fail at their changed index. The reuse experiment replays the first program. Counting each certificate and bridge once gives 145 Lean 4.36 reports.

The original `certify` command exits 2 on all three files because the archived executable's export imports the unavailable `StandardComplexity` module. Only this unused import is removed for the subsequent strict proof builds. The native checks provide finite examples, with the general statements in the separate proofs above. No change to the framework, dictionary, turn, or conditions for firing is assumed.

## Branch receipts

The work stays on `codex/report-parity-20261228-24d3d68`, continuing from `c836b7be28857f7dd40811c676623d33de933da2`. All eight [Claude tips](BRANCHES.tsv) still matched at the final comparison.

| Result | Commit |
|---|---|
| Original depth lists and complete runs | `90098f2385c54e09293201a25ad5fad4630e2446` |
| Minimum of five or six | `8ed4b59a8b49c53a98240c3c361786e44e22cf9d` |
| Signed lower bounds and twelve-state example | `f6bfd6ebf6780f9f748583d42b1a69b2cfe3e971` |
| Recurrence, active use and finest quotient | `2ca4ab59cecfdb8b79ad08cb97d8a2dc98cd3f12` |
| All failures and nine signed readings | `ea74e1600539a8bfdd85f07d50fe9b213d81505a` |
| Arbitrary right-turn sequences | `39e48f9b0e5a2b870defb5d035427141f053026f` |
| Exact depths | `51810781b3db3b02c35768c207ecebec8d2a3418` |
