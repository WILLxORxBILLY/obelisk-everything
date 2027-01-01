# Blueprint 31 · Fresh choices, lasting observations

[Numbered report](REPORT-31.md) · [Source ledger](SOURCES.md) · [Run it](REPLAY.md) · [Offline release](delivery/)

One change from Blueprint 30 drives this study. Every prefix length is drawn once and forgotten. The only persistent data of a single trajectory are the line bits. Requiring a list of intermediate readings to be true already permits an arbitrary Boolean circuit at width four. At width two, support, parity and exact counting separate.

| Question | Proof and implementation |
|---|---|
| Which records actually occur? | [Exact parity characterization, count and constructive codec](two/PinTheorem.md) · [try every four-site pattern](two/studio.html) · [memory plate](two/memory.svg) |
| What can a receiver forget? | [Support and fixed precision](two/README.md) · [canonical parity](two/LowerParity.md) |
| When does counting become hard? | [Simple three-incidence reduction and two-incidence algorithm](pairs/README.md) |
| How does computation arise? | [Search](four/README.md) · [homogeneous construction](compiler/README.md) · [tighter layout](four/PITCH.md) |
| What does the path cost? | [Exact span theorem, §1.4](REPORT-31.md) · [forward issuer](compiler/barrier.py) · [native emitter](compiler/emit.py) |
| Can I see the operations? | [Step, undo, corrupt and count](atlas/index.html) · [transfer plate](atlas/addition.svg) · [counting plate](atlas/precision.svg) |
| What actually ran? | [Native](native/) · [Rust](rust/src/main.rs) · [Lean](lean/) · [logs](evidence/) · [cold test](cold.log) |

Reports [29](../blueprint-unary/README.md) and [30](../blueprint-reuse29/README.md) contain the preceding unary and interval results. This directory adds a new study only. All physical and language assumptions are listed in the report.
