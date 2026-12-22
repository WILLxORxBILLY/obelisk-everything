# Running the original calculations on new data

Use `native_jobs` to find the job ID. Ask for `study_schema` with that ID. Read the input names, original expressions, numerical assumptions, example and any preset note. Use `study_run` with the same job and your own `values`. These tools run locally through the installed Obelisk MCP server. The CLI uses the same sandbox.

```sh
./obelisk run < examples/study_schema.json
./obelisk run < examples/study_run.json
./obelisk run < examples/study_basis.json
```

The [execution ledger](studies.tsv) links each script to its earlier method, the specific fields exercised and the returned status. The [input index](study_inputs.tsv) lists all registered fields and source lines. Line numbers refer to the [staged sources](presets.md) before numerical instrumentation. Line zero denotes a command argument or stored dataset. The archive revision is `b52ee00427ee9f7ac1e694f1b616ac3aac4450c8`.

## Which calculations were narrower?

The 1.2 data interface mapped 184 job IDs to 102 methods. Of those, 112 IDs shared 30 methods. The other 72 had distinct names. A distinct name alone gives no evidence that an entire script ran. The 1.3 source interface covers all 184 IDs separately. The following table covers the 38 entrypoints under `research/`. Search the input index for each prefix. The remaining 146 entries cover `engine/` and the supplemental generator.

| Research prefix | Jobs | Original computations and sample controls |
|---|---:|---|
| `abelian_blind_twist_` | 11 | Group resolutions, comparisons, quaternion products, cycles, slants, partition and boundary calculations. Supply cycle rows, coefficients, degrees or numerical arguments to the registered operations. The group laws of a given proof stay specific to it. |
| `causal_boundary_rigidity_` | 2 | Stabilizer quotients and the Petersen construction. Supply stabilizer bytes, edges or arguments to the wedge and pairing calculations. The driver retains its reference graph checks. |
| `code_boundaries_` | 5 | Code enumeration, supersymmetry and closure gates, both numerical and symbolic Witten calculations. Supply lists of four base-four digits per generator. For replay this replaces the first representative. The other eight reference comparisons remain. |
| `cone_lattice_` | 4 | Deficit fits, sieve, square and hexagonal notebook calculations. Replace slopes, grids, heights or arguments to numerical cells. Rendering and notebook publication remain separate. |
| `essential_classes_` | 2 | Polynomial restrictions, binary ranks, detecting cycles and primitives. Vary ranks, element lists and numerical arguments to restriction and linear algebra. |
| `l_gct_086_` | 10 | Exact level check, Bethe check, LS5 analysis and seven distinct searches. The seven searches previously shared `level_chart`. The source route uses each original solver, including its recharting, verification and stopping criteria. |
| `record_cutoffs_` | 4 | Original local minor, sharp cutoff, sign and simplex programs. Change response rows, weights, thresholds or argument data. Exact identities may fail outside the original hypotheses. |

The engine also shared calculations. Examples include 16 job IDs using `arena_transport`, 13 using `arena_spectral`, and two seam studies using `modular_commutator`. The source runner executes their own generator, matrix, integration or comparison code. BM-009 and BM-010 support separate candidate cover records. The source interface also runs the original D8 and order-32 GT gapped-boundary program.

The [problem methods](problems.md) remain useful for alternate mathematical domains, including multiplication tables for other finite groups and directly supplied models. Use `problem_flow` for chains of those operations. A flow cannot invoke a source job. Use `native_replay` to reproduce the recorded reference without any numerical intervention.

## Supplying data

For example, the following MCP arguments for `study_run` select a new mesh, coupling and physical times. They use the original conditioning filter, two hosts, preparation and reading.

```json
{"job":"arena_align_cut","values":{"sizes":[5],"strengths":["1/3"],"times":[0.1,0.3,0.7]}}
```

This example tested three time pairs per host. The smallest entries were +4.871e−5 for FlatMeridian and +3.535e−5 for Cone3D. Both occurred at the first two times. This gives a finite numerical check of those pairs.

- A plain field replaces a named numerical quantity, input array, list of instances, loop domain or positional argument. Unspecified values keep their original settings. A parameter bound at a function entry affects every call to it. Some fields are conditional. A run can fail to reach one.
- Use a JSON integer for an integer, a number for a floating-point value and a string such as `"2/7"` for an exact fraction. Supply complex entries as `[real,imaginary]`. The original numeric type and shape matter. In particular, the script may require a probability vector, square matrix, generator set, interval, adjacency relation, independent rows or compatible sizes across fields.
- For sparse changes, supply `{"edits":[{"indices":[0,2],"value":0.4}]}`. Indices descend through existing keys and zero-based positions. They cannot add a record or address an attribute. For a matrix this changes the first row, third column. Sparse array changes preserve shape. Provide a complete sequence to change its length when the calculation supports that.
- A `call_` field targets one invocation of the listed function as reached by the driver. Use `{"at":0,"edits":[]}` to see the first call's bounded arguments and return value. To change it, start each edit path with a listed parameter. The function executes on the new arguments and its result goes back into the original computation. Later calls retain their own inputs. The invocation count starts at zero per instrumented process. A function may also receive a host, callable or runtime object. Only numeric data can be replaced.
- Values are limited to 60,000 encoded bytes, four selected function invocations, 128 nonoverlapping edits per field, and 12 indices per edit. A numeric array has at most 2,048 direct members and a replacement sequence at most the greater of 32 and twice the previous length. Ordinary integer substitutions are bounded by the greater of 12 and twice the original absolute value, capped at ten million. Explicit seed and argument limits are listed separately. The global request, output and process budgets in [SECURITY.md](../SECURITY.md) also apply.

### Change a numerical function call

```json
{"job":"seam_modcomm2","values":{"cases":[[0.35,0.18,4,4,4]],"call_J":{"edits":[{"indices":["TL"],"value":0.31}]}}}
```

The measured `J` uses 0.31. The enclosing loop and its printed label still use 0.35. The first numerical component is about 0.072958229. Changing the case directly to 0.31 produces the same measured value. Use the case field when all work in that iteration should see the new temperature.

### Change a level-space matrix

```json
{"job":"l_gct_086_search_blocks_diag","values":{"initial":{"edits":[{"indices":[0,0,0],"value":[0.17,-0.23]}]}}}
```

For `blocks_diag`, `blocks_r`, `diag_ratio` and `diag_track` the first index selects a block. For `ls6_campaign` and `lsfind` use `initial` with indices `[0,0]`. For `rerun_rot` use `solution` with `[1,0,0]` for the starting basis or `[2,0,0]` for the ending basis. Those changes need not preserve a valid chart. Read the residual and conditioning checks. The [LS5 example](../examples/study_basis.json) passes a basis directly to `analyse` before the seeded campaign. Its `basis_analysis` is independent of whether the random search finds a candidate. The geometric interpretation requires a level space.

### Test a new cochain

```json
{"job":"sandwich_gapped_boundaries","values":{"gt_support":[]}}
```

Supply a list of quadruples of group element indices from 0 through 31 to set the half-valued support. An empty list gives the zero cochain. Alternatively, `gt_bits` sets bit positions in the source's 4,096-bit compressed construction. `d_bits` sets the D8 table in base-eight lexicographic order. The study reports the original GF(2) solver's answers for GT subgroups of order at most eight before testing historical witnesses. The zero cochain gives a zero pairing and fails the original nonzero witness assertion. This calculation does not certify the cocycle condition, classify arbitrary larger groups, or regenerate the original higher-order witnesses.

## Interpreting a result

Check `applied` and `unapplied` first. A marked setting reached its binding, argument or staged fixture. This alone cannot establish that every edited leaf influenced the answer. Inspect `measurements`, `output_tail`, `generated`, `exit_code` and `status`. Measurement previews can omit large arrays or represent an unsupported object by its type. A measurement taken before a failure has only its own local meaning. Reference text in a script can still describe the old example. A fresh source run never issues a new historical certificate.

- `completed` means the process exited zero. Negative results and unsuccessful searches are possible.
- `failed` preserves a nonzero exit. Read the error to distinguish a reference mismatch, an invalid mathematical assumption or an implementation failure.
- `input_not_applied` means the driver missed at least one selected field. Check which branch ran and the supplied type or shape. `runner_failed` and `timeout` give no usable conclusion.

The original assumptions, dimensions, loops, baselines, predicates and campaign budgets outside registered inputs remain fixed. The exhaustive four-block product exceeds the local budget. The separate Burnside calculation is available through `sandwich_four_block_orbits`. Six acquisition or publishing scripts have [offline data operations](offline.md). No tool accepts arbitrary source, a general callback, a client path, notebook mutation or unrestricted computation. See [verification](verification.md) for the coverage actually tested.

## Which new-input examples stopped?

These are the observed failures in [the ledger](studies.tsv). Each entry refers to the supplied example. A changed premise can legitimately invalidate a stored proof. The historical evidence remains in [replays.tsv](replays.tsv).

| Job | Where the new example stopped |
|---|---|
| `arena_certs_s2_elim3_sheets` | SymPy could no longer divide the changed polynomial exactly. |
| `arena_contact_balance_replay` | The new contact rate changed an archived sample. |
| `arena_fold_memory_aperture_replay` | The mesh keys differed from the saved meshes. |
| `arena_fold_memory_ranks` | Fold ranks or endpoint readings changed. |
| `arena_fold_memory_setpoint_order_all_time` | The all-time enclosure differed from the recorded comparison. |
| `arena_fold_memory_setpoint_order_clock` | The clock enclosures changed. |
| `arena_fold_memory_setpoint_order_fitted` | The changed pad no longer matched the stored depth, bin and traces. |
| `arena_fold_memory_setpoint_order_order` | The order result differed from the reference. |
| `arena_fold_memory_setpoint_order_switched` | The switched calculation differed from the reference. |
| `arena_fold_memory_setpoint_order_uniform_fit` | The fitted graph differed from the stored graph. |
| `arena_fold_memory_smooth` | The smooth-drive energies changed. |
| `arena_generated_setpoint_replay` | The computed values failed the source numerical tolerance. |
| `arena_profile_energy_replay` | The refined profile energy differed from the v3 sample. |
| `arena_shared_setpoint_absolute_pads` | The absolute pad result differed from the certificate. |
| `arena_shared_setpoint_check` | The new angular width invalidated the bracket sign test. |
| `arena_write_reset_band` | The changed clock invalidated a zero-power condition. |
| `arena_write_reset_baseline` | The baseline table changed. |
| `arena_write_reset_blind` | The observations differed from the certificate. |
| `arena_write_reset_propagation` | The clock or reading differed from the frozen certificate. |
| `arena_write_reset_review_cross` | The interval lay outside the published bracket. |
| `bm010` | The branch checker rejected the edited proposal. |
| `bm010_anchors` | The supplied anchor failed the exact midpoint check. |
| `code_boundaries_n4_closure` | The supplied generators failed the original GTVW closure gate. |
| `code_boundaries_n4_test` | The test disagreed with the published dimension-two result. |
| `code_boundaries_witten_index` | The substituted GTVW example returned 12 where the source requires 24. |
| `code_boundaries_witten_index_exact` | The symbolic numerator failed the reference proportionality test. |
| `games` | The new CHSH draw differed from its archived certificate. |
| `memory_bm010_record_local_replay_data` | The generated image result differed from historical JSON. |
| `memory_bm010_verify_local_all` | The original-side verifier rejected exact equality after an interval endpoint changed by one numerator unit. |
| `memory_four_state_hadamard` | The changed matrix failed the intertwining equation. |
| `record_cutoffs_six_local` | The contact count changed. |
| `record_cutoffs_six_sharp` | The fixed-box definiteness test failed. |
| `record_cutoffs_six_signs` | The minimum-weight inequality failed. |
| `record_cutoffs_six_simplex` | A response was out of range. |
| `sandwich` | The code-boundary result changed. |
| `sandwich_four_block_orbits` | The orbit count differed from 935. |
| `sandwich_gapped_boundaries` | The witness pairing was zero instead of a nonzero half-integer. |
| `sandwich_ising_pairing_gram` | The two-pair Gram pivots changed. |
