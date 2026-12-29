# Reversible tests without word closure

**[The local theorem](Boundary.md)** gives an exact answer for the reversible tests of the [previous result](../invariant/Dual.md). It identifies the unique minimum set of required bits and determines which ones have executable words. No assumption that sums of rows are executable is made.

[Lean proof](Boundary.lean) · [Recorded checks](replay.log) · [Investigation log](../LOG.md)

## What if a necessary test is missing?

[Smallest possible extension](Completion.md). The mathematical cost is exactly two additional dimensions per mandatory bit outside the old row span. The minimum number of states and a separate criterion for retaining protection are also exact. [Examples](Completion.py) · [Native test](Stack.obl)

## Replay

Run `sh replay.sh` here with Lean 4.36.0, Python 3.12 and B built as in [the original replay](../REPLAY.md). The native evaluator uses the consolidated stand-in for the unavailable v8 dependency. Every native judgment is reversed and checked individually. The output reports all Lean dependencies. The formal proof covers finite descent and the mandatory bit theorem for arbitrary multiplicative bit families. The synthesis proof uses the [earlier pairing](../invariant/Reciprocal.md) and [word result](../invariant/Half.lean).

The extension theorem has a written proof. Completion.py constructs extensions from the multiplication tables, computes every future row, checks ranks and reachability, and verifies the native input arrays.
