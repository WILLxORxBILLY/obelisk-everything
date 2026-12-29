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
