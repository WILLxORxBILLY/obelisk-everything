# Blueprint 34 · What must survive a second look?

[Main proof](REPORT-34.md) · [Run the contact experiment](atlas/index.html) · [Run both generated allocation circuits](group/index.html) · [Reproduce](REPLAY.md) · [Handoff](HANDOFF.md)

The minimal later record is a column of comparison answers restricted to baselines still possible on the carried label. On a large enough sequence, the optimal read budget of an arbitrary finite comparison table reduces exactly to grouping those rows. Choosing the groups is NP-complete even with three carried labels, one possible faulty answer and just two later opportunities. A known grouping allows direct generation of a local receiver.

| Result | Evidence | Limit |
|---|---|---|
| [General allocation and hardness](ALLOCATION.md) | [Core compiler](allocation.py), [Rust](rust/allocation.rs), [plate](group/price.svg) | Explicit response bank, fixed block lengths |
| [Exact multi-window trade](WINDOWS.md) | [Matrix generator](windows.py), [rank log](logs/windows.log) | Independent exposures, no transcript feedback |
| [28-read installed fixture](REPORT-34.md) | [Grades](native/ELinked.obl), [signs](rust/sweep.rs), [contact plate](atlas/contact.svg) | Conditional physical interpretation |
| [Feedback envelope](PLATEAU.md) and [reader proof](parity/README.md) | [Reader](parity/reader.py), [native](parity/Rank.obl), [price plate](atlas/price.svg) | Ordinary rank, one faulty answer |
| [Fixed code obstruction](fixed/README.md) | [Subset census](fixed/pressure.cpp), [log](fixed/replay.log) | General nonlinear length 24 unresolved |

The starting checkpoint is Blueprint 33 at `7d75c6f61cfb57a47a90dbd2bfa04551af0d3324`. The 21 frozen peer files are catalogued in [the ledger](sources/index.tsv). No foundation, language or original compiler edits. [Scope and prior art](SOURCES.md) distinguish general written proofs from executable and formal checks.
