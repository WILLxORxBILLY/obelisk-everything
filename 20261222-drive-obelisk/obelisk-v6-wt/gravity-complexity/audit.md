# Evidence and replay

This standalone study uses the earlier Obelisk cell implementation. The [reader](Inevitable.html) and the [twelve-counter experiment](experiment.html) work offline. The evidence is mathematical and computational. It includes no physical measurements.

## What was proved

The [first replay](verified.log) covers the 11 files through Bridge. The six phase files were checked individually. A redundant joint replay was stopped during Walk to reduce memory pressure. The individual logs below contain 145 Lean axiom reports across 17 files, including 23 from the earlier port calculation and 10 from the neighboring phase study. Every report uses only standard axioms. No theorem assumes $P=NP$ in Lean.

| Source | Scope |
|---|---|
| [Port](Port.lean) · [23](port.log) | Actual Obelisk boundary and modular generator, rational Hermitian algebra, determinant and positivity |
| [Ambiguity](Ambiguity.lean) · [12](ambiguity.log) | Two determinant prescriptions and the limit of shared oracle answers |
| [Walk](Walk.lean) · [10](walk.log) | Exact moments of the fair walk and expected squared loss |
| [Radius](Radius.lean) · [8](radius.log) | Worst-case squared error across hidden locations |
| [Projection](Projection.lean) · [6](projection.log) | Unique optimal simultaneous operator predictions and error penalty |
| [Allocation](Allocation.lean) · [9](allocation.log) | Arbitrary allocations and the extremal role of concentration |
| [Cover](Cover.lean) · [13](cover.log) | Classification of every compatible history in the cyclic construction |
| [ThreePorts](ThreePorts.lean) · [7](threeports.log) | Three hits per packet, added register colors, fixed total and signed spectrum |
| [Early](Early.lean) · [8](early.log) | Timing alternatives, exact early count from one extra bit, outgoing speeds |
| [Consistency](Consistency.lean) · [8](consistency.log) | Exact excess from separate maxima for two intervals and arbitrary partitions |
| [Bridge](Bridge.lean) · [5](bridge.log) | Optimal varying coefficients, advanced characteristic, normalized curvature spectrum and positivity iff no cover |
| [Phase](Phase.lean) · [2](phase.log) | Common cube and equivalence of connected phase equations with three colors |
| [Inevitable](Inevitable.lean) · [8](inevitable.log) | Palette semantics and switch satisfiability for a list of clauses |
| [PhaseGain](PhaseGain.lean) · [4](phasegain.log) | Squared chord dichotomy and the six-site normalization |
| [Dark](Dark.lean) · [7](dark.log) | Unique two-path comparison under the stated calibration |
| [ComplexPort](ComplexPort.lean) · [10](complexport.log) | Complex glides, phase invariance and the averaged determinant |
| [TwoInputs](TwoInputs.lean) · [5](twoinputs.log) | Exact intensity on two preparations and the normalized switch equivalence |

Read `GravityBridge.unavoidable` for the final finite statement. It quantifies over predictions optimal for each history's actual count. The separate single estimate optimized over the partial record uses the maximum count. These agree on the whole feasible set precisely when the count is determined.

The real coefficient model encodes the glide action in coordinates. The rational port proof and the identification of those coordinates are separate. The interpretation as a common kinetic term, angular and energy calibration, stationary curvature identity and the complexity reductions are outside the Lean theorem. The source NP-completeness results are three-dimensional matching and 3-SAT. The proof in this study constructs and analyzes the reduction to the stated observations.

## What was computed

[Inputs and limits](contract.json) · [Checks](checks.py) · [Results](evidence/stdout.txt) · [Run manifest](evidence/manifest.json)

* On the eight-candidate example, all 256 subsets were tried. Two produce the twelve unit readings. One auxiliary example requires two packet measurements.
* On three groups of two elements, there are eight possible triples and 256 possible families. Independent enumeration of subsets of original triples agreed with a solver branching on counter incidences. Across the 256 three-register records there were 512 compatible histories. The early prediction was forced for 81 records and ambiguous for 175. As a counting control, the eight triples form four complementary pairs. A family lacks a matching exactly when each pair contributes at most one member, giving $3^4=81$.
* The suite compares neutral predictions with the earlier ordered-table simulator [emit.py](emit.py) and its [backend](backend.py), copied unchanged. The optional signed test averages actual port images. The backend's unrelated catalog commands require external data.
* The raw prediction check composes 127 sign words of lengths zero through six on four basis matrices. It scores 1,680 allocations over the specified ranges of $n$ and $K$, plus 28 asymmetric controls. These are finite cross-checks of known formulas. No performance inference is drawn from these sizes.

**Separate phase test.** The files [Phase.lean](Phase.lean), [Inevitable.lean](Inevitable.lean) and [switch.py](switch.py) are snapshots of the neighboring study in the `inevitability` folder. This copy of the phase equations predates the separate Boolean pairing extension. They supply the constraints and graph construction. The two-input comparison and port analysis here extend those results. [compare.py](compare.py) tests 4,161 clause lists using 8,322 graph searches. [Exact log](compare.log). A solution from each feasible switch position suffices to test the predicted values because the palette fixes the two named colors for that switch. This is a supplementary calculation outside the first run manifest.

## Replay

From this directory, using Python 3.9 or later with the standard library, run

~~~sh
python3 -B -W error checks.py
python3 -B -W error compare.py
python3 -B records.py example.json --mode early --n 6
python3 -B records.py example.json --mode signed --n 12
~~~

[records.py](records.py) accepts explicit named unit counters, packet incidence lists, public early flags, signs and one valid baseline. For the reduction the three registers are recoverable by the color rule. The solver also accepts general uncolored unit counters. It exhaustively lists compatible histories and minimizes a fixed inspection set by subset search. Both can take exponential time. The assignment of `b0` in the example as a minimum inspection is a tie choice. The interactive reader uses `c0`, which is equally sufficient.

For a complete replay, [check.sh](check.sh) uses a built Obelisk v6 checkout and its mathlib environment. Verification used Lean 4.36.0 and checkout `bcc0082ba77e69a513a7da940a16c0c6ee299566`. The script compiles into temporary storage, compares every axiom report, and compares the exact Python output with the saved logs.

~~~sh
./check.sh ../chatgpt-intake
~~~

The checkout is external to this package. To regenerate the reader, run `python3 build.py` with Markdown 3.9 and latex2mathml 3.78.1. The interactive experiment embeds its own exact small search.
