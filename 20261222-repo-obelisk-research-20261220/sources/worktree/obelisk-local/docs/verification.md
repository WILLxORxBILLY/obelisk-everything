# Verification and provenance

## Version 1.5.0

The installed suite passed 147 tests, including the MCP examples for all 72 tools. Each of 62 prior data calculation examples produced the same canonical answer as 1.4. The comparison excluded the Lean, study, native and research lookup families, which have separate checks. The embedded source archives and the quantum, memory, composition, dynamics, duality and stage modules were byte-identical to 1.4. Recovery, charge, signed panel and Pauli multiplication paths now share the algebra checks.

[Core verification](../tests/test_core.py) checks all one-cell signed products against independent complex matrices, every triple for associativity, all 1,099 symmetric zero-diagonal comparison tables on one through five names, the published 44 supports, compressed transitions, malformed decisions, tampering and replay disagreement. [Self-composition](core-results.tsv) checks all 256 products under four records. Reproduce it with the [local script](../scripts/check_core.py). The original two-sided experiment is compared against 1.4 with only the version removed. Its failed generalization and escape witnesses remain in the results.

The [offline build](../scripts/build_logic.py) compiles 28 original sources with the pinned Lean and existing dependencies in a temporary directory. The [source inventory](extension-access.tsv) gives each source hash. [Kernel receipts](logic-checks.tsv) are from separate checks through the installed interface. These checks cover those Lean declarations. The numerical implementations have separate tests.

## Version 1.4.0

The installed test suite passed 138 tests. It checks the local MCP server, boundary refusals, the packaged source hashes, selected original function bodies, all two-state disagreement automata, small exact counts, and a regression pair with opposite answers. The [new experiments](self-study.md) include intentional counterexamples and two failures under the original search budget. The [escape request](../examples/duality_escape.json) reproduces the eleven-test collision.

The [extension inventory](extension-access.tsv) has separate hashes for the packaged contents. The old source archive, recovery, charges, quantum, memory, composition and dynamics module files matched release 1.3.0 byte for byte. Four fresh kernel checks used the installed isolated launcher. The following reports are recorded evidence. Request a new check on the relevant machine if needed.

### minimum-recovery/asymptotic/Asymptotic.lean

```text
'Asymptotic.diagonal' depends on axioms: [propext, Quot.sound]
'Asymptotic.finite_sound' depends on axioms: [propext, Classical.choice, Quot.sound]
'Asymptotic.prefix_panel' depends on axioms: [propext, Quot.sound]
'Asymptotic.escape' depends on axioms: [propext, Classical.choice, Quot.sound]
'Asymptotic.closure' depends on axioms: [propext, Classical.choice, Quot.sound]
'Asymptotic.classes' depends on axioms: [propext, Classical.choice, Quot.sound]
True.intro : True
```

### one-law/Other.lean

```text
'OneLaw.model' depends on axioms: [propext, choice, Quot.sound]
'OneLaw.sentence_iff' depends on axioms: [propext, choice, Quot.sound]
'OneLaw.on_slots' depends on axioms: [propext, choice, Quot.sound]
'OneLaw.within_slot' depends on axioms: [propext, choice, Quot.sound]
'OneLaw.loop' depends on axioms: [propext, choice, Quot.sound]
'OneLaw.law_iff_loop' depends on axioms: [propext, choice, Quot.sound]
'OneLaw.columns' depends on axioms: [propext, choice, Quot.sound]
'OneLaw.unique_difference' depends on axioms: [propext, choice, Quot.sound]
'OneLaw.law_iff_anticommute' depends on axioms: [propext, choice, Quot.sound]
'OneLaw.lines' depends on axioms: [propext, choice, Quot.sound]
'OneLaw.distinctions' depends on axioms: [propext, choice, Quot.sound]
'OneLaw.actions' depends on axioms: [propext, choice, Quot.sound]
'ObeliskV6.Forms.HarmonicQuadruple.swaps_realised' depends on axioms: [propext, choice, Quot.sound]
'OneLaw.invariant' depends on axioms: [propext, choice, Quot.sound]
'OneLaw.interface' depends on axioms: [propext, choice, Quot.sound]
'OneLaw.cell' depends on axioms: [propext, choice, Quot.sound]
'ObeliskV6.Bridges.FormBoundary.vertical_is_hmax' depends on axioms: [propext, choice, Quot.sound]
'ObeliskV6.Bridges.FormBoundary.radial_is_level_boundary' depends on axioms: [propext, choice, Quot.sound]
'OneLaw.reduction' depends on axioms: [propext, choice, Quot.sound]
True.intro : True
```

### minimum-recovery/calculus/Calculus.lean

```text
'LogicOfSigns.signed_and' depends on axioms: [propext, Classical.choice, Quot.sound]
'LogicOfSigns.finite_support' depends on axioms: [propext, Classical.choice, Quot.sound]
'LogicOfSigns.completeness' depends on axioms: [propext, Classical.choice, Quot.sound]
'LogicOfSigns.proof_or_collision' depends on axioms: [propext, Classical.choice, Quot.sound]
True.intro : True
```

### minimum-recovery/calculus/Limit.lean

```text
'LogicOfSigns.no_and' depends on axioms: [propext, Classical.choice, Quot.sound]
'LogicOfSigns.stream_complete' depends on axioms: [propext, Classical.choice, Quot.sound]
'LogicOfSigns.obstruction' depends on axioms: [propext, Classical.choice, Quot.sound]
'LogicOfSigns.movement_iff' depends on axioms: [propext, Classical.choice, Quot.sound]
'LogicOfSigns.three_marks' depends on axioms: [propext, Classical.choice, Quot.sound]
'LogicOfSigns.three_suffice' depends on axioms: [propext, Classical.choice, Quot.sound]
True.intro : True
```

## Previous releases

## Reproduce the checks

Run the commands below from the installed directory. Claude has corresponding scoped calculation tools. It has no general command runner.

| Command | Scope |
|---|---|
| `./scripts/test.sh` | Reinstall from the lock, run the Python and sandbox tests and call every example through an official MCP client |
| `uv audit --locked --no-dev` | Query public package advisories for the runtime dependencies. This step needs the network |
| `sh proofs/check.sh` | Lean 4.36.0 kernel check of the recovery criterion, finite verifier, binary repairs and the original 44 support tables |
| `.runtime/bin/python -I -B proofs/check_case.py < examples/finite_model.json` | Optional local Lean verification of a new explicit finite support |
| `.runtime/bin/python -I -B scripts/replay_native.py` | Run ten original v6 engine checks from the pinned archive on macOS |
| `.runtime/bin/python -I -B scripts/audit_presets.py` | Check the 234 source mappings, fixed paths and literal patch targets |
| `.runtime/bin/python -I -B scripts/check_studies.py` | Query the 184 source contracts and run each example over MCP. Missing inputs or runner errors fail the audit. The process column records scientific failures separately |
| `.runtime/bin/python -I -B scripts/check_problems.py` | Query every input contract, run two different datasets for each job ID over MCP and print TSV evidence. Additional job IDs on the command line restrict the check |
| `.runtime/bin/python -I -B scripts/check_variants.py` | Compare second inputs in process, skipping duplicate method, function and example combinations |
| `.runtime/bin/python -I -B scripts/check_replays.py` | Exercise all 184 jobs and print TSV evidence. Returns nonzero if any job fails, including historical negative results |
| `.runtime/bin/python -I -B scripts/inventory.py` | Compare entrypoint hashes with the ledger and regenerate the file index |
| `(cd research && shasum -a 256 -c SHA256SUMS)` | Check the source snapshot |

The original development Mac shares its Lean build budget with the v6 research checkout. Serialize Lean checks with any other local builds. The standalone proofs use Lean core only and write compilation products into temporary directories. A fresh Lean installation may need to fetch the pinned toolchain before offline use.

## Version 1.3.0

The [source ledger](studies.tsv) records one installed MCP example per job. Every example reported its requested fields applied. Of 184 processes, 146 exited zero and 38 exited nonzero. Under `research/` alone the totals were 30 and eight respectively. The [guide](studies.md#which-new-input-examples-stopped) identifies each stopped calculation. Two rows were refreshed after revising numerical input sites in the level-space search and analysis. Output hashes include timing and can change. The input hashes use the values object with the package's compact JSON encoding.

The [input index](study_inputs.tsv) contains 395 data or setting fields and 1,240 invocation controls across the job IDs. Shared helpers contribute multiple entries. This is a static inventory. The audit did not exercise every control, branch or input combination. The [builder](../scripts/build_studies.py) checks the ordered job list, staged digests and individual instrumentation syntax. Its generated catalogue is included in the wheel.

[Regression tests](../tests/test_studies.py) compare the full arena cut and CHSH output with native replay at matching settings, check an independent variation of a seam temperature against an edited invocation, exercise sparse complex inputs to all seven level-space searches, and pass a basis directly into LS5 analysis. They also test a null GT cochain, an unreached invocation, tampering, invalid data and disallowed controls. The setup retains the existing scientific runtime dependencies and both macOS sandbox profiles.

## Version 1.2.0

[New-input ledger](problems.tsv) covers 184 job IDs and 102 named methods. For each ID the installed MCP server returned the expected example. The test executed that example and a [second input](../scripts/check_variants.py) through `problem_run`. All 368 calls completed. For every ID the two result objects differed. Each input digest hashes the JSON encoding of job and data with sorted keys using Python's default separators. The ledger sorts rows by job. Several studies share a method. A changed result shows sensitivity on that pair, without establishing equivalence to all steps in the historical script.

The suite checks strict schemas and rejection of undeclared options for every job. Additional checks include invalid flow references, resource limits after expansion, attempted replay and proof steps, private labels in Lean batches, malformed polynomial terms, swapped and unchanged memory gates, arbitrary graph and lattice data, and numerical and exact reference values. The four-ring example with affine weights 4 + t × (−3,−1,1,3) isolated the nonzero crossing between 1608432/2495639 and 1465799/2274330 with the joint nonvanishing check satisfied. The [stationary example](../examples/problem_peak.json) verified both local orientations for a new product. The December 13, 2026 audit of the unchanged ten locked runtime dependencies reported no known vulnerabilities at the time of the check.

The historical replay ledger below is preserved. The preset audit and inventory verify the source hashes. The 368 new calculations exercise the data interfaces and do not rerun historical campaigns.

## Version 1.1.0

The [coverage report](coverage.md) and [ledger](replays.tsv) record the original calculations and the three negative outcomes. Claude Code reported 50 tools connected in a control-only handshake using the restricted launcher settings, an empty client profile and a disabled model endpoint. No hosted inference was needed. The official Python MCP client exercised all 54 example requests, including a Lean guard file and an actual original job. The 86 tests include archive integrity and pagination, strict input rejection, private scratch containment, missing or invalid proof inputs, reported scientific failure and proof graph checks. The locked runtime audit on 13 December 2026 found no known vulnerabilities in ten third-party packages. This is a point-in-time check.

## What was checked for version 1.0.0

* A clean non-editable CPython 3.12 runtime exposes 24 tools. Claude Code reported 24 connected tools during a control-only handshake. The official MCP Python client called all 27 example requests against the configured executable. The connection check did not ask a hosted model to reason about the problem.
* The test suite covers all 44 original joint supports (391 source rows, 18 recoveries and 26 collisions), independent brute-force comparisons for charge algebra and probe selection, finite state refinement, common cuts and composition, and quantum and dynamics controls. The native divider comparison includes 80 pairs of times. The two native transport comparisons cover the exact sections of the n=4 and n=8 certificates.
* The security tests exercise denied file reads, file creation, an unrelated executable and local socket binding under the installed macOS profile. They also test sanitized worker failures, forbidden fields, JSON framing, limits, schema validity and method restrictions.
* The locked runtime audit reported no known vulnerabilities among eight third-party packages when run on 13 December 2026. A point-in-time advisory check cannot establish future safety.

## Proof boundary

[Recovery.lean](../proofs/Obelisk/Recovery.lean) is the original v6 file. [Otherness.lean](../proofs/Otherness.lean) extracts the definition in Cohen and the finite audit and repair theorems from the Otherness study, replacing two Mathlib proof conveniences with Lean core derivations. [Trials.lean](../proofs/Trials.lean) is the original table source. Python constructs the joint supports. Lean checks the verdicts on those supports. The packaged [generator](../proofs/cases.py) is historical source and writes output files when run. The copy used for checking generated them in a separate staging directory containing a fresh/ subdirectory.

For a new problem, the optional proof script accepts a recovery, finite_model or analyze request. It uses the current reading for analyze. The script inserts only checked nonnegative integer IDs into a fixed Lean template, with a maximum of 96 distinct pairs. It checks equality of the Boolean audit to the reported verdict. The model, labels, finite enumeration, numerical binning and IDs remain Python inputs. Collision and recovery checks both passed on new sample inputs. No arbitrary Lean text is accepted. This is a narrower assertion than verifying the Python implementation or the underlying physics.

## Research coverage

The private [snapshot](../research/obelisk-v6-source.zip) pins the local checkout at b52ee00427ee9f7ac1e694f1b616ac3aac4450c8 and keeps a separate supplemental source tree. It includes 2,282 Git files plus 63 supplemental files and a manifest. This is a reproducible local revision. Later remote work, session histories, private assistant settings and future work are outside the snapshot. The [snapshot builder](../scripts/snapshot.py) records selection and provenance. It is a maintainer utility requiring the original layout.

The installation stages the existing checked live Lean cache. All 153 archive modules and 52 distinct supplemental modules were compiled for this package. The full live dependency graph was not rebuilt from scratch. Separate calls verified the recovery theorem, the finite supports, archived declarations and the combined archive guard lists. Verification and model scope are described in the [kernel guide](kernel.md).
