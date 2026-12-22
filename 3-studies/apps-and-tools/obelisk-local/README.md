# Obelisk Local

Version 1.6.0 gives Claude Code **84 local tools**. The [corpus audit](docs/corpus.md) covers all 1,910 previously source-only files and links their execution or proof status. Start with [binary × sign and the executable core](docs/logic.md). Every successful CLI and MCP call compares two executions. Use the replay receipt to compare later runs.

For the research protocols see [orthogonality and self-optimization](docs/duality.md), [experimental results](docs/self-study.md) and [coverage](docs/coverage.md). Use [study_schema and study_run](docs/studies.md) for numerical experiments inside the 184 original programs. The [source run ledger](docs/studies.tsv) gives each example's process outcome. The [input index](docs/study_inputs.tsv) lists the registered inputs with their source locations. Each program retains its scientific assumptions and checks.

## Start here

On the installed Mac, open [Open Obelisk.command](Open%20Obelisk.command) in Finder or run the following from this directory.

```sh
./start-claude
```

The launcher selects only this MCP configuration, uses Claude Code's restricted mode, disables built-in tools and supplies the [Obelisk instructions](CLAUDE.md). Leave normal approval prompts enabled. Confirm the local server named `obelisk` if Claude asks. To add the server to a different session, pass the absolute path of the generated `.mcp.json` to Claude Code with `--mcp-config`. The separate session has its own permissions.

**Run the core**

> Use core_algebra to compare XZ, ZX, J² and Y². Compile the product on the 16 signed words with core_compile. Compare which distinctions survive if we retain the two masks or just the high phase bit. Check both composition slots with core_apply. State which operations were supplied.

The [worked result](docs/logic.md) includes the reusable decision format and the scope of the original Lean proofs.

**Check the complexity construction**

> Find minimum-recovery/asymptotic in the extensions collection. Recheck lean_supplement 54. Run orthogonality_stage with variables 1, stage 12 and limit 73. Feed each returned formula to joint_repair. Compare minimum interior counts and phase modes. Explain what would have to hold at every stage to establish separation.

**Use an original research script**

> Use native_jobs to find arena_align_cut. Inspect study_schema and run study_run with sizes [5], strengths ["1/3"] and times [0.1,0.3,0.7]. Compare the smallest entries for the two hosts. Show the applied inputs, scope and any failed checks.

**Try your own inputs in Claude**

> Use Obelisk. Two states have preparations [1,0] and [0,1]. Test the identity and the swap with signed readout [1,−1]. Use problem_schema for memory_check, then problem_run and recovery. Can I infer the starting state from the final reading alone if I don't know which operation happened? Show the collision. Repeat with both operations equal to the identity.

See the [worked flow](docs/problems.md#use-the-result-in-another-calculation) for this example.

**Try a finite model**

> Use Obelisk to test whether knowing A=B and B=C determines A=C. Try labels 0 and 1, then 0, 1 and 2. Enumerate all legal triples in each model. Give me the first collision and find the smallest repair using the two adjacent XORs as candidate probes.

The first domain has 8 triples and a decoder. The second has 27 triples. The records of (0,1,0) and (0,1,2) both say “different, different” while the outer equality changes. In the second domain, keeping both adjacent XORs resolves all remaining cases. [Run the second model](examples/finite_model.json).

**Try a research question**

> Trace the dependencies of Obelisk.Ceiling.intertwined_recovers. Identify whether the recovery criterion is used in its statement or its proof. Ask Lean for both types and their axioms. Then check the three-label counterexample above with lean_check.

**Privacy.** Computation runs locally. Text and tool calls in a Claude session can reach the model provider. For sensitive problems use the offline CLI with local standard input. See [security and trust boundaries](SECURITY.md).

## Run without Claude

```sh
./obelisk list
./obelisk run --receipt < examples/core_algebra.json
./obelisk run --receipt < examples/compile_flow.json
./obelisk run < examples/study_run.json
./obelisk run < examples/study_basis.json
./obelisk run < examples/problem_schema.json
./obelisk run < examples/problem_flow.json
./obelisk schema analyze
./obelisk run < examples/analyze.json
./obelisk run recovery <<'JSON'
{"records":[0,0,1],"targets":["a","b","b"],"probes":[[0,1,1]]}
JSON
```

In the last case the collision is rows 0 and 1. Probe 0 separates them. A CLI calculation reads one JSON object from standard input. An invalid request returns a nonzero exit and a JSON error on standard error. For a valid replay, inspect the returned `status` and `exit_code` even when the CLI exits successfully. The Python API for **trusted in-process use** is `from obelisk_local import run`, followed by `run("recovery", {"records":[0,0], "targets":[1,2]})`. The installer creates the Python environment at `.runtime/bin/python`.

## Choose the calculation

| Question | Tools | Guide |
|---|---|---|
| Can a finite decoder work? What survives infinitely many tests? | `orthogonal_panel`, `asymptotic_orthogonality`, `orthogonality_stage` | [Definitions and limits](docs/duality.md) |
| Which proposed SAT tests fail on these formulas? | `duality_study`, `probe_sat`, `affine_cnf` | [Two-sided study](docs/self-study.md) |
| Can I run the original endpoint, phase and witness calculations? | `joint_repair`, `binary_fold`, `endpoint_records`, `packet_histories`, `witness_scalar`, `witness_observation`, `witness_compiler` | [Arguments](docs/duality.md) |
| How do I run the actual script on new data? | `study_schema`, `study_run` | [Original algorithms](docs/studies.md) |
| How do I use a related calculation in a flow? | `problem_schema`, `problem_run`, `problem_flow` | [New inputs](docs/problems.md) · [Methods by job](docs/problems.tsv) |
| Can this record answer the question? What is missing? | `recovery`, `finite_model` | [Recovery and repair](docs/core.md) · [Variable domains and constraints](docs/model.md) |
| Which comparisons survive? What geometry or game is specified? | `charges`, `geometry`, `two_port_game` | [Charge and setpoints](docs/core.md) |
| What is the smallest reusable memory? | `memory`, `memory_cut`, `memory_copies`, `memory_gates` | [Memory](docs/memory.md) |
| Does combination preserve the record? Was an operation executed? | `composition`, `composition_trace` | [Composition](docs/composition.md) |
| Which quantum distinctions survive a channel or measurement? | `quantum`, `quantum_holonomy`, `quantum_retention`, `quantum_seam`, `quantum_apex`, `quantum_shadow`, `quantum_ising`, `quantum_polarity`, `quantum_wave` | [Quantum and field engines](docs/quantum.md) |
| Is the observed process divisible? Which directions are invisible? | `dynamics`, `dynamics_host`, `dynamics_arena` | [Dynamics and controls](docs/dynamics.md) |
| How do these tests fit one problem? | `analyze` | [Worked integration](docs/core.md#one-domain-across-the-engines) |
| Which game, code, boundary or information model fits this input? | 15 `science_*` tools covering games, fusion, transport, information, Gram completion and tomography | [Methods and input guide](docs/science.md) |
| Can I verify this conclusion? | `lean_check`, `lean_trials`, `lean_search`, `lean_declaration`, `lean_supplement`, `lean_graph` | [Proofs](docs/kernel.md) · [Dependencies](docs/coverage.md) |
| Can I reproduce an experiment? | `native_jobs`, `native_replay`, `offline_data` | [Run settings](docs/presets.md) · [Local data](docs/offline.md) |
| What did the original source actually say? | `research_search`, `research_read` | [Inventory](docs/coverage.md) |

Every tool has an [example](examples/) with `tool` and `input`. An MCP call takes only the object under `input`. Case and array indices start at zero. Pass back the exact IDs returned by catalogue tools. Claude translates a question into explicit inputs. The correctness of that translation is a separate question from the result of a calculation.

## Scope

The package includes the complete finite recovery procedure, exact binary comparison algebra, bounded solvers, [standalone Lean checks](proofs/) and a [private snapshot](research/obelisk-v6-source.zip) of v6 at `b52ee004` with supplemental studies. It implements specified interfaces between these models. A successful recovery on a sample covers that sample. A physical or infinite-domain conclusion needs its own hypotheses. The library does not infer an entire domain or a physical law from prose.

Claude can read bounded excerpts from the entire snapshot and run registered calculations. For a new calculation, ask for the data contract by job ID. Historical replays take a fixed ID. They include adjusted settings, negative results and numerical experiments. The [replay ledger](docs/replays.tsv) and [verification notes](docs/verification.md) record what was tested. The installed server has no operation for running arbitrary Python, Lean or shell commands.

## Install a private copy

This build targets macOS arm64 with uv-managed CPython 3.12. It was tested with uv 0.13.7. Use a current uv with its built-in uv_build backend. From the unzipped directory run the following.

```sh
shasum -a 256 -c SHA256SUMS
./install.sh
./start-claude
```

The archive contains source and a lockfile. A fresh install can need the internet for Python and locked wheels. With cached dependencies, `UV_OFFLINE=1 ./install.sh` stays offline. Run the installer after moving the directory to regenerate absolute paths. The local wheel is for Python consumers. The full kit includes the launcher, proof material and research snapshot. No global Claude configuration is required.

**Lean prerequisites**. The original Mac has the verified Lean 4.36.0 toolchain and a staged copy of the checked v6 dependencies. A clean installation needs the same local Lean binary for fresh kernel checks. To restore the entire imported proof library it also needs the matching checked v6 build at `~/Developer/obelisk-v6` during setup. The kit includes the compiled archive and supplemental modules. See [setup and limits](docs/kernel.md#installation-and-trust-boundary). Search, graph queries and numerical calculations work independently of that toolchain.

To remove this installation, close sessions using it and remove this self-contained directory. No background service needs to be stopped.
