# Evidence and reproduction

This standalone research package leaves the main Obelisk repository and the earlier gravity study unchanged. The [reader](Cells.html) and [interactive test](experiment.html) work offline. Links to neighboring studies and the source checkout require the original workspace.

## What was checked

| File | Scope |
|---|---|
| [Incidence.lean](Incidence.lean) · [17 reports](incidence.log) | Actual setpoints, reversal, lateral membership and counts |
| [Port.lean](Port.lean) · [23 reports](port.log) | Existing boundary element and modular generator, Gaussian rational congruence, cone, sign average and determinant |
| [Selection.lean](Selection.lean) · [6 reports](selection.log) | Classification of nonzero positive square-zero linear responses in a real Lorentz cone |
| [Attenuation.lean](Attenuation.lean) · [12 reports](attenuation.log) | Order embeddings, finite full-square mean, vanishing limit and diagonal selection |
| [Consensus.lean](Consensus.lean) · [11 reports](consensus.log) | Exact pointwise update from a common start, sum conservation, equality and a control without sharing |
| [Join.lean](Join.lean) · [5 reports](join.log) | Combines the previous three abstract results through the quadratic response in an aligned frame |
| [Moments.lean](Moments.lean) · [8 reports](moments.log) | Separate signed-slot experiment, determinant, variance and occupancy domain |

The 82 Lean declarations report only standard axioms. The combined theorem uses real inner-product spaces. The rational Obelisk realization and the finite setpoint count are checked separately. The spherical construction, communication-time limit and field interpretation are mathematical arguments outside that combined theorem.

**Finite reconstruction.** The [protocol](protocol.md) and its [digest](protocol.sha256) precede the simulation. They specify the design and thresholds, with the classical answer known. The archived [backend](backend.py) is a local copy of `axiom-backend/backend.py`, SHA-256 `91404490040ea5501bcf00bd61a27e1ecdccc0568c66bd623214d9ed1c1c1810`. Only the table solver and flag action are needed. Its unrelated catalog commands use data outside this package.

[emit.py](emit.py) validates the tables, builds the signed operations, applies both congruences, counts the classes of entries in each actual row and batches equal contributions. Its test driver chooses sizes and pulse counts. The update receives no radial field function. It stores [four basis images per layer](readings.json). [score.py](score.py) imports no update code. It polarizes each determinant, inverts the resulting quadratic form and builds the full static curvature stencil at the equator. The [binary implementation](wires.py) and the [continuum](continuum.py) and [dimension](dimensions.py) checks are supplementary. [Output](evidence/stdout.txt) · [Run manifest](evidence/manifest.json) · [Contract](contract.json).

**Exploratory checks.** The [signed extension](charge.py) separately checks 246 histories through six slots and verifies Maxwell equations, total stress conservation and the negative-density control. [Signed output](charge.log). It was added after the neutral protocol. No packet energies, empirical gravitational observations or particle data were fitted.

## Replay

From this directory use Python 3.9.6 with SymPy 1.14.0 or compatible versions. The first command regenerates all neutral outputs in memory and requires byte-identical saved frames before scoring.

~~~sh
python3 -B -W error replay.py
python3 -B -W error charge.py
~~~

For the full replay, use a built checkout of Obelisk v6. The check here used `bcc0082ba77e69a513a7da940a16c0c6ee299566` in the sibling `chatgpt-intake` with Lean 4.36.0. [check.sh](check.sh) compiles the seven files with warnings as errors into a temporary directory, compares the axiom reports, repeats the calculations and compares the logs. The checkout and pinned mathlib are external requirements.

~~~sh
./check.sh ../chatgpt-intake
~~~

Use `python3 build.py` with Markdown 3.9 and latex2mathml 3.78.1 to rebuild the reader. The interactive file embeds the exact finite results and distinguishes saved speed samples from the displayed formula at other counts.

