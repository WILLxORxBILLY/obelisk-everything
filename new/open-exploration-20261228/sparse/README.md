# Reversible tests without word closure

**[The local theorem](Boundary.md)** gives an exact answer for the reversible tests of the [previous result](../invariant/Dual.md). It identifies the unique minimum set of required bits and determines which ones have executable words. No assumption that sums of rows are executable is made.

[Lean proof](Boundary.lean) · [Recorded checks](replay.log) · [Investigation log](../LOG.md)

## Replay

Run `sh replay.sh` here using Lean 4.36.0. The output reports all Lean dependencies. The formal proof covers finite descent and the mandatory bit theorem for arbitrary multiplicative bit families. The synthesis proof uses the [earlier pairing](../invariant/Reciprocal.md) and [word result](../invariant/Half.lean).
