# Report 07 · Verified exterior register

[Lean source](Exterior.lean) · [35 theorem receipts](Exterior.axioms.txt) · [Plane](../native/Plane.obl) · [Rank four](../native/RankFour.obl)

The independent file imports only `Init`. It runs on Lean 4.36.0. Strict checking reports dependencies drawn only from `propext` and `Quot.sound`. There is no use of `Classical.choice`, `sorryAx`, a native-decision axiom or an imported certificate. Replay in this directory.

```sh
lean -DwarningAsError=true Exterior.lean > /tmp/exterior-axioms.txt
diff -u Exterior.axioms.txt /tmp/exterior-axioms.txt
```

## Construction

`Graph` fixes a root and a time-dependent deterministic partial action. Each incoming list must enumerate exactly the enabled predecessor and letter pairs once each. Distinct letters from the same predecessor are separate entries. A successful word is one reaching a defined state. When using states equal to complete partial effects, disable the empty effect if only effective spellings are counted.

The register is an ordinal conditional on the **actual current time and state**. The initial fibre at the root has size one. Each later target allocates consecutive blocks to its incoming edges, of width equal to the predecessor count. A zero-width block consumes no slots. The `Graph.push` function receives time, source state, ordinal and the newly supplied letter. It checks the ordinal and legal edge, then adds the block base. `Graph.pop` takes the preceding time index, destination state and ordinal. It locates the block by subtracting widths and restores the source state, source ordinal and latest letter.

* `push_pop`, `pop_push` and `padding` prove a two-sided bijection and rejection outside the destination range.
* `exact_word` and `every_code` give a bijection between successful words in a fibre and its integer interval. The specification uses lists with the newest letter at the head. The step functions never take a list of previous letters.
* `minimum` proves that even an unrestricted mathematical encoder and decoder need at least the computed count of slots at that time and state. Its finite pigeonhole argument is constructive. `bit_budget` applies the same bound simultaneously at every prefix up to the supplied horizon. The single pair of step functions above achieves those bounds with no extra tape when the complete state and clock are available.

The theorem conditions on disclosed state and time. Transporting those values, supplying an implementation of the edge tables and arithmetic, workspace, and a clock or external schedule all have separate costs. Additional persistent side information available to the decoder changes the lower-bound problem.

## Concrete controls

The `Plane` namespace uses chronological input triples. Directions select the two effective actors at each nonzero point. `all_hits`, `each_hit`, `complete` and `chronology` establish coverage and recovery for the prescribed start C. `collision` proves the equality of the chronological AAB and BCC maps on every point, including absorbing failure. `short` verifies recovery before the third call. `no_effect_decoder` and `one_bit` give the sharp conditional price on this domain. `packed_minimum` proves exactly eight codes are necessary and sufficient without the map. `moves`, `inverse`, `onto` and `all_targets` verify target evolution, register inversion and the full effect recovered from those codes.

`Four` matches the four-row schedule of RankFour.obl. The first choice is A or C and the third is A+D or C+D. The second and fourth actors are the prescribed B and E. `physical` checks all sixteen inputs for each of four words. `equality` says the effect depends exactly on the XOR of the choices. The two-bit state carries that XOR and the third-call choice. `invert`, `need_bit` and `supplemental` show reversal and the sharp conditional bit.

`Join.diagonal` and `Join.product` prove exact indexed carrier sizes for two presentations of one occurrence and for an unrestricted Cartesian pair. `Join.triangle` proves the common-carrier parity criterion for three binary comparison constraints. Local projections may all cover both values while one odd parity cycle has no joint witness. A sign change repairs the parity only if the contract permits changing that constraint.

These are direct mathematical proofs of the transcribed models. They do not certify the compiler parser, the independent arithmetic for the large benchmark counts or the running time of a native implementation.
