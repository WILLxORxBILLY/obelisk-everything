# Reproduction and proof status

[Main result](Report.md) · [Strict exchanges](Braid.md) · [Wiring graph](Graphs.md) · [Explorer](explorer.html) · [Run log](verified.log)

Run `bash verify.sh` here with the existing workspace. The script uses the read-only Lean 4.36 cache, Python, Node and the installed native packages. It performs zero Lake builds. [Prior receipts](audit/replay.log) are replayed before the study. The [canon queries](audit) include PortRecovery, SharedPorts, TwistDefects, WilsonLift, FourStates, InterfaceComposition, SignedWords, fusion, stochastic, crossing and wiring. The replay set targets [the encounter](../encounter-01a2915b/Report.md), [the previous extension](../loops-01a2915b/Report.md) and [the wiring probes](../wiring-01a290db/native). It is not a census of every study on the machine. Earlier [sharp-port](../loops-01a2915b/audit/old/port_loops.py) and [cell holonomy](../loops-01a2915b/audit/old/cell_holonomy.py) constructions use different actions.

## Three layers of checks

* [Lean source](proof/Probe.lean) and [kernel log](proof/log). Socket.actualSquare uses the official square_law on the proposed input leads. Socket.invariant checks conserved fusion and the surface test. Socket.cells, all_live, hidden, collision and linkingProduct derive the live transitions, recovery and the nested sign. Socket.interior and noCommon connect the two chosen rational excitations and the distinct common-direction condition to SharedPorts. Socket.split checks both polarized nested words. Axiom reports use only the permitted dependencies. The larger order and completion theorems are written proofs with finite computational checks.
* [Actual wiring](native/wire.py) solves the square equations by enumerating the internal wires, derives the two generators and enumerates the transformation group. [Comparison](native/derive.py) obtains those transformations before importing the previous study to compare products and signed matrices. The earlier model is used solely as the target of that comparison. [Control](native/classify.py) enumerates strict scalar sign lifts. [All rules](native/allrules.py) uses linearity in the binary table entries and rank, with direct closure spot checks. [Braid](native/braid.py) constructs and enumerates the three-frame action. [Graph](native/graphs.py) computes function ranks for nine graphs. The chosen convention uses permutation products in chronological order.
* [HTML generator](native/render.py), [display tests](test.cjs) and [preview](preview.png). All 1,344 preset, wiring and input combinations and the preset prefixes were exercised. The three plotted dimensions are an orthogonal Walsh projection of a four-dimensional signed basis row, followed by a screen projection. The omitted constant coefficient is shown. No curve, metric or timeline is assumed for the primitive data.

## Native recovery

The [native launcher](native/launch.py) requests a second run with the expected SHA-256. [File pins](expected.sha256) guard the returned receipts as well. Each receipt has a sibling request, first result and checked request. All except the frame test also have local core_compile checks.

| Input | Target | Native minimum |
|---|---|---:|
| [No prior read](native/terminal.receipt.json) | 64 reusable transformations | 6 bits |
| [Unsigned label action](native/unsigned.receipt.json) | 64 reusable transformations | 4 more bits |
| [Action on one active sector](native/oneSector.receipt.json) | 64 reusable transformations | 1 more bit |
| [Live run](native/live.receipt.json) | 8 current states | 3 bits |
| [Current seam known](native/live_seam.receipt.json) | 8 current states | 2 more bits |
| [One selected frame](native/frames.receipt.json) | 128 pure transformations | 1 more frame, either alternative |
| [No prior read, X selector](native/oriented.receipt.json) | 128 reusable transformations | 7 bits |

A frame probe in the finite request returns the translated identity element of one frame. Within either element of a two-element fibre its only uncertainty is the central sign. The row therefore has one bit of conditional cost. The tests for six and seven bits verify particular attaining panels. Information bounds supply necessity over all binary designs, including adaptive ones.

## Boundary of the claims

The [frozen counterexample](/Users/will/Developer/obelisk-v7/OPEN.md#L3939) allows fresh resources on each use. [InterfaceComposition](/Users/will/Developer/obelisk-v7/core/Obelisk/Readings/Dynamics/InterfaceComposition.lean) states a continuation criterion with extra supplied dynamics. Here the admissible test includes a carried binary terminal. Erasing it is falsified by the nested word. The model changes when that terminal is inaccessible. The previous Wilson tests continue to refer to the chosen projection onto E. The strict completion realizes an abstract exchange algebra on larger records, with no requirement of the original visible half-crossing on every frame. This study makes no claim of experimental implementation, physical inevitability or literature priority.

## Strict visible completion

[Strict.md](Strict.md) adds the visible half-crossing contract to the abstract frame calculation. Its [group](native/visible.py) and [two machine constructions](native/compile.py) run in verify.sh. The [auxiliary test](native/auxiliary.receipt.json) is the eighth native request. It requires two additional suffixes with the current seam supplied for the eight-history fibre. The [orbit search](native/fibres.py) finds small seed vectors and is unnecessary for replaying the fixed witnesses. The 1,536 and live-slot lower bounds are written arguments. The exact attaining permutations and every transition are computationally checked. This extension restores the displayed Bq half crossings while retaining the original square response on doubles.
