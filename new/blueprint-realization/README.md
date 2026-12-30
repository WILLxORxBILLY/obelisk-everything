# Blueprint 02 · Executable retention

[Numbered report](REPORT-02.md) · [Offline atlas](visual/index.html) · [Run the replay](REPLAY.md)

A record can predict all responses while hiding a required command or losing the ability to undo a move. The [branching theorem](LIFT.md) computes the exact additional history required under a bounded receipt interface. Try **When every input can reset every display** in the atlas. At 256 steps, switch from one receipt value to two and compare the live index to the saved bits.

| Interface | Construction | Evidence |
|---|---|---|
| Conditioned population and supplied live input | [Observer, dispatch, undo and interval compiler](src/machine.rs) | [Pulse comparison](evidence/pulse.csv) · [native circuits](native/README.md) |
| Reversible history | [Optimal capacities](LIFT.md) · [interval checks](lean/Interval.lean) | [Lift costs](evidence/lift.csv) · [exhaustion](tests/lift.rs) |
| Fixed schedule | [Schedule proof](SCHEDULE.md) · [compiler](src/chain.rs) | [Widths](evidence/chain.csv) |
| Positive response | [Marker proof](lean/Positive.lean) · [exact calculations](positive.py) | [Rank gaps](evidence/positive.txt) |
| Reversible fixed code | [Proof and four-state minimum](lean/Reversible.lean) | [Native phase](native/Phase.obl) |
| Independent factors | [Product receiver](src/product.rs) | [Dense comparison](evidence/scaling.csv) · [giants](evidence/giant.txt) |
| Original signed fixture | [Pinned program](fixtures/Return.obl) · [compiler](examples/signed.rs) | [Receipt](evidence/signed.json) |

[Peer commits and hashes](evidence/peers.tsv) · [Verification log](evidence/verification.log) · [Previous study](../blueprint-memory/REPORT-01.md)

The native replay uses the documented replacement core. Raw proof generation encounters the missing unused StandardComplexity import. The [replay guide](REPLAY.md) describes the one-line adjustment and verification scope.
