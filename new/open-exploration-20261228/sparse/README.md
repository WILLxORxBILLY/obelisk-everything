# Reversible tests without word closure

**[The local theorem](Boundary.md)** gives an exact answer for the reversible tests of the [previous result](../invariant/Dual.md). It identifies the unique minimum set of required bits and determines which ones have executable words. No assumption that sums of rows are executable is made.

[Lean proof](Boundary.lean) · [Recorded checks](replay.log) · [Investigation log](../LOG.md)

## Which reversible experiment is available?

* [Any reversible command, recording row movement](Units.md). The exact rule uses closure under prepending and one witness per minimal excluded left class. [Lean](Units.lean) · [Native table](Move.obl).
* [Only the displayed answer, with restoration](Observations.md). Exact criteria for globally reversible commands and for adaptive undo on the remaining candidates. The two observables can disagree in either direction.
* [Why counting half the rows fails](Hazards.md). Even an involution moving half the states can become active again.

## What if a necessary test is missing?

[Smallest possible extension](Completion.md). The mathematical cost is exactly two additional dimensions per mandatory bit outside the old row span. The minimum number of states and a separate criterion for retaining protection are also exact. [Examples](Completion.py) · [Native test](Stack.obl)

## Replay

Run `sh replay.sh` here with Lean 4.36.0, Python 3.12 and B built as in [the original replay](../REPLAY.md). The native evaluator uses the consolidated stand-in for the unavailable v8 dependency. Every native judgment is reversed and checked individually. The output reports all Lean dependencies. The formal proof covers finite descent and the mandatory bit theorem for arbitrary multiplicative bit families. The synthesis proof uses the [earlier pairing](../invariant/Reciprocal.md) and [word result](../invariant/Half.lean).

The extension theorem has a written proof. Completion.py constructs extensions from the multiplication tables, computes every future row, checks ranks and reachability, and verifies the native input arrays.

[Verify.py](Verify.py) enumerates the submonoids of the [80 four-dimensional products](../invariant/Motion.py), then a noncommuting family. It identifies equal rows using all actual suffixes before checking the criteria. Counts of indexed quotient tables do not remove all isomorphisms. The test compares minimal clauses for all choices of sound probes and checks the native movement arrays. [Hazards.py](Hazards.py) and [Observations.py](Observations.py) test the counterexamples, including exhaustive restoration decisions for each source in the two reading examples. The reciprocal adjoint argument, extension cost, observation and minimal example proofs are written mathematics.
