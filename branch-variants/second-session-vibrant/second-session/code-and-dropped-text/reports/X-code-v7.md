# X-code-v7: CANON.md, its tools and what is here of the v7 source

## What this code is and its dates

Three things are in scope (416 distinct files).

- **A v7 excerpt of 9 files** in the foundations repo (`sources/obelisk-v7/`): `CANON.md`, seven Lean files and one Python file. The files carry no dates. `CANON.md` cites `ledgers/dec17.md`, so I infer 17 December or later.
- **`obelisk-v7-ship`**: a release repository. Its manifest is dated 2026-12-17; bundle members are dated 17 and 18 December. It holds nine papers, four Lean packages (`palomar/`), the tool `lean-vacuity-guard` and 21 referee reports.
- **The wave 8 dossier** (21 and 22 December): an editing archive for those nine papers.

The v7 source tree is not here. Nor is v7's `tools/obelisk`; the only `tools/obelisk` in the collection is the v6 one.

## What it takes in and gives out

- `CANON.md` is a guide for AI sessions, not a program. It names commands to run on the Mac.
- `Recovery.lean:7` is a theorem. It takes any reading function and any target function. It says a decoder exists exactly when equal readings always give equal targets.
- `engine/emergence/check.py` (`main`, line 993) takes no input. It runs 18 built-in checks and one imported one, then prints pass or fail.
- `lean_vacuity_guard/cli.py:40` (`main`) takes a path to Lean files. It prints a JSON list of findings. Exit code 0, 1 or 2.
- `palomar/scripts/check.rb` takes nothing. It checks file layout and metadata as text.
- Paper scripts (`checks.py`) take nothing and print PASS lines.

## General or fixed

- The theorem is general: any three types, any two functions.
- The vacuity tool is general: it scans any folder. Its harness writer is a fixed template (two placeholder theorems, `comparator.py:19`).
- `check.py` is fixed: its cases are written into the code. So is the one paper script I read; the saved outputs of the others look the same.
- No program in scope accepts a table and looks for a collision.

## The six steps and four questions in the code

| Item | Where |
|---|---|
| 1. Admissible | No function. The type `X` of the theorem (`Recovery.lean:4,7`). `CANON.md:30` as an instruction. `Primitives.lean:62` uses "admissible" for a point of a cone, a different meaning. |
| 2. Survives observation | The argument `read` (`Recovery.lean:7`). No program. |
| 3. Find a collision | Not in this code. The theorem's right side says when none exists (`Recovery.lean:9`). |
| 4. Disagree on something required | The argument `target` (`Recovery.lean:9`). No program. |
| 5. Least added distinction | Not in this code. |
| 6. Repeat after composition | Not in this code. One sentence in `CANON.md:34`. |
| Four questions | `CANON.md:19–22`, text only. No function asks, checks or prints them. |
| Rule on empty theorems (`CANON.md:24`) | `detect_uninhabited` (`detectors.py:134`), `detect_lookup` (219), `detect_contradictory` (65). I infer the link. They scan text. |

A referee note (`verification/dec17-0146-all-sessions.md:110`) says a program `obelisk-core` does steps 3 and 5. That program is not in these folders. `CANON.md:57` places it outside v7, in `obelisk-v6-wt/obelisk-core`.

## Other machinery

- **Cone geometry**: `Primitives.lean` defines points, a cone, two fields and "cells".
- **Ports**: `SharedPorts.lean` and `Forms/SharedPort.lean` prove when two pairs of ports share one, as algebra.
- **Locality**: `Locality.lean` adds a Hamiltonian and proves how far nested commutators spread.
- **Games**: `PortGraph.lean` and `Hypergraph.lean` treat agents as pairs of ports and add payoffs.
- **Quantum memory**: `palomar/two-port-visibility` states a cutoff of 2d+1 steps for a six-site device.
- **Three other Lean packages**: noisy parity, small circuits, Clifford bounds.
- **Vacuity guard**: five detectors for theorems that say less than they seem to.
- **Certificates**: check scripts and JSON data per paper.
- **Dossier**: monograph, figures, an HTML explorer, diffs and indexes.

## Versions

- The eight code files of the v7 excerpt are byte-identical to the v6 repo copies (I compared hashes). A referee report says 230 copies of the theorem across four checkouts are identical.
- v6 `tools/obelisk` has `closed`, `where` and `unify`. It has no `canon` and no `unify --compiled`. So `canon` is newer than the v6 copy.
- v7-ship names its source as tag `v7.0-wave8-freeze`, commit `a8768943…`. The vacuity tool is version 0.1.0. Palomar is at commit `2849d267…`.
- The dossier rebuilt the bundles after v7-ship and split one paper into two.

## Could it run

- `check.py`: no, as copied. It imports `tomography`, which is absent here. The v6 repo has it.
- Lean excerpt: `Recovery.lean`, `Primitives.lean` and `Locality.lean` import nothing. The other four import modules that are absent.
- Palomar: needs Lean 4.36.0 and Mathlib. Not built here.
- Vacuity guard: standard library only, 32 test functions.
- Paper scripts: several need numpy.
- `tools.obelisk canon`, `obelisk-core` and `obelisk-local`: cannot run from this collection's v7 material. Only a two-line launcher stub and a README sit beside the excerpt.

## What its own text says the algorithm is

- `CANON.md:15–17`: "Assumption stripping and collision loop … Every result must answer four questions in order."
- `CANON.md:34`: "Exhibit a collision, prove what every adequate refinement must separate, and give an attaining decoder at the minimum cost under the stated rules."
- `Recovery.lean:2`: "a target is recovered from a reading exactly when it is constant on the reading's fibres".
- Referee note, 17 December: "test whether a requested answer is constant on each class of cases with the same available record."

## Conflicts

- The account says every run ends with four answers. `CANON.md` says every *result* must answer them. It is a rule for written work. Nothing here prints them.
- The six-step text is in none of these files.
- The account's sentence about Core comes from a referee note, not from code in scope.
- Saved outputs of `canon` show a word search over three documents. It enforces nothing.
- A referee check found five v7 modules "derived from recovery" only call the theorem once to rename a result.
- The referee note says the outputs show what must be supplied, not that it is forced.
- Of 23 files `CANON.md` links to, 15 are nowhere in the collection.
- The v7-ship README says all nine papers have check scripts. `parity-wyner` has none.

## What I did not read

PDFs, paper text, most Lean proof bodies. Seventeen of the 21 referee reports. The monograph and most dossier chapters. The explorer's code. Certificate data. All but one paper script. Parts of the vacuity tool (`scan.py`, `rational.py`, `graph.py`) and its tests. Outside scope and only glanced at: the v7 `WALL.md`, `OPEN.md` and `STATUS.md` under `4-outside-problems`, the v6 tools, the `obelisk-core` README.
