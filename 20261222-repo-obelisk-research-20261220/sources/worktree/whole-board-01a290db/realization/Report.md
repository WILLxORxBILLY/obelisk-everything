# How much of Obelisk runs today?

**The most useful demonstration is a machine that tells you when it must keep history.** Obelisk already computes the distinction, produces a collision when history is necessary and generates Lean statements about the result. One four-state example exposes exactly where the translation to hardware stops. Its missing circuits are small enough to derive by hand.

## Three working interfaces

The [Swift server](/Users/will/Developer/obelisk-v6-wt/obelisk-core/Sources/main.swift) exposes a local agent interface and a command line. The [compiler](/Users/will/Developer/obelisk-v6-wt/obelisk-core/Sources/Compiler.swift) resolves references between steps, evaluates twice and checks a receipt over the program and selected results. Its [finite operation](/Users/will/Developer/obelisk-v6-wt/obelisk-core/Sources/Finite.swift) can exhibit indistinguishable cases, search supplied probe subsets for a minimum repair and refine a reading until it survives every specified action. Those are immediately useful services for auditing proposed memory representations.

The [v8 Rust CLI](/Users/will/Developer/obelisk-v8/rust/crates/obelisk-cli/src/main.rs) exposes five commands, including a fixed C76 wiring experiment. The [saved comparisons](/Users/will/Developer/obelisk-v8/logs/replay.log) record 50,688 banks, 198 visible assignments, 33 classes and eight ports. The [comparison script](/Users/will/Developer/obelisk-v8/scripts/replay.py) transposes Rust transitions into Swift actions and checks the induced partitions. A constant reading yields a single class. The supplied activity readings each yield 33. This distinction matters when choosing what an agent should remember.

Two tempting substitutions fail. For a fixed observation, use Rust [futures](/Users/will/Developer/obelisk-v8/rust/crates/obelisk-core/src/quotient.rs). The custom CLI quotient instead seeks a greatest proper congruence under port constraints. And Rust [recovery](/Users/will/Developer/obelisk-v8/rust/crates/obelisk-core/src/recovery.rs) assigns arbitrary extra labels using the known targets. Three targets under one reading need three labels, even if no available sensor can distinguish them. The cross-check compares the collision alone.

## A compiler example with a missing last step

The separate [language compiler’s example 04](/Users/will/Developer/obelisk-v6-wt/fundamental-9d56c052/examples/04_operational_memory_and_permissions.obl) orders four profiles as zero, A, B and A⊕B. A joint product reading merges zero and B. Turning about A leaves zero fixed and sends B to A⊕B, separating their next readings. The [receipt](/Users/will/Developer/obelisk-v6-wt/fundamental-9d56c052/certs/04_operational_memory_and_permissions.receipt.json) gives the repaired classes `[0,0,1,2]`. Its [Lean certificate](/Users/will/Developer/obelisk-v6-wt/fundamental-9d56c052/certs/04_operational_memory_and_permissions.cert.lean) expresses both reuse and reversibility checks.

The [emitter](/Users/will/Developer/obelisk-v6-wt/fundamental-9d56c052/rust/src/codegen.rs#L251) counts one reversible quotient and one history embedding. The [QASM](/Users/will/Developer/obelisk-v6-wt/fundamental-9d56c052/certs/04_operational_memory_and_permissions.qasm) describes them only in comments. The [quantum receipt](/Users/will/Developer/obelisk-v6-wt/fundamental-9d56c052/certs/04_operational_memory_and_permissions.quantum.json) records zero gates and zero circuits simulated, while [example 05](/Users/will/Developer/obelisk-v6-wt/fundamental-9d56c052/certs/05_shared_cost_and_cancellation.quantum.json) records six simulated circuits.

Here is a concrete implementation for the [two recorded transition tables](/Users/will/Developer/obelisk-v6-wt/fundamental-9d56c052/certs/04_operational_memory_and_permissions.prs). Encode class numbers with high bit x and low bit y.

- **Turn** maps `[0,1,2]` to `[0,2,1]`. SWAP the two bits, fixing unused code 11.
- **Produce** maps `[0,1,2,3]` to `[0,0,3,2]`. Inputs 0 and 1 collide, so any reversible realization retaining these output codes needs at least one extra bit. Initialize h to zero. Swap y and h, apply CNOT from x to y, then Toffoli from x and h to y. The output is `(x, x AND NOT y, y)` in original input coordinates. The last bit preserves exactly enough history for this step.

I checked the proposed gates independently on all binary inputs, including the full eight-state permutation. The compiler still needs to emit them and compare decoded transitions with its tables before counting successful implementations.

## What can ship

The local v8 tree has no initial Git commit. Preserve its source and logs alongside the compiler. ArkenOS keeps the latter as a [candidate](/Users/will/ArkenOS/qntm-oblsk/obelisk/lab/candidates/README.md). Its [conformance exclusions](/Users/will/ArkenOS/qntm-oblsk/obelisk/conformance/EXCLUSIONS.md) await execution law A1. A finite history audit can proceed under explicitly supplied actions while scheduling and selection remain open. This review inspected existing evidence without rebuilding or replaying fixtures.
