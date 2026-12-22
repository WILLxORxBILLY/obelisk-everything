# The Core program and its packaged copies

I ran nothing. All of it is AI-written. Claim ids are in brackets.

## What this code is and its dates

Obelisk Core is one small Swift program for Apple-silicon Macs, about 1,950 lines at first. It is an exact calculator with a fixed menu of operations, driven by Claude Code as a local tool server [001, 003, 036]. Every zip entry is dated 2026-12-13. There is no git history and no changelog.

## What it takes in and gives out

- **Entry.** `main()`, `Sources/main.swift` line 111, takes one word: `serve`, `run`, `schema` or `config` [002].
- **In.** One JSON object: a list of steps, each an operation name plus data. A step may read earlier results [004].
- **Out.** The chosen results and a SHA-256 receipt. `execute()`, `Compiler.swift` line 66, runs the request twice and refuses to answer if the runs differ [005].
- **Recovery** is the `finite` operation, `Finite.swift` line 205. In: `records`, `targets`, optional `probes`, `actions`, `table`. Out: a decoder or a colliding pair of rows; a smallest probe set; a "memory" quotient [006, 007, 008].

## General or fixed

General, inside size limits. `finite` takes any table of up to 512 rows with any JSON values and up to 12 candidate probes [009, 010, 012]. The examples are plain request files, not presets [013]. The program reads no prose [011].

## The six steps and four questions in the code

| Item | Where in Core |
|---|---|
| 1. What is admissible | No function. The rows the caller lists [014]. |
| 2. What survives observation | The `records` list; `classes()`, `Finite.swift` lines 4, 210 [015]. |
| 3. Find two that collide | `collision()`, line 20 [016]. |
| 4. Disagree on something required | Same function, line 24 [016]. |
| 5. Least additional distinction | `protection()`, line 156. It picks a smallest subset of probes the caller supplied. It invents none [017, 019]. |
| 6. Repeat after composition | `closePartition()`, line 195, then one more collision test, line 236. The repair is not re-run [020, 021]. |
| What is forced? | Not in 1.0.0. Later, a `forced` field for graph colouring only [023]. |
| What is supplied? | Not in this code. README prose only [024, 025]. |
| Minimum repair? | `protection()` output: `minimum`, `optimal_count`, `probes`, `decoder` [018]. |
| Next irreducible reduction? | Not in this code [024, 070]. |

Nothing loops over these steps. `execute()` runs the listed steps once, in order [022].

## Other machinery

- **Sign kernel.** Two moves on a (position, mark) pair. Their "crossing" is AND; "other" is XOR [026, 027]. One Lean file proves the laws [034].
- **comparison.** "Otherness" terms from a symmetric yes/no table [028].
- **quantum.** Exact-fraction states, channels and readout. It can label a remainder exterior, interior, apex or boundary [029, 030].
- **dynamics.** Exact transition matrices, what is visible over time, a "sandwich defect" [031].
- **sat.** An exact formula counter by branching with reuse [032].
- **orthogonality.** Eventual agreement, only for a supplied finite-state description [033]. A macOS sandbox denies network and writes [035].

## Versions

| Copy | Swift files | Last entry, 12-13 | What differs |
|---|---|---|---|
| Core-1.0.0 | 9 | 12:22 | 14 operations. |
| Frozen-1.0.0 | 9 | same | Byte-identical zip [044]. |
| Self-Replay-1.0.0 | 9 | 12:39 | Adds 23 saved request/result pairs [044]. |
| Original-Complexity-Replay | 9 | 12:45 | Adds 133 pairs on 4,161 tiny formulas [045]. |
| Native-Force | 11 | 13:22 | Adds `force_compile`, `force_graph`, `phase_fold` [038]. |
| Curvature = `earlier/obelisk-core` | 12 | 13:57 | Adds `group_curvature`. |

The three added files:

1. `ForceGraph.swift`: a plain three-colouring search on a graph [039].
2. `PhaseFold.swift`: an exact count of three-colourings, split along a tree. It also turns a 3-literal formula into that colouring question [040].
3. `GroupCurvature.swift`: tests whether a Latin table is a group table, then applies a known theorem. Its "curvature" numbers are fixed constants picked by one yes/no [041, 042].

All three builds still say version 1.0.0 [037, 043].

**Also under apps-and-tools:** top-level `obelisk-core` and `obelisk-core 2` to `7` (documents and proofs, no source) [050]; `obelisk-3d-01a288d0` (notes for a 3D viewer; the viewer is absent) [066]; `obelisk-self-study` (the older Python tool examining its own probe search) [067]; `obelisk-local` (documents and Lean files of a separate 84-tool Python program; zips present only as hashes) [068].

## Could it run

Only on an Apple-silicon Mac with macOS 15 or later [047]. The binaries are in the zips and match their checksums. Building needs Swift 6.3 and no outside libraries [048]. Tests need Node, clang and Lean [049]. Six of eight top-level replay folders lack the request and result files their READMEs cite [051, 052]. I judge the 12-file build complete for the right Mac. Untested.

## What its own text says the algorithm is

- "Compile and evaluate a deterministic Obelisk graph from the binary exchange and sign." [053]
- "The mathematical core is the binary exchange of position and a conditional exchange of the sign mark." [054]
- "Compute an exact answer, a collision, a conditional result or a bounded refusal." [055]
- The provenance note attributes to the user: "the axiom is the algebra. y = binary x sign" [056]. It says recovery "by collision and factorization" came from v6 [057].

The six-step text and the four questions appear nowhere in this scope [024].

## Conflicts

- **With the account.** Its sentence about Core is nearly the README's row for `finite`, and the code does those three things [058]. But the repair is a smallest *set* of supplied probes, possibly not unique [017, 018]. If they fail, Core stops [019].
- Core is not "one test, run in a loop". It is a menu; the caller orders the steps [022, 062].
- Core has no `.obl` reader and none of `input`, `other`, `change`, `recover(record, query)`. My scope holds no `.obl` files [063].
- **Inside the package.** Three different programs share one release string, which is hashed into the receipt. A receipt cannot say which build made it [064].
- The notes say the solvers blow up on small families and settle nothing about P versus NP [059, 060, 061, 065].

## What I did not read

The binaries. Most of the 156 saved request/result pairs (two sampled). `Quantum.swift`, `Projective.swift`, `Arithmetic.swift`, `Wire.swift` beyond outlines. The middle of `PhaseFold.swift`. Most of `tests/check.mjs`; both `generate.mjs`. Lean file bodies. Twenty of 22 obelisk-local documents. Self-study result files.
