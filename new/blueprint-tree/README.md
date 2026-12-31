# Blueprint 10 · Anonymous binary composition

[Report](REPORT-10.md) · [Exact joint bound and construction](PROOF.md) · [Access theorems](ACCESS.md) · [Offline interactive atlas](visual/index.html) · [Native replay](REPLAY.md)

![One address restores both operands](visual/pipeline.svg)

Start with [Load.obl](native/Load.obl), [Join.obl](native/Join.obl), [Split.obl](native/Split.obl) and [Open.obl](native/Open.obl). A record has 69 bits in either declared contract. The input mode bit distinguishes actual-profile and spelling-only operation. There is no clock or split-point input.

This isolated study continues [Blueprint 09](../blueprint-joint/REPORT-09.md) from `0504bc0f59790fc3d7e4403e6638b57cae6dacb7`. It reuses that study's gate builder, literal transport, Lean arithmetic and source-audit methods. All new code, reports and receipts are confined to this folder. [Peer receipts](peers/manifest.tsv) identify the exact Origin and Observer sources. [Full verification](evidence/verification.log) includes the original language interpreter, Lean, Rust and Chromium.
