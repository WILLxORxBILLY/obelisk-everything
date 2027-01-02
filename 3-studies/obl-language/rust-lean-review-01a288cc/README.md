# Obelisk in Rust and Lean • 18 December 2026

**Feasible.** Two working connections are in this folder. Rust calls the December 9 Lean process and replays its replies. Rust also executes a multiplication table exported from the current Lean definitions and reads a transition table for a second application. These are small executable examples. The full Swift engine remains the reference.

## Where the idea came from

- [December 8 host options](../../obelisk-v4/context/03-research/sources/gemini-2026-12-08-non-git/gemini_share_full.md#L79) left the choice open. The [retired morning plan](../../obelisk-v4/context/04-ledger/status-and-open-horizon.md#L74) is a separate proposal.
- [Gemini chat A, captured by December 9](../../obelisk-v4/context/03-research/sources/gemini-2026-12-09-capsule/chat-A-combinatorial-foundations.md#L84), archived in v4 commit 40a665e. Will supplied Lean and Rust as an assumption for the conversation. [The answer](../../obelisk-v4/context/03-research/sources/gemini-2026-12-09-capsule/chat-A-combinatorial-foundations.md#L151) proposed emitting flat tables in Lean and executing rewrites in Rust. Capture dates bound the exchange. Individual Gemini messages have no timestamp in that copy.
- [December 9 at 7:18 pm Chicago time, Claude](../../../.claude/projects/-Users-will-Developer-obelisk-v4/ca8e5032-b7b6-4664-a7f4-8c495a1cc694.jsonl#L771). Will reopened optimality. Line 837 recommended shrinking Rust's job. [Build pivot §3.1](../../obelisk-v4/context/04-ledger/build-repo-pivot-2026-12-09.md#L42) leaned toward a native Lean decider and Rust shell after trying all Lean. [Canonicle](../../canonicle/STATE.md) landed the Lean executable in ca2a2ca at 10:05 pm. Shell, frame policy, agent positioning and foundation pin remained open in 0558960.
- [December 10 Gemini clipping](../../knowledge/notes/Clippings/‎Google%20Gemini%204.md#L9280) revisited the language and harness. Lean DSL to Boundary IR to Rust VM was Gemini's answer. [The language note](../../obelisk-target/language/lang.txt) focuses on what information can legally be forgotten. The [December 10 synthesis](../../../Downloads/Obelisk%20Master%20Synthesis,%20Memory%20Theorems,%20Checked-Forgetting%20Language%20%26%20Lean%204%20Formalization.md#L13) instead puts the .obl frontend in Rust. I found proposals for oblc and AgentSeal and no matching shipped compiler or VM in the inspected checkouts. A [different archived Rust file](../../obelisk-v4/context/03-research/sources/lean-captures/antigravity-a69e3452/operadic_capsule.rs) contains a multi-port capsule. Compiled unchanged here, main passes three lookup assertions. It never runs the queue in main.
- The old package blocker changed at v6 commit 69ea9f2 on December 10 at 4:15 am Chicago time. [v7 core](../../obelisk-v7/core/lakefile.toml) also has no external requirements. This study imports both cached libraries in one file. Canonicle itself still has no such pin.

## What the shell must remember

[Probe.lean](Probe.lean) imports Obelisk and Kernel.Step. It uses the original fork, v7 duality exchange and recovery on attained records. The three positions are bottom, left and right, with the two upper positions incomparable. The observation gives the two directions of the order comparison.

**Supplied choice.** Admit all nine starting pairs and allow either write from the proposed script at any time, A becomes left or B becomes right. This is stronger than playing one fixed three-round script. There is no assumption about how a real agent chooses its position.

- With only the current observation, four different replies are attainable. The reply itself suffices.
- Both (bottom,left) and (bottom,right) give is. After A becomes left they give both and neither. A replay checkpoint consisting of is fails.
- The reply after A becomes left determines old B uniquely. For old B = bottom, left, right the answers are isNot, both, neither. The reply after B becomes right determines old A uniquely. For old A = bottom, left, right the answers are is, neither, both.
- Thus any memory that answers both possible next questions must be injective on all nine pairs. Storing the pair attains nine states and supports every subsequent sequence by update. This costs four fixed binary bits total. If the two-bit reply must remain stored, its largest fibre has three members, so a two-bit index within each fibre suffices and one bit fails. If probes are limited to reading original coordinate A or B, both are required. These are different cost measures.

Lean checks the collision, explicit inverse and injectivity equivalence. The counting argument above is written out. [Wolfram enumeration](fork.wl) independently returned 4, 9, 9 classes for current read, the two writes with current read and their composite, and arbitrary one-coordinate replacements with current read. [Rust](bridge.rs) searches pairs breadth first. [Swift](../obelisk-core/Sources/Finite.swift#L195) refines partitions. Both agree with the local suite. Rust's classes are sent as targets for the collision test. Swift computes memory from observations and operations independently of the target.

For the [approval example](../../obelisk-v7/core/Obelisk/Readings/Dynamics/InterfaceComposition.lean#L300), the Lean definition emits all 24 transitions. Rust finds the shortest separator select v2 between states 0 and 2. Both deny v1 now. Only the second permits v2. Six states, three fixed bits. The separate [language checks](language.log) reproduce a useful reduction from ten states to six when approver identity is invisible. Restoring the two-person rule requires ten again. A compiler must include permission to act in its view when actions can be refused. The examples in bridge.rs have total actions. Composition under [network_valid](../../obelisk-v7/core/Obelisk/Readings/Dynamics/Interface.lean#L231) uses previous-step views. The instantaneous-loop counterexample is at line 281.

## Scope of a production port

| Part | What I would implement |
|---|---|
| Formal foundation | Keep the locked geometry, readings, operator identities, recovery and interface theorems in Lean. Make supplied charts, numeric fields, contexts and calibration explicit. Classical existence by choice does not generate an executable decoder. |
| frame, word, boolean, comparison | Emit small law tables from Lean. For long masks use Rust bit operations and check bit order, factor order and phase against Lean. The 256-entry table covers one cell. |
| finite, apply | Rust builds candidate partitions, decoders and distinguishing words. Check observation, successor and both composition directions for every merged class. Demand a separating continuation for each distinct pair of retained classes to certify minimality. For minimum probe count also rule out every cheaper admissible support. |
| operator, quantum, links, dynamics | Preserve the signed basis, exact reduced rational and complex arithmetic, checked intermediate overflow, trace and channel tests, transport and stochastic lift conventions. Keep approximate experiments separately identified. |
| projective, interpolate, orthogonality | Preserve infinity, pole and anchor cases, injective tables, automaton start and eventual agreement. |
| sat, force_compile, force_graph, phase_fold, group_curvature | Check witnesses, counts, infeasibility evidence, applicability and resource exhaustion separately. A witness alone cannot certify a count or impossibility. Changing languages leaves branching and cut-width costs in place. |
| Host and wire | Rust owns process lifecycle, capability boundaries, typed messages, state updates and external replay. Require explicit isolation for real model processes. Pin semantic version separately from binary digest. Preserve exact JSON number tokens, ordering, escapes, duplicate rejection, step references, work limits and errors. |
| Research surface | Retain the 84-tool local suite and v7 research programs as independent clients and controls. The 18-op engine is one part of that work. |

The first production artifact I would choose is an explicit finite transition table with an observation map, allowed actions, quotient, decoder and shortest separating replays. Have Lean check its meaning and Rust execute it. A surface syntax can then target that contract. No global speed claim or estimate for a complete VM follows from the pilot.

## Evidence and replay

Lean 4.36.0, v7 a876894371a9f56a1a0670d20734fbb2b49933cf, Canonicle 0558960, Rust 1.100.1 on Apple Silicon. No Lake builds. [Lean output](lean.log) lists axioms. No proof here covers serialization, compiled machine code, process isolation or the whole Rust implementation.

- [Bridge output](bridge.log), [three fixed requests replayed](trace.tsv), [native comparison](compare.log), [receipt](comparison.result.json). The trace is a fixed script with two logical positions, without model processes. The proposed Canonicle acceptance test remains unapproved.
- [Native replays](replay.log) cover 173 current input files including six examples and 156 historical cases. One receipt occurs twice. The 156 were also run on the hash-pinned frozen executable. Saved responses matched byte for byte. The extra comparison request exercises links and projective alongside three finite cases, bringing combined execution coverage to 18 of 18 op names. [Native test suite](tests.log) is check.mjs. I listed all 84 tools and used core_compile on three fixtures. This is neither a full audit of every theorem nor a port of the 84 tools.
- [Table.lean](Table.lean) exports one-cell products in the order 8x + 4z + p. Rust checks these against its bit formula and tests all 4,096 groupings. compare.py compares every product with the Swift replay. The exported bytes remain a trust boundary.
- The current and historical binary digests begin 257b04c0 and fbaa92b2 respectively. The Canonicle binary digest begins 558760b2. [Checksums](SHA256SUMS) include the full digests.

Run from this folder on this Mac with the existing read-only caches. The compiled Rust pilot is included. To recompile use rustc --edition=2021 -Dwarnings bridge.rs -o bridge. The optional rust.sh retrieves a scratch compiler using the saved official distribution manifest. It needs an empty compiler directory. No global toolchain installation is needed.

```sh
set -e
sh check-lean.sh > lean.log
LEAN_PATH=/Users/will/Developer/obelisk-v7/.lake/build/lib/lean ELAN_TOOLCHAIN=leanprover/lean4:v4.36.0 lean -j1 -DwarningAsError=true Table.lean > table.txt
./bridge
python3 -IB replay.py > replay.log
python3 -IB compare.py
node ../obelisk-core/tests/check.mjs
python3 -IB ../../obelisk-target/language/checks.py
```
