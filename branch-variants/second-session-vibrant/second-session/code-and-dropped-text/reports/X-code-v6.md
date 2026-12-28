# X-code-v6 — v6: the proof base and its engine code

## What this code is and its dates

`2-core-and-proofs/20261222-repo-obelisk-v6/` is a Lean 4 proof repository with a Python "engine" beside it. 2,367 files: 1,646 Lean, 273 Python (186 under `engine/`), 198 JSON certificates. No `.obl` file. No `CANON.md`.

Its subject is geometry and physics: "a metric-free model of the boundary between two fields" (README). It is not a program for the test.

Dates. The README's results section is headed 11 December 2026. `THEORY.md` says "As of 15 December 2026" at commit `ceac581`. The collection log gives the last main commit as 2026-12-15. So it is after 26 November and before the 18 December text the account quotes. Parts are older: `Recovery.lean` was carried unchanged from obelisk-v5 (commit `cfbdb4f`, date not given).

## What it takes in and gives out

There is no entry point that takes a table of cases and a record.

- The one command is `bash scripts/check.sh` (really `tools/check.sh`). It takes nothing. It builds the Lean, reruns six engine check scripts (`tools/check.sh` lines 64–69) and prints `check: ALL PASSED`.
- `python3 -m tools.obelisk <command>` is a build-and-gate tool.
- Engine scripts take at most a lattice size. `engine/arena/evaluate.py` (line 310) prints a table: host by host, "tie" or "separates".

## General or fixed

The Lean theorems are general. `recovery_iff_constant_on_fibres` holds for any types `X Y Z` and any two functions.

The programs are fixed. The arena's colliding pair is two constants, `PREP_I` and `PREP_II` (`evaluate.py` lines 25–26), run on eight built-in hosts (`hosts.py` line 159). Nothing searches for a pair.

The earlier reader's finding holds. I searched the 1,820 function definitions under `engine/` by keywords in their names and arguments. No function takes a table and a record and returns a colliding pair. The nearest is `coarsest(states, obs, ops)` in `engine/dynamics/consolidation.py` (line 28). Its shape is general: states, an observation and steps, refined to a fixed point. But it returns only the number of classes (line 35), and it is called only on built-in four-distinction states (lines 69–80).

## The six steps and four questions in the code

| Item | In v6 |
|---|---|
| 1. What is admissible | Fixed rule, not an input: `TwoSetpointAdmissible`, `core/Obelisk/Primitives.lean:62`. For state machines: `Component.allowed`, `Interface.lean:56`. |
| 2. What survives observation | An argument of theorems: `read` in `Recovery.lean:7`; `Component.view`, `Interface.lean:68`. In the engine: `pooled`, `evaluate.py:48`. |
| 3. Find two that collide | Not computed. Proved by hand for fixed pairs: `setpoint_pairing_without_labels`, `SetpointPairing.lean:70`; `fourBin_paired_pooled_witness`, `Counterexamples.lean:43`. Linear version: `blind(L, R)`, `observe.py:85`, gives the dimension of what is never seen. |
| 4. Do they disagree on something required | As a statement: `recovery_iff_constant_on_fibres`, `Recovery.lean:7`; `snapshot_cannot_predict`, `Obstructions.lean:234`. No program. |
| 5. Least extra distinction | As an existence theorem: `shortest_replay`, `Interface.lean:340`. Fixed case: `check_endpoint_rank`, `interval_read.py:26`, counts the extra measurements needed. |
| 6. Repeat after composition | As theorems: `compose_valid` (`Interface.lean:197`), `network_valid` (`:231`), `extension_iff` (`:290`). The only loop is inside `coarsest`. |
| What is forced? | The words occur once, as a heading in a Lean comment about cut entropy (`CutBits.lean:14`). Not an output. |
| What is supplied? | Not in this code. |
| What is the minimum repair? | Not in this code. |
| What is the next irreducible reduction? | Not in this code. |

## Other machinery

- `core/Obelisk/`: the locked geometry (`Primitives.lean`) and theorems about it, Lean core only.
- `core/ObeliskV6/`: cocycles, fusion rules, "sandwich" data, and bridges to the geometry.
- `ObeliskV6/Analysis/`: real analysis on Mathlib — entropy, memory, games, tunnelling.
- `engine/arena`: exact-fraction transport on built-in lattices; asks whether a pooled reading ever tells two preparations apart.
- `engine/memory`: certificates for the memory cost of four fixed preparations. "Computer-assisted … not Lean proofs."
- `engine/games`, `dynamics`, `information`, `sandwich`, `emergence`: exact checks of specific Lean results, each with a null control.
- `engine/unitary`, `seam`: numerical physics simulators (numpy, scipy, mpmath).
- `archive/`: the Lean of obelisk v1 and v3.
- `tools/`, `scripts/`: the gate and its checks.

The engine re-checks numbers the Lean results rest on and runs rivals against them. AGENTS.md lists "the exact engine" among the checkers.

## Versions

One copy in scope. README: 11 December. THEORY.md: 15 December, 12,016 theorems. `WALL.md` counts 12,204, so the tree is a little later than THEORY.md (I infer). Carried-in parts name their source: v5 `cfbdb4f`, v1, v3.

## Could it run

By reading only. The Lean build needs Lean 4.36.0 and downloads Physlib and Mathlib. The core package needs only Lean. The six gate checks use the Python standard library, and the files they name are present. `engine/unitary` and `seam` need numpy, scipy, mpmath. The gate script calls `git rev-parse` (line 28); this copy has no `.git`, so I infer the full gate stops there. Thirteen unit tests exist, all in `engine/unitary`.

## What its own text says the algorithm is

It names no algorithm. README: "Obelisk is a metric-free model of the boundary between two fields, built as the boundary of a SymTFT sandwich". THEORY.md: "It starts from four distinctions (is, is not; both, neither) and two dualities". `Recovery.lean`: "a target is recovered from a reading exactly when it is constant on the reading's fibres". `Interface.lean` says of its own quotient results: "Everything in this module is classical".

## Conflicts

- The account's test is present in v6 as proved statements, not as a program. `Recovery.lean` is one 19-line theorem. Its decoder is made with `Classical.choose`. It says when recovery is possible. It finds nothing.
- The account's "smallest observation-preserving quotient" matches THEORY.md's "coarsest observation-preserving quotient" (corollary C82). There it is about state machines and action words, and the file credits Myhill–Nerode and Hopcroft.
- v6's only `recover` function (`interval_read.py:20`) is unrelated to `recover(record, query)`.
- v6's only mention of `.obl` (OPEN.md:2743) says the `.obl` draft's own Lean "does not compile (32 errors under Lean 4.36)".
- No Core program, no 32-word language, no four-answer output.

This does not refute the account. v6 is an earlier, different body of work. It holds the criterion and the composition theorems as proofs.

## What I did not read

I read `Recovery.lean`, `consolidation.py` and the README in full; most of `Interface.lean`, `interval_read.py` and `tools/check.sh`; and the headers of about fifteen other Lean modules, the seven top-level engine READMEs and the heads of the check scripts. I searched every file by phrase. I did not read the other ~1,630 Lean files, `WALL.md` (6 MB), most of `OPEN.md` and `THEORY.md`, the bodies of most engine scripts, the JSON certificates, `research/`, `blueprint/` or `archive/`. I ran nothing from the collection.
