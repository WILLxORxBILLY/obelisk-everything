# Run a new problem

For the actual source program on your inputs use [study_schema and study_run](studies.md). The methods below are separate implementations of selected calculations.

Give Claude the domain, allowed operations, visible measurements and the answer you need. Ask it to state the finite model and show the actual input before interpreting the result. If the model is too small or the wrong kind, the conclusion stops there.

> Use Obelisk on my data. Find the calculation with problem_schema and show which inputs represent my assumptions. Use problem_run or the direct numerical tools. Give the smallest counterexample you find, then change one assumption and rerun. Tell me which conclusions are exact, numerical or conditional. Use native_replay only if I ask about the historical experiment.

## How to find a method

For an unstructured question start with [finite_model](model.md), [recovery](core.md) or [analyze](core.md#one-domain-across-the-engines). Use [quantum](quantum.md) for states, effects and channels, [composition](composition.md) for multiplication tables and traces, [memory](memory.md) for reuse and [dynamics](dynamics.md) for motion. These accept problem data directly.

In version 1.1 the 184 original jobs accepted only their IDs. Some also had independent tools for selected calculations. Now every one of those IDs has a second interface for supplying data. The [job ledger](problems.tsv) records two tested inputs per ID and maps the IDs to **102 named methods**. For example, several different original sweeps use the same spectral calculation. A job ID identifies the method and the source that motivated it. It does not imply that the new method runs each line of that source.

| Area | Job IDs | Named methods | What you can change |
|---|---:|---:|---|
| [Arena](input_arena.md) | 72 | 19 | Networks, geometry, measurement maps, transfer matrices, affine pencils, polynomial coefficients, heat samples, signals and contact data |
| [Memory and finite support](input_memory.md) | 25 | 16 | Preparations, gates, words, readouts, targets, boundary parameters, intervals, multipliers, optimization boxes and support tables |
| [Science](input_science.md) | 49 | 44 | Games, dynamics, information, boundary codes and groups, projectors, Hamiltonians, seam controls, field data |
| [Research](input_research.md) | 38 | 23 | Cochains, codes, response tables, graph edges, integer and complex bases, numerical search inputs, lattice slopes and cutoffs |

Call `problem_schema` with `{"query":"branch"}`. It searches descriptions, methods, job names and source paths. Pass the returned `next_cursor` as `cursor` with the same query for more. Supply `{"job":"memory_bm010_branch_cover"}` alone to get its JSON schema, method, description, source and example. Replace the example data with the actual problem. Call `problem_run` with both fields.

```json
{"job":"memory_bm010_branch_cover","data":{"left":0.7602,"right":0.7608,"slabs":3}}
```

The three interval tests and both joins succeed for these parameters. The calculation checks feasibility and concavity on this branch. It supplies no global optimum. The following commands reproduce the examples from the package directory.

```sh
./obelisk run problem_schema <<'JSON'
{"query":"branch"}
JSON
./obelisk run < examples/problem_run.json
./obelisk run < examples/problem_flow.json
```

## Use the result in another calculation

[This flow](../examples/problem_flow.json) prepares either of two states and applies either the empty word or a swap. Its signed readout gives probabilities 1, 0, 0, 1. Can we recover the **initial** state from that reading? Rows 1 and 2 agree on the reading and disagree on the initial state. The one-bit probe indicating whether the swap took place fixes the collision. The supplied future action then requires four reusable states. Replace the swap with the identity. The observations now identify the initial state and two reusable states suffice. If you keep the original target probabilities, the separate readout test also reports the mismatch.

Use `problem_flow` with one to ten `{"tool":…, "input":…}` steps. Replace a value with `{"$step":0,"path":["result","probabilities"]}` to take that field from an earlier output. Omit the path to take the whole object. Select outputs with `return_steps`, otherwise the last result is returned. Indices start at zero. No implicit conversion of units, matrix orientation or numeric strings occurs. A failed validation stops the flow. The entire flow shares one worker budget.

## What remains fixed

* `native_replay` reproduces the historical job with its [documented settings](presets.md). Those settings, archived assertions, saved witnesses, generated reports and exhaustive campaign definitions stay pinned. The [original ledger](replays.tsv) includes three failed memory checks. New certificates do not change that record.
* `problem_run` uses bounded mathematical calculations. Some studies have a shared or narrower calculation interface. For example, an arbitrary sensor matrix can be checked for a blind subspace. That result alone gives no continuum estimate for a particular mesh refinement. The four area guides describe the assumptions and limits. Compare multiple calls for larger studies. A missing or inconclusive check cannot be treated as a pass.
* [Offline data](offline.md) now accepts custom titles, slope grids and fit heights. [Lean](kernel.md) accepts batches of finite supports. The dependency graph can use submitted nodes. The proof catalogue, its audit findings and source archive are pinned evidence. Only registered Lean statements or the fixed finite recovery theorem can go to the kernel.
* The [security limits](../SECURITY.md) apply to all inputs. The installed operations accept JSON data. Arbitrary Python, Lean, shell, file access and network requests are unavailable. The CLI works without a model provider.
