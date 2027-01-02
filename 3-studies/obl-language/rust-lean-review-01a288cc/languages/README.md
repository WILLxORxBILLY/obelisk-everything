# How to program Obelisk

18 December 2026 · [Measurements and proof scope](Methods.md) · [Primary sources and research notes](Sources.md) · [Earlier architecture and replay review](../README.md)

**Choose Lean 4 for the language's meaning and the reference checker. Keep the Swift engine in production for now. Add Rust if the job becomes a portable host for agents and independent workloads, or if a specific native kernel earns it.** I would start a new general-purpose host in Rust. I would decline a blanket Swift-to-Rust rewrite on the present evidence.

This weights the existing mathematical work, exact reproducibility and ease of review above uniformity of implementation language. There is no supplied deployment target, throughput requirement, team composition or maximum latency. Those can change the choice.

## Three products that have been called Obelisk

1. **A mathematical system.** Two fields meet at a boundary. The dualities emerge. Preserve the locked primitives, named readings and proofs. Signed words, a finite component with allowed actions, a normalized quantum state and a stochastic process require different inputs. An execution format should identify which interpretation and additional choices it carries.
2. **An exact calculation engine.** The existing [18-operation Swift compiler](../../obelisk-core/Sources/Compiler.swift) already executes compositions, range-limited exact arithmetic, state reduction and search. It has a second evaluation and a deterministic receipt. The [local research suite](../../obelisk-local/README.md) contains 84 tools, including research and proof utilities beyond those 18 operations. The previous review exercised all 18 names and compared archived answers. This pass used selected operations, rechecked the prior artifacts and ran new comparisons.
3. **A running world of expressions.** [Canonicle](../../../canonicle/STATE.md) has a Lean comparison kernel, a proposed interaction protocol and an open question about how a real session acquires its position. That choice supplies dynamics. No compiler infers it from the existence of four replies. The host must identify who may see a message, what may be retained, which inputs can arrive next, and what happens on refusal or failure.

## Options under the same criteria

| Choice | Main advantage | Principal cost or failure mode | Decision trigger |
|---|---|---|---|
| **Lean + existing Swift** | Preserves the executable reference and accumulated cases. One place to grow the mathematical specification. | Need a checked relationship between model and execution. Current launcher and isolation are macOS-specific. | Best for the current single-machine laboratory and exact engine. |
| **Lean throughout a new component** | A pure executable definition can be the definition in the theorem. Little translation work. | The proof library includes noncomputable objects. Compiled code, parsing and external operations remain separate trust questions. Runtime performance depends on code shape. | Best first implementation of the new finite contract and checker. |
| **Lean + Rust, coarse interface** | A portable process host, compact primitives and explicit resource management. The Lean component can stay small. | Two release toolchains and a protocol. Rust safety leaves information flow, deadlock, timing, arithmetic conventions and semantic correctness to the design. | Best for a new independent runtime that must supervise untrusted workers or serve multiple clients on several platforms. |
| **Lean + selective Rust verification** | Aeneas may connect selected Rust implementations to Lean. Verus can instead verify selected Rust properties in place. | Unsupported constructs, tool version drift, translated library assumptions, or two specification systems. The Aeneas case study's trust assumptions exceed the current project policy. | Use only where output checking is costly or inadequate and a real source-to-proof pilot passes the axiom check. |
| **Lean + Python or Julia** | Fast experiment iteration, numerical libraries and easy test generators. Existing Python tools stay useful. | Object representations and approximate arithmetic can change the question. A second set of exact semantics drifts. | Best for exploration and as an independent control. Keep certified and approximate modes visibly distinct. |
| **Lean + BEAM, or Lean + Go** | OTP is attractive if fault recovery and large numbers of independently failing sessions dominate. Go is a simpler service option for teams already using it. | Another runtime, message conversion, replay ordering and state ownership. Restarts do not by themselves preserve an agent's record. | Choose for demonstrated service needs. Use one primary host. |
| **Rocq + OCaml, F* + C, or Dafny** | Serious alternatives for verified extraction, low-level code, or generating several targets from one specification. | Moving the mathematical foundation requires reconciling or reproving v7. Adding a second verifier increases review work. | Greenfield choice, or a small isolated deliverable with a hard extraction or target requirement. |
| **An Obelisk language** | Gives users a direct way to declare the permitted operations and consequences and ask what can be forgotten. | Frontend meaning, diagnostics, versioning and conformance become product obligations. | Build a small typed contract now. Add standalone syntax only where users need it. It can sit above any of the first three stacks. |

The evidence for each ecosystem and the limits of transfer are in [Sources](Sources.md). Only Lean, Swift and Rust were timed. In particular, the case for a Rust host is an engineering judgment about deployment and integration. No production host comparison was made.

## What changed the decision

The [matched tests](Methods.md) make speed an insufficient argument for a rewrite. The signed-word workload took about 27–28 ms in all three optimized implementations. An alternative Lean formulation took 515 ms. A second workload involving repeated table reads took 64 ms in Lean, 22 in Swift and 21 in Rust. When the existing Swift arithmetic was specialized for 64 cells it became very cheap in memory, yet full-request median paired savings for a 1,024-factor product were just 0.184 ms. Reusing the existing server made a larger difference on these workloads. It reduced the median for that request from 52.37 to 10.82 ms. The force example still took 56.52 ms on the warm path. This is where to profile search. A client already using a persistent server has no further startup saving to collect.

There is an even stronger distinction. A program can implement exactly the requested function in every language and still forget the wrong thing. A [four-state example](permission.request.json) collapses to one state under constant visible output. Once authorization is visible the minimum becomes two. The [Lean proof](Probe.lean) and [native receipt](permission.result.json) agree on the distinction. A compiler that always lets the caller omit permissions silently changes the interface.

## What a programmer would express

The following is proposed notation. No new parser was installed.

```text
component Approval
    state target in {v1, v2}
    state approved in {none, v1, v2}
    admit all
    action select(v)  sets target = v
    action approve    sets approved = target
    action revoke     sets approved = none
    observe may_execute = (approved == target)
    observe enabled_actions
    preserve every finite action sequence
    minimize retained states
```

All four concrete actions are enabled. A programmer proposing a single permission bit should receive two presently denied states, (v1,none) and (v1,v2), and the one-action separator select(v2). The six-state replacement is optimal, at three fixed-length bits. The tested [certificate](shared.json) uses four shared observation tests. Keeping an invisible approver identity extends the source to ten states and can still yield six classes. The [two-person rule control](../language.log) restores ten. That is the feature worth building.

The practical first frontend is a typed Lean structure plus a versioned data format an external client can emit. Trusted theorem authors can use Lean syntax. An outside client should send data with a closed operation set. Keep an interpreted example beside the normalized table so an author can spot a miscompiled rule. Avoid a new general-purpose VM and a parser on day one. A fixed table interpreter already executes finite contracts.

## What crosses the boundary

**Source record.** Domain, admitted states or initial states and reachability rule, observable output, enabled actions, refusal behavior, action order, composition contexts, arithmetic and work limits. If probabilistic, supply transition and observation laws and how error is measured. If quantum, give a basis, exact phase conventions, allowed instruments and calibrations. Distinguish exact from approximate answers by result type.

**Candidate.** A normalized transition table with a state map, representatives, observation decoder and a shared family of distinguishing tests. The producer can be Swift today, Rust tomorrow, or a search heuristic. Binary composition requires contexts on both sides. Include target observability in the record if preserving the target is required. In [Finite.swift](../../obelisk-core/Sources/Finite.swift#L205), the target is queried separately from the observation-preserving partition.

**Checker.** Verify domain and representation bounds, all actual classes attained, output and permission preservation, commutation at every admitted step, and distinct signatures on retained states. Check the source digest and semantic version. Verify the actual executable table or check decoding to the table against the format. Clearly distinguish successful replay, semantic certification, minimum-state certification and resource exhaustion. For a lower bound on *probe count*, a certificate for minimum *states* is insufficient.

**Host.** A persistent worker for each trust domain. A versioned stdin/stdout pipe or immutable checked artifact keeps the first interface small. Record declared inputs and nondeterministic outcomes needed for a permitted replay. Keep an external audit trail separate from the state an expression may read. A total retention rule can conflict with privacy and with the proposed compaction law. Explicitly decide the visibility of logs, refusal, timeouts and scheduling. Use a process or VM with restricted I/O for genuinely untrusted bodies. The ownership model of the host cannot decide the physical communication policy.

## Coverage by mathematical domain

| Operations | Best immediate treatment | What remains to establish |
|---|---|---|
| frame, word, boolean, comparison | Keep Lean law definitions and Swift reference. Use packed lanes for dense internal composition when measured. | Maintain order, phase, length and crossing conventions. Prove each optimized implementation or check its results. |
| finite, apply | Put the contract, reference interpreter and verifier in Lean. Use a searcher to propose reductions. | Tie decoder bytes to the checked table. Include both argument positions for composition. Check the enlarged interface on every contract change. |
| quantum, operator, links, dynamics | Keep exact Gaussian-rational and stochastic paths. Give approximate numerical backends explicit error contracts. | [Arithmetic.swift](../../obelisk-core/Sources/Arithmetic.swift) rejects intermediate overflow. Arbitrary precision can change which inputs succeed. Two indistinguishable calibrations can behave differently in a [later controlled test](../../../obelisk-v7/ObeliskV6/Analysis/Record/Realization.lean#L103). |
| projective, interpolate, orthogonality | Keep the existing finite and rational presentations. | Preserve poles, infinity, the domain of allowed slopes and the supplied automaton. No inference to arbitrary infinite test families. |
| force_compile, force_graph, phase_fold, sat, group_curvature | Benchmark each separately. Rust is a reasonable candidate for a measured hot kernel. | Infeasibility, exact counts, orbit or group applicability and a satisfying assignment require different evidence. Preserve resource errors and witness checks. Width and branch order can dominate language choice. |

## Where the guarantees stop

The [general result](Probe.lean#L10) handles deterministic components. The [v7 network theorem](../../../obelisk-v7/core/Obelisk/Readings/Dynamics/Interface.lean#L251) assumes faithful component implementations, the same routing function and previous-step observations. [Instantaneous feedback breaks the inference](../../../obelisk-v7/core/Obelisk/Readings/Dynamics/Interface.lean#L281). Asynchronous delivery needs its own model of scheduling and queues. The proof supplies no blanket equivalence for statistical samples of an LLM, noisy dynamics, arbitrary adaptive measurements, exact memory in bytes, or physical isolation.

The [historical artifact](../README.md) tested a small Rust caller and Lean tables. The new Lean theorem certifies the mathematical predicate. The Python checker and Swift timing variant are research artifacts. No production migration, independent compiler correctness proof or universal language superiority claim is included.
