# Internal access evidence

[Overview](README.md) · [Research index](../INDEX.md) · [Previous study](../before/INDEX.md). Same research branch `codex/report-parity-20261228-24d3d68`, starting at `c84066ae63657d065eb833afe9a4362845bf7dec`.

The [eight Claude pins](BRANCHES.tsv) were compared against the previous study. The framework advanced during this work to [Step 120](https://github.com/WILLxORxBILLY/obelisk-everything/blob/2409470bed52f48c9ee40a372717349a76a53938/framework-20261223/checks/TwoIsForced.lean). Its `any_view_made` assumes `GoesWithTurnsMade` and concerns continuation views of made trees with matching meanings and signs. Here we ask about bit assignments on different attained profiles and their evaluation. We do not impose its carrying assumption.

Use [verify.py](verify.py) with Lean 4.36.0 and Python 3.10 or later. Run `python3 -IB verify.py /path/to/lean Symmetry` for the first transcript, or omit the final name to check all local modules. The runner loads original dependencies by Git object, rebuilds in isolation with warnings as errors and compares dependency reports byte for byte. It rejects placeholders or custom axioms in new modules.

* [What a pair fixes](SYMMETRY.md) · [Lean](Symmetry.lean) · [13 reports](logs/Symmetry.log) · [first replay](logs/first.txt). Imports [the earlier orbit](../before/Orbit.lean) and [linear criteria](../before/Envelope.lean).
* [Attainable questions](ACTORS.md) · [finite checks](actors.py) · [output](logs/actors.txt). Run `python3 -IB actors.py | diff -u logs/actors.txt -`. The general bounds are hand proofs.

## Native replay

[Inside.obl](native/Inside.obl) · [proof bridge](native/InsideRows.lean) · [19 judgments and 19 reversal controls](native/inside.log) · [details](native/README.md) · [pinned dictionary replay](logs/native.txt). Run `python3 -IB native_replay.py /path/to/obelisk-lang` with Lean 4.36.0 on PATH and the [archived stand-in build](../FIRST-SESSION.md). The original Rust `run` passes. Raw `certify` exits 2 on an unused `StandardComplexity` import. The shared runner verifies that precisely this import was removed, then checks the generated proofs and the separate bridge. No compiler correctness claim.

[One-target interpolation](TURN.md) · [Words.lean](Words.lean) · [Interpolate.lean](Interpolate.lean) · [isolated replay](logs/words.txt). Use the runner with `Interpolate`. The two files contribute 13 dependency reports. The general theorem concerns total F18 turn words. The three-point lower bound is a paper proof.

[Word.obl](native/Word.obl) · [six fixed words](native/WORD.md) · [Lean bridge](native/WordRows.lean) · [replay](native/word.log). Twelve judgments and twelve reversal controls. The generated proof and bridge add 27 dependency reports. The same [rebuild](native_replay.py) checks both programs. The minima are breadth-first search results in the two stated classes. See [word.py](native/word.py).

[Stabilizers of a witness](WITNESS.md) · [script](witness.py) · [results](logs/witness.txt). The general classification is by hand. Use `python3 -IB witness.py | diff -u logs/witness.txt -`.

[Port counterexample](PORT.md) · [proof](Port.lean) · [18 reports](logs/Port.log) · [original 224 reports](logs/Obl.log) · [replay](logs/port.txt). Use the runner with `Port`. Imports [Obl.lean](../../../obl-20261223/checks/Obl.lean#L344-L404) unchanged. One receiver uses the specified seven-contact interface. Its state is a controller, and only the sender is required to implement the F18 profile turn.

[Complete information in a closed list](LOCAL.md) · [Collision.lean](Collision.lean) · [Local.lean](Local.lean) · [isolated replay with `Local`](logs/local.txt) · [3](logs/Collision.log) and [6](logs/Local.log) reports. The decision-tree statement is formal for finite comparison trees. The reference counts use the earlier hand proofs.

[The seven-name relation example](native/RELATION.md) · [Relation.obl](native/Relation.obl) · [RelationRows.lean](native/RelationRows.lean) · [16 judgments, 16 reversal controls, 31 reports](native/relation.log). The same [fresh dictionary replay](logs/native.txt) now checks all three programs. In this table the only radical masks are zero and all ones. Every extra label must take one on the all-ones mask. Singletons and pairs are exactly the reached masks by the edge calculation in [the previous study](../before/GEOMETRY.md), so the C coefficient indeed defines such a label.

[Intrinsic value on relations](RELATIONS.md) · [Relations.lean](Relations.lean) · [13 reports](logs/Relations.log) · [isolated replay](logs/relations.txt). The equivalence, kernel, charge formula and tests are checked with explicit `Covers`. The finite index bound, exceptional family and graph arguments are paper proofs.

[Compiling internal tables into one final comparison](COMPILE.md) · [Block.lean](Block.lean) · [Detect.lean](Detect.lean) · [Compile.lean](Compile.lean) · [isolated replay](logs/compile.txt) · [8](logs/Block.log), [5](logs/Detect.log) and [3](logs/Compile.log) reports. The formal theorem uses lists of realizations satisfying its stated separation and size conditions.

[Five-role example](native/FIVE.md) · [FiveTables.lean](FiveTables.lean) · [3 reports](logs/FiveTables.log) · [replay](logs/fiveTables.txt) · [Five.obl](native/Five.obl) · [bridge](native/FiveRows.lean) · [2 judgments and reversals, 17 reports](native/five.log). The same native runner now checks all four programs.

[Which final products can actually be made](FIRING.md) · [upstream port](OnlyThoseTwo.lean) · [Realize.lean](Realize.lean) · [8](logs/OnlyThoseTwo.log) and [5](logs/Realize.log) reports · [isolated replay](logs/realize.txt). See also the new Claude branch comparison there.

[Pure positive certificates](POSITIVE.md) · [Positive.lean](Positive.lean) · [Record.lean](Record.lean) · [9](logs/Positive.log) and [5](logs/Record.log) reports · [replay](logs/record.txt). The tree and its exact `Makeable` equivalence are formal. The application to finite families uses enumeration by hand.

[Positive certificates on five roles](native/FIRE.md) · [Fire.obl](native/Fire.obl) · [FireRows.lean](native/FireRows.lean) · [replay](native/fire.log). Four judgments, four reversals, 19 reports. The coverage of all 120 permutations per table was checked by [Python](native/fire.py).

## Combined replay and receipts

[Isolated build](logs/all.txt) · [fresh native rebuild](logs/native.txt). Lean 4.36.0 checked 18 modules and 375 dependency reports, with 104 reports for new declarations and 271 for the imported or ported modules. The five original-language runs passed 53 judgments and rejected all 53 individual reversals. Their generated proofs and finite bridges add 131 reports. Reports count checked declarations. The native build has the stand-in and unused-import limitations above. [OnlyThoseTwo](FIRING.md) was ported mechanically. The other branches were inspected selectively for overlap. This is a replay of this study and its named dependencies.

```sh
# From this directory in a clone containing the starting commit.
# Lean 4.36.0 is on PATH. Use the executable described in FIRST-SESSION.md.
python3 -IB verify.py "$(command -v lean)" | diff -u logs/all.txt -
python3 -IB actors.py | diff -u logs/actors.txt -
python3 -IB witness.py | diff -u logs/witness.txt -
python3 -IB native_replay.py /path/to/obelisk-lang | diff -u logs/native.txt -
```

Research increments pushed individually on `codex/report-parity-20261228-24d3d68` from `c84066ae63657d065eb833afe9a4362845bf7dec`. The final index commit includes the combined transcript.

| Commit | Scope |
|---|---|
| [a792b4c155a5bdd00fa440fdc829612737c19ae1](https://github.com/WILLxORxBILLY/obelisk-everything/commit/a792b4c155a5bdd00fa440fdc829612737c19ae1) | Distinguish identifying an extra marking from reading it with attainable actors |
| [fcf3bfc84fde4e280347c2b2e30ed1cb56e59388](https://github.com/WILLxORxBILLY/obelisk-everything/commit/fcf3bfc84fde4e280347c2b2e30ed1cb56e59388) | Read the five-name extra markings by old turns on one changing target |
| [f19d0a4c8b6fb9d5925b4ec7267fc0b819f67f4b](https://github.com/WILLxORxBILLY/obelisk-everything/commit/f19d0a4c8b6fb9d5925b4ec7267fc0b819f67f4b) | Prove arbitrary finite interpolation by fixed turn words with one moving target |
| [d5680f73ed31900b2607a0692e7de2a4de41d353](https://github.com/WILLxORxBILLY/obelisk-everything/commit/d5680f73ed31900b2607a0692e7de2a4de41d353) | Exhibit turn-only access in .obl with six words and shortest length checks |
| [e47ca4646f9bf6a8bd90a4cf8c014cb293dafe9b](https://github.com/WILLxORxBILLY/obelisk-everything/commit/e47ca4646f9bf6a8bd90a4cf8c014cb293dafe9b) | Classify witness stabilizers and exhibit perpetual hidden information in the original meeting interface |
| [97f1f280bd10aff4b686bfc5faf5c76737f2d5a3](https://github.com/WILLxORxBILLY/obelisk-everything/commit/97f1f280bd10aff4b686bfc5faf5c76737f2d5a3) | Prove complete internal comparison criterion and universal positive triangle obstruction |
| [cd7695472c1cdf3142a91f997a83d689d71adf0e](https://github.com/WILLxORxBILLY/obelisk-everything/commit/cd7695472c1cdf3142a91f997a83d689d71adf0e) | Verify two indistinguishable lists with opposite intrinsic relation bits in the original dictionary |
| [29b914c0536fb7ddcfd6f7ec973427844ced8315](https://github.com/WILLxORxBILLY/obelisk-everything/commit/29b914c0536fb7ddcfd6f7ec973427844ced8315) | Locate the intrinsic bit on silent sums and classify the internal tables that conceal it |
| [1588fe85286dd621f373e18440177d7753ce259e](https://github.com/WILLxORxBILLY/obelisk-everything/commit/1588fe85286dd621f373e18440177d7753ce259e) | Compile arbitrary connected table predicates into position turns with no fixed actor values |
| [d1782f1799aee3775ec152ca5b313f301948b4e1](https://github.com/WILLxORxBILLY/obelisk-everything/commit/d1782f1799aee3775ec152ca5b313f301948b4e1) | Check fixed five-role words on all connected even tables and native representatives |
| [b5e6b5c7a414b68d5d7280a9ae8789ae18742849](https://github.com/WILLxORxBILLY/obelisk-everything/commit/b5e6b5c7a414b68d5d7280a9ae8789ae18742849) | Connect every turn word to makeability after arbitrary finite continuations under the Dec 29 law theorem |
| [b935172915dafafb57240c8eee906573be58100b](https://github.com/WILLxORxBILLY/obelisk-everything/commit/b935172915dafafb57240c8eee906573be58100b) | Prove exact connected table recognition by fixed positive products under the original makeability predicate |
| [d680701357785c1e58d09c4d6e28a4a9d9aa1198](https://github.com/WILLxORxBILLY/obelisk-everything/commit/d680701357785c1e58d09c4d6e28a4a9d9aa1198) | Verify positive witnesses for both answers on every five-role connected relation in the original dictionary |
