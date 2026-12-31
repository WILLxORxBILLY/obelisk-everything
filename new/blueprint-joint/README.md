# Blueprint 09 · The 56-bit joint register

[Report 09](REPORT-09.md) · [Live explorer](visual/index.html) · [Proof](PROOF.md) · [Native source](native/Joint.obl) · [Lean](lean/README.md) · [Rebuild](REPLAY.md)

A single seven-byte address holds the order, duration and complete partial effect of up to ten effective rank-six calls. The same circuit handles both directions.

![Wire interface](visual/pipeline.svg)

This isolated continuation of [Blueprint 08](../blueprint-scan/REPORT-08.md) starts at `c9dc1010889afe6a0bc97d43276c6b7e5929a6ba`. The Boolean gate builder in [net.rs](src/net.rs) comes from Report 08 with the model name changed to `Joint`. The [compiler](src/joint.rs), [frame](src/frame.rs) and [count recurrence](src/tree.rs) implement the new register. The [verification log](evidence/verification.log) records the full replay.
