# 20 · The rank-two obstruction

**Ground in Obelisk research** · [Reading edition](Notes.pdf) · [PDF generator](print.py) · [Lab](Lab.html) · [Handoff and source decisions](Handoff.md) · [Checkpoint 19](../19/README.md)

**A four-dimensional controller cannot use both triangle addresses to choose which quaternion factor supplies the minus sign.** Its resolved core-by-residual cross table has constant rows or constant columns. All 5,888 rank-two product signatures fail extension, even though each passed the earlier cube test. This is a computer-assisted exclusion for the actual six mounted charts.

The **254 remaining records** are possibilities on the product. The real minimum on the entire system remains four or eight. The eight-index signed construction is still the upper bound. No global four-dimensional controller, authenticated acquisition, quantum speedup or worldwide priority is asserted.

## Proof ledger

| Claim | Sources |
|---|---|
| A · The slide turns the second quaternion into a twisted angle on 453 squares | [Proof](Cylinder.md), [generator](angles.py), [integer elimination](angles.cpp), [plate](Cylinder.svg) |
| B · All 82 symmetry cases fail | [Theorem 20.1](Exclusion.md), [geometry](geometry.py), [Boolean tests](solver.py), [219 subsets](sets.json), [log](solver.log), [projection plate](Projection.svg) |
| Independent negative example | [Candidate](control.py), [local pass and cylinder failure](control.log), [direct check](witness.py), [73 signed rows](relation.json). Each row contains face index within the cylinder, coefficient, four grades, two actors, baseline right side and affine change mask with constant in bit zero. The 20 coordinates are sorted mixed actors. The signed baseline sum is one. |
| C · Exact measurement law under the product promise | [Theorem 20.2](Stripe.md), [254 records](experiment.py), [single erasures and walks](experiment.log), [plate](Stripe.svg) |
| Formal | [Lean source](Cylinder.lean), [generator](formal.py), [393 axiom reports](formal.log). These prove the local Boolean sign formula, branching identity, odd obstruction, 135 column cancellations, signed sum and affine mask XOR, and strict gaps between sorted codes. Python ties the integers to the actual geometry and records. |
| Native | [Program](Stripe.obl), [generator](native.py), [receipt](native.json), [independent evaluator](independent.log), [certificate](Stripe.cert.lean), [170 statements](cert.log) |

**Proof boundaries.** SAT, the C++ row reduction, conversion to Boolean constraints and the written geometric argument are outside Lean. The additional [nine templates](extra.json) give [a separate 228-template run](extended.log) with CaDiCaL checking enabled. This is a second configuration of the same solver. The result does not rest on a numerical angle tolerance. Each dense integer matrix has 124,575 entries or 498,300 bytes at four bytes per entry, plus flags and preprocessing. The full binary search can be exponential. The explicit witness uses only integer arithmetic and no solver. It suffices to reject its own guard.

**Native scope.** The inherited comparison and preparation controls precede the relation and readout tests. Native otherness combines the 73 affine bits at the baseline and twenty independent changes. Removing a constant-one row flips the conclusion, as tested by refutation. The selector computes the first unequal diagonal and verifies which answer to use on all 254 records. These are supplied answer columns. The 131 read declarations, 846 occurrences of `other`, 20 of `change` and 152 of `turn` count the program text, including preparation. They do not count physical acquisitions. The [shared runner](../replay.py) builds the pinned Rust interpreter with the published core stand-in, checks all 14 judgments, inverts each separately and rebuilds 20 Lean imports. It removes one unresolved unused StandardComplexity import from raw generated Lean before checking the remaining certificate.

## Replay

Use the [parent toolchain and Git history](../README.md). From this folder run **bash verify.sh**. Tested with Python 3.12, NumPy 2.3.5, python-sat 1.9.dev28, g++ 14.2, Playwright 1.62 with system Chromium, Rust/Cargo, Lean 4.15 on PATH and LEAN36 set to the absolute executable path for Lean 4.36.0. The python-sat package must provide cadical195. The historical imports need the pinned commits. Run [19's verifier](../19/verify.sh) for the upstream reduction. To repeat the slower variant separately use **EXTRA_CUTS=1 bash check_solver.sh**.

Open Lab.html offline. The [browser generator](viewer.py) combines [markup](studio.html) and [logic](panels.js) with verified data. Select any symmetry case, erase a signed face, vary the 20-bit mask and inspect either measurement round. All panels support CSV and SVG export. The projection view reports candidates examined in the logged order. Its counts are not invariant measures of difficulty.

Regenerate the seven-page reading edition with `python3 -I print.py Notes.pdf` using Inkscape, Pandoc, XeLaTeX, Liberation and DejaVu fonts. Source links in the PDF are pinned to f61f8e0e7.
