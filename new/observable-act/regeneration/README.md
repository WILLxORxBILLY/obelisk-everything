# Regeneration · What can force an answer to return?

[Interactive laboratory](Lab.html) · [Single-seed result](SEED.md) · [Clockless acquisition](CLOCK.md) · [STEP](cad/Window.step) · [Rebuild transcript](replay.log) · [Complete distribution](../README.md)

**One marked cell among otherwise identical blanks is sufficient to organize unbounded revisits, conditional on continued productive activity.** Each site uses only two ports, a two-hop local view and one eight-coordinate grade. First visits establish direction. A cell can repair a flipped coordinate in the same turn that advances its phase. Every infinite legal order returns. Even one unbounded stream of productive moves elsewhere would have to bring the root back.

**What can be observed is stronger than a parity count.** An observer of one frozen state can learn the absolute number k of root updates. On the fully linked line the exact optimal worst case is k+3 decoded phase probes. On a ray with optional inward comparisons, the condition for finite decoding on every snapshot is identical to the condition for inevitable return on every infinite productive sequence. Both hold exactly when the installed comparisons occur infinitely often, even at density zero.

![Replay of the exact event window for the ninth visit, the snapshot decoder and the disturbance threshold](Plate.png)

## Read the results by question

| Question | Result and evidence | Checkpoint |
|---|---|---|
| Can a resident write and correct an error together? | [Exact comparison criterion](CELL.md), sharp t+2 representative bound with productive refresh | [4e5bbe7](https://github.com/WILLxORxBILLY/obelisk-everything/commit/4e5bbe7645900ded9794c175e89b12184e02f069) |
| Can activity escape indefinitely? | [Sparse inward contacts](WAVE.md), exact worst work and two representatives per opposite-phase target | [3194a96](https://github.com/WILLxORxBILLY/obelisk-everything/commit/3194a96346bea8210103c981966f739c31f68c9f) |
| What will the tape compute, and what record is lost? | [Exact event order](TAPE.md), sharp return window, leading 4k² log₂ k bits of missing order at the latest cut | [9a1be68](https://github.com/WILLxORxBILLY/obelisk-everything/commit/9a1be68e70f46cfb0be2dc750185e19f92783bd0) |
| Can one snapshot recover the amount of work? | [Observer theorem](CLOCK.md), optimal number and reach of phase queries | [177e96d](https://github.com/WILLxORxBILLY/obelisk-everything/commit/177e96dda9cc345d2252dec047446475bf3aa262) |
| When can a remaining uncertainty be certified? | [Sharp digit threshold and settlement](LIMIT.md), computable total charge coexisting with an uncomputable success probability | [0b228ae](https://github.com/WILLxORxBILLY/obelisk-everything/commit/0b228ae2721cc9c771bff259af5e051f742581f8) |
| Can the initial phase ramp and inward connections be removed? | [One seed](SEED.md), 13 clean grades and uniform control on a line | [331a841](https://github.com/WILLxORxBILLY/obelisk-everything/commit/331a841c84813b53e25b9ee2fc9ac51c4eed6f86) |

The **one-seed line** implements the control process. The **computing tape** in the 3D view is a distinct two-sublattice design with one payload bit per site and extra connections. Its ninth visit can occur from act 145 to 257. Computation with a larger alphabet is a mathematical construction. The native tests exercise the stated finite components. There is no claim of a fabricated computer or an independent proof of the external gravitational results. No claim of historical priority is made.

## Interpretation and remaining physical question

The [original algorithm](https://github.com/WILLxORxBILLY/obelisk-everything/blob/5916a44cee81ec9ebc35de7abfbc3126b5c01e90/algorithm-20261223/ALGORITHM.md#L1283-L1329) is used constructively. Start with allowable changes to one grade, enumerate conflicting cases, search the actual comparison form for compatible writes, ask the original finite engine which observations distinguish them, then retain only information needed by the next act. Local rules, geometry and initial conditions are choices introduced here. Native Obelisk does not supply the scheduler or a physical clock.

Even the unique enabled first site admits the original [stopped continuation](../primitive/BARE.md) if no invocation occurs. Reliable sampling, local commitment, bounded storage faults and an unbounded sequence of effective acts are explicit premises of the liveness result. No shared multi-resident write, dissipation law, fair scheduling, global clock or positive lower bound on elapsed time is used. An experimental device would need an independent demonstration that a continuously enabled local change actually occurs.

## Reproduction

From the extracted observable-act directory, with the tools listed in [the previous replay guide](../primitive/README.md) and a writable TMPDIR, run

~~~sh
sha256sum --quiet -c CONTENTS.sha256
bash regeneration/replay.sh
~~~

Set MATH to the absolute path of an openai/math Git checkout containing a2bbc6fd79ca59f967fa6599169d1e688ca75185 to repeat the two external blob checks. The stored [transcript](replay.log) used that option and omits the temporary staging path. Without MATH, the independent arithmetic still runs from the stated formulas. The Rust interpreter uses the [documented archived dependency](../Atlas/REPLAY.md).

* The clean replay compared all 84 generated files. Sixteen native programs contain 107 judgments, with 107 reversed controls and 12 separate Swift Core requests. Reversed programs deliberately exit 2. Every native program runs twice per polarity.
* Lean 4.15 with Std checks [the finite restoration code](Cell.lean), [the cap arithmetic](Wave.lean) and [the local snapshot inference and budget](Clock.lean). The general event, observability, asymptotic and computability proofs are written arguments. The runtime search and simulation are Python.
* For graphics use CadQuery 2.7.0, Playwright and Chromium in a working copy. Run the commands below from regeneration. The test exports the plate and checks 626 frozen snapshots across three schedules, four disturbance choices and a narrow viewport. STEP export metadata and image rasterization can vary. The [validation report](cad/validation.json) specifies each event and the reimported dimensions and volume. The base and 257 event posts have 33,153 disjoint bounding-box interiors in pairwise checks. The model illustrates the event order, with post height also encoding output. The interactive view projects those same geometric coordinates and lowers unexecuted posts.

~~~sh
python3 plate.py
python3 lab.py
python3 test_lab.py
~~~
