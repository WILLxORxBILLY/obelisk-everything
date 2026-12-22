# Local Lean checks

Ask Claude to call `lean_check` with the same tool name and inputs used for `recovery`, `finite_model` or `analyze`. For example, these two rows demand different targets for one retained record.

```json
{"tool":"lean_check","input":{"tool":"recovery","input":{"records":["A","A"],"targets":[0,1]}}}
```

The CLI accepts the full JSON object on standard input. In an MCP call, use the outer tool name and pass the object under its `input` key.

```sh
./obelisk run < examples/lean_check.json
./obelisk run < examples/lean_trials.json
./obelisk run < examples/lean_trials_batch.json
./obelisk run < examples/lean_graph_input.json
./obelisk run < examples/lean_search.json
./obelisk run < examples/lean_declaration.json
./obelisk run < examples/lean_supplement.json
```

## What the kernel tools establish

- **lean_check** recomputes the selected finite problem, deduplicates its class and target IDs and sends only the resulting numbers inside a fixed theorem to Lean. The kernel checks recoverability or its negation by the finite-table equivalence and `decide`. Read the returned pairs to see exactly which support was checked. Python constructs the support and supplies the case count and any collision witness. This proof covers the supplied support, including only the current record in `analyze`. Model construction, physical assumptions, numerical tolerances and optimal repairs need separate justification. The upper bound is 96 distinct pairs with IDs from 0 through 511.
- **lean_trials** accepts [your own cases](../examples/lean_trials_batch.json) as 1–44 lean_check requests. Each case is deduplicated independently, with at most 96 pairs summed across the cases. One kernel invocation checks every generated support. With an empty object it checks the three pinned finite proof files together from source, including the verifier, the finite-table equivalence and 44 original trials. It reports each trial name and the Lean axiom output.
- **lean_graph** accepts an optional [supplied graph](../examples/lean_graph_input.json) of up to 256 named nodes. Each statement and body list holds zero-based node indices. The summary gives dependency depth from the leaves and marks nodes that depend on a cycle with null. Searches, users, direct links and shortest paths operate on the supplied graph alone. No hypotheses or proofs are checked on these nodes.
- **lean_search** searches the guard catalogue for commit `b52ee00427ee9f7ac1e694f1b616ac3aac4450c8`. Supply an optional substring `query`, `kind` of `theorem` or `definition`, and `collection` of `live` or `archive`. Pass `next_offset` as `offset` to continue. A search does no kernel work.
- **lean_declaration** takes one exact `name` from the guarded catalogue or the pinned live dependency graph. Lean imports the corresponding compiled module, displays the type or definition and reports its axioms. With `recheck` set to true, Lean elaborates the entire original source module from the pinned archive against installed dependencies. Imported dependencies remain trusted in either mode. Read the hypotheses in the returned type before applying any theorem. To recheck a whole file, supply `source_id` alone using the integer `id` from the base collection in `research_search`. The [guard example](../examples/lean_guard.json) checks the v6 recovery guard. This mode compiles source without invoking program entrypoints.
- **lean_supplement** lists 85 selected supplemental Lean files when called with an empty object. Supply the integer `id` of one entry to recheck that source with its original imports. The report contains the source's own diagnostic output. Some files contain no axiom queries. Two copies of `Terms.lean` are byte-identical. Two distinct `Otherness.lean` modules have their original dependency order preserved separately.

| Catalogue | Guarded theorems | Guarded definitions |
| --- | ---: | ---: |
| Live | 10,990 | 5,703 |
| Archived | 6,751 | 1,635 |
| Total | 17,741 | 7,338 |

The 25,079 names cover 840 guarded source modules. The separate `lean_graph` tool indexes 16,877 live declarations, including 209 additional names such as instances and auxiliary lemmas. The two indexes together offer 25,288 distinct names for inspection. Use the graph to trace dependencies or read the bounded hypothesis audit. Its stored results are separate from a new Lean run. This count excludes infrastructure such as the guard scripts, package imports, smoke tests, declaration graph and hypothesis analysis programs. A successful declaration inspection does not imply every source file was rechecked.

## Installation and trust boundary

The installation script stages the pinned sources and catalogue. Kernel execution requires the digest-pinned Apple Silicon Lean 4.36.0 binary under `~/.elan/toolchains/leanprover--lean4---v4.36.0/bin/lean`. The toolchain, private runtime, checked local build and the account that owns them are trusted. The runtime never invokes Lake, Git, a shell or a package manager to resolve missing proof dependencies.

For the full local module set, use the matching clean, checked checkout at `~/Developer/obelisk-v6` with its existing build artifacts. On APFS the preparation script clones the local build and dependency cache into `.runtime/obelisk-lean`. The logical cache size is about 8 GB. With this cache and the pinned binary available, setup automatically restores 153 archived and 52 supplemental compiled modules from the included `research/obelisk-lean-arm64.tar.xz`. It verifies the exact archive digest before parsing and accepts only regular files with the expected 205 names derived from the pinned sources. Setup also restores 28 modules from the pinned logic archive. IDs 58 through 85 recheck the original sources. See [the source map](logic.md). Compiled artifacts are specific to the trusted build and toolchain.

For source distributions lacking that compiled archive, the following maintenance command builds the modules locally against the trusted staged dependencies. It can take several minutes. A modified compiled archive is rejected.

```sh
.runtime/bin/python -I -B scripts/prepare_lean.py --archive
```

The script checks the donor commit, tracked working tree and successful check stamp. It uses the checkout's shared build lock during cloning and compilation. Runtime calls use only the staged copies and toolchain. Without the donor cache, search and the supplemental index work, and the pinned Lean installation can still recheck standalone proofs and all finite trials. Calls needing absent dependencies fail closed.

Clients cannot submit Lean code, filenames, compiler flags, plugins or executable paths. Declaration and supplemental inputs select only pinned records. Each invocation verifies the binary digest and the relevant source or index digests, then sends source to a fixed Lean process over standard input. The runtime treats warnings as errors. The finite checks use a 10-second internal timeout and module checks use 55 seconds. Large or cold imports can exceed the budget. An error, timeout or absent report establishes no result.
