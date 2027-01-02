# Announced returns · Source and claim ledger

Parent [69543f1](https://github.com/WILLxORxBILLY/obelisk-everything/tree/69543f18b5fd86f7dfe9600a7ef8c2d923a570a9/new/field-acquisition). Historical inputs remain as indexed in [SOURCES](SOURCES.md), [SYNTHESIS-SOURCES](SYNTHESIS-SOURCES.md) and [EXECUTION](EXECUTION.md). In particular the Dec 20–21 exchange, sources/spec/F18/text.md lines 1–6 and 20, the 32-word dictionary and algorithm-20261223/ALGORITHM.md §§1.1–1.8 ground the comparison turn and collision discipline. Full-cube clean reads, the release calendar, arbitrary binary actors, pointwise closure and all injective placements are modeling assumptions. No change to the historical interpreter or its stand-in.

## Dependencies and differences

* Huang, Lewis and Reiner, [Absolute order in general linear groups](https://arxiv.org/abs/1506.03332), Proposition 2.16, is the classical reflection length result. [ORDER §1](ORDER.md) gives the F18 price. [DIMENSION §1](DIMENSION.md) allows arbitrary surplus work to be moved to closure.
* Two flags admitting a common basis is the classical relative position of flags. Greedy interval partitioning and the method of conditional expectations are standard. The [proof](FLAGS.md) constructs the basis directly by intersections and derives the sensor-constrained correction and binary incidence counts. No literature-wide priority claim.
* [PENALTY](PENALTY.md) proves the odd-rank maximum across arbitrary lengths. [TEMPORAL](TEMPORAL.md) gave a linear-length schedule with an earlier sufficient lower bound. Here the menu is unchanged. The new price is exact for the two endpoints, with inequalities at other widths. The broader obstruction in §1 requires its entire return basis at once and a prefix of the specified form.

## Evidence

Use `VISUALS=1 sh reproduce.sh` on the extracted release. Python 3.12.14, Lean 4.36.0, Chromium and Playwright. B points to the archived Rust interpreter built with rustc 1.91.1 and the documented public stand-in. The numerical checks below support stated components. The full theorem is a prose proof.

|Artifact|What was checked|
|---|---|
|[flags.py](flags.py), [temporal.py](temporal.py)|Optimal return, deterministic graph selection, upper policies and adversarial transcript. The exact keyword selects the new bound. Legacy calls keep the earlier challenge and receipts. A sample controller price can exceed the minimax.|
|[check_flags.py](check_flags.py), [results](flags-check.json)|Enumerate all invertible entry frames with prescribed sensor at (k,n)=(1,3),(2,4),(3,4), totaling 24+1344+1344=2712. Independent search enumerates every legal normalized direction and computes ranks by counting literal images. This check relies on the separately proved normalization.|
|Splitting|All 167 nonidentity invertible three-dimensional operators with all seven nonzero sums at l=1. Another 105 instances through l=5 include minimum change rank and operators singular outside the admitted domain.|
|Whole paths|16 large-width paths through t=9. Another 64 runs across every surplus 1 through k for t=2,…,5 compare two upper policies on the same labels using literal basis replay. Challenge respondents include arbitrary expensive moves. No extrapolation from the sample minima.|
|[Native receipts](flags-native/receipts.json), [generator](flags_native.py), [actors](flags.json)|Four words, 256 cases, 272 judgments with stale-label refutations and four rejected flipped controls. Integer checks at boundaries use the old six primes, D≤1,181,895 (21 bits), five multiplications for a fresh fold and a residue test modulo 313 or 8. No partner search. The replay demonstrates the return lemma separately from asymptotic width costs.|
|[Lean](Flags.lean), [axioms](flags-lean.txt)|Eight component lemmas. The legal column lemma needs no axioms. The arithmetic and interval lemmas use subsets of propext, Classical.choice and Quot.sound. No custom axioms or sorry.|
|[Offline lab](flags.html), [plate](flags.svg), [UI checks](flags_ui.py)|Three viewport widths, order edits, width bounds and 2,048 literal replay states. The order tool counts missing columns for a fixed pair of transpositions.|
