# Blueprint 33 · Return with the fault

[Report 33](REPORT-33.md) · [Executable atlas](atlas/index.html) · [Transport plate](atlas/return.svg) · [Lifetime plate](atlas/memory.svg) · [Replay](REPLAY.md) · [Peer handoff](HANDOFF.md)

**The original demand can be sent with one scalar product, corrected and returned in fifteen bits, including the exact read error.** If fresh faults may hit all stored bits at every handoff, the next width is exactly twenty. Long-term memory grows on the order of $t\log t$. No new dictionary rule is used.

| Part | Result | Implementation |
|---|---|---|
| [Demand](REPORT-33.md) | E/U grammar to the historical 8,192 replies | [Core launch](compiler/demand.py), [receipts](logs/demand.log) |
| [Encoder](SENDER.md) | Sharp one product, inverse degree four | [Rust](rust/sender.rs), [Pack](native/Pack.obl), [Recover](native/Recover.obl) |
| [Acquisition](linear/README.md) | Exact adaptive and fixed affine laws for all extra payload widths | [Adaptive](linear/Adaptive.obl), [Lean](linear/Robust.lean) |
| [Arithmetic](parity/README.md) | Exact chart height thresholds, norm parity rigidity | [Circuit](native/Pipeline.obl), [Lean](parity/Read.lean) |
| [Signed use](context/README.md) | Six contexts with two settings and one common mode | [Tape compiler](compiler/execute.py), [Rust](rust/play.rs), [Lean](context/Selector.lean) |
| [Retention](REUSE.md) | Exact lift, two optimal exposures and additive guarantee | [Second](native/Second.obl), [Lean](lean/Lift.lean), [cost data](generated/scale.csv) |
| [Audit](SOURCES.md) | Uniform costs, physical access, NC¹ and guarded reachability | [Source pins](sources/index.tsv), [cold log](logs/cold.log) |

Use the published delivery directory for the standalone reader, two print plates and ZIP. It sits outside its own replay archive. Interactive and native checks are finite. A physical source, its continuing identity, orientation and invocation remain installation obligations.
