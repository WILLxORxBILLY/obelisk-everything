# Observable checkpoint memory

[Report 01](REPORT-01.md) · [Interactive explorer](visual/index.html) · [Replay](REPLAY.md) · [Native control](native/README.md) · [Integer criterion](INTEGER.md)

[Lean proofs](lean/Memory.lean) distinguish entire records from the hidden
states they contain. For a declared family of continuations, two records
agree exactly when no permitted experiment separates them. Merging
individual states by summing their coefficients can be more restrictive.

This isolated crate extends the [Blueprint width receiver](../blueprint-width/)
at `4fe3fa1238b779ce1189952d8b1626b54ae260db`. The [previous experiment](../blueprint-probes/PROBES.md)
exhibits equal separate answers and opposite conditional Force.
[Observable cycles](graph/OBSERVABLE.md) applies the other session's
[published theorem](https://github.com/WILLxORxBILLY/obelisk-everything/blob/d412c188ebbf05616f29aebd6e2b5ac403a3c130/new/hidden-return/CYCLES.md)
to specified future questions. [Source receipts](evidence/sources.txt).

## Receiver

[Memory](src/lib.rs) imports the public save format of a complete
`Wide::checkpoint` carrying one remembered stop. Declare the visible sites
and a finite menu of origin lists. For each length compute its effect at
those sites under each use. Sum count and mass with the same current
visible bits and effect vector. A count of zero can be discarded.
A mass of zero does not authorize discarding any witness.

Reuse XORs the effect. A retained question filters the current bits.
A fresh draw supplies the new stop, replaces the old effect vector and
multiplies the mass by the new stop's weight. Previously imposed conditions
remain in force. Input sites are absolute, sorted and distinct. Repeated
origins within a use cancel. Undeclared sites and uses return None.
The caller chooses all steps. The grammar and compiler are unchanged.

[Receiver tests](tests/receiver.rs) · [benchmark](examples/scaling.rs) ·
[measured data](evidence/scaling.csv). Run `cargo test --locked --release`
and `cargo run --locked --release --example scaling` here. The benchmark
starts with the same pinned table for each evaluator. Additional conversion
time includes reading the versioned record. Query times are medians of 31
paired trials, alternating which path runs first. The measurement includes
cloning, reuse A, keep A=1, undo A, reuse B and ask B=1. It excludes
initialization. The earlier sweep's peak state count measures working
storage separately from the number of saved bins.
