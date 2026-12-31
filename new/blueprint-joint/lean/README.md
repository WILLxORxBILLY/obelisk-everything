# Report 09 · The joint preorder code in Lean

[Proof file](Joint.lean) · [Axiom receipts](Joint.axioms.txt)

Run from this directory with Lean 4.36.0. The file imports only `Init`.

```sh
log=$(mktemp)
lean -DwarningAsError=true Joint.lean > "$log" && diff -u Joint.axioms.txt "$log"
```

The verified run returned exit code zero. All theorem dependencies lie within `propext` and `Quot.sound`. The concrete counts are calculated in Lean by kernel reduction. There is no native-decision axiom, proof hole or dependency on an extracted evaluator.

## 1. Exact preorder and reversal

`Fan` accepts arbitrary natural menu sizes depending on current span rank. Each legal chronological path is a sequence of class bits and zero-based digits. An inside digit leaves the rank unchanged. An outside digit increments it. The empty suffix is a valid stop at every depth. `count` reserves address zero for that stop, then lists inside child subtrees and outside child subtrees. `new_layer` identifies the increase in capacity with the new exact-length layer.

* `carve`, `recombine`, `forward` and `backward` prove the two-class stride equations. Zero-sized classes cannot be selected.
* `encode_ok` and `decode_ok` prove a bijection with all integers below the count. `padding` and `no_updates` reject unused addresses. `minimum` proves the sharp requirement for any lossless representation including arbitrary mathematical encoders and decoders. The constructive pigeonhole argument is reused from Report 07.
* `append_exact` proves that the last positive residual in a descent equals the increment from the parent's stop address. `push` recovers the current path locally from the ordinal and adds just this increment for the newly supplied edge. `pop` takes only the ordinal and public root parameters. It subtracts the last positive residual and returns the previous address and the edge. `push_pop`, `pop_push` and `pop_empty` check both directions and the empty case. A temporary list in the proof implementation records local computation. The stored address has no length field or actor tape.

## 2. Exact width and arithmetic

The array lookup proof follows Report 08. `table_ok` verifies the finite rank dynamic program given a zero outside menu at full rank. `Six.exact_totals` derives 70,964,974,101,017,809 addresses through ten calls and 68,815,588,791,879,909 words at exactly ten calls. `Six.sharp` proves that 55 bits cannot suffice and that 56 bits suffice for the variable-length menu. `grows_height`, `decreases_rank` and `root_bound` imply the uniform register bound. `Six.fits_trial` checks the high-bit trials of restoring division even before a trial is accepted.

`Division.law` and `Division.quotient` prove MSB-first restoring division at arbitrary quotient width. `Division.selected` justifies truncating a taken difference to a width containing its input residual. `Six.divide_ok` proves that six such quotient stages compute the prescribed split on every live residual.

## 3. Actual coordinates

A coordinate vector is an index-to-Boolean function, with `low n` imposing zero extension above its support. `Frame.reachable` asks whether a linear functional agreeing on the current span can hit this candidate. `inside` and `outside` verify both tests. On the outside a nonzero high coefficient supplies the correction. On a successful call alternation preserves the hit on the new actor by `nonzero_after`.

`drop_lift` and `lift_drop` show that deleting a hit pivot of a nonzero functional gives an invertible digit. Any temporary value may be inserted at the pivot before correcting its parity. `bits_val`, `val_bits` and `low_iff` certify little-endian bit packing and the boundary at the rank offset. `Chart.actor_roundtrip` and `Chart.edge_roundtrip` verify the rank-six menu in both directions. A chart assumes rank at most six, linearity and a hit pivot for positive rank. The rank-zero case uses no pivot.

`forward_transport` and `reverse_transport` prove that replacing the selected high column by the actor and exchanging it with the next span column has an invertible coordinate update. `append_column`, `old_columns` and `next_linear` check the new column, preservation of the old span and linearity.

The abstract coding theorem concerns digit paths. Applying it to actors uses a deterministic chart at each prefix and the geometric identification of feasible starts with extensions of the current functional. The results above check that chart's digit bijection and the coordinate change. They do not kernel-certify the Rust generator, its complete state invariant or the emitted native program. See the separate implementation and execution evidence.
