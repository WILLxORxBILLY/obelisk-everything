# Measurements and proof scope

Tested on an Apple M4, arm64 macOS, with Lean 4.36.0, Apple Swift 6.3.3 and a locally available Rust 1.91.1 compiler from the earlier substrate scratch toolchain. These measurements use a shared machine with changing load. They are reproducible comparisons of small programs. No general language ranking, energy measurement or sustained-throughput claim is justified. Timed executables used ordinary compiler optimizations. No Lake command was used. The Lean probe and executable benchmarks are distinct.

## 1. Matched compute kernels

[Lean](Bench.lean), [Rust](bench.rs), [Swift](bench.swift), [driver](run.py), [raw samples](samples.csv), [summary](times.txt). Each round launches seven executables or modes in a seeded random order. The first two rounds warm up. The 15 retained samples use clocks inside each process, omitting startup. The raw file includes whole-process time. Checksums agree across languages in every round. The driver also tests small cases independently in Python. Values are milliseconds, shown as medians and middle 50% ranges.

| Kernel | Lean | Swift | Rust |
|---|---|---|---|
| 20 million signed products, 64 cells | 28.34 (26.14–36.78) with tail recursion | 26.60 (25.45–32.77) | 27.78 (24.92–31.22) |
| Same Lean calculation with four mutable accumulators in a for loop | 514.88 (479.25–574.96) | — | — |
| Replay one shortest separating word per pair on a 512-state chain | 63.73 (54.80–69.18) | 21.70 (20.85–23.71) | 20.52 (19.94–23.30) |

The signed kernel multiplies a deterministic stream of words. The same generator, bit ordering, parity folding, phase arithmetic and checksum are used in each language. It includes generation overhead. Its final checksum is a weak comparison, supplemented by small independent controls and the earlier exhaustive one-cell products. The tail version was added after seeing the first slowdown. This is an exploratory sensitivity test. Timings alone do not diagnose a compiler. No tuning sweep was performed for any language.

The chain has one action, state i moves to min(i+1,n−1), and only n−1 returns true. For i<j, first disagreement occurs at n−1−j. Summing over pairs gives n(n−1)(n−2)/6 action symbols. Each symbol requires two transitions for literal paired replay. Array setup is included. Lean uses Nat and ordinary arrays, Swift uses Int and Rust uses usize. This is a stress case for a proposed verification strategy. The shipping Swift partition refinement does not enumerate all these replays.

## 2. Is the bottleneck actually the language?

[Swift driver](main.swift), [compiler command](layout.sh), [raw times](layout.txt), [medians](layout.log). The first variant directly compiles the unmodified SignedWord.times from the native engine. It stores two arrays of Booleans. The second converts those operands to UInt64 during each multiplication. The third starts with packed operands. The data are 1,024 generated 64-cell operands with deterministic rotated starting points over 256 batches. Same output checked at every initial prefix and every timed batch. Rotation of timing order, two warmups, then 15 samples. Median times were 130.083, 67.066 and 0.224 ms per 256 batches. The last case excludes packing. It also exploits fixed width, a specialized operation and a population count. It cannot replace the 4,096-cell API unchanged.

[End-to-end comparison](endtoend.py), [paired samples](paired.csv), [summary](e2e.log). Two temporary executables in this folder used identical build flags and sandbox policy. The only source difference was a specialization for a 64-cell product after normal decoding. Both paths still charge the same deterministic budget, serialize the same output, run the internal repeat and check the original receipt. Only two valid requests were tested. Each was first issued through the pinned launcher and checked again with its digest. Each variant matched that response byte for byte in all 37 trials. First two dropped, order randomized within each pair. Timing includes sandbox launch, complete request, and response, excluding the release launcher's shell and shasum preflight. It therefore differs from the next benchmark.

| Factors in one request | Stock median | Specialized median | Median paired saving | Faster trials |
|---|---:|---:|---:|---:|
| 1 | 10.765 ms | 10.734 ms | 0.027 ms | 19/35 |
| 1,024 | 21.957 ms | 21.754 ms | 0.184 ms | 27/35 |

This comparison supports the narrow claim that this change made little absolute difference for these wire requests. It does not identify every cost or show what a packed, resident, multi-operation engine would save. Use the [one-factor](word1.json) and [1,024-factor](word1024.json) fixtures to replay.

## 3. The currently shipped engine

[Driver](service.py), [raw timings](service.csv), [summary](service.log). The stock launcher checks the binary at every launch. Each pair compared a fresh CLI invocation with a request to one already initialized MCP process. The latter carries a JSON-RPC envelope. Each request includes the recorded digest. The complete decoded results matched. Python serialized inputs before the timer and decoded responses afterward. Fresh CLI time includes spawn and exit. Warm service time includes pipe transfer. Program initialization and one ping took 53.66 ms once. The service still evaluates every request twice. This does not benchmark repeated model calls or any other client's existing use of MCP.

21 retained pairs per input after two warmups, random within-pair order, fixed case order. Absolute values depend on host load. A client that already keeps MCP alive has already taken this gain.

| Input | Fresh run ms | Warm serve ms |
|---|---:|---:|
| Single word | 47.758 | 0.306 |
| 1,024 factors | 52.374 | 10.821 |
| Links, projective, finite examples | 36.038 | 0.921 |
| Composition | 33.453 | 0.389 |
| Dynamics | 36.580 | 0.338 |
| Force | 86.773 | 56.522 |
| Group curvature | 36.147 | 6.587 |
| Projective | 27.802 | 0.714 |
| Quantum memory | 28.783 | 0.316 |

## 4. Certificate design and where the proof ends

[Kernel proof](Probe.lean) and [axioms](proof.log). Given a deterministic component C, a replacement D and a map q, require matching output, matching permissions, and commutation with each next step. A refused action stutters. A shared list of tests on D is sufficient if their complete response signatures distinguish its distinct states. Then q(s)=q(t) exactly when s and t have equal views after every action word. Every adequate competing record must decode the q-class. For the minimum count, charge only attained states or check surjectivity of q. The result concerns a program representing every admitted state. An initial-state-only application should first restrict to its reachable part. The Lean proof uses v7's continuation and recovery results directly. Its witness predicate is independent of implementation language.

[Executable prototype](shared.py) and [its output](shared.log). A finite table checker verifies representatives, observation equality, step closure, and distinguishable signatures. Source inputs must already be well-formed total tables, with permissions included in observations when visible. This research script uses assertions and trusted local fixtures. It is not a hardened parser. The script has no kernel proof of its own correspondence to the predicate. It rejects a missing final distinction on all nontrivial examples tested, a spurious merge, and unnecessary separation. The 6-state approval example needs only the four tests empty, select v1, select v2, and approve followed by select v1 in this certificate. No minimality of the test count is claimed.

Construct a shared family by starting with the empty word. When prepending an action to a retained test separates two previously merged rows, append that test. Each such addition increases the number of classes. At convergence the relation is closed under all actions, because each prepended test is constant within the final classes. The empty word ensures immediate agreement, so induction gives agreement for every word. Conversely all retained tests are allowed words. For k attained classes this requires at most k−1 added tests. This argument is a written deduction. It bounds the number of shared nodes, not the running time of the Python producer.

On the 512-state chain, literal certificates list 130,816 pairs and 22,238,720 action symbols before traversing both sides. A shared suffix table retains the empty word and 510 prepended steps. It computes 261,120 successor lookups in the separation pass, plus signature comparisons and closure checks. The exact lookup ratio for that pass alone is about 170 to 1. Shortest counterexamples remain available separately by breadth-first search on demand. Wolfram independently evaluated the finite counts with the expression in [counts.wl](counts.wl). The generic modal-witness literature in [Sources](Sources.md) is a related approach with different objects and hypotheses.

The [native permission request](permission.request.json) and [result](permission.result.json) compare the same four physical states with two observation policies. The sole output is constant. A private bit can change, and a separate bit determines whether an update is permitted. Sending output alone yields one memory state and a collision for the permission target. Sending the permission as part of the view yields two memory states and a decoder. The distinction is in the supplied contract. The engine did what it was asked in each case.

## Reproduction

Run in this folder on the same Mac. Supply the compiler path to compile.sh through RUSTC if Rust is absent from PATH. The benchmark binaries are included. The proof uses the read-only v7 cache. Scripts regenerate local outputs. No agent bodies or external model requests are part of the timings.

```sh
sh verify.sh
sh compile.sh
python3 -IB run.py
sh layout.sh
python3 -IB endtoend.py
python3 -IB service.py
python3 -IB shared.py
```
