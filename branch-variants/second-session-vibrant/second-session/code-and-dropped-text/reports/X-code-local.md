# X-code-local: obelisk-local, the package made so an AI can run Obelisk on a Mac

## What this code is and its dates

`3-studies/apps-and-tools/earlier/obelisk-local/` is a Python package, version 1.6.0. It lets an AI client (Claude Code) call Obelisk calculations as named tools. It reads as AI-written. No file carries a date. Its notes give one date, 13 December 2026, for versions 1.0.0 to 1.2.0, and its lock file lists a library uploaded that day. I infer all seven versions were made on or just after 2026-12-13. Three other files match by name only: a launcher copy, an unrelated "Local Reversal" study (2026-12-12), and a note of 2026-11-07.

## What it takes in and gives out

In: one JSON object naming a tool and its input. Out: one JSON object. Entry points: `__main__.py:10` (commands serve, list, schema, run), `server.py:97` (tool protocol over standard input and output), `__init__.py:6` (`run(tool, arguments)`). `registry.py:75` checks the input against a schema and calls the tool. Each call runs twice and must agree (`repeat.py:33`).

**The test itself is the tool `recovery`** (`recovery.py:63`, function `recover`). In: a list of records and a list of demanded answers, one per case. Out: "recovers" with a decoder, or "collision" with two row numbers; the minimum extra bits; and, if probe columns are offered, the smallest set of them that repairs it.

## General or fixed

General at the core. `recovery` takes any JSON labels, up to 512 rows. `finite_model` enumerates any small declared model (12 variables, 4096 assignments at most). `memory`, `composition`, `charges`, `quantum` and `dynamics` take any tables or matrices within size limits.

Fixed presets also exist. `native_replay` runs 184 registered original scripts by ID: "It accepts no paths, code, environment variables, or problem data." Versions 1.2 and 1.3 added routes that give those jobs new numbers (`problem_run`, `study_run`). Eight tools are fixed Obelisk models with a few parameters: `geometry`, `dynamics_host`, `dynamics_arena`, `quantum_seam`, `quantum_apex`, `quantum_ising`, `quantum_polarity`, `quantum_wave`.

## The six steps and four questions in the code

| Item | Where |
|---|---|
| 1 Admissible | An input. `finite_model` keeps assignments that pass all constraints (`model.py:141-146`). |
| 2 Survives observation | An input (`records`). `group` forms record classes (`recovery.py:19`). Quantum: rounded probabilities (`quantum.py:169`). |
| 3 Two that collide | `recover`, `recovery.py:71-75`. |
| 4 Disagree on something required | The same line, `recovery.py:73`. |
| 5 Least added distinction | `_probes`, `recovery.py:24`: smallest subset of offered probes. Counting bound at `recovery.py:85`. It never invents a probe. |
| 6 Repeat after composition | No loop. One extra pass: `analyze` refines under actions and the table, then retests (`analysis.py:60-73`), using `_refine` (`memory.py:80`). |
| What is forced? | Not by name. Nearest: verdict and decoder (`recovery.py:78`, `:96`). |
| What is supplied? | Not computed. Only fixed "scope" sentences. |
| Minimum repair? | `probe_search` (`recovery.py:101`); `core_compile` "repair" (`core.py:86-93`). |
| Next irreducible reduction? | Not in this code. |

## Other machinery

84 tools. My count of the source tables matches the README.

- **The test (3):** recovery, finite_model, analyze.
- **Signed words (13):** core_algebra, core_compile, core_apply, core_exchange; adapters core_terms, core_gram, core_interpolation, core_link_transport, core_grid, core_turn, core_beta_menu, core_krylov, core_fibonacci. `core_compile` returns decoder or collision, minimum repair and closed memory in one call.
- **Charge, geometry, game (3):** charges, geometry, two_port_game.
- **Memory (4):** memory, memory_cut, memory_copies, memory_gates. The smallest machine that keeps all future observations.
- **Composition (2):** composition, composition_trace. The smallest quotient respected by a binary table.
- **Quantum (9):** quantum, quantum_holonomy, quantum_retention, quantum_seam, quantum_apex, quantum_shadow, quantum_ising, quantum_polarity, quantum_wave. `quantum` rounds measured probabilities and feeds the same test.
- **Dynamics (3):** dynamics, dynamics_host, dynamics_arena. Can one stochastic step explain two observed times?
- **Formula studies (13):** affine_cnf, probe_sat, duality_study, joint_repair, binary_fold, endpoint_records, packet_histories, orthogonal_panel, asymptotic_orthogonality, orthogonality_stage, witness_scalar, witness_observation, witness_compiler.
- **Science (15):** science_replicator, ports, xor, boundary, cocycle, pairing, fusion, information, area, pencil, tomography, gram, parity, gluing, transport.
- **Research jobs (8):** native_jobs, native_replay, study_schema, study_run, problem_schema, problem_run, problem_flow, offline_data.
- **Sources (4):** research_search, research_read, corpus_search, corpus_run.
- **Lean (7):** lean_check, lean_trials, lean_search, lean_declaration, lean_supplement, lean_corpus_check, lean_graph. They check verdicts, not the Python.

Eleven take no problem data: native_jobs, native_replay, research_search, research_read, corpus_search, lean_search, lean_declaration, lean_supplement, lean_corpus_check, problem_schema, study_schema. The rest take caller data.

## Versions

Tool counts by the package's notes: 1.0.0, 24; 1.1, 50; 1.2, 53; 1.3, 55; 1.4, 68 (I infer); 1.5, 72; 1.6, 84. Only the 1.6.0 source is here. A stale 1.0.0 wheel sits in `dist/`. I read its file list and tool table in memory: 24 tools, matching the session answer. The seven release zips are absent; only `.sha256` files exist.

## Could it run

Not from this copy. The 279 files present all match the package's checksum list, but 39 listed files are missing: the `_native` engine folder (30 files), `_source.zip`, `_extensions.zip`, three research archives and the 1.6.0 wheel. `geometry.py:6` imports `_native` at load, so the tool table cannot load. `repeat.py:20-25` refuses any answer if a sealed file differs. The launcher needs macOS (`launcher.py:25`). Lean tools need Lean 4.36.0. Needs numpy, scipy, jsonschema, sympy, mpmath, Python 3.12. There are 20 test files with 153 tests. The core files (recovery, model, memory, composition, charges, algebra) use only the standard library; I infer they would work alone.

## What its own text says the algorithm is

- "A decoder on attained records exists exactly when every pair with equal R has equal f." (`docs/core.md`)
- "State the question, admissible cases, visible record and demanded answer." (`CLAUDE.md`, step 1 of 7)
- "To find the missing distinction, reproduce a collision using the returned row indices." (`CLAUDE.md`)
- "The original wording is “the axiom is the algebra. y = binary x sign”." (`docs/logic.md`)

## Conflicts

- No `.obl` file, no `CANON.md`, no six-step text and no four closing questions anywhere in the package. The words survive only as helper functions `other` and `change` (`algebra.py:25-35`).
- The account says one test "run in a loop". Here the test runs once per call. Nothing loops. The caller does the repeating.
- Step 5 says "derive". The code only selects among probes the caller offers, or counts bits.
- "What is supplied" is an instruction to the AI client, not a program output.
- On the user's request for arbitrary problems: the core is general, but the original research scripts stay preset-bound, with numbers-only edits.
- The package forbids complexity-class conclusions.

## What I did not read

Bodies of the 27 `input_*` files, `science*`, `duality`, `witness`, `source_vm`, `presets`, `offline`, `graph`; the data files and ledgers; most scripts and tests; most Lean; the three PDFs in the Reversal zip. I ran nothing.
