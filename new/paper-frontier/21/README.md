# 21 · One column, many cuts

[16-page report](Notes.pdf) · [Offline 3D atlas](atlas.html) · [Nine-wire CAD](Carrier.step) · [Previous checkpoint](../20/README.md) · [Branch pins](upstream.txt) · [Full replay](verify.sh)

**The error is smaller than every fixed superlinear power.** For even dimension in the independent normalized total-call model,
$$
 2d^2-d\exp(O(\sqrt{\log d\,\log\log d}))\le B(d)\le 2d^2+O(d).
$$
**$B(12)\ge145$**, up from 75. The Sparse A roster and the maximum in the previously certified sparse eleven-actor stratum both lie in $[145,169]$. The upper endpoint is a witness on this roster and a bound on that stratum. The unrestricted dimension-twelve maximum remains open.

![Two cuts in the lifted path at dimension sixteen](braid.png)

## Claim and evidence index

| Result | Argument | Artifacts |
|---|---|---|
| One moving column | [Flag proof](Deficit.md#one-column-replaces-all-batches) | [Ledger](flux.py) · [291 adversarial schedules](attack.txt) · [Generator](attack.py) |
| Every nearby cut constrains short departures | [Feedback proof](Deficit.md#a-short-departure-forces-traffic-at-every-nearby-cut) | [Strip](strip.svg) · [History](history.svg) · [Lifetime](life.svg) · [Integer solver](scale.py) · [Values](scale.json) · [Scale](graph.svg) |
| Four-column price 126 | [Distance proof](Fork.md#a-four-column-distance) | [Full keys](four.cpp) · [Search](gate.txt) · [Alternate fourth column](four.txt) · [Three columns](cube.cpp) · [Parity data](cube1024.txt) |
| At least sixteen inactive calls | [Cyclic normalization](Fork.md#the-silent-interval-theorem) | [Constructive algorithm](gather.py) · [19-call factor](gather.json) · [Nested diagram](nest.svg) |
| Price 143 impossible | [Alternation proof](Fork.md#rigidity-at-143) | [Five-column schedule DP](sweep.cpp) · [All frontiers](sweep.txt) · [Positive target](positive.txt) · [Plate](sweeps.svg) |
| No gain from brute width through radius 55 | [Limitations](Fork.md#cross-checks-and-limits) | [Folded table](packed.cpp) · [Truncated run](five.txt) · [Raw-state checks](audit21.py) · [Results](evidence.txt) |
| All 55 live coefficients by rotations | [Witness](Fork.md#what-the-witness-actually-buys) | [Search](rotate.py) · [Data](rotations.json) · [Code plate](codes.svg) · [Residual](matrix.svg) |

These are new derivations relative to this branch. The trace reduction, witness, previous sparse census and upper theorem are inherited. No literature-priority assertion is made. The comparison graph prices words in a specified algebraic experiment. A projected input used in a proof need not be an available physical guard.

## Formal and executable boundary

[Carrier.lean](Carrier.lean) proves the replacement involution, columns, triangular shear and masked inversion bound assuming agreement at all unchanged thresholds. [Feedback.lean](Feedback.lean) checks window summation, strip arithmetic and the induction comparison. [Projection.lean](Projection.lean) checks mask addition, radical translation and quotient updates. [Fork.lean](Fork.lean) checks triangle replacements and integer alternatives. [Law.lean](Law.lean) checks the witness columns, the finite omitted-leaf invariant and the eleven-panel decoder. [Carrier axioms](carrier.log) · [Feedback](feedback.log) · [Projection](projection.log) · [Fork](fork.log) · [Witness](law.log).

Residence geometry, finite-dimensional elimination, analytic estimates, normal form, interval gathering, breadth-first searches and dynamic programming include written or computational steps outside Lean. No claim of an end-to-end formal proof.

[Native source](Spin.obl) · [Emitter](emit.py) · [Verdicts](native.json) · [Restricted certificate](Spin.cert.lean) · [Axioms](cert.log). The host finds offsets and specializes hit paths. Native OBL runs 44 products, checks force and derives the singleton classifiers. All 19 judgments were inverted separately. The pinned [replay](../replay.py) uses the inherited comparison stand-in and removes the unavailable unused StandardComplexity import. The physical availability of the readings, common reference and enactment are separate questions.

## Explore

Choose the inner cut by instance and move the cyan outer cut by offset. The amber vertical marker follows the call slider. The half-integer is the moving test. The first view and [CAD](cad.py) use the same nine path-slot trajectories at dimension 16, start 31. Coordinates and overpasses are drawing conventions. The CAD file reopened as nine valid solids. Export CSV or a render. Inspect individual internal residents and move between cuts. The dimension-twelve section compares projections, exposes each level of a real gathered factor, shows the five-column elimination frontiers and replays the full mask matrix. Removing a reading displays the resulting collisions.

[Scene](scene.js) · [Template](index.in) · [Bundle](bundle.py) · [Browser checks](browser.py) · [Vector plates](plates.py) · [Map](map.svg). WebGL is optional for the data views.

## Replay

Use a full checkout including the pinned history, [native build prerequisites](../README.md#reproduction-and-proof-scope), Lean 4.36.0, g++ with C++17, Python, CadQuery 2.7, Node, Playwright and Chromium. The large searches run serially and need a 64-bit host with about 12 GiB free. Run here with the exact Lean executable given by LEAN36.

~~~bash
npm ci
export NODE_PATH="$PWD/node_modules"
./verify.sh
~~~

LARGE=0 skips the large enumerations. The full script regenerates all layer logs. The five-column stress test is explicitly capped at depth 55. The fold search reached 561,612,521 states and was stopped after that recorded layer. The exact four-column searches and the constrained five-column proof terminate exhaustively. The [print script](print.py) uses Inkscape, Pandoc, XeLaTeX, Liberation and DejaVu fonts.

## Open problems in order

1. Determine whether 145 through 167 are attainable on Sparse A. Above 143 the silent interval proof allows defects in the alternating schedule. A solver restricted to perfect rounds cannot exclude those words.
2. Determine the unrestricted maximum across all dimension-twelve rosters, including denser graphs and other actor counts.
3. Decide if the path deficit is linear. The strip comparison gives a subpower multiplier. Its asymptotic size has no matching lower bound.
