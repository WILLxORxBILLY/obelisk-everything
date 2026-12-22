# Coverage of Obelisk Local 1.6

The [corpus audit](corpus.md) adds execution and proof dispositions for all 1,910 files previously marked source-only. The figures below describe the inventory inherited from version 1.5.

Version 1.3 included the pinned base and only 63 sibling files. Version 1.4 kept their IDs and added a separately pinned collection. Use `research_search` with `collection` set to `extensions`. Then use `research_read` on the returned ID. The two inventories distinguish source from callable mathematics.

- [Census](extensions.tsv) lists 12,414 source and mathematical text occurrences from the local v6 worktree directory and its sibling ZIP releases. 4,355 already occurred in the base, 6,074 were duplicates, 1,867 were added verbatim, 86 were filtered and 32 occurrences of documents were withheld by the content filter. Aliases refer to the canonical copy by digest.
- [Extension access](extension-access.tsv) lists all 1,953 added files with the stored hash, direct numerical or Lean entry point where available and Python function names. There are 949 Lean, 432 Python, 464 Markdown, 26 TeX, 79 JavaScript and three C++ sources. Thirty-two additional Lean modules can be checked directly. Eleven Python sources supply selected functions to seven new numerical tools. 1,910 files are source-only, including 421 Python and 917 Lean files. Some are old variants, plotting or verification utilities. They cannot all be counted as distinct algorithms.
- [Tools and original functions](duality.md) distinguishes these seven operations from six new search and analysis tools. The original 184 job registrations are unchanged. The census is not a claim that every research function is callable. In particular, additional forcing, memory, gravity and charge studies still include source-only operations.

The [census builder](../scripts/collect_extensions.py) covers its named text and source extensions in nonhidden sibling study directories and top-level ZIP members. It excludes the local kit and its prior releases, scratch root, symlinks on disk, nested archives, session and transcript directories, generated build caches, private context documents matched by the filter, large files beyond the stated code limits and non-source assets. It does not scan the rest of the user's Mac or remote branches. The base includes its own data and proof artifacts. The collection is private.

The four [core operations](logic.md) implement signed multiplication, finite compilation, execution and a rational model. They do not grant generic execution rights over the extension archive.

## Base carried forward from 1.3


The reference is the pinned local v6 revision `b52ee00427ee9f7ac1e694f1b616ac3aac4450c8` and 63 supplemental files. The [file inventory](inventory.tsv) has one row per research file plus the snapshot manifest. The [run ledger](replays.tsv) covers all 184 fixed calculations. These tables distinguish access, execution and scientific outcome.

## Original programs on supplied inputs

Version 1.3 adds [study_schema and study_run](studies.md) to the 53 existing tools. See the [source execution ledger](studies.tsv) for the tested fields, earlier method and process outcome per job. The [full index](study_inputs.tsv) includes individual invocation controls. A registered input does not guarantee every original branch is reachable, or that the original theorem holds after substitution.

## What was fixed in 1.1

The 184 original jobs accepted only their IDs. Some models had separate parameterized tools. Version 1.2 adds `problem_schema`, `problem_run` and `problem_flow`. Use the [new input guide](problems.md) and [job-to-method ledger](problems.tsv) to find the model, assumptions, and tests for each job. The 102 method names group common calculations. In particular, a family calculation can answer a narrower question than an entire original research script. Historical campaign harnesses, stored evidence, publication steps and proof generation are separate from data calculations.

The other six offline scripts now support custom title targets, catalogs, slopes, grids and fit heights. Lean trials accept bounded batches of new supports. Graph traversal accepts supplied nodes. The proof library and hypothesis audits remain pinned.

## What was outside the first 24 tools

The first release let Claude use recovery, finite models, charge algebra, geometry, two-port games, memory, composition, quantum, dynamics and integrated analysis. It left native research checks, formal verification and direct access to original sources outside MCP. Version 1.1 retained the original interface and added 26 tools.

| New capability | Count | How to use it |
|---|---:|---|
| New models | 15 | [Science tools](science.md) for replicator and port games, XOR and Pauli constraints, parity and gluing, code and gapped boundaries, pairing, fusion and transport, information, area laws, memory/action pencils, Gram completion and tomography |
| Offline data | 1 | [offline_data](offline.md) for the original title targets and square and hexagonal cone data, including calculations on new slopes |
| Native runs | 2 | [native_jobs and native_replay](presets.md) to search for an experiment and run one ID |
| Proofs | 5 | [lean_search, lean_declaration, lean_check, lean_trials and lean_supplement](kernel.md) for guarded names, actual local checks, and supplemental proofs |
| Proof dependencies | 1 | [lean_graph](../examples/lean_graph.json) for statement and proof edges, joins, shortest dependency paths and two bounded hypothesis audits |
| Research collection | 2 | [research_search](../examples/research_search.json) and [research_read](../examples/research_read.json) for 2,345 files and one manifest |

Use the supplied data for a new question. A fixed study cannot establish an answer for a different input. When no tool represents a proposed model, expose the missing mapping or assumption. Claude can inspect source and reason about it. It cannot turn an arbitrary file or function into a new executable capability.

## Native job coverage and validation

The engine and research directories contain 234 Python files. There are 183 direct job entrypoints, 45 associated helpers, checks, notebook dependencies or package markers and six scripts whose data or numerical work is served separately by `offline_data`. The supplemental Otherness generator brings the job count to 184. The Python elimination check also implements the additional determinant and factor calculations from the sole Wolfram witness. Its original file is searchable. External Wolfram execution is unnecessary.

The [area table and adjustment log](presets.md) cover arena, memory and dynamics including write/reset, setpoints, refinement and certificates, games, sandwich, emergence, information, seam, unitary and field experiments, plus seven research directories. The presets restrict expensive searches and use declared test instances. Eleven entry scripts have edits in the disposable copy. Helpers can also be adjusted. Read `preset_note`, `source_adjusted` or `entry_adjusted`, and the [actual changes](../src/obelisk_local/presets.py) before citing a result. Some original input tracks were absent. The replacement instance and seed are labeled.

In the version 1.1 CLI replay run, **181 jobs completed and three failed**. Each job was exercised through the same broker as the MCP endpoint. The ledger records exit code, digest of the staged entry script, output size, number of generated previews and hash of the filtered output tail. Timing, local numeric behavior and scratch names can change the last hash. A zero exit records execution and can include a negative result.

| Failed job | What the failure means |
|---|---|
| `memory_bm010_certify_image_box` | The proposed multiplier bound fails, also recorded in the original image-cert-001 log |
| `memory_bm010_certify_dual_image_box` | The dual proposal fails the analogous assertion in both runs |
| `memory_bm010_record_local_replay_data` | Regenerated numerical proof data did not match historical JSON exactly on this Mac |

Both peak checks, `bm010` and `bm010_anchors` completed. They check different inputs or stages. The three failed assertions are preserved. Job results return bounded text and previews. There is no ongoing access to disposable output files.

## Inspect a proof

```sh
./obelisk run lean_graph <<'JSON'
{"view":"path","name":"Obelisk.Ceiling.intertwined_recovers","target":"Obelisk.recovery_iff_constant_on_fibres"}
JSON
./obelisk run lean_declaration <<'JSON'
{"name":"Obelisk.recovery_iff_constant_on_fibres","recheck":true}
JSON
./obelisk run < examples/lean_guard.json
```

In the first example, the recovery criterion is used in the proof. `view: direct` separates statement dependencies from those used only in the body. Use `users` for incoming links and `search` for a substring in names or modules. `path` follows both edge types from a declaration to a prerequisite. Use a graph search for auxiliary names that are absent from the guard catalogue. In `lean_declaration`, an alternative to naming a declaration is to pass only the numeric `source_id` returned as `id` by `research_search`. This requests re-elaboration of one pinned Lean file. Each check uses installed dependencies. Timeouts, unavailable imports and warnings can prevent verification.

The graph was extracted from this revision's checked build with the original DepGraph, analyze and joins programs. Its 16,877 user-facing declarations span 689 modules and contain 11,032 theorems. There are 40,418 statement edges and 32,688 extra proof or body edges. The v6 definition of a formal join counts 158 theorem statements linking the invariants and sandwich sides after unfolding definitions. The separate ten-area test finds dependency witnesses for all 45 pairs. These are structural measures. They do not establish equivalence of the areas.

The [graph builder](../scripts/build_graph.py) records the original bounded Sat classification of individual theorem constants, with extra reporting and a larger total enumeration budget. It counted 11,990 constants before graph filtering. The hypotheses were met in 2,036 cases, impossible in zero and unresolved in 9,954. The public graph retains 2,006 successful classifications among its 11,032 theorem entries. The [separate core-only bridge audit](../scripts/build_bridge_audit.py) reports 927 met and 2,738 unresolved out of 3,665. Ask for `lean_graph` with `{"view":"bridges","hypotheses":"open"}` to browse the latter. Zero detected impossibilities leaves every undecided case open. These are stored audits. Fresh Lean checks run separately.

## Exact boundary of the collection

All 1,597 Lean source files are addressable for source checking, including guards, package roots, test files and program definitions. A check of program source does not invoke its main function. For the archived guard root consisting of two imports, the checker runs both guard lists against their combined dependencies. The 25,079 guarded names and 209 other graph names can be selected for inspection. The supplemental index contains 53 source files with 52 distinct compiled modules. Only the rechecks actually run provide fresh evidence.

All Python source is readable. Of 268 Python files, 235 belong to the research, engine or supplemental trees. The remaining 33 are repository tooling or support files. Their relevant theorem index and dependency results are available through the proof tools. Repository edits, builds, pushes, arbitrary imports, live arXiv searches, notebook graphics helpers, publication scripts and shell commands are outside Claude's capabilities. The three shell scripts are available as text. See [security](../SECURITY.md).

This collection preserves the checked v6 snapshot, its included v1/v3 archive and the selected supplemental studies. It does not include every historical checkout, unpublished worktree, later remote change, conversation, credential or local build directory. Unbounded searches, new proof programs and arbitrary custom solvers require separate review and implementation.
