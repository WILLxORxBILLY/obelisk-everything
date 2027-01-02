# Integration 38 · What two spectral readings miss

[Interactive atlas](index.html) · [Six plates](figures/Plates.pdf) · [Paper](figures/Report.pdf) · [Replay and handoff](06-ledger.md)

**The unrestricted five-qubit decision remains open.** Two writes still require $26\le Q\le64$ transmitted levels. The new physical lower bound is on implementation cost. A hypothetical five-qubit sender needs at least **nine** non-Clifford Pauli rotations in the aligned circuit model, rising to **ten** at ranks 9–16 and **twelve** at ranks 17–28. Without any circuit cap, its squared overlap with every aligned Clifford reference is at most $5/12$.

The two-reading spectral repair fails to exclude five qubits through **6,149 proof copies**. Imposing a larger symmetry would wrongly suggest a rejection at 1,163. Even fixing the full two-copy input density admits a negative witness through 6,067. These are obstructions to converses. They do not transmit anything.

| Result | Check or obstruction |
|---|---|
| [The repaired test](01-test.md) | Exact two-copy value and sharp whole-input symmetry threshold |
| [Joint price](02-frame.md) | The least Pauli leakage counts are three on the remainder and, conditional on three, 135 on the message |
| [Countermodel](03-obstruction.md) | Three sector weights repair both readings. The whole-input pair has a separate two-term repair |
| [Physical exclusion](04-circuit.md) | The last 504 circuit patterns require equivalent Euler descriptions. Independent Pauli multiplication checks the selected replacements |
| [Cut theorem](04a-cuts.md) | A two-choice Clifford rounding attains the maximum retained rank over all angles |
| [Unrestricted comparison](04b-overlap.md) | Odd dependence bounds overlap. Sign averaging forces an interference budget even for long circuits |
| [Native repair](05-force.md) | Two polar comparisons and three changes are sharp on the specified proof addresses |

The ground experiment uses a 256-dimensional reversible writer and its actual legal turns. The latest-line request and coherent recovery are alternatives. The path owner alone has the specified path control. There is no additional record, free flag, preshared state or intermediate output. The physical implementation theorem, the mathematical proof-copy experiment and the native finite comparison have separate resource accounts.
