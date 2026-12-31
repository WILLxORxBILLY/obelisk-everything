# Blueprint 10 · Proof guide

[Tree proof](Tree.lean) · [Tree axioms](Tree.axioms.txt) · [Affine solver proof](Affine.lean) · [Solver axioms](Affine.axioms.txt)

Lean 4.36.0, with only `Init`. Run in this directory.

```sh
log=$(mktemp)
for file in Tree Affine; do
  lean -DwarningAsError=true "$file.lean" > "$log" && diff -u "$file.axioms.txt" "$log" || exit 1
done
```

There are 63 public theorem checks for trees and 29 for the affine solver. Dependencies are confined to `propext` and `Quot.sound`. The concrete arithmetic is checked by kernel reduction. The bounded-map proof comes from Reports 07 and 09. The hit-pivot and bit-list lemmas are carried over from Report 09.

## Anonymous shape and joint minimum

* `Shape.to_from` and `Shape.from_to` prove both inverses of the Catalan rank for every ordered binary shape. A node has a block for each left subtree size in increasing order. Euclidean quotient and remainder recover the left and right ordinals. The shape label determines length by `read_tag` and `tag_read`. Empty load has label zero. The 6,918 positive labels fit in 13 bits, with labels 4 and 3 distinguishing the two three-leaf shapes.
* `Chunk.split_join` and `Chunk.join_split` restore both operand values and the parent in the two directions. The split reads the cut from the decoded shape and starts the right chunk at the endpoint of the left one. The initial field can also be the singleton type for spelling-only values. Empty loads are outside these operations.
* `Count.minimum` proves an exact capacity equivalence for **any** table giving the size of the separate spelling or pointed-spelling population at each length. The formal population uses one ordinal for each spelling at that length, crossed with every ordered shape. It includes one shape for each zero-length load. A dense index has two inverses, and the lower bound against arbitrary codes follows by finite pigeonhole. The sparse 69-bit native layout needs no conversion to that dense order.
* `Count.unpointed10`, `pointed10`, `final_layer` and `sharp` calculate both populations and the exact fixed bit minima. The spelling counts here are defined by the rank-dependent inside and outside recurrence from Report 09. Its geometric justification and the correspondence to all possible nonempty guarded spellings are mathematical inputs to this part. The pointed count uses 63 starts and 32 live choices per step. The chart lemmas check that 32-way bijection.

## The payload and executable boundary

`Geometry.pair` is the six-bit alternating form with adjacent paired coordinates. `has_pivot` checks the first nonzero coefficient and `hits_again` proves that a hit keeps the next comparison active. At each step `Chart.actor_digit` and `Chart.digit_actor` prove both directions of the five-bit digit. `Run.packed` and `Run.restored` iterate this operation in little-endian order with the changing chart. `Geometry.legal_iff` identifies the chart guard with the literal paired comparison on each live state. `Geometry.exact_payload` checks the 69-bit bound and decoding of the actor list, tree and chosen starting coordinate **from the packet alone**.

`Port.joint` works for any valid fields with that last round trip. Instantiate its first argument with `Port.application` for the concrete 69-bit layout. On proper legal operands through ten calls the theorem proves the join value fits, and the one-input split restores the two exact stored operands. In pointed mode the actual targets must meet. `Port.pointed_mismatch` checks the refusal. In spelling-only mode the canonical seed is an internal coordinate. Its function must be deterministic and valid on the children and combined word. The theorem allows the combined seed to change. The affine proof below establishes the seed invariant separately. `Port.anonymous_example` computes both literal triple addresses at start 2 and actor 1. `four_port` and `junction_obstruction` check the line-value collision and impossibility of recovering two different junctions from the same pair of ends.

## The canonical affine seed

[Affine.lean](Affine.lean) works with any list of columns indexed by a finite dimension, including duplicate or zero columns. Its state denotes the affine translate of their span by a center. Each comparison is a linear Boolean functional. The actual six-coordinate comparison is covered by `Geometry.linear_pair`. Symmetry and alternation for that form are `Geometry.flip` and `Geometry.alternating`.

* `kernel` proves that replacing each column by its correction using the first hitting column gives exactly the intersection of the original span with the kernel of the comparison. `filtered` proves the corresponding statement for the translated set. On a miss the center must be moved by that same hitting column.
* `exact_step` proves equality of the entire next set with the hit-filtered set translated by the actor, including empty and singular cases. With no hitting column the comparison is constant across the set. `refuses` proves refusal if and only if no point hits.
* `root_iff` starts the solver on exactly the finite coordinate space. `scan_iff` propagates the equivalence along a list. `canonical` proves that XOR of the final center with the sum of the actors is a valid original profile. `infeasible` characterizes failure on the full list. `excludes_zero` excludes a zero witness on any nonempty successful word. `padded` checks the algebra of an inactive zero slot when the comparison is symmetric. The scan itself takes only the active letters.

The files stand alone. The interface between them identifies the same pointwise XOR, the same guarded actor list and the same deterministic comparison row. The solver proof takes the linear row law as a parameter. Both proofs concern values on their stated domains. They do not verify the Rust-to-gate lowering, every invalid input pattern, the historical evaluator, or physical access to a generated coordinate.
