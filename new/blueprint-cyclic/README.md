# Blueprint 03 · Reversible capacity on cycles

[Numbered proof report](REPORT-03.md) · [Offline atlas](visual/index.html) · [Replay guide](REPLAY.md) · [Run log](evidence/verification.log)

Use `cargo run --release --locked < critical.json` in this directory for the minimal critical example. Its three labels require three receipt values for a finite implementation. Move one incoming source to its own letter and two suffice.

| Result | Proof | Executable |
|---|---|---|
| Finite LP certificates and minimum radix | [03A](CERTIFICATES.md) | [Rust](src/lib.rs) · [CLI](src/main.rs) · [Lean](lean/Dual.lean) |
| Least integer threshold obstruction | [03B](INTEGER.md) | [Lean scalar proof](lean/Residues.lean) · [Checks](check.py) |
| Bounded, critical and exponential regimes | [03C](GROWTH.md) | [Fixtures](examples/controls.rs) · [Proof data](evidence/controllers.jsonl) |
| Composition and conditioned reuse | [03D](PRODUCT.md) | [Hub](src/hub.rs) · [Ledger](evidence/hub.csv) |
| Dispatch, inverse and legal domains | [Native cases](native/README.md) | [Native checker](native/check.py) · [Certificates](evidence/cert/) |

[Peer hashes](evidence/peers.tsv) · [Previous receiver](../blueprint-realization/REPORT-02.md)

The exact simplex backend has no polynomial pivot bound. The complexity and spectral proofs are mathematical arguments with the indicated Lean and finite controls. Raw native certification encounters the documented missing unused import. See [verification scope](REPORT-03.md#7-verification-scope).
