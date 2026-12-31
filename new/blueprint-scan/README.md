# Blueprint 08 · Native geometric rank and undo

[Report 08](REPORT-08.md) · [Proof](PROOF.md) · [Interactive atlas](visual/index.html) · [Run it](REPLAY.md)

The isolated emitter turns the [Report 07 geometric algorithm](../blueprint-exterior/FACTOR.md) into four fixed `.obl` programs. Each serves every rank-six step through ten calls. [Push](native/Push.obl) and [Pop](native/Pop.obl) act on executable equations and a 44-bit ordinal. [Store](native/Store.obl) and [Load](native/Load.obl) give a separate 19-bit effect field at the port. The historical language and its compiler are unchanged.

[Source](src) · [Rust tests](tests) · [Lean theorems](lean/README.md) · [Exact receipts](evidence) · [Static figures](visual/README.md)

Continues `7a650b1dd9ef88da0cd58b28cefba864d8514d73` on the existing research branch. The release commit adds the standalone ZIP and verifier under `delivery/`.
